--- The .357 Magnum revolver: a secondary ranged weapon item that gives the weapon_357 weapon when
-- equipped; its cylinder holds six rounds of high caliber pistol ammo, loaded one at a time from
-- boxes or all at once from a speed loader.

ITEM:base_off 'weapon'
ITEM.name = 'item.revolver.print_name'
ITEM.print_name = 'item.revolver.print_name'
ITEM.description = 'item.revolver.description'
ITEM.rarity = 'rare'
ITEM.weight = 1.2
ITEM.weapon_class = 'weapon_357'
ITEM.ammo = 'ammo_high_caliber_pistol'
ITEM.capacity = 6
ITEM.equip_slot = 'weapon.category.secondary'
ITEM.weapon_type = WEAPON_RANGED
ITEM.effective_distance = (30):m()
ITEM.turns = 1
ITEM.model = 'models/weapons/w_357.mdl'
ITEM.width = 2
ITEM.height = 1
ITEM.icon_data = {
  origin = Vector(-34.85, 189.07, -55.13),
  angles = Angle(-16.03, 282.36, 0),
  fov    = 5.11
}
