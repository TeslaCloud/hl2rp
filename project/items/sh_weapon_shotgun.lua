--- The SPAS-12 shotgun: a primary ranged weapon item that gives the weapon_shotgun weapon when
-- equipped; its tube holds six 12 gauge shells, loaded one at a time from boxes or from a shotgun
-- loop.

ITEM:base_off 'weapon'
ITEM.name = 'item.shotgun.print_name'
ITEM.print_name = 'item.shotgun.print_name'
ITEM.description = 'item.shotgun.description'
ITEM.rarity = 'rare'
ITEM.weight = 4.4
ITEM.weapon_class = 'weapon_shotgun'
ITEM.ammo = 'ammo_12_gauge_shell'
ITEM.capacity = 6
ITEM.reload_sound = 'Weapon_Shotgun.Reload'
ITEM.equip_slot = 'weapon.category.primary'
ITEM.weapon_type = WEAPON_RANGED
ITEM.effective_distance = (10):m()
ITEM.turns = 1
ITEM.model = 'models/weapons/w_shotgun.mdl'
ITEM.width = 6
ITEM.height = 2
ITEM.icon_data = {
  origin = Vector(2.55, -199.98, 0),
  angles = Angle(-0.11, 90.46, 0),
  fov    = 9.62
}
