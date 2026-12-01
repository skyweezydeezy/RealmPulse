local states = {
    good = { "Good", 0.27, 0.95, 0.47 },
    elevated = { "Elevated", 1, 0.78, 0.24 },
    high = { "High", 1, 0.30, 0.31 },
    unknown = { "Waiting for a reading", 0.55, 0.58, 0.63 },
}

local function validLatency(value)
    return (not issecretvalue or not issecretvalue(value))
        and type(value) == "number" and value > 0
end

local function getState(world)
    if not validLatency(world) then
        return states.unknown
    elseif world < 100 then
        return states.good
    elseif world < 200 then
        return states.elevated
    end
    return states.high
end

local function formatLatency(value)
    return validLatency(value) and string.format("%d ms", value) or "Unavailable"
end

local indicator = CreateFrame("Frame", nil, UIParent)
indicator:SetSize(28, 28)
indicator:SetFrameStrata("HIGH")
indicator:SetClampedToScreen(true)
indicator:SetMovable(true)
indicator:EnableMouse(true)
indicator:RegisterForDrag("LeftButton")

local function restorePosition()
    local position = RealmPulsePosition
    indicator:ClearAllPoints()
    if type(position) == "table" and type(position.x) == "number" and type(position.y) == "number" then
        indicator:SetPoint("CENTER", UIParent, "BOTTOMLEFT",
            position.x * UIParent:GetWidth(), position.y * UIParent:GetHeight())
    else
        indicator:SetPoint("CENTER", Minimap, "CENTER",
            -Minimap:GetWidth() * 0.35, -Minimap:GetHeight() * 0.35)
    end
end

indicator:RegisterEvent("PLAYER_LOGIN")
indicator:SetScript("OnEvent", restorePosition)

indicator:SetScript("OnDragStart", function(self)
    if GameTooltip:IsOwned(self) then
        GameTooltip:Hide()
    end
    self:StartMoving()
end)

indicator:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    local x, y = self:GetCenter()
    RealmPulsePosition = { x = x / UIParent:GetWidth(), y = y / UIParent:GetHeight() }
    restorePosition()
end)

local logo = indicator:CreateTexture(nil, "ARTWORK")
logo:SetAllPoints()
logo:SetTexture("Interface\\AddOns\\RealmPulse\\AddonIcon")

local dot = indicator:CreateTexture(nil, "OVERLAY")
dot:SetSize(12, 12)
dot:SetPoint("BOTTOMRIGHT", indicator, "BOTTOMRIGHT", 1, -1)
dot:SetTexture("Interface\\AddOns\\RealmPulse\\PulseDot")

local function refresh()
    local _, _, home, world = GetNetStats()
    local state = getState(world)
    dot:SetVertexColor(state[2], state[3], state[4])

    if GameTooltip:IsOwned(indicator) then
        GameTooltip:ClearLines()
        GameTooltip:AddLine("RealmPulse", 1, 0.82, 0)
        GameTooltip:AddLine(state[1], state[2], state[3], state[4])
        GameTooltip:AddDoubleLine("World", formatLatency(world), 1, 1, 1, 1, 1, 1)
        GameTooltip:AddDoubleLine("Home", formatLatency(home), 1, 1, 1, 1, 1, 1)
        GameTooltip:AddLine("Left-drag to move", 0.75, 0.75, 0.75)
        GameTooltip:Show()
    end
end

indicator:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_CURSOR")
    refresh()
end)

indicator:SetScript("OnLeave", function(self)
    if GameTooltip:IsOwned(self) then
        GameTooltip:Hide()
    end
end)

indicator:SetScript("OnShow", refresh)
C_Timer.NewTicker(2, refresh)
refresh()
