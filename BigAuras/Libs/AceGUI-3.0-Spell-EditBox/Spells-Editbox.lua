local AceGUI = LibStub("AceGUI-3.0")
do
	local Type = "Spell_EditBox"
	local Version = 1003

	local function Constructor()
		local self = AceGUI.WidgetRegistry.Predictor_Base()
		self.type = Type
		return self
	end

	AceGUI:RegisterWidgetType(Type, Constructor, Version)
end
