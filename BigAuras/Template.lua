BigAuras = LibStub("AceAddon-3.0"):NewAddon("BigAuras", "AceEvent-3.0")

BigAuras.defaults = {
    profile = {
        anchor = "Blizzard",
		minimap = {hide = false}
    },
}

BigAuras.frames = {}
BigAuras.spellDataCache = {}

BigAuras.ui = {
    ["Blizzard"] = "Blizzard",
    ["Perl"] = "Perl",
    ["XPerl"] = "XPerl",
    ["ElvUI"] = "ElvUI",
    ["ShadowedUnitFrames"] = "ShadowedUnitFrames",
}

BigAuras.portraitSupport = {
    ["Blizzard"] = true,
    ["Perl"] = true,
    ["XPerl"] = true,
    ["ElvUI"] = false,
    ["ShadowedUnitFrames"] =false,
}

BigAuras.anchors2frames = {
    ["player"] = {
        ["Blizzard"] = "PlayerPortrait",
        ["Perl"] = "Perl_Player_Portrait",
        ["XPerl"] = "XPerl_PlayerportraitFrameportrait",
        ["ElvUI"] = "ElvUF_Player",
        ["ShadowedUnitFrames"] = "SUFUnitplayer"
    },
    ["pet"] = {
        ["Blizzard"] = "PetPortrait",
        ["Perl"] = nil,
        ["XPerl"] = "XPerl_Player_PetportraitFrame",
        ["ElvUI"] = "ElvUF_Pet",
        ["ShadowedUnitFrames"] = "SUFUnitpet"
    },
    ["target"] = {
        ["Blizzard"] = "TargetFramePortrait",
        ["Perl"] = "Perl_Target_Portrait",
        ["XPerl"] = "XPerl_TargetportraitFrameportrait",
        ["ElvUI"] = "ElvUF_Target",
        ["ShadowedUnitFrames"] = "SUFUnittarget"
    },
    ["focus"] = {
        ["Blizzard"] = "FocusFramePortrait",
        ["Perl"] = "Perl_Focus_Portrait",
        ["XPerl"] = "XPerl_FocusportraitFrameportrait",
        ["ElvUI"] = "ElvUF_Focus",
        ["ShadowedUnitFrames"] = "SUFUnitfocus"
    },
    ["party1"] = {
        ["Blizzard"] = "PartyMemberFrame1Portrait",
        ["Perl"] = "Perl_Party_MemberFrame1_Portrait",
        ["XPerl"] = "XPerl_party1portraitFrameportrait",
        ["ElvUI"] = "ElvUF_PartyGroup1UnitButton1",
        ["ShadowedUnitFrames"] = "SUFHeaderpartyUnitButton1"
    },
    ["party2"] = {
        ["Blizzard"] = "PartyMemberFrame2Portrait",
        ["Perl"] = "Perl_Party_MemberFrame2_Portrait",
        ["XPerl"] = "XPerl_party2portraitFrameportrait",
        ["ElvUI"] = "ElvUF_PartyGroup1UnitButton2",
        ["ShadowedUnitFrames"] = "SUFHeaderpartyUnitButton2"
    },
    ["party3"] = {
        ["Blizzard"] = "PartyMemberFrame3Portrait",
        ["Perl"] = "Perl_Party_MemberFrame3_Portrait",
        ["XPerl"] = "XPerl_party3portraitFrameportrait",
        ["ElvUI"] = "ElvUF_PartyGroup1UnitButton3",
        ["ShadowedUnitFrames"] = "SUFHeaderpartyUnitButton3"
    },
    ["party4"] = {
        ["Blizzard"] = "PartyMemberFrame4Portrait",
        ["Perl"] = "Perl_Party_MemberFrame4_Portrait",
        ["XPerl"] = "XPerl_party4portraitFrameportrait",
        ["ElvUI"] = "ElvUF_PartyGroup1UnitButton4",
        ["ShadowedUnitFrames"] = "SUFHeaderpartyUnitButton4"
    },
    ["partypet1"] = {
        ["Blizzard"] = "PartyMemberFrame1PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    },
    ["partypet2"] = {
        ["Blizzard"] = "PartyMemberFrame2PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    },
    ["partypet3"] = {
        ["Blizzard"] = "PartyMemberFrame3PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    },
    ["partypet4"] = {
        ["Blizzard"] = "PartyMemberFrame4PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    },
    ["arena1"] = {
        ["Blizzard"] = "ArenaEnemyFrame1ClassPortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = "ElvUF_Arena1",
        ["ShadowedUnitFrames"] = nil
    },
    ["arena2"] = {
        ["Blizzard"] = "ArenaEnemyFrame2ClassPortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = "ElvUF_Arena2",
        ["ShadowedUnitFrames"] = nil
    },
    ["arena3"] = {
        ["Blizzard"] = "ArenaEnemyFrame3ClassPortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = "ElvUF_Arena3",
        ["ShadowedUnitFrames"] = nil
    },
    ["arena4"] = {
        ["Blizzard"] = "ArenaEnemyFrame4ClassPortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = "ElvUF_Arena4",
        ["ShadowedUnitFrames"] = nil
    },
    ["arena5"] = {
        ["Blizzard"] = "ArenaEnemyFrame5ClassPortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = "ElvUF_Arena5",
        ["ShadowedUnitFrames"] = nil
    },
    ["arenapet1"] = {
        ["Blizzard"] = "ArenaEnemyFrame1PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    },
    ["arenapet2"] = {
        ["Blizzard"] = "ArenaEnemyFrame2PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    },
    ["arenapet3"] = {
        ["Blizzard"] = "ArenaEnemyFrame3PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    },
    ["arenapet4"] = {
        ["Blizzard"] = "ArenaEnemyFrame4PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    },
    ["arenapet5"] = {
        ["Blizzard"] = "ArenaEnemyFrame5PetFramePortrait",
        ["Perl"] = nil,
        ["XPerl"] = nil,
        ["ElvUI"] = nil,
        ["ShadowedUnitFrames"] = nil
    }
}

function BigAuras:GetLayouts()
    local _table = {}

    for index, value in pairs(self.ui) do
        _table[value] = index
    end

    return _table
end

local units = {"player","pet","target","focus","party1","party2","party3","party4","partypet1","partypet2","partypet3","partypet4","arena1","arena2","arena3","arena4","arena5","arenapet1","arenapet2","arenapet3","arenapet4","arenapet5"}
function BigAuras:GetUnits()
    return units
end

function BigAuras:Print(msg)
    DEFAULT_CHAT_FRAME:AddMessage("|cff33ff99BigAuras|r: " .. msg)
end

function BigAuras:roundFloat(value)
    return floor(value * 10 + 0.5 ) / 10
end

local auraFilters = {"HARMFUL", "HELPFUL"}
local function ClearAura(frame)
    frame.showingSpellID = nil
    frame.showingSpellPriority = nil
    frame.showingCategoryPriority = nil
    frame.showingSpellDuration = nil
    frame.showingSpellExpirationTime = nil
    frame.Icon:SetTexture(nil)
    frame:Hide()
end

local function DETECT_UNIT_AURA(self, unit)
    if unit ~= self.unit or self.testMode then return end
    if self.detached or not self.db.enable or not UnitExists(unit) then return ClearAura(self) end
    local bestID, bestIcon, bestDuration, bestExpiration
    local category, priority = 0, 0
    for _, filter in ipairs(auraFilters) do
        for i = 1, 255 do
            local name, _, icon, _, _, duration, expires, _, _, _, spellID = UnitAura(unit, i, filter)
            if not name then break end
            local data = BigAuras:GetSpellDataBySpellID(unit, spellID)
            if data and data.categoryPriority > 0 and data.spellPriority > 0 then
                local c, p = data.categoryPriority, data.spellPriority
                expires = expires or 0
                if c > category or (c == category and (p > priority or
                    (p == priority and (expires > bestExpiration or
                    (expires == bestExpiration and spellID == self.showingSpellID))))) then
                    category, priority = c, p
                    bestID, bestIcon, bestDuration, bestExpiration = spellID, icon, duration or 0, expires
                end
            end
        end
    end
    if not bestID then return ClearAura(self) end
    if self:IsShown() and self.showingSpellID == bestID and self.showingSpellDuration == bestDuration
        and self.showingSpellExpirationTime == bestExpiration and self.showingCategoryPriority == category
        and self.showingSpellPriority == priority and self.Icon:GetTexture() == bestIcon then return end
    self.showingSpellID = bestID
    self.showingSpellPriority = priority
    self.showingCategoryPriority = category
    self.showingSpellDuration = bestDuration
    self.showingSpellExpirationTime = bestExpiration
    if self.squareIcon then
        self.Icon:SetTexture(bestIcon)
    else
        SetPortraitToTexture(self.Icon, bestIcon)
    end
    self:SetTime(bestExpiration, bestDuration)
end

local function RefreshUnit(unit)
    local frame = BigAuras.frames[unit]
    if frame then frame:UNIT_AURA(unit) end
end

local function RefreshAnchors()
    if not BigAuras.db then return end
    if InCombatLockdown() then
        BigAuras.pendingLayout = true
        for unit in pairs(BigAuras.frames) do RefreshUnit(unit) end
        return
    end
    BigAuras.pendingLayout = nil
    for _, unit in ipairs(units) do BigAuras:getOrCreate(unit) end
end

local function SetCooldownTime(self, expiration, duration)
    self:Show()

    if expiration > 0 and duration > 0 then
        self.Cooldown:Show()
        self.Cooldown:SetFrameLevel(self:GetFrameLevel())
        self.Cooldown:SetCooldown(expiration - duration, duration)
    else
        self.Cooldown:SetCooldown(0, 0)
        self.Cooldown:Hide()
        self.Cooldown:SetFrameLevel(self:GetFrameLevel() - 1)
    end
end

local function SetCircuitCooldownTime(self, expiration, duration)
    self:Show()

    if expiration > 0 and duration > 0 then
        self.CircuitCooldown:Show()
        self.CircuitCooldown:SetFrameLevel(self:GetFrameLevel())
        self.CircuitCooldown:SetCooldown(expiration - duration, duration)
    else
        self.CircuitCooldown:SetCooldown(0, 0)
        self.CircuitCooldown:Hide()
        self.CircuitCooldown:SetFrameLevel(self:GetFrameLevel() - 1)
    end
end

function BigAuras:OnInitialize()
    local _def = {
        enable = true,
        alpha = 1,
        showSwipe = true,
        unlock = false,
        offsetX = 0,
        offsetY = 0,
        size = 40,
        categories = BigAurasCategories,
        spells = BigAurasSpells.spells
    }

    for _, unit in pairs(self:GetUnits()) do self.defaults.profile[unit] = CopyTable(_def) end

    self.db = LibStub:GetLibrary("AceDB-3.0"):New("BigAurasDB", self.defaults, true)
    self.db.RegisterCallback(self, "OnProfileChanged", "RefreshProfile")
    self.db.RegisterCallback(self, "OnProfileCopied", "RefreshProfile")
    self.db.RegisterCallback(self, "OnProfileReset", "RefreshProfile")
	
    RefreshAnchors()

    if CompactPartyFrame and CompactPartyFrame.RefreshMembers then
        hooksecurefunc(CompactPartyFrame, "RefreshMembers", RefreshAnchors)
    end
end

function BigAuras:RefreshProfile()
    if self.icon then self.icon:Refresh("BigAuras", self.db.profile.minimap) end
    for unit, frame in pairs(self.frames) do
        frame.testMode = false
        frame.UnitText:Hide()
        frame.db = self.db.profile[unit]
    end
    RefreshAnchors()
    if self.RefreshOptions then self:RefreshOptions() end
end

function BigAuras:getOrCreate(unit, test)
    local existing = self.frames[unit]
    if InCombatLockdown() then
        self.pendingLayout = true
        return existing
    end
    if not self.db.profile[unit].enable then
        if existing then
            existing.testMode = false
            existing.UnitText:Hide()
            ClearAura(existing)
        end
        return
    end

    local parent, portrait
    local parentForExecPosition
    local compact

    test = test or (existing and existing.testMode)
    if self:IsGladdyLoaded() and self:isArenaUnit(unit) then
        parent = _G['GladdyAura_' .. unit]
        parentForExecPosition = parent and parent.frame
    end
    if not parent then parent, portrait, parentForExecPosition = self:GetParent(unit) end
    compact = parentForExecPosition ~= nil and not self.db.profile[unit].unlock
    if self.db.profile[unit].unlock or (test and (not parent or not parent:IsVisible())) then
        parent = UIParent
    end
    if not parent then
        if existing then
            existing.detached = true
            ClearAura(existing)
        end
        return
    end

    local frame = self.frames[unit] or CreateFrame("Frame", "BigAura_"..unit, parent, "BigAurasIconTemplate")

    if not self.frames[unit] then
        self.frames[unit] = frame
        frame.db = self.db.profile[unit]
        frame.unit = unit
        frame.testMode = false

        frame.UNIT_AURA = DETECT_UNIT_AURA
        frame:SetParent(parent)

        frame.UnitText:SetPoint("BOTTOM", frame, "TOP")
        frame.UnitText:SetText(unit)
        frame.UnitText:Hide()

        frame.CircuitCooldown:SetFrameLevel(frame:GetFrameLevel())
        frame.CircuitCooldown:SetAllPoints()
        frame.CircuitCooldown:SetReverse(true)

        frame.Cooldown:SetFrameLevel(frame:GetFrameLevel())
        frame.Cooldown:SetAllPoints()
        frame.Cooldown:SetReverse(true)
    else
        frame = self.frames[unit]
    end

    frame.db = self.db.profile[unit]
    frame.detached = nil
    frame.compact = compact
    frame.squareIcon = not portrait or frame.db.unlock or self.db.profile.anchor ~= "Blizzard"
        or (unit:match("^arena%d$") and self:support_s_Arena())
    frame:ClearAllPoints()
    frame.CircuitCooldown:ClearAllPoints()
    frame.Cooldown:ClearAllPoints()
    if frame:GetParent() ~= parent then frame:SetParent(parent) end
    frame:SetAlpha(frame.db.alpha)
    frame:SetScale(1)
    if parent == UIParent then
        frame:SetPoint("CENTER", frame.db.offsetX, frame.db.offsetY)
        frame:SetSize(frame.db.size, frame.db.size)
        frame:SetFrameLevel(100)
    else
        local anchor = portrait or parentForExecPosition or parent
        frame:SetAllPoints(anchor)
        frame:SetFrameLevel((anchor.GetFrameLevel and anchor:GetFrameLevel() or parent:GetFrameLevel()) + 1)
    end
    local inset = frame.squareIcon and 0 or 3
    for _, timer in ipairs({frame.CircuitCooldown, frame.Cooldown}) do
        timer:SetPoint("TOPLEFT", frame, inset, -inset)
        timer:SetPoint("BOTTOMRIGHT", frame, -inset, inset)
        timer:Hide()
    end
    if not frame.squareIcon or not frame.db.showSwipe then
        frame.CircuitCooldown:SetDrawSwipe(frame.db.showSwipe)
        frame.SetTime = SetCircuitCooldownTime
    else
        frame.SetTime = SetCooldownTime
    end
    local movable = frame.testMode and frame.db.unlock or false
    frame:SetMovable(movable)
    frame:EnableMouse(movable)
    frame:EnableMouseWheel(movable)
    if movable then self:SetupDrag(frame, frame) end
    if frame.testMode then
        frame:SetTime(frame.testExpiration or 0, frame.testDuration or 0)
    else
        ClearAura(frame)
        frame:UNIT_AURA(unit)
    end
    return frame
end

function BigAuras:SetupDrag(frame, frameToClick, frameToMove)
    if not frameToMove then
        frameToMove = frameToClick
    end

    if not frame or not frame.testMode or frameToClick.dragHooked then return end
    frameToClick.dragHooked = true
    frameToClick:HookScript("OnMouseDown", function()
        if frame.testMode and frame.db.unlock and IsShiftKeyDown() and IsControlKeyDown() and not frameToMove.isMoving then
            if InCombatLockdown() then
                print("BigAuras: Must leave combat to do that.")
                return
            end
            frameToMove:StartMoving()
            frameToMove:SetUserPlaced(false)
            frameToMove.isMoving = true
        end
    end)

    frameToClick:HookScript("OnMouseUp", function()
        if frameToMove.isMoving then
            frameToMove:StopMovingOrSizing()
            frameToMove.isMoving = false

            local settings = frame.db

            local parentX, parentY = frameToMove:GetParent():GetCenter()
            local frameX, frameY = frameToMove:GetCenter()
            local scale = frameToMove:GetScale()

            frameX = ((frameX * scale) - parentX) / scale
            frameY = ((frameY * scale) - parentY) / scale

            -- round to 1 decimal place
            frameX = floor(frameX * 10 + 0.5 ) / 10
            frameY = floor(frameY * 10 + 0.5 ) / 10

            settings.offsetX, settings.offsetY = frameX, frameY
        end
    end)
end

function BigAuras:GetParent(unit)
    if self.db.profile.anchor == "Blizzard" then
        local arena = unit:match("^arena(%d)$")
        local pet = unit:match("^arenapet(%d)$")
        if arena or pet then
            local action = _G[(arena and "sArenaEnemyFrame" or "sArenaEnemyPetFrame") .. (arena or pet)]
            local display = action and action.displayFrame
            if display and display.classPortrait then return display, display.classPortrait end
        end
        local party = unit:match("^party(%d)$")
        if arena or (party and EditModeManagerFrame and EditModeManagerFrame:UseRaidStylePartyFrames()) then
            local member, slot = self:GetCompactFrame(unit)
            if member and slot then return member, nil, slot end
        end
        local frame = (unit == "player" and PlayerFrame) or (unit == "pet" and PetFrame)
            or (unit == "target" and TargetFrame) or (unit == "focus" and FocusFrame)
        local petIndex = unit:match("^partypet(%d)$")
        if party or petIndex then
            frame = _G["PartyMemberFrame" .. (party or petIndex)]
            if frame and petIndex then frame = frame.PetFrame end
        end
        local icon = frame and (frame.portrait or frame.Portrait or (frame.PlayerFrameContainer and frame.PlayerFrameContainer.PlayerPortrait))
        if icon then return icon:GetParent(), icon end
    end
    if not self.anchors2frames[unit] or not self.anchors2frames[unit][self.db.profile.anchor] then return end

    local parent, portrait = self.anchors2frames[unit][self.db.profile.anchor]
    local GetAnchor = {
        ShadowedUnitFrames = function(anchor)
            local frame = _G[anchor]
            if not frame then return end

            if frame.portrait and frame.portrait:IsShown() then
                return frame.portrait
            else
                return frame
            end
        end,
        XPerl = function(anchor)
            local frame = _G[anchor]
            if not frame then return end

            if frame:IsShown() then
                return frame
            else
                return frame:GetParent()
            end
        end,
        ElvUI = function(anchor)
            local frame = _G[anchor]
            if not frame then return end

            return frame
        end
    }

    if not self.portraitSupport[self.db.profile.anchor] and parent then
        local getAnchor = GetAnchor[self.db.profile.anchor]
        if getAnchor then
            return getAnchor(parent)
        else
            return _G[parent]
        end
    else
        portrait = _G[parent]

        if portrait then
            parent = portrait:GetParent()
        else
            return nil, nil
        end
    end

    return parent, portrait
end

function BigAuras:GetCompactFrame(unit)
    local id = tonumber(unit:match("^arena(%d)$"))

    if id and CompactArenaFrame and CompactArenaFrame.memberUnitFrames then
        local member = CompactArenaFrame.memberUnitFrames[id]

        return member, member and member.DebuffFrame
    elseif unit:find("^party%d$") and CompactPartyFrame and CompactPartyFrame.memberUnitFrames then
        for _, member in ipairs(CompactPartyFrame.memberUnitFrames) do
            if member.unit == unit or member.unitToken == unit then
                return member, member.centerStatusIcon
            end
        end
    end
end

function BigAuras:support_s_Arena()
    if IsAddOnLoaded("sArena") and sArenaIconStyle then
        return sArenaIconStyle()
    end

    return nil
end

function BigAuras:GetSpellDataBySpellID(unit, targetSpellID)
    if not ( unit and targetSpellID ) then
        return;
    end

    local profile = self.db.profile[unit]

    local spell = profile.spells[targetSpellID]
    if spell and spell.parent then spell = profile.spells[spell.parent] end
    local category = spell and profile.categories[spell.category]
    if category then
        return {spellPriority = tonumber(spell.priority) or 0, categoryPriority = tonumber(category.priority) or 0}
    end
end

function BigAuras:isArenaUnit(unit)
    return unit:find("arena")
end

function BigAuras:IsGladdyLoaded()
    if IsAddOnLoaded("Gladdy") then
        return true
    end

    return nil
end

BigAuras.events = CreateFrame("Frame")
for _, event in ipairs({"PLAYER_ENTERING_WORLD", "GROUP_ROSTER_UPDATE", "UNIT_PET", "UNIT_AURA",
    "ARENA_OPPONENT_UPDATE", "UPDATE_BATTLEFIELD_STATUS", "PLAYER_TARGET_CHANGED", "PLAYER_FOCUS_CHANGED",
    "PLAYER_REGEN_ENABLED", "PLAYER_REGEN_DISABLED", "ADDON_LOADED"}) do
    BigAuras.events:RegisterEvent(event)
end
BigAuras.events:SetScript("OnEvent", function(_, event, unit)
    if not BigAuras.db then return end
    if event == "UNIT_AURA" then
        RefreshUnit(unit)
    elseif event == "PLAYER_TARGET_CHANGED" then
        RefreshUnit("target")
    elseif event == "PLAYER_FOCUS_CHANGED" then
        RefreshUnit("focus")
    elseif event == "PLAYER_REGEN_DISABLED" then
        for _, frame in pairs(BigAuras.frames) do
            if frame.testMode then
                frame.testMode = false
                frame.UnitText:Hide()
                frame:EnableMouse(false)
                frame:EnableMouseWheel(false)
                ClearAura(frame)
                frame:UNIT_AURA(frame.unit)
                BigAuras.pendingLayout = true
            end
        end
    elseif event == "PLAYER_REGEN_ENABLED" then
        if BigAuras.pendingLayout then RefreshAnchors() end
    elseif event ~= "ADDON_LOADED" or unit == "sArena" or unit == "Gladdy"
        or unit == "Blizzard_ArenaUI" or unit == "ElvUI" or unit == "ShadowedUnitFrames" or unit:match("^XPerl") then
        RefreshAnchors()
    end
end)
