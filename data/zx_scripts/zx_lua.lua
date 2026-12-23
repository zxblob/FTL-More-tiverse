mods.zx = {} -- like og/yourModPrefix/

local is_first_shot = mods.multiverse.is_first_shot
local userdata_table = mods.multiverse.userdata_table


 mods.zx.dmgPerXHitsWeapons = {}
 local dmgPerXHitsWeapons = mods.zx.dmgPerXHitsWeapons
 dmgPerXHitsWeapons["ZX_HELLFIRE_1"] = { -- this is the weapon you to apply the effect to
   hitsReq = 2,
    projToSpawn = "MOD_WEAPON_PROJ_ID" -- this is a different weapon, a projectile of which spawns right it the room you have hit `hitsReq` times
}


script.on_internal_event(Defines.InternalEvents.PROJECTILE_FIRE, function(projectile, weapon)
    local weapBL = weapon.blueprint.name
    local hitData = dmgPerXHitsWeapons[weapBL]
    if hitData then
    if is_first_shot(weapon, true) then
            userdata_table(weapon, "mods.zx.hitChargeData").count = (userdata_table(weapon, "mods.zx.hitChargeData").count or 0) + 1
        end
        userdata_table(projectile, "mods.zx.hitChargeData").identifier = tostring(weapon) .. tostring(userdata_table(weapon, "mods.zx.hitChargeData").count)
    end
end)


script.on_internal_event(Defines.InternalEvents.DAMAGE_AREA_HIT, function(ship, projectile, location)
    local weapBL = projectile.extend.name
    local hitData = dmgPerXHitsWeapons[weapBL]
    if hitData then
        local ship_volley_table = userdata_table(ship, "mods.co.volley")
        local identifier = userdata_table(projectile, "mods.co.volley").identifier
        ship_volley_table[identifier] = (ship_volley_table[identifier] or 0) + 1
        if ship_volley_table[identifier] % hitData.hitsReq == 0 then
            if hitData.projToSpawn then
                local spaceManager = Hyperspace.App.world.space
                local dmgDealerProjectile = spaceManager:CreateLaserBlast(
                    hitData.projToSpawn,
                    projectile.target,
                    projectile.destinationSpace,
                    projectile.ownerId,
                    projectile.target,
                    projectile.destinationSpace,
                    0)
            else
                -- do something else
            end
        end
        ship_volley_table[identifier] = 0
    end
end)
