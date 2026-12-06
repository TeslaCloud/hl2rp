--- The 9mm pistol: a secondary ranged weapon item that gives the weapon_pistol weapon when
-- equipped and fires the rounds of the pistol magazine or the double stack pistol magazine loaded
-- into it.

ITEM:base_off 'weapon'
ITEM.name = 'item.pistol.print_name'
ITEM.print_name = 'item.pistol.print_name'
ITEM.description = 'item.pistol.description'
ITEM.rarity = 'rare'
ITEM.weight = 1
ITEM.weapon_class = 'weapon_pistol'
ITEM.magazine = { 'magazine_pistol', 'magazine_double_stack_pistol' }
ITEM.reload_sound = 'Weapon_Pistol.Reload'
ITEM.equip_slot = 'weapon.category.secondary'
ITEM.weapon_type = WEAPON_RANGED
ITEM.effective_distance = (25):m()
ITEM.turns = 3
ITEM.model = 'models/weapons/w_pistol.mdl'
ITEM.width = 2
ITEM.height = 1
ITEM.icon_data = {
  origin = Vector(-18.53, -198.42, 16.94),
  angles = Angle(5.42, 84.77, 0),
  fov    = 4.08
}
