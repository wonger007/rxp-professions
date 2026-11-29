local _, FGA = ...

local VISIBLE_ROWS = 14
local ROW_HEIGHT = 22

FGA.TABS = {
    { key = "plan", label = "What to do" },
    { key = "level", label = "Level up" },
    { key = "craft", label = "Craft Profit" },
    { key = "farms", label = "Top Farms" },
    { key = "deals", label = "Market Deals" },
}
FGA.activeTab = "plan"
local currentRows = {}
local filteredRows = {}
local scrollOffset = 0
local lastError = nil
local lastSkill = nil

-- Tabs whose results depend on the open profession window.
function FGA.TabUsesProfession()
    return FGA.activeTab == "plan" or FGA.activeTab == "level" or FGA.activeTab == "craft"
end

local function FilterRows()
    filteredRows = {}
    local query = FGA.searchBox and (FGA.searchBox:GetText() or ""):lower() or ""
    local onlyProf = FGA.db and FGA.db.onlyProfitable
    for _, row in ipairs(currentRows) do
        if FGA.activeTab == "plan" then
            -- The plan is short and ordered: show it whole.
            table.insert(filteredRows, row)
        else
            local nameMatch = (query == "") or (row.name and row.name:lower():find(query, 1, true)) or (row.extra and row.extra:lower():find(query, 1, true))
            local profitMatch = (not onlyProf) or (FGA.activeTab ~= "craft" and FGA.activeTab ~= "deals") or (row.profit and row.profit > 0)
            if nameMatch and profitMatch then
                table.insert(filteredRows, row)
            end
        end
    end
    scrollOffset = 0
end

local function RenderRows()
    if not FGA.rows then return end
    local maxOffset = math.max(0, #filteredRows - VISIBLE_ROWS)
    if scrollOffset > maxOffset then scrollOffset = maxOffset end
    if scrollOffset < 0 then scrollOffset = 0 end

    for i = 1, VISIBLE_ROWS do
        local rowFrame = FGA.rows[i]
        local data = filteredRows[i + scrollOffset]
        if data and (data.header or data.note) then
            rowFrame.data = data
            -- Headers and notes are sentences: give them the whole row, not the item column.
            rowFrame.nameText:SetWidth(660)
            rowFrame.nameText:SetText(data.header and ("|cffffd100" .. data.name .. "|r") or ("|cff9d9d9d" .. data.name .. "|r"))
            rowFrame.costText:SetText("")
            rowFrame.sellText:SetText("")
            rowFrame.profitText:SetText("")
            rowFrame.marginText:SetText("")
            rowFrame:Show()
        elseif data then
            rowFrame.data = data
            rowFrame.nameText:SetWidth(230)
            local nameText = data.link or data.name or "Unknown"
            if FGA.activeTab == "craft" and data.extra and data.extra ~= "" then
                nameText = nameText .. " |cff888888" .. data.extra .. "|r"
            elseif FGA.activeTab == "level" and data.available and data.available > 0 then
                nameText = nameText .. " |cff888888can make " .. data.available .. "|r"
            end
            rowFrame.nameText:SetText(nameText)
            rowFrame.costText:SetText(FGA.FormatMoney(data.cost))
            rowFrame.sellText:SetText(FGA.FormatMoney(data.sell))
            if FGA.activeTab == "plan" then
                rowFrame.nameText:SetText("   " .. nameText)
                rowFrame.costText:SetText(data.cost and FGA.FormatMoney(data.cost) or "")
                rowFrame.profitText:SetText(FGA.FormatMoney(data.profit))
                rowFrame.marginText:SetText(data.tag or "")
            elseif FGA.activeTab == "level" then
                if data.perPoint <= 0 then
                    rowFrame.profitText:SetText("|cff44ff44gain|r " .. FGA.FormatMoney(-data.perPoint))
                else
                    rowFrame.profitText:SetText(FGA.FormatMoney(data.perPoint))
                end
                rowFrame.marginText:SetText(data.extra or "")
            elseif FGA.activeTab == "farms" then
                rowFrame.profitText:SetText(data.extra or "")
                rowFrame.marginText:SetText(string.format("%+.0f%%", data.margin or 0))
            elseif FGA.activeTab == "deals" then
                rowFrame.profitText:SetText(FGA.FormatMoney(data.profit))
                rowFrame.marginText:SetText(data.extra or string.format("%.0f%%", data.margin or 0))
            else
                rowFrame.profitText:SetText(FGA.FormatMoney(data.profit))
                rowFrame.marginText:SetText(string.format("%.0f%%", data.margin or 0))
            end
            rowFrame:Show()
        else
            rowFrame.data = nil
            rowFrame:Hide()
        end
    end

    if FGA.countText then
        local total = #filteredRows
        local first = total > 0 and (scrollOffset + 1) or 0
        local last = math.min(scrollOffset + VISIBLE_ROWS, total)
        local prefix = ""
        if FGA.activeTab == "plan" then
            prefix = "Hover a step for what to do.   "
        end
        if FGA.activeTab == "level" and lastSkill and lastSkill.name and lastSkill.rank then
            prefix = string.format("%s %d/%d   ", lastSkill.name, lastSkill.rank, lastSkill.maxRank or 0)
        end
        FGA.countText:SetText(prefix .. string.format("Showing %d-%d of %d", first, last, total))
    end

    if FGA.emptyText then
        if lastError and #currentRows == 0 then
            FGA.emptyText:SetText(lastError)
            FGA.emptyText:Show()
        elseif #filteredRows == 0 then
            FGA.emptyText:SetText("No matching items found.")
            FGA.emptyText:Show()
        else
            FGA.emptyText:Hide()
        end
    end
end

function FGA.Refresh()
    if not FGA.frame then return end
    if FGA.IsTSMReady() then
        FGA.tsmStatus:SetText("|cff44ff44TSM_API Ready|r")
    else
        FGA.tsmStatus:SetText("|cffff5555TSM_API Not Loaded|r")
    end

    if FGA.strategyBtn then
        FGA.strategyBtn:SetText("Strategy: " .. FGA.GetStrategy().name)
    end

    if FGA.tabButtons then
        for key, btn in pairs(FGA.tabButtons) do
            if key == FGA.activeTab then btn:LockHighlight() else btn:UnlockHighlight() end
        end
    end

    local rows, err
    lastSkill = nil
    if FGA.activeTab == "plan" then
        rows, err = FGA.BuildPlan()
        FGA.col2Header:SetText("Spend")
        FGA.col3Header:SetText("Get Back")
        FGA.col4Header:SetText("Profit")
        FGA.col5Header:SetText("Note")
    elseif FGA.activeTab == "level" then
        rows, err, lastSkill = FGA.ScanLevelUp()
        FGA.col2Header:SetText("Mat Cost")
        FGA.col3Header:SetText("Sells Back")
        FGA.col4Header:SetText("Cost / Skill-up")
        FGA.col5Header:SetText("Color")
    elseif FGA.activeTab == "craft" then
        rows, err = FGA.ScanOpenProfessions()
        FGA.col2Header:SetText("Mat Cost")
        FGA.col3Header:SetText("Net Sell")
        FGA.col4Header:SetText("Profit")
        FGA.col5Header:SetText("ROI")
    elseif FGA.activeTab == "farms" then
        rows, err = FGA.ScanFarms()
        FGA.col2Header:SetText("DBMarket")
        FGA.col3Header:SetText("Net Value")
        FGA.col4Header:SetText("Zone / Source")
        FGA.col5Header:SetText("vs Mkt")
    else
        rows, err = FGA.ScanMarketDeals()
        FGA.col2Header:SetText("Min Buyout")
        FGA.col3Header:SetText("Net Resale")
        FGA.col4Header:SetText("Est. Profit")
        FGA.col5Header:SetText("Deal")
    end

    currentRows = rows or {}
    lastError = err
    FilterRows()
    RenderRows()
end

-- UICheckButtonTemplate names its label .text on some clients and .Text on others.
local function CheckButtonLabel(cb)
    local label = cb.text or cb.Text
    if not label then
        label = cb:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        label:SetPoint("LEFT", cb, "RIGHT", 2, 0)
    end
    return label
end

local function CreateUI()
    local f = CreateFrame("Frame", "ForeverGoldAssistantFrame", UIParent, "BasicFrameTemplateWithInset")
    f:SetSize(700, 440)
    local point = FGA.db.point or "CENTER"
    f:SetPoint(point, UIParent, FGA.db.relPoint or point, FGA.db.x or 0, FGA.db.y or 0)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local point, _, relPoint, x, y = self:GetPoint()
        FGA.db.point = point
        FGA.db.relPoint = relPoint
        FGA.db.x = x
        FGA.db.y = y
    end)
    f:SetClampedToScreen(true)
    f:Hide()
    table.insert(UISpecialFrames, "ForeverGoldAssistantFrame")

    f.TitleText:SetText("Forever Gold Assistant (TSM Live)")

    local tsmStatus = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    tsmStatus:SetPoint("TOPRIGHT", f, "TOPRIGHT", -32, -6)
    FGA.tsmStatus = tsmStatus

    -- Tabs
    FGA.tabButtons = {}
    for i, tab in ipairs(FGA.TABS) do
        local btn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
        btn:SetSize(96, 22)
        btn:SetPoint("TOPLEFT", f, "TOPLEFT", 14 + (i - 1) * 99, -30)
        btn:SetText(tab.label)
        btn:SetScript("OnClick", function()
            FGA.activeTab = tab.key
            FGA.Refresh()
        end)
        FGA.tabButtons[tab.key] = btn
    end

    -- Strategy button: one click switches how prices are read and what counts as worth doing.
    local strategyBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    strategyBtn:SetSize(170, 22)
    strategyBtn:SetPoint("TOPRIGHT", f, "TOPRIGHT", -14, -30)
    local function ShowStrategyTooltip(self)
        local strategy = FGA.GetStrategy()
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOMLEFT")
        GameTooltip:SetText("Strategy: " .. strategy.name)
        GameTooltip:AddLine(strategy.desc, 1, 1, 1, true)
        GameTooltip:AddLine("Click to switch strategy.", 0.5, 0.5, 0.5)
        GameTooltip:Show()
    end
    strategyBtn:SetText("Strategy: " .. FGA.GetStrategy().name)
    strategyBtn:SetScript("OnEnter", ShowStrategyTooltip)
    strategyBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    strategyBtn:SetScript("OnClick", function(self)
        FGA.CycleStrategy()
        FGA.Refresh()
        ShowStrategyTooltip(self)
    end)
    FGA.strategyBtn = strategyBtn

    -- Controls row: Search + Checkboxes + Scan
    local searchBox = CreateFrame("EditBox", nil, f, "InputBoxTemplate")
    searchBox:SetSize(180, 20)
    searchBox:SetPoint("TOPLEFT", f, "TOPLEFT", 20, -60)
    searchBox:SetAutoFocus(false)
    searchBox:SetScript("OnTextChanged", function()
        FilterRows()
        RenderRows()
    end)
    searchBox:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    FGA.searchBox = searchBox

    local profitCB = CreateFrame("CheckButton", nil, f, "UICheckButtonTemplate")
    profitCB:SetSize(24, 24)
    profitCB:SetPoint("LEFT", searchBox, "RIGHT", 14, 0)
    profitCB:SetChecked(FGA.db.onlyProfitable)
    local profitLabel = CheckButtonLabel(profitCB)
    profitLabel:SetText("Profitable Only")
    profitCB:SetScript("OnClick", function(self)
        FGA.db.onlyProfitable = self:GetChecked()
        FilterRows()
        RenderRows()
    end)

    local ahCB = CreateFrame("CheckButton", nil, f, "UICheckButtonTemplate")
    ahCB:SetSize(24, 24)
    ahCB:SetPoint("LEFT", profitLabel, "RIGHT", 14, 0)
    ahCB:SetChecked(FGA.db.ahCut)
    CheckButtonLabel(ahCB):SetText("5% AH Cut")
    ahCB:SetScript("OnClick", function(self)
        FGA.db.ahCut = self:GetChecked()
        FGA.Refresh()
    end)

    local scanBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    scanBtn:SetSize(80, 22)
    scanBtn:SetPoint("TOPRIGHT", f, "TOPRIGHT", -14, -59)
    scanBtn:SetText("Scan")
    scanBtn:SetScript("OnClick", function() FGA.Refresh() end)

    -- Column Headers
    local headerY = -90
    local function MakeHeader(text, xOff, width, justify)
        local fs = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        fs:SetPoint("TOPLEFT", f, "TOPLEFT", xOff, headerY)
        fs:SetWidth(width)
        fs:SetJustifyH(justify or "LEFT")
        fs:SetText(text)
        return fs
    end
    MakeHeader("Item", 18, 230, "LEFT")
    FGA.col2Header = MakeHeader("Mat Cost", 252, 95, "RIGHT")
    FGA.col3Header = MakeHeader("Net Sell", 352, 95, "RIGHT")
    FGA.col4Header = MakeHeader("Profit", 452, 160, "RIGHT")
    FGA.col5Header = MakeHeader("ROI", 616, 64, "RIGHT")

    -- List Container with MouseWheel
    local listFrame = CreateFrame("Frame", nil, f)
    listFrame:SetPoint("TOPLEFT", f, "TOPLEFT", 14, -108)
    listFrame:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -14, 28)
    listFrame:EnableMouseWheel(true)
    listFrame:SetScript("OnMouseWheel", function(_, delta)
        scrollOffset = scrollOffset - (delta * 3)
        RenderRows()
    end)

    FGA.rows = {}
    for i = 1, VISIBLE_ROWS do
        local row = CreateFrame("Button", nil, listFrame)
        row:SetSize(668, ROW_HEIGHT)
        row:SetPoint("TOPLEFT", listFrame, "TOPLEFT", 0, -((i - 1) * ROW_HEIGHT))
        row:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")

        local function MakeCell(xOff, width, justify)
            local fs = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            fs:SetPoint("LEFT", row, "LEFT", xOff, 0)
            fs:SetWidth(width)
            fs:SetJustifyH(justify or "LEFT")
            fs:SetWordWrap(false)
            return fs
        end

        row.nameText = MakeCell(4, 230, "LEFT")
        row.costText = MakeCell(238, 95, "RIGHT")
        row.sellText = MakeCell(338, 95, "RIGHT")
        row.profitText = MakeCell(438, 160, "RIGHT")
        row.marginText = MakeCell(602, 64, "RIGHT")

        row:SetScript("OnEnter", function(self)
            if self.data and (self.data.header or self.data.note) then
                -- A sentence too long for the row is shown in full on hover.
                if self.nameText.IsTruncated and self.nameText:IsTruncated() then
                    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                    GameTooltip:SetText(self.data.name or "", 1, 1, 1, 1, true)
                    GameTooltip:Show()
                end
            elseif self.data then
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                if self.data.link then
                    GameTooltip:SetHyperlink(self.data.link)
                elseif self.data.id then
                    GameTooltip:SetItemByID(self.data.id)
                else
                    GameTooltip:SetText(self.data.name or "")
                end
                if self.data.hint then
                    GameTooltip:AddLine(self.data.hint, 1, 0.82, 0, true)
                elseif FGA.activeTab == "level" then
                    GameTooltip:AddLine("Cost per skill-up = material cost minus what the result sells back for, divided by the expected points (Orange 1, Yellow about 0.5, Green about 0.25).", 1, 0.82, 0, true)
                end
                local item = self.data.id or self.data.link
                if item and FGA.TimingLines and FGA.activeTab ~= "level" then
                    for _, line in ipairs(FGA.TimingLines(item)) do
                        GameTooltip:AddLine(line, 0.6, 0.8, 1, true)
                    end
                end
                GameTooltip:Show()
            end
        end)
        row:SetScript("OnLeave", function() GameTooltip:Hide() end)
        row:SetScript("OnClick", function(self)
            if not (IsShiftKeyDown() and self.data) or self.data.header or self.data.note then return end
            -- The link may be missing if the item wasn't cached when the scan ran.
            local link = self.data.link or (self.data.id and select(2, GetItemInfo(self.data.id)))
            if link then
                ChatEdit_InsertLink(link)
            end
        end)
        row:Hide()
        FGA.rows[i] = row
    end

    local emptyText = listFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    emptyText:SetPoint("CENTER", listFrame, "CENTER", 0, 0)
    emptyText:SetWidth(640)
    emptyText:SetJustifyH("CENTER")
    emptyText:SetWordWrap(true)
    emptyText:Hide()
    FGA.emptyText = emptyText

    local countText = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    countText:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 18, 10)
    FGA.countText = countText

    local hintText = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    hintText:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -18, 10)
    hintText:SetText("Scroll to browse || Shift-click to link || /fga")

    FGA.frame = f
end

function FGA.ToggleUI()
    if not FGA.frame then
        CreateUI()
    end
    if FGA.frame:IsShown() then
        FGA.frame:Hide()
    else
        FGA.frame:Show()
        FGA.Refresh()
    end
end
