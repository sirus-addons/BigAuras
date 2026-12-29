local AceGUI = LibStub("AceGUI-3.0")
do
	local Type = "Player_EditBox"
	local Version = 1001
	local playerSpells = {}
	local frame
	
	local function spellFilter(self, spellID)
		return playerSpells[spellID]
	end
	
	local function loadPlayerSpells(self)
		table.wipe(playerSpells)

		for tab=2, GetNumSpellTabs() do
			local _, _, offset, count, _, offspec = GetSpellTabInfo(tab)
			if offset and count and (not offspec or offspec == 0) then
				for i=offset + 1, offset + count do
					local kind, spellID = GetSpellBookItemInfo(i, BOOKTYPE_SPELL)
					if kind == "SPELL" and spellID then
						playerSpells[spellID] = true
					end
				end
			end
		end
		local loader = LibStub("AceGUI-3.0-SpellLoader")
		for list in pairs(loader.predictors) do
			if list.obj.type == Type and list.obj.editBox:HasFocus() then
				list:Query()
			end
		end
	end

	local function Constructor()
		local self = AceGUI.WidgetRegistry.Predictor_Base()
		self.type = Type
		self.spellFilter = spellFilter

		if( not frame ) then
			frame = CreateFrame("Frame")
			frame:RegisterEvent("SPELLS_CHANGED")
			frame:SetScript("OnEvent", loadPlayerSpells)
			
			loadPlayerSpells(frame)
		end

		return self
	end
	
	AceGUI:RegisterWidgetType(Type, Constructor, Version)
end
