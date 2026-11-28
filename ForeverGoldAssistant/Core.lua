local ADDON_NAME, FGA = ...

-- Strategies decide how items are valued and which opportunities are worth showing.
-- sellSource values what you make or resell, matSource what you buy; minMarginPct
-- is the least profit (as % of cost) a craft needs, minDiscountPct how far under
-- market a listing must be to count as a deal.
FGA.STRATEGIES = {
    {
        key = "steady",
        name = "Steady profit",
        desc = "Values what you sell at its recent average price (DBMarket) and what you buy at the cheapest listing now (DBMinBuyout). Suggests crafts with at least 10% profit and listings at least 25% under market. A safe default.",
        sellSource = "DBMarket",
        matSource = "DBMinBuyout",
        minMarginPct = 10,
        minDiscountPct = 25,
    },
    {
        key = "flips",
        name = "Quick flips",
        desc = "Uses the cheapest listings right now (DBMinBuyout) for buying and selling. Suggests any profitable craft and listings at least 15% under market: more chances, thinner margins, best when you can check the AH often.",
        sellSource = "DBMinBuyout",
        matSource = "DBMinBuyout",
        minMarginPct = 0,
        minDiscountPct = 15,
    },
    {
        key = "longterm",
        name = "Long-term value",
        desc = "Values what you sell at its long-term average (DBHistorical), so a short price spike doesn't fool you, and buys at the recent average (DBMarket). Suggests crafts with at least 15% profit and listings at least 30% under market. Good for farming and stockpiling.",
        sellSource = "DBHistorical",
        matSource = "DBMarket",
        minMarginPct = 15,
        minDiscountPct = 30,
    },
}

local DEFAULTS = {
    strategy = "steady",
    ahCut = true,
    onlyProfitable = false,
    point = "CENTER",
    x = 0,
    y = 0,
}

local function InitDB()
    if type(ForeverGoldAssistantDB) ~= "table" then
        ForeverGoldAssistantDB = {}
    end
    for k, v in pairs(DEFAULTS) do
        if ForeverGoldAssistantDB[k] == nil then
            ForeverGoldAssistantDB[k] = v
        end
    end
    -- Settings from 1.0.0, replaced by strategies.
    ForeverGoldAssistantDB.priceSource = nil
    ForeverGoldAssistantDB.matSource = nil
    ForeverGoldAssistantDB.minDiscountPct = nil
    FGA.db = ForeverGoldAssistantDB
end

function FGA.GetStrategy()
    local key = FGA.db and FGA.db.strategy
    for _, strategy in ipairs(FGA.STRATEGIES) do
        if strategy.key == key then
            return strategy
        end
    end
    return FGA.STRATEGIES[1]
end

function FGA.CycleStrategy()
    local current = FGA.GetStrategy()
    for i, strategy in ipairs(FGA.STRATEGIES) do
        if strategy == current then
            local nextStrategy = FGA.STRATEGIES[(i % #FGA.STRATEGIES) + 1]
            if FGA.db then
                FGA.db.strategy = nextStrategy.key
            end
            return nextStrategy
        end
    end
    return current
end

function FGA.IsTSMReady()
    return type(TSM_API) == "table" and type(TSM_API.GetCustomPriceValue) == "function"
end

function FGA.ToItemString(inputItem)
    if type(inputItem) == "number" then
        return "i:" .. inputItem
    elseif type(inputItem) == "string" then
        if inputItem:match("^i:%d+") then
            return inputItem
        end
        if type(TSM_API) == "table" and type(TSM_API.ToItemString) == "function" then
            local ok, res = pcall(TSM_API.ToItemString, inputItem)
            if ok and res then
                return res
            end
        end
        local id = inputItem:match("item:(%d+)")
        if id then
            return "i:" .. id
        end
    end
    return nil
end

function FGA.GetPrice(inputItem, priceSource)
    if not FGA.IsTSMReady() then
        return nil, "TSM_API unavailable"
    end
    local itemString = FGA.ToItemString(inputItem)
    if not itemString then
        return nil, "Invalid item"
    end
    local source = priceSource or FGA.GetStrategy().sellSource
    local ok, price, err = pcall(TSM_API.GetCustomPriceValue, source, itemString)
    if not ok then
        return nil, tostring(price)
    end
    return price, err
end

function FGA.FormatMoney(copper)
    if type(copper) ~= "number" then
        return "|cff888888N/A|r"
    end
    local neg = copper < 0
    local absCopper = math.floor(math.abs(copper) + 0.5)
    if type(TSM_API) == "table" and type(TSM_API.FormatMoneyString) == "function" then
        local ok, formatted = pcall(TSM_API.FormatMoneyString, absCopper)
        if ok and formatted then
            -- TSM's string carries its own colour codes, so close the red minus first.
            return (neg and "|cffff5555-|r" or "") .. formatted
        end
    end
    local g = math.floor(absCopper / 10000)
    local s = math.floor((absCopper % 10000) / 100)
    local c = absCopper % 100
    local prefix = neg and "|cffff5555-" or ""
    local suffix = neg and "|r" or ""
    if g > 0 then
        return string.format("%s%dg %02ds %02dc%s", prefix, g, s, c, suffix)
    elseif s > 0 then
        return string.format("%s%ds %02dc%s", prefix, s, c, suffix)
    else
        return string.format("%s%dc%s", prefix, c, suffix)
    end
end

local function ApplyAHCut(copper)
    if not copper then return nil end
    if FGA.db and FGA.db.ahCut then
        return math.floor(copper * 0.95 + 0.5)
    end
    return copper
end

-- Reagent cost: the cheaper of the AH price and the vendor price, so vendor-only
-- reagents (vials, threads, flux, spices) are costed and AH bait listings don't
-- inflate them; DBMarket is the last resort.
local function GetReagentPrice(reagentLink, matSource)
    local ahPrice = FGA.GetPrice(reagentLink, matSource)
    local vendorPrice = FGA.GetPrice(reagentLink, "VendorBuy")
    if ahPrice and vendorPrice then
        return math.min(ahPrice, vendorPrice)
    end
    return ahPrice or vendorPrice or FGA.GetPrice(reagentLink, "DBMarket")
end

local function ScanTradeSkillWindow(sellSource, matSource)
    local results = {}
    local numTradeSkills = GetNumTradeSkills and GetNumTradeSkills() or 0
    if numTradeSkills > 0 then
        for i = 1, numTradeSkills do
            local name, skillType = GetTradeSkillInfo(i)
            if name and skillType ~= "header" then
                local itemLink = GetTradeSkillItemLink(i)
                if itemLink then
                    local minMade, maxMade = GetTradeSkillNumMade(i)
                    minMade = (minMade and minMade >= 1) and minMade or 1
                    maxMade = (maxMade and maxMade >= minMade) and maxMade or minMade
                    local avgMade = (minMade + maxMade) / 2
                    local sellEach = FGA.GetPrice(itemLink, sellSource)
                    if sellEach then
                        local gross = math.floor(sellEach * avgMade + 0.5)
                        local netSell = ApplyAHCut(gross)
                        local matCost = 0
                        local missingMat = false
                        local numReagents = GetTradeSkillNumReagents(i) or 0
                        for r = 1, numReagents do
                            local _, _, reqCount = GetTradeSkillReagentInfo(i, r)
                            local rLink = GetTradeSkillReagentItemLink(i, r)
                            if rLink and reqCount and reqCount > 0 then
                                local rPrice = GetReagentPrice(rLink, matSource)
                                if rPrice then
                                    matCost = matCost + (rPrice * reqCount)
                                else
                                    missingMat = true
                                end
                            else
                                missingMat = true
                            end
                        end
                        if not missingMat then
                            local profit = netSell - matCost
                            local margin = matCost > 0 and ((profit / matCost) * 100) or 0
                            table.insert(results, {
                                name = name,
                                link = itemLink,
                                cost = matCost,
                                sell = netSell,
                                profit = profit,
                                margin = margin,
                                extra = avgMade > 1 and string.format("x%.1f", avgMade) or "",
                            })
                        end
                    end
                end
            end
        end
        table.sort(results, function(a, b) return a.profit > b.profit end)
        if #results == 0 then
            return results, "TSM has no prices yet for what this profession makes. Visit the Auction House or sync the TSM Desktop App, then Scan again."
        end
        return results, nil
    end
    return nil
end

-- Classic Enchanting uses the CraftFrame instead of the TradeSkill window.
local function ScanCraftWindow(sellSource, matSource)
    local results = {}
    local numCrafts = GetNumCrafts and GetNumCrafts() or 0
    local madeItems = false
    if numCrafts > 0 then
        for i = 1, numCrafts do
            local name, _, craftType = GetCraftInfo(i)
            if name and craftType ~= "header" then
                local itemLink = GetCraftItemLink and GetCraftItemLink(i)
                -- Enchants on gear return an enchant link, not an item, and can't be sold.
                if itemLink and not itemLink:find("item:", 1, true) then
                    itemLink = nil
                end
                if itemLink then
                    madeItems = true
                    local sellEach = FGA.GetPrice(itemLink, sellSource)
                    if sellEach then
                        local netSell = ApplyAHCut(sellEach)
                        local matCost = 0
                        local missingMat = false
                        local numReagents = GetCraftNumReagents and GetCraftNumReagents(i) or 0
                        for r = 1, numReagents do
                            local _, _, reqCount = GetCraftReagentInfo(i, r)
                            local rLink = GetCraftReagentItemLink and GetCraftReagentItemLink(i, r)
                            if rLink and reqCount and reqCount > 0 then
                                local rPrice = GetReagentPrice(rLink, matSource)
                                if rPrice then
                                    matCost = matCost + (rPrice * reqCount)
                                else
                                    missingMat = true
                                end
                            else
                                missingMat = true
                            end
                        end
                        if not missingMat then
                            local profit = netSell - matCost
                            local margin = matCost > 0 and ((profit / matCost) * 100) or 0
                            table.insert(results, {
                                name = name,
                                link = itemLink,
                                cost = matCost,
                                sell = netSell,
                                profit = profit,
                                margin = margin,
                                extra = "",
                            })
                        end
                    end
                end
            end
        end
        table.sort(results, function(a, b) return a.profit > b.profit end)
        if not madeItems then
            return results, "Enchants on gear can't be sold, so there is nothing to price here. Oils and rods do show up once you know them; or try Top Farms."
        elseif #results == 0 then
            return results, "TSM has no prices yet for what this profession makes. Visit the Auction House or sync the TSM Desktop App, then Scan again."
        end
        return results, nil
    end
    return nil
end

-- Scan the open TradeSkill (or Classic Enchanting Craft) window. The window that
-- opened last is scanned first, because the other one's count can stay cached.
function FGA.ScanOpenProfessions()
    if not FGA.IsTSMReady() then
        return {}, "TradeSkillMaster (TSM_API) is not loaded."
    end

    local strategy = FGA.GetStrategy()
    local sellSource = strategy.sellSource
    local matSource = strategy.matSource

    local scans = { ScanTradeSkillWindow, ScanCraftWindow }
    if FGA.openWindow == "craft" then
        scans = { ScanCraftWindow, ScanTradeSkillWindow }
    end
    for _, scan in ipairs(scans) do
        local results, err = scan(sellSource, matSource)
        if results then
            return results, err
        end
    end

    return {}, "Open any Profession window (Alchemy, Cooking, Enchanting, etc.) and click Scan."
end

-- Expected skill points per craft by recipe colour. Orange always gives a point;
-- yellow and green only sometimes, so those are estimates.
FGA.SKILL_UP_POINTS = { optimal = 1, medium = 0.5, easy = 0.25 }
FGA.SKILL_UP_COLORS = {
    optimal = "|cffff8040Orange|r",
    medium = "|cffffff00Yellow|r",
    easy = "|cff40c040Green|r",
}

-- Total live cost of one craft's reagents, or nil if any reagent has no price.
local function PriceReagents(index, numReagents, reagentInfo, reagentLink, matSource)
    local total = 0
    for r = 1, numReagents do
        local _, _, reqCount = reagentInfo(index, r)
        local rLink = reagentLink and reagentLink(index, r)
        if not (rLink and reqCount and reqCount > 0) then
            return nil
        end
        local rPrice = GetReagentPrice(rLink, matSource)
        if not rPrice then
            return nil
        end
        total = total + rPrice * reqCount
    end
    return total
end

local function OpenWindowApi()
    local numTrade = GetNumTradeSkills and GetNumTradeSkills() or 0
    local numCraft = GetNumCrafts and GetNumCrafts() or 0
    local trade = numTrade > 0 and {
        count = numTrade,
        info = function(i) local name, kind, available = GetTradeSkillInfo(i); return name, kind, available end,
        itemLink = GetTradeSkillItemLink,
        numMade = GetTradeSkillNumMade,
        numReagents = GetTradeSkillNumReagents,
        reagentInfo = GetTradeSkillReagentInfo,
        reagentLink = GetTradeSkillReagentItemLink,
        skillLine = GetTradeSkillLine,
    } or nil
    local craft = numCraft > 0 and {
        count = numCraft,
        info = function(i) local name, _, kind, available = GetCraftInfo(i); return name, kind, available end,
        itemLink = GetCraftItemLink,
        numReagents = GetCraftNumReagents,
        reagentInfo = GetCraftReagentInfo,
        reagentLink = GetCraftReagentItemLink,
        skillLine = GetCraftDisplaySkillLine,
    } or nil
    if FGA.openWindow == "craft" then
        return craft or trade
    end
    return trade or craft
end

-- Rank the open profession's recipes by live cost per expected skill point, after
-- subtracting what the crafted item sells back for. Returns rows, message, skill info.
function FGA.ScanLevelUp()
    if not FGA.IsTSMReady() then
        return {}, "TradeSkillMaster (TSM_API) is not loaded."
    end
    local api = OpenWindowApi()
    if not api then
        return {}, "Open the profession you are levelling, then click Scan."
    end

    local skill = {}
    if api.skillLine then
        skill.name, skill.rank, skill.maxRank = api.skillLine()
    end
    if skill.rank and skill.maxRank and skill.maxRank > 0 and skill.rank >= skill.maxRank then
        if skill.maxRank >= 300 then
            return {}, string.format("%s is fully levelled (%d/%d).", skill.name or "This profession", skill.rank, skill.maxRank), skill
        end
        return {}, string.format("%s is at its cap (%d/%d): learn the next rank from your trainer (your guide's next trainer step), then Scan again.", skill.name or "This profession", skill.rank, skill.maxRank), skill
    end

    local strategy = FGA.GetStrategy()
    local results = {}
    local skillUps, unpriced = 0, 0
    for i = 1, api.count do
        local name, kind, available = api.info(i)
        local points = FGA.SKILL_UP_POINTS[kind]
        if name and points then
            skillUps = skillUps + 1
            local numReagents = api.numReagents and api.numReagents(i) or 0
            local matCost = PriceReagents(i, numReagents, api.reagentInfo, api.reagentLink, strategy.matSource)
            if matCost then
                local link = api.itemLink and api.itemLink(i)
                if link and not link:find("item:", 1, true) then
                    link = nil -- an enchant on gear: nothing to sell back
                end
                local sellBack = 0
                if link then
                    local made = 1
                    if api.numMade then
                        local minMade, maxMade = api.numMade(i)
                        minMade = (minMade and minMade >= 1) and minMade or 1
                        maxMade = (maxMade and maxMade >= minMade) and maxMade or minMade
                        made = (minMade + maxMade) / 2
                    end
                    local each = FGA.GetPrice(link, strategy.sellSource)
                    sellBack = each and ApplyAHCut(math.floor(each * made + 0.5)) or 0
                end
                local perPoint = (matCost - sellBack) / points
                table.insert(results, {
                    name = name,
                    link = link,
                    cost = matCost,
                    sell = sellBack,
                    perPoint = perPoint,
                    profit = -perPoint,
                    margin = 0,
                    kind = kind,
                    available = available or 0,
                    extra = FGA.SKILL_UP_COLORS[kind],
                })
            else
                unpriced = unpriced + 1
            end
        end
    end

    table.sort(results, function(a, b) return a.perPoint < b.perPoint end)
    if skillUps == 0 then
        return results, "No recipe here gives skill-ups any more: learn new recipes from your trainer (your guide says which), then Scan again.", skill
    elseif #results == 0 then
        return results, "TSM has no prices yet for these recipes' materials. Visit the Auction House or sync the TSM Desktop App, then Scan again.", skill
    end
    return results, nil, skill
end

-- Scan curated farmable items against live TSM realm prices.
function FGA.ScanFarms()
    local results = {}
    if not FGA.IsTSMReady() then
        return results, "TradeSkillMaster (TSM_API) is not loaded."
    end
    local source = FGA.GetStrategy().sellSource
    for _, item in ipairs(FGA.FARM_ITEMS) do
        local price = FGA.GetPrice(item.id, source)
        local market = FGA.GetPrice(item.id, "DBMarket")
        if price or market then
            local displayPrice = ApplyAHCut(price or market)
            local itemName, itemLink = GetItemInfo(item.id)
            local refMarket = market or price or 0
            local ratio = (price and market and market > 0) and (((price - market) / market) * 100) or 0
            table.insert(results, {
                id = item.id,
                name = itemName or item.name,
                link = itemLink,
                cost = refMarket,
                sell = displayPrice,
                profit = displayPrice,
                margin = ratio,
                category = item.category,
                extra = item.note or item.category,
            })
        end
    end
    table.sort(results, function(a, b) return a.sell > b.sell end)
    return results, nil
end

-- Scan curated items for underpriced AH deals (DBMinBuyout vs DBMarket) or below-vendor flips.
function FGA.ScanMarketDeals()
    local results = {}
    if not FGA.IsTSMReady() then
        return results, "TradeSkillMaster (TSM_API) is not loaded."
    end

    local seen = {}
    local minDiscount = FGA.GetStrategy().minDiscountPct

    local function checkList(list)
        for _, item in ipairs(list) do
            if not seen[item.id] then
                seen[item.id] = true
                local minBuy = FGA.GetPrice(item.id, "DBMinBuyout")
                local market = FGA.GetPrice(item.id, "DBMarket")
                local itemName, itemLink, _, _, _, _, _, _, _, _, vendorSell = GetItemInfo(item.id)
                if minBuy then
                    local netResale = (market and market > 0) and ApplyAHCut(market) or nil
                    local belowVendor = vendorSell and vendorSell > 0 and minBuy < vendorSell
                    if belowVendor and (not netResale or vendorSell >= netResale) then
                        -- Selling to a vendor pays more than relisting, and has no AH cut.
                        table.insert(results, {
                            id = item.id,
                            name = itemName or item.name,
                            link = itemLink,
                            cost = minBuy,
                            sell = vendorSell,
                            profit = vendorSell - minBuy,
                            margin = ((vendorSell - minBuy) / vendorSell) * 100,
                            extra = "VENDOR",
                        })
                    elseif netResale then
                        local discountPct = ((market - minBuy) / market) * 100
                        if discountPct >= minDiscount or belowVendor then
                            table.insert(results, {
                                id = item.id,
                                name = itemName or item.name,
                                link = itemLink,
                                cost = minBuy,
                                sell = netResale,
                                profit = netResale - minBuy,
                                margin = discountPct,
                                extra = string.format("-%.0f%%", discountPct),
                            })
                        end
                    end
                end
            end
        end
    end

    checkList(FGA.FARM_ITEMS)
    checkList(FGA.POPULAR_ITEMS)
    table.sort(results, function(a, b) return a.profit > b.profit end)
    return results, nil
end

-- "What to do": turn the live scans into a short, numbered list of actions,
-- filtered by the current strategy. Section headers and notes are rows too.
local PLAN_PER_SECTION = 3

function FGA.BuildPlan()
    if not FGA.IsTSMReady() then
        return {}, "TradeSkillMaster (TSM_API) is not loaded. Install and enable TradeSkillMaster, then /reload."
    end
    local strategy = FGA.GetStrategy()
    local money = FGA.FormatMoney
    local rows = {}
    local step = 0

    local function header(title)
        step = step + 1
        table.insert(rows, { header = true, name = string.format("%d. %s", step, title) })
    end
    local function note(text)
        table.insert(rows, { note = true, name = text })
    end

    local professionOpen = OpenWindowApi() ~= nil
    if professionOpen then
        local levelRows, levelErr, skill = FGA.ScanLevelUp()
        local skillName = skill and skill.name or "your profession"
        if #levelRows > 0 then
            header("Level up " .. skillName .. ": make the cheapest skill-up")
            for i = 1, math.min(PLAN_PER_SECTION, #levelRows) do
                local r = levelRows[i]
                local perPoint = r.perPoint <= 0 and ("you gain " .. money(-r.perPoint)) or ("about " .. money(r.perPoint))
                table.insert(rows, {
                    name = r.name, link = r.link,
                    cost = r.cost, sell = r.sell, profit = r.sell - r.cost,
                    tag = r.extra,
                    hint = string.format("Make %s until it turns green or grey, then Scan again: %s per skill point. Spend and Get Back are per craft.", r.name, perPoint),
                })
            end
        elseif levelErr then
            header("Level up " .. skillName)
            note(levelErr)
        end

        local crafts = FGA.ScanOpenProfessions()
        local good = {}
        for _, r in ipairs(crafts) do
            if r.profit > 0 and r.margin >= strategy.minMarginPct then
                table.insert(good, r)
            end
        end
        if #good > 0 then
            header("Craft and sell (at least " .. strategy.minMarginPct .. "% profit)")
            for i = 1, math.min(PLAN_PER_SECTION, #good) do
                local r = good[i]
                table.insert(rows, {
                    name = r.name, link = r.link,
                    cost = r.cost, sell = r.sell, profit = r.profit,
                    tag = string.format("+%.0f%%", r.margin),
                    hint = string.format("Buy the materials for about %s, craft it, and post it on the Auction House: you get about %s back after the cut.", money(r.cost), money(r.sell)),
                })
            end
        end
    end

    local deals = FGA.ScanMarketDeals()
    local goodDeals = {}
    for _, r in ipairs(deals) do
        if r.profit > 0 then
            table.insert(goodDeals, r)
        end
    end
    if #goodDeals > 0 then
        header("Buy cheap listings")
        for i = 1, math.min(PLAN_PER_SECTION, #goodDeals) do
            local r = goodDeals[i]
            local hint
            if r.extra == "VENDOR" then
                hint = string.format("Buy every listing at or below %s and sell it to any vendor for %s.", money(r.cost), money(r.sell))
            else
                hint = string.format("Buy listings at or below %s and relist near the market price: about %s back after the cut.", money(r.cost), money(r.sell))
            end
            table.insert(rows, {
                name = r.name, link = r.link, id = r.id,
                cost = r.cost, sell = r.sell, profit = r.profit,
                tag = r.extra, hint = hint,
            })
        end
    end

    local farms = FGA.ScanFarms()
    if #farms > 0 then
        header("Farm and sell")
        for i = 1, math.min(PLAN_PER_SECTION, #farms) do
            local r = farms[i]
            table.insert(rows, {
                name = r.name, link = r.link, id = r.id,
                sell = r.sell, profit = r.sell,
                tag = r.category,
                hint = string.format("Where: %s. Worth about %s each after the cut.", r.extra or "see Top Farms", money(r.sell)),
            })
        end
    end

    if not professionOpen then
        table.insert(rows, 1, { note = true, name = "Open a profession window to add level-up and crafting steps." })
    end
    if step == 0 then
        return {}, string.format("Nothing worth doing under %s right now. Try another strategy, or visit the Auction House so TSM has fresh prices.", strategy.name)
    end
    return rows, nil
end

-- Ask the client to cache the curated items at login, so names, links and vendor
-- prices are known by the first scan instead of only after a tooltip loads them.
local function RequestItemData()
    if not (C_Item and C_Item.RequestLoadItemDataByID) then return end
    for _, list in ipairs({ FGA.FARM_ITEMS or {}, FGA.POPULAR_ITEMS or {} }) do
        for _, item in ipairs(list) do
            C_Item.RequestLoadItemDataByID(item.id)
        end
    end
end

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:RegisterEvent("TRADE_SKILL_SHOW")
eventFrame:RegisterEvent("CRAFT_SHOW")
eventFrame:RegisterEvent("TRADE_SKILL_CLOSE")
eventFrame:RegisterEvent("CRAFT_CLOSE")
eventFrame:RegisterEvent("TRADE_SKILL_UPDATE")
eventFrame:RegisterEvent("CRAFT_UPDATE")
eventFrame:SetScript("OnEvent", function(_, event, arg1)
    if event == "TRADE_SKILL_SHOW" then
        FGA.openWindow = "trade"
    elseif event == "CRAFT_SHOW" then
        FGA.openWindow = "craft"
    elseif (event == "TRADE_SKILL_CLOSE" and FGA.openWindow == "trade")
        or (event == "CRAFT_CLOSE" and FGA.openWindow == "craft") then
        FGA.openWindow = nil
    end

    if event == "ADDON_LOADED" and arg1 == ADDON_NAME then
        InitDB()
        RequestItemData()
    elseif FGA.frame and FGA.frame:IsShown() and FGA.Refresh and FGA.TabUsesProfession and FGA.TabUsesProfession() then
        if event == "TRADE_SKILL_SHOW" or event == "CRAFT_SHOW" or event == "TRADE_SKILL_CLOSE" or event == "CRAFT_CLOSE" then
            FGA.Refresh()
        elseif (event == "TRADE_SKILL_UPDATE" or event == "CRAFT_UPDATE") and C_Timer and C_Timer.After and not FGA.refreshPending then
            -- These fire repeatedly while crafting (skill-ups, new counts); refresh once they settle.
            FGA.refreshPending = true
            C_Timer.After(1, function()
                FGA.refreshPending = false
                if FGA.frame:IsShown() then FGA.Refresh() end
            end)
        end
    end
end)

local CHAT_PREFIX = "|cffffd100Forever Gold Assistant:|r "

local HELP_LINES = {
    "|cffffd100Forever Gold Assistant|r: live gold and levelling advice from TradeSkillMaster prices.",
    "  /fga: open the window. It starts on |cffffd100What to do|r, a numbered list of steps; hover a step for exactly what to do.",
    "  Open a profession window to add level-up and crafting steps. |cffffd100Level up|r ranks your recipes by cost per skill-up.",
    "  The |cffffd100Strategy|r button (top right) switches Steady profit / Quick flips / Long-term value; hover it for details.",
    "  /fga level: top 3 skill-ups in chat.  /fga scan: top 5 crafts.  /fga strategy: switch strategy.  /fga help: this text.",
}

SLASH_FOREVERGOLDASSISTANT1 = "/fga"
SLASH_FOREVERGOLDASSISTANT2 = "/goldassistant"
SlashCmdList["FOREVERGOLDASSISTANT"] = function(msg)
    local cmd = (msg or ""):lower():match("^%s*(.-)%s*$")
    if cmd == "help" or cmd == "?" then
        for _, line in ipairs(HELP_LINES) do
            print(line)
        end
        return
    elseif cmd == "strategy" then
        local strategy = FGA.CycleStrategy()
        print(CHAT_PREFIX .. "Strategy is now " .. strategy.name .. ". " .. strategy.desc)
        if FGA.frame and FGA.frame:IsShown() and FGA.Refresh then
            FGA.Refresh()
        end
        return
    elseif cmd == "level" then
        local rows, err, skill = FGA.ScanLevelUp()
        if #rows == 0 then
            print(CHAT_PREFIX .. (err or "Nothing to show."))
            return
        end
        local title = skill and skill.name and string.format("%s %d/%d", skill.name, skill.rank or 0, skill.maxRank or 0) or "Level up"
        print(CHAT_PREFIX .. title .. ": cheapest skill-ups right now")
        for i = 1, math.min(3, #rows) do
            local r = rows[i]
            local cost = r.perPoint <= 0 and ("gain " .. FGA.FormatMoney(-r.perPoint)) or FGA.FormatMoney(r.perPoint)
            print(string.format("  %d. %s (%s) - %s per skill-up", i, r.link or r.name, r.extra or "", cost))
        end
        return
    elseif cmd == "scan" then
        local rows, err = FGA.ScanOpenProfessions()
        if err then
            print(CHAT_PREFIX .. err)
            return
        end
        print(CHAT_PREFIX .. "Top 5 crafts")
        for i = 1, math.min(5, #rows) do
            local r = rows[i]
            print(string.format("  %d. %s - Profit: %s (%.0f%%)", i, r.link or r.name, FGA.FormatMoney(r.profit), r.margin))
        end
        return
    elseif cmd ~= "" then
        print(CHAT_PREFIX .. "Unknown command '" .. cmd .. "'. Type /fga help.")
        return
    end
    if FGA.ToggleUI then
        FGA.ToggleUI()
    end
end
