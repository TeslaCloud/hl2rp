--- The Civil Protection officer access card: it opens the combine doors, locks and unlocks them,
-- and in the card mode of a force field lets its carrier through. Its card tells everyone the
-- unit number that it has been given (see the `cca` faction).

ITEM.name = 'item.card_cp_officer.print_name'
ITEM.description = 'item.card_cp_officer.description'
ITEM.rarity = 'exceptional'
ITEM.category = 'item.category.cards'
ITEM.model = 'models/gibs/metal_gib4.mdl'
ITEM.color = Color(0, 255, 0)
ITEM.pocket_size = true
ITEM.visible_data = {
  unit_number = { text = 'item.card_cp.unit_number' }
}
