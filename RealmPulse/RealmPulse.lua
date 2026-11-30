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

local indicator = CreateFrame("Frame", nil, Minimap)
indicator:SetSize(16, 16)
indicator:SetPoint("CENTER", Minimap, "CENTER", -Minimap:GetWidth() * 0.35, -Minimap:GetHeight() * 0.35)
indicator:SetFrameStrata("HIGH")
indicator:SetFrameLevel(Minimap:GetFrameLevel() + 8)
indicator:EnableMouse(true)

local dot = indicator:CreateTexture(nil, "OVERLAY")
dot:SetAllPoints()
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
        GameTooltip:Show()
    end
end

indicator:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_BOTTOMLEFT")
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
