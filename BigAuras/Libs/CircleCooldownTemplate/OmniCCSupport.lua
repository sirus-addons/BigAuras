if not OmniCC or not OmniCC.Timer or not OmniCC.Timer.Get or not OmniCC.IsBlacklisted then return end
local Timer = OmniCC.Timer;

if Timer.TrackCooldown then
	hooksecurefunc('CircleCooldownFrame_SetCooldown', function(frame, start, duration)
		Timer:TrackCooldown(frame, start, duration)
	end)
	hooksecurefunc('CircleCooldownFrame_Clear', function(frame)
		Timer:TrackCooldown(frame)
	end)
	return
end

--show the timer if the cooldown is shown
local function cooldown_OnShow(self)
--	print('onshow', self:GetName())

	local timer = Timer:Get(self)
	if timer then
		timer.visible = true
		timer:UpdateShown()
	end
end

--hide the timer if the cooldown is hidden
local function cooldown_OnHide(self)
--	print('onhide', self:GetName())

	local timer = Timer:Get(self)
	if timer then
		timer.visible = nil
		timer:UpdateShown()
	end
end

--adjust the size of the timer when the cooldown's size changes
local function cooldown_OnSizeChanged(self, ...)
--	print('onsizechanged', self:GetName(), ...)

	local timer = Timer:Get(self)
	if timer then
		timer:Size(...)
	end
end

local function cooldown_Init(self)
--	print('init', self:GetName())

	self:HookScript('OnShow', cooldown_OnShow)
	self:HookScript('OnHide', cooldown_OnHide)
	self:HookScript('OnSizeChanged', cooldown_OnSizeChanged)
	self.omnicc = true

	return self
end

local function AddOmniCC(self, start, duration)
	if OmniCC:IsBlacklisted(self) then
		local timer = Timer:Get(self)
		if timer then timer:Stop() end
		return
	end

	--create timer if it does not exist yet
	if(not self.omnicc) then
		cooldown_Init(self)
	end

	--hide cooldown model as necessary
	if OmniCC.UpdateCooldownModel then
		OmniCC:UpdateCooldownModel(self)
	else
		self:SetAlpha(OmniCC:ShowingCooldownModels() and 1 or 0)
	end


	if start and duration and start > 0 and duration > 0 and duration >= OmniCC:GetMinDuration() then
		(Timer:Get(self) or Timer:New(self)):Start(start, duration)
	--stop timer
	else
		local timer = Timer:Get(self)
		if timer then
			timer:Stop()
		end
	end
end

hooksecurefunc('CircleCooldownFrame_SetCooldown', AddOmniCC)