--- The SMG: a primary ranged weapon item that gives the weapon_smg1 weapon when equipped, fires
-- the rounds of the high capacity pistol magazine loaded into it and launches one 40mm grenade
-- loaded on its own.

ITEM:base_off 'weapon'
ITEM.name = 'item.smg.print_name'
ITEM.print_name = 'item.smg.print_name'
ITEM.description = 'item.smg.description'
ITEM.rarity = 'rare'
ITEM.weight = 1.8
ITEM.weapon_class = 'weapon_smg1'
ITEM.magazine = { 'magazine_high_capacity_pistol' }
ITEM.secondary_ammo = 'ammo_40mm_grenade'
ITEM.reload_sound = 'Weapon_SMG1.Reload'
ITEM.equip_slot = 'weapon.category.primary'
ITEM.weapon_type = WEAPON_RANGED
ITEM.effective_distance = (15):m()
ITEM.turns = 5
ITEM.model = 'models/weapons/w_smg1.mdl'
ITEM.width = 3
ITEM.height = 2
ITEM.icon_data = {
  origin = Vector(-8, 199.84, 0.19),
  angles = Angle(0.04, -88.1, 0),
  fov    = 5.43
}
