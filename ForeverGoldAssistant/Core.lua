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
    -- Never clear or replace ForeverGoldAssistantDB.history here: it is weeks of
    -- price snapshots. Change its shape only through RepairHistory below.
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

-- The game keeps a closed profession window's recipe count, so whether each window is
-- open comes from its SHOW and CLOSE events (TSM's own crafting window fires them too).
local function TradeCount()
    return FGA.tradeOpen and GetNumTradeSkills and GetNumTradeSkills() or 0
end
local function CraftCount()
    return FGA.craftOpen and GetNumCrafts and GetNumCrafts() or 0
end

local GEAR_ENCHANTS_ONLY = "Enchants on gear can't be sold, so there is nothing to price here. Oils and rods do show up once you know them; or try Top Farms."

local function ScanTradeSkillWindow(sellSource, matSource)
    local results = {}
    local numTradeSkills = TradeCount()
    local madeItems = false
    if numTradeSkills > 0 then
        for i = 1, numTradeSkills do
            local name, skillType = GetTradeSkillInfo(i)
            if name and skillType ~= "header" then
                local itemLink = GetTradeSkillItemLink(i)
                -- Enchants on gear return an enchant link, not an item, and can't be sold
                -- (WoW: Forever has Enchanting in this window, with no separate craft window).
                if itemLink and not itemLink:find("item:", 1, true) then
                    itemLink = nil
                end
                if itemLink then
                    madeItems = true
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
        if not madeItems then
            return results, GEAR_ENCHANTS_ONLY
        elseif #results == 0 then
            return results, "TSM has no prices yet for what this profession makes. Visit the Auction House or sync the TSM Desktop App, then Scan again."
        end
        return results, nil
    end
    return nil
end

-- Classic Enchanting uses the CraftFrame instead of the TradeSkill window.
local function ScanCraftWindow(sellSource, matSource)
    local results = {}
    local numCrafts = CraftCount()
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
            return results, GEAR_ENCHANTS_ONLY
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
    local numTrade = TradeCount()
    local numCraft = CraftCount()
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
    local now = FGA.TimingNow and FGA.TimingNow()
    if now and step > 0 then
        table.insert(rows, 1, { note = true, name = now })
    end
    if step == 0 then
        return {}, string.format("Nothing worth doing under %s right now. Try another strategy, or visit the Auction House so TSM has fresh prices.", strategy.name)
    end
    return rows, nil
end

-- Price timing: TSM only knows current and average prices, so the Gold Assistant
-- keeps its own history. Each snapshot stores, per item, the cheapest listing as a
-- ratio of its market value (DBMinBuyout / DBMarket), added to a bucket for the
-- local weekday and 4-hour block. Comparing buckets shows when an item is usually
-- cheap or pricey. The PriceLogger companion fills the same shape from the TSM
-- Desktop App's downloads into FGA.IMPORTED_HISTORY (History.lua).
FGA.DAY_NAMES = { "Sunday", "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday" }
FGA.TIME_BLOCKS = { "at night (0-4)", "early morning (4-8)", "in the morning (8-12)", "in the afternoon (12-16)", "in the evening (16-20)", "late evening (20-24)" }
FGA.TIMING_MIN_SAMPLES = 14 -- snapshots of an item before timing is shown
FGA.TIMING_MIN_DAYS = 7     -- days between its first and last snapshot
local TIMING_MIN_BUCKET = 2 -- snapshots in a bucket before it counts
local TIMING_MIN_PCT = 3    -- smaller differences are noise
local SNAPSHOT_GAP = 20 * 60
local MAX_WATCH = 300

local function Now()
    return FGA.clock and FGA.clock() or time()
end

local function TimeBucket(t)
    local d = date("*t", t)
    return d.wday, math.floor(d.hour / 4) + 1
end

local function ItemId(linkOrId)
    if type(linkOrId) == "number" then return linkOrId end
    if type(linkOrId) == "string" then
        return tonumber(linkOrId:match("item:(%d+)") or linkOrId:match("^i:(%d+)$"))
    end
    return nil
end

local function RealmKey()
    local realm = GetRealmName and GetRealmName() or "Unknown"
    local faction = UnitFactionGroup and UnitFactionGroup("player")
    return faction and (realm .. "-" .. faction) or realm, realm
end

-- The saved history's format. A later version must upgrade older history in
-- RepairHistory, never drop it; an older version leaves newer history untouched.
FGA.HISTORY_VERSION = 1

local function FillNumbers(list, size)
    if type(list) ~= "table" then list = {} end
    for i = 1, size do
        if type(list[i]) ~= "number" then list[i] = 0 end
    end
    return list
end

-- Fill in anything missing from a saved record without discarding what is there.
local function RepairRecord(rec)
    if type(rec) ~= "table" then return nil end
    rec.ds, rec.dn = FillNumbers(rec.ds, 7), FillNumbers(rec.dn, 7)
    rec.ts, rec.tn = FillNumbers(rec.ts, 6), FillNumbers(rec.tn, 6)
    if type(rec.n) ~= "number" then
        rec.n = 0
        for i = 1, 7 do rec.n = rec.n + rec.dn[i] end
    end
    if type(rec.f) ~= "number" then rec.f = type(rec.l) == "number" and rec.l or 0 end
    if type(rec.l) ~= "number" then rec.l = rec.f end
    return rec
end

-- Whether a record has the fields timing reads, without changing it: history saved by
-- a newer version is read-only and may be shaped differently.
local function NumberList(list, size)
    if type(list) ~= "table" then return false end
    for i = 1, size do
        if type(list[i]) ~= "number" then return false end
    end
    return true
end
local function UsableRecord(rec)
    return type(rec) == "table" and type(rec.n) == "number" and type(rec.f) == "number" and type(rec.l) == "number"
        and NumberList(rec.ds, 7) and NumberList(rec.dn, 7) and NumberList(rec.ts, 6) and NumberList(rec.tn, 6)
end

-- Run once at load. Returns false when the history was saved by a newer version.
local function RepairHistory(db)
    if type(db.history) ~= "table" then
        db.history = { version = FGA.HISTORY_VERSION }
    end
    local h = db.history
    if type(h.version) ~= "number" then h.version = 1 end -- 1.2.0 saved no version
    if h.version > FGA.HISTORY_VERSION then
        return false
    end
    if type(h.realms) ~= "table" then h.realms = {} end
    if type(h.watch) ~= "table" then h.watch = {} end
    for _, store in pairs(h.realms) do
        if type(store) == "table" then
            if type(store.items) ~= "table" then store.items = {} end
            if type(store.samples) ~= "number" then store.samples = 0 end
            if type(store.last) ~= "number" then store.last = 0 end
            for _, rec in pairs(store.items) do RepairRecord(rec) end
        end
    end
    h.version = FGA.HISTORY_VERSION
    return true
end
FGA.RepairHistory = RepairHistory

local function HistoryStore()
    local db = FGA.db
    if not db then return nil end
    if type(db.history) ~= "table" or FGA.historyNewer == nil then
        FGA.historyNewer = not RepairHistory(db)
    end
    local h = db.history
    if FGA.historyNewer then
        return nil, nil, h -- read-only: saved by a newer version of the addon
    end
    local key = RealmKey()
    if type(h.realms[key]) ~= "table" then
        h.realms[key] = { items = {}, samples = 0, last = 0 }
    end
    return h.realms[key], h
end

-- Read access works even when the history is read-only.
local function ReadableStore()
    local store, _, readOnly = HistoryStore()
    if store then return store end
    local realms = readOnly and readOnly.realms
    return type(realms) == "table" and type(realms[RealmKey()]) == "table" and realms[RealmKey()] or nil
end

-- WoW: Forever, detected the way TSM does (LibTSMCore: WOW_PROJECT_ID == WOW_PROJECT_CAMELOT).
local function IsForever()
    return WOW_PROJECT_CAMELOT ~= nil and WOW_PROJECT_ID == WOW_PROJECT_CAMELOT
end

local function GameRuleActive(name)
    local id = Enum and Enum.GameRule and Enum.GameRule[name]
    if id == nil or not (C_GameRules and C_GameRules.IsGameRuleActive) then return false end
    local ok, active = pcall(C_GameRules.IsGameRuleActive, id)
    return ok and active and true or false
end

-- The realm name TSM's Desktop App uses. On WoW: Forever that is the realm's ruleset
-- (as TSM's SessionInfo works it out), not GetRealmName(); elsewhere it is the realm.
local function TsmRealmName()
    local realm = GetRealmName and GetRealmName() or "Unknown"
    if not IsForever() then return realm end
    local isRP, isPvP = GameRuleActive("RPRuleset"), GameRuleActive("PvPRuleset")
    if GameRuleActive("HardcoreRuleset") then return "Hardcore" end
    if isRP and isPvP then return "Roleplay PvP" end
    if isRP then return "Roleplay" end
    if isPvP then return "PvP" end
    return "Normal"
end
FGA.TsmRealmName = TsmRealmName

-- One realm's entry: "Realm-Faction", else a factionless "Realm" (and, with no faction
-- known, any "Realm-..."), ignoring case as TSM does. Never the other faction's data.
local function FindRealm(realms, realm, faction)
    local lowRealm = realm:lower()
    local lowKey = faction and (lowRealm .. "-" .. faction:lower())
    for name, data in pairs(realms) do
        if type(name) == "string" and type(data) == "table" and name:lower() == lowKey then return data end
    end
    for name, data in pairs(realms) do
        if type(name) == "string" and type(data) == "table" then
            local low = name:lower()
            if low == lowRealm or (not faction and low:sub(1, #lowRealm + 1) == lowRealm .. "-") then return data end
        end
    end
    return nil
end

-- The companion's history for this realm, under TSM's name for it, then the realm's own.
-- The History.lua format this version reads; the PriceLogger writes it (HISTORY_LUA_VERSION).
-- A newer file is ignored rather than misread, until the addon is updated.
FGA.IMPORTED_VERSION = 1
local function ImportedNewer()
    local imported = FGA.IMPORTED_HISTORY
    return type(imported) == "table" and type(imported.version) == "number" and imported.version > FGA.IMPORTED_VERSION
end
FGA.ImportedNewer = ImportedNewer

local function ImportedRealm()
    local imported = FGA.IMPORTED_HISTORY
    if type(imported) ~= "table" or type(imported.realms) ~= "table" or ImportedNewer() then return nil end
    local faction = UnitFactionGroup and UnitFactionGroup("player")
    local tsmName = TsmRealmName()
    local found = FindRealm(imported.realms, tsmName, faction)
    local own = GetRealmName and GetRealmName()
    if not found and own and own ~= tsmName then found = FindRealm(imported.realms, own, faction) end
    return found
end

local function NewRecord(t)
    return { n = 0, f = t, l = t, ds = { 0, 0, 0, 0, 0, 0, 0 }, dn = { 0, 0, 0, 0, 0, 0, 0 }, ts = { 0, 0, 0, 0, 0, 0 }, tn = { 0, 0, 0, 0, 0, 0 } }
end

-- Remember the open profession's products and reagents, so their timing is learned too.
function FGA.WatchOpenProfession()
    local _, h = HistoryStore()
    local api = OpenWindowApi()
    if not (h and api) then return 0 end
    local count = 0
    for _ in pairs(h.watch) do count = count + 1 end
    local added = 0
    local function watch(link)
        local id = ItemId(link)
        if id and not h.watch[id] and count < MAX_WATCH then
            h.watch[id] = true
            count = count + 1
            added = added + 1
        end
    end
    for i = 1, api.count do
        local name, kind = api.info(i)
        if name and kind ~= "header" then
            watch(api.itemLink and api.itemLink(i))
            for r = 1, (api.numReagents and api.numReagents(i) or 0) do
                watch(api.reagentLink and api.reagentLink(i, r))
            end
        end
    end
    return added
end

local function WatchedIds()
    local ids, seen = {}, {}
    local function add(id)
        if id and not seen[id] then seen[id] = true; table.insert(ids, id) end
    end
    for _, list in ipairs({ FGA.FARM_ITEMS or {}, FGA.POPULAR_ITEMS or {} }) do
        for _, item in ipairs(list) do add(item.id) end
    end
    local _, h = HistoryStore()
    if h then
        local extra = {}
        for id in pairs(h.watch) do table.insert(extra, id) end
        table.sort(extra)
        for _, id in ipairs(extra) do add(id) end
    end
    return ids
end

-- Save one snapshot of the watched items' prices. Skipped when TSM's data is the
-- same as last time (it only changes after a Desktop App sync and /reload, or an
-- Auction House scan), so stale data isn't counted again under a new hour.
-- The watched items' current price ratios, and a fingerprint of TSM's data to spot repeats.
local function CurrentPrices()
    local prices, sum = {}, 0
    for _, id in ipairs(WatchedIds()) do
        local minBuy = FGA.GetPrice(id, "DBMinBuyout")
        local market = FGA.GetPrice(id, "DBMarket")
        if minBuy and market and minBuy > 0 and market > 0 then
            table.insert(prices, { id, minBuy / market })
            sum = sum + minBuy
        end
    end
    if #prices == 0 then return nil end
    return prices, #prices .. ":" .. sum
end

function FGA.RecordSnapshot(reason)
    if not FGA.IsTSMReady() then return false, "TSM not loaded" end
    local store = HistoryStore()
    if not store then
        return false, FGA.historyNewer and "saved by a newer version" or "not loaded yet"
    end
    if reason == "login" and ImportedRealm() then
        -- At login (and /reload) TSM holds the Desktop App's data, which the companion already
        -- logged at its real time. Remember its fingerprint, so leaving the Auction House without
        -- a scan doesn't log the same download again.
        local _, fingerprint = CurrentPrices()
        if fingerprint then store.print = fingerprint end
        return false, "logged by the companion"
    end
    local t = Now()
    if t - (store.last or 0) < SNAPSHOT_GAP then return false, "too soon" end
    local prices, fingerprint = CurrentPrices()
    if not prices then return false, "no prices" end
    if fingerprint == store.print then return false, "unchanged" end
    local wday, block = TimeBucket(t)
    for _, p in ipairs(prices) do
        local rec = store.items[p[1]] or NewRecord(t)
        store.items[p[1]] = rec
        rec.n = rec.n + 1
        rec.l = t
        rec.ds[wday] = rec.ds[wday] + p[2]
        rec.dn[wday] = rec.dn[wday] + 1
        rec.ts[block] = rec.ts[block] + p[2]
        rec.tn[block] = rec.tn[block] + 1
    end
    store.samples = (store.samples or 0) + 1
    store.last = t
    store.print = fingerprint
    return true, #prices
end

-- The only way in-game history is deleted: /fga timing reset, for this realm only.
function FGA.ResetTiming()
    local _, h = HistoryStore()
    if not h then return false end
    h.realms[RealmKey()] = nil
    return true
end

-- In-game and companion records for one item, added together.
local function MergedRecord(id)
    local recs = {}
    local store = ReadableStore()
    if store and type(store.items) == "table" and UsableRecord(store.items[id]) then table.insert(recs, store.items[id]) end
    local imported = ImportedRealm()
    if imported and type(imported.items) == "table" and RepairRecord(imported.items[id]) then table.insert(recs, imported.items[id]) end
    if #recs == 0 then return nil end
    if #recs == 1 then return recs[1] end
    local m = NewRecord(math.min(recs[1].f, recs[2].f))
    m.l = math.max(recs[1].l, recs[2].l)
    for _, r in ipairs(recs) do
        m.n = m.n + r.n
        for i = 1, 7 do m.ds[i] = m.ds[i] + r.ds[i]; m.dn[i] = m.dn[i] + r.dn[i] end
        for i = 1, 6 do m.ts[i] = m.ts[i] + r.ts[i]; m.tn[i] = m.tn[i] + r.tn[i] end
    end
    return m
end

-- Each bucket's average as % over or under the overall average; nil without 3 usable buckets.
local function Profile(sums, counts)
    local s, n = 0, 0
    for i = 1, #sums do s = s + sums[i]; n = n + counts[i] end
    if n == 0 or s <= 0 then return nil end
    local mean = s / n
    local p = { pcts = {} }
    local used = 0
    for i = 1, #sums do
        if counts[i] >= TIMING_MIN_BUCKET then
            used = used + 1
            local pct = ((sums[i] / counts[i]) / mean - 1) * 100
            p.pcts[i] = pct
            if not p.low or pct < p.lowPct then p.low, p.lowPct = i, pct end
            if not p.high or pct > p.highPct then p.high, p.highPct = i, pct end
        end
    end
    if used < 3 then return nil end
    return p
end

local function Enough(rec)
    return rec and rec.n >= FGA.TIMING_MIN_SAMPLES and (rec.l - rec.f) >= (FGA.TIMING_MIN_DAYS - 1) * 86400
end

-- How far a record is; spread is set when it has enough snapshots but they all fall
-- on fewer than 3 weekdays and 3 times of day, so no pattern can be told yet.
local function Progress(rec)
    local n = rec and rec.n or 0
    local days = rec and math.floor((rec.l - rec.f) / 86400) or 0
    return { samples = n, days = days, spread = Enough(rec) and true or false }
end

-- "still learning" text for a Progress.
local function ProgressText(progress)
    if progress.spread then
        return "enough snapshots, but they fall on too few different weekdays and times of day; it needs some at other times"
    end
    return string.format("%d of %d snapshots over %d of %d days",
        math.min(progress.samples, FGA.TIMING_MIN_SAMPLES), FGA.TIMING_MIN_SAMPLES,
        math.min(progress.days, FGA.TIMING_MIN_DAYS), FGA.TIMING_MIN_DAYS)
end

-- Timing for one item: { day = profile, time = profile }, or nil and progress so far.
function FGA.GetTiming(linkOrId)
    local id = ItemId(linkOrId)
    local rec = id and MergedRecord(id)
    if not Enough(rec) then return nil, Progress(rec) end
    local day, block = Profile(rec.ds, rec.dn), Profile(rec.ts, rec.tn)
    if not (day or block) then return nil, Progress(rec) end
    return { day = day, time = block }
end

-- Market-wide timing: every item with enough history, compared with its own average.
function FGA.GetMarketTiming()
    local ids = {}
    local store = ReadableStore()
    if store and type(store.items) == "table" then for id in pairs(store.items) do ids[id] = true end end
    local imported = ImportedRealm()
    if imported and imported.items then for id in pairs(imported.items) do ids[id] = true end end
    local ds, dn, ts, tn = { 0, 0, 0, 0, 0, 0, 0 }, { 0, 0, 0, 0, 0, 0, 0 }, { 0, 0, 0, 0, 0, 0 }, { 0, 0, 0, 0, 0, 0 }
    local items, best = 0, nil
    for id in pairs(ids) do
        local rec = MergedRecord(id)
        if Enough(rec) then
            items = items + 1
            local mean = 0
            for i = 1, 7 do mean = mean + rec.ds[i] end
            mean = mean / rec.n
            if mean > 0 then
                -- Divide by the item's own average so cheap and dear items count alike.
                for i = 1, 7 do ds[i] = ds[i] + rec.ds[i] / mean; dn[i] = dn[i] + rec.dn[i] end
                for i = 1, 6 do ts[i] = ts[i] + rec.ts[i] / mean; tn[i] = tn[i] + rec.tn[i] end
            end
        end
        if rec and (not best or rec.n > best.n) then best = rec end
    end
    local day, block = Profile(ds, dn), Profile(ts, tn)
    if items == 0 or not (day or block) then return nil, Progress(best) end
    return { day = day, time = block, items = items }
end

local function Pct(p)
    return string.format("%+.0f%%", p)
end

local function Extremes(timing, low)
    local parts = {}
    local field, pctField = low and "low" or "high", low and "lowPct" or "highPct"
    if timing.day and math.abs(timing.day[pctField]) >= TIMING_MIN_PCT then
        table.insert(parts, string.format("%s (%s)", FGA.DAY_NAMES[timing.day[field]], Pct(timing.day[pctField])))
    end
    if timing.time and math.abs(timing.time[pctField]) >= TIMING_MIN_PCT then
        table.insert(parts, string.format("%s (%s)", FGA.TIME_BLOCKS[timing.time[field]], Pct(timing.time[pctField])))
    end
    return #parts > 0 and table.concat(parts, ", ") or nil
end

-- Tooltip lines for an item: when it is usually cheapest and priciest, or what is still needed.
function FGA.TimingLines(linkOrId)
    local timing, progress = FGA.GetTiming(linkOrId)
    if not timing then
        if not ItemId(linkOrId) then return {} end
        return { "Price timing: still learning (" .. ProgressText(progress) .. ")." }
    end
    local cheap, dear = Extremes(timing, true), Extremes(timing, false)
    if not (cheap or dear) then
        return { "Price timing: no clear pattern, the price is steady through the week." }
    end
    local lines = {}
    if cheap then table.insert(lines, "Usually cheapest: " .. cheap .. ". Best time to buy.") end
    if dear then table.insert(lines, "Usually priciest: " .. dear .. ". Best time to sell.") end
    return lines
end

-- What usually happens to prices at the current weekday and time, market-wide.
function FGA.TimingNow(timing)
    timing = timing or FGA.GetMarketTiming()
    if not timing then return nil end
    local wday, block = TimeBucket(Now())
    local pct = (timing.day and timing.day.pcts[wday] or 0) + (timing.time and timing.time.pcts[block] or 0)
    local when = FGA.DAY_NAMES[wday] .. " " .. FGA.TIME_BLOCKS[block]
    if pct <= -TIMING_MIN_PCT then
        return string.format("Right now (%s) listings usually run about %.0f%% under average: a good time to buy.", when, -pct), pct
    elseif pct >= TIMING_MIN_PCT then
        return string.format("Right now (%s) listings usually run about %.0f%% over average: a good time to sell.", when, pct), pct
    end
    return string.format("Right now (%s) prices are usually about average.", when), pct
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

local CHAT_PREFIX = "|cffffd100Forever Gold Assistant:|r "

local eventFrame = CreateFrame("Frame")
-- Clients differ in their events: WoW: Forever has no CRAFT_* events (the old craft
-- window), and registering an unknown event raises an error that would stop this file
-- before /fga exists. Skip the ones this client doesn't know.
for _, event in ipairs({ "ADDON_LOADED", "PLAYER_ENTERING_WORLD", "AUCTION_HOUSE_CLOSED",
        "TRADE_SKILL_SHOW", "TRADE_SKILL_CLOSE", "TRADE_SKILL_UPDATE",
        "CRAFT_SHOW", "CRAFT_CLOSE", "CRAFT_UPDATE" }) do
    pcall(eventFrame.RegisterEvent, eventFrame, event)
end
local function After(seconds, fn)
    if C_Timer and C_Timer.After then C_Timer.After(seconds, fn) else fn() end
end
eventFrame:SetScript("OnEvent", function(_, event, arg1, arg2)
    if event == "PLAYER_ENTERING_WORLD" then
        -- Login or /reload (both reload TSM's data), not zoning. A client that doesn't pass
        -- these flags counts every time; the snapshot gap and fingerprint stop repeats.
        if arg1 or arg2 or (arg1 == nil and arg2 == nil) then
            -- Give TSM time to load its data first.
            After(20, function() FGA.RecordSnapshot("login") end)
        end
        return
    elseif event == "AUCTION_HOUSE_CLOSED" then
        After(5, function() FGA.RecordSnapshot("auction") end)
        return
    elseif event == "TRADE_SKILL_SHOW" or event == "CRAFT_SHOW" then
        After(1, FGA.WatchOpenProfession)
    end
    if event == "TRADE_SKILL_SHOW" then
        FGA.openWindow = "trade"
        FGA.tradeOpen = true
    elseif event == "CRAFT_SHOW" then
        FGA.openWindow = "craft"
        FGA.craftOpen = true
    end
    if event == "TRADE_SKILL_CLOSE" then FGA.tradeOpen = false end
    if event == "CRAFT_CLOSE" then FGA.craftOpen = false end
    if (event == "TRADE_SKILL_CLOSE" and FGA.openWindow == "trade")
        or (event == "CRAFT_CLOSE" and FGA.openWindow == "craft") then
        FGA.openWindow = nil
    end

    if event == "ADDON_LOADED" and arg1 == ADDON_NAME then
        InitDB()
        FGA.historyNewer = not RepairHistory(FGA.db)
        if FGA.historyNewer then
            print(CHAT_PREFIX .. "Your saved price timing comes from a newer version of this addon. It is kept unchanged, and nothing new is saved until you update.")
        end
        if ImportedNewer() then
            print(CHAT_PREFIX .. "History.lua was written by a newer PriceLogger, so its price timing isn't used. Update Forever Gold Assistant to use it.")
        end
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

local HELP_LINES = {
    "|cffffd100Forever Gold Assistant|r: live gold and levelling advice from TradeSkillMaster prices.",
    "  /fga: open the window. It starts on |cffffd100What to do|r, a numbered list of steps; hover a step for exactly what to do.",
    "  Open a profession window to add level-up and crafting steps. |cffffd100Level up|r ranks your recipes by cost per skill-up.",
    "  The |cffffd100Strategy|r button (top right) switches Steady profit / Quick flips / Long-term value; hover it for details.",
    "  Price timing: it saves TSM's prices each time you log in or leave the Auction House, and after about a week says when items are usually cheapest and priciest (in tooltips and /fga timing).",
    "  /fga level: top 3 skill-ups in chat.  /fga scan: top 5 crafts.  /fga strategy: switch strategy.  /fga timing: best times to buy and sell.  /fga help: this text.",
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
    elseif cmd == "timing" then
        local timing, progress = FGA.GetMarketTiming()
        if not timing then
            print(CHAT_PREFIX .. "Still learning price timing: " .. ProgressText(progress) .. " for the best-covered item. It saves one each time you log in or leave the Auction House with fresh TSM data; the PriceLogger companion saves them around the clock.")
            return
        end
        print(CHAT_PREFIX .. string.format("Price timing across %d items (local time)", timing.items))
        print("  Cheapest: " .. (Extremes(timing, true) or "no clear pattern"))
        print("  Priciest: " .. (Extremes(timing, false) or "no clear pattern"))
        print("  " .. FGA.TimingNow(timing))
        print("  Hover an item in the window for its own best times.")
        return
    elseif cmd == "timing reset" then
        if FGA.ResetTiming() then
            print(CHAT_PREFIX .. "Cleared the price timing saved in game for this realm. The PriceLogger companion's history is kept.")
        else
            print(CHAT_PREFIX .. "Nothing cleared: this history was saved by a newer version of Forever Gold Assistant. Update the addon first.")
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
