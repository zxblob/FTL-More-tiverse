-- Advanced Cloaking Upgrades: an augment (made by Neutrino).
-- Its blueprint is <augBlueprint name="ZX_ADVANCED_CLOAKING_UPGRADES"> in data/blueprints.xml.append; data/hyperspace.xml.append loads this script.

local AUGMENT = "ZX_ADVANCED_CLOAKING_UPGRADES"

-- Every frame, for each ship: what the augment does while the ship has it.
script.on_internal_event(Defines.InternalEvents.SHIP_LOOP, function(shipManager)
	local count = shipManager:HasAugmentation(AUGMENT)   -- how many the ship has (more than one when it is stackable)
	if count > 0 then
		local value = shipManager:GetAugmentationValue(AUGMENT)   -- its <value> (added up when stacked)
		-- the augment's effect
	end
end)
