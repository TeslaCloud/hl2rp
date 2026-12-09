--- Server hooks of the project: pain, death and moaning sounds, the Combine doors, and the
-- name Overwatch soldiers are shown under in the local OOC chat.
--
-- The project does not scale damage itself. The damage of a hit is rolled by the D20 plugin
-- from the dice of the weapon or of the attacker, and the hit location multipliers of players
-- and NPCs are the `damage_scale_*` configs of the Damage plugin, which hl2rp.yml sets to
-- double the damage of the head, the arms and the legs, for NPCs too (`damage_scale_npcs`).
-- The D20 plugin applies the multipliers to the rolled damage again. Limb damage is worked
-- out from the health a player has lost after every multiplier.

local random = math.random

--- Plays a pain sound for the hurt player at most once a second, from their body
-- (`Player:get_body` of the Ragdoll plugin, their ragdoll while they are down): the Combine pain sounds for the
-- members of the Civil Protection and the Overwatch, whatever their species, and for other
-- humans one picked by gender and hit limb.
-- @param victim [Player player that was hurt]
-- @param _attacker [Entity entity that dealt the damage]
function PROJECT:PlayerHurt(victim, _attacker)
  if victim:Alive() then
    local cur_time = CurTime()

    if !victim.next_sound or victim.next_sound <= cur_time then
      local faction = victim:get_faction_id()
      local body = Ragdoll and victim:get_body() or victim

      if faction == 'cca' then
        body:EmitSound('npc/metropolice/pain'..random(1, 4)..'.wav')
      elseif faction == 'overwatch' then
        body:EmitSound('npc/combine_soldier/pain'..random(1, 3)..'.wav')
      elseif victim:is_human() then
        local limb = victim:LastHitGroup()
        local gender = victim:get_gender()
        local sound_path

        if random(1, 3) == 1 then
          if limb == HITGROUP_LEFTARM or limb == HITGROUP_RIGHTARM then
            sound_path = 'vo/npc/'..gender..'01/myarm0'..random(1, 2)..'.wav'
          elseif limb == HITGROUP_LEFTLEG or limb == HITGROUP_RIGHTLEG then
            sound_path = 'vo/npc/'..gender..'01/myleg0'..random(1, 2)..'.wav'
          elseif limb == HITGROUP_STOMACH or limb == HITGROUP_GEAR then
            sound_path = 'vo/npc/'..gender..'01/mygut0'..random(1, 2)..'.wav'
          end
        end

        if !sound_path then
          sound_path = 'vo/npc/'..gender..'01/pain0'..random(1, 9)..'.wav'
        end

        body:EmitSound(sound_path)
      end

      victim.next_sound = cur_time + 1
    end
  end
end

--- Plays a death sound for dying CCA and Overwatch players, from their body (`Player:get_body`),
-- the ragdoll of one who dies lying on the ground.
-- @param victim [Player player that died]
-- @param _inflictor [Entity entity that dealt the fatal damage]
-- @param _attacker [Entity entity responsible for the death]
function PROJECT:PlayerDeath(victim, _inflictor, _attacker)
  local faction = victim:get_faction_id()
  local body = Ragdoll and victim:get_body() or victim

  if faction == 'cca' then
    body:EmitSound('npc/metropolice/die'..random(1, 4)..'.wav')
  elseif faction == 'overwatch' then
    body:EmitSound('npc/combine_soldier/die'..random(1, 3)..'.wav')
  end
end

--- Shows the members of the Overwatch faction as an Overwatch soldier in the local OOC chat,
-- so that the line does not give away which soldier wrote it.
-- @param actor [Player player who writes]
-- @return [String the `faction.combine.overwatch.ooc_name` phrase for the Overwatch faction,
--   nil for everyone else]
function PROJECT:GetPlayerOOCName(actor)
  if actor:get_faction_id() == 'overwatch' then
    return t'faction.combine.overwatch.ooc_name'
  end
end

--- Makes badly hurt human players moan from their body (`Player:get_body`), more often the lower
-- their health is, unless they are members of the Civil Protection, who wear a mask.
-- @param actor [Player player being checked]
function PROJECT:PlayerOneSecond(actor)
  if !actor:Alive() or !actor:is_human() or actor:get_faction_id() == 'cca' then return end

  local health = actor:Health()

  if health < 50 then
    local cur_time = CurTime()

    if !actor.next_moan or actor.next_moan <= cur_time then
      local body = Ragdoll and actor:get_body() or actor

      body:EmitSound('vo/npc/'..actor:get_gender()..'01/moan0'..random(1, 5)..'.wav')

      actor.next_moan = cur_time + math.max(health, 15)
    end
  end
end

--- Opens combine doors for players carrying a CP card or a CP officer card. Other doors are
-- left to the Doors plugin, whichever card the player carries.
-- @param activator [Player player using the door]
-- @param entity [Entity door being used]
function PROJECT:PlayerUseDoor(activator, entity)
  if !entity:is_combine_door() then return end

  if activator:has_cp_card() then
    entity:Fire('Open')
  end
end

--- Makes every combine door require the CP officer card to lock and unlock it. Runs once per
-- map, when the Doors plugin has loaded the doors of a map that has none stored, and not when
-- the data load has failed.
function PROJECT:InitialDoorsLoad()
  for _k, v in ents.Iterator() do
    if v:is_combine_door() then
      v.conditions = { {
        id = 'has_item',
        childs = {},
        data = {
          item_id  = 'generic.card_cp_officer',
          operator = 'equal'
        }
      } }
    end
  end
end
