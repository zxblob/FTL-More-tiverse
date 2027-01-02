script.on_internal_event(Defines.InternalEvents.PROJECTILE_FIRE, function(projectile, weapon)
	if weapon.blueprint.name ~= "ZX_BIGONE" then return end

	local ship = Hyperspace.ships(projectile.ownerId)
	if ship then ship:DamageHull(4, true) end
end)
