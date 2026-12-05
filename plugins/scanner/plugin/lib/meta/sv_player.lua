--- Server-side player extensions of the Scanner plugin: taking control of a scanner and
-- leaving it.

local player_meta = FindMetaTable('Player')

--- Puts the player in control of a scanner, viewing through it while it follows a marker the player steers.
-- The aim of the scanner starts level, in the direction the scanner faces. The player's
-- weapons are stowed for the 'scanner' reason (see `Player:stow_weapons`) until they exit the
-- scanner: stored with their clips and stripped, the reserve ammo staying on the player.
-- @param entity [NPC scanner to control]
function player_meta:control_scanner(entity)
  if self:controls_scanner() then
    self:exit_scanner()
  end

  entity:AddEntityRelationship(self, D_NU, 99)

  local marker = entity.marker or ents.Create('path_corner')
  local target_name = 'scanner_'..entity:EntIndex()
  marker:SetKeyValue('targetname', target_name)
  marker:SetPos(entity:GetPos())

  entity.target_name = target_name
  entity.marker = marker
  entity.aim_angle = Angle(0, entity:GetAngles().y, 0)
  entity.pilot = self
  entity.flashlight = false
  entity:SetKeyValue('SpotlightDisabled', 'true')
  entity:SetKeyValue('ShouldInspect', 'false')

  self.scanner = entity
  self:SetViewEntity(entity)
  self:stow_weapons('scanner')

  Cable.send(self, 'fl_scanner_update', entity)

  entity:Fire('SetDistanceOverride', 64)
  entity:Fire('SetFollowTarget', target_name)

  entity:CallOnRemove('fl_scanner_removed', function(scanner)
    if IsValid(scanner.marker) then
      scanner.marker:Remove()
    end

    if IsValid(scanner.pilot) then
      scanner.pilot:exit_scanner()
    end
  end)
end

--- Releases the player's scanner, turns its spotlight off, restores the player's view and lets
-- go of the weapons stowed when they took control (see `Player:give_back_weapons`), which the
-- player gets back with their clips and without any reserve ammo unless they have been
-- forgotten or another reason still holds them.
function player_meta:exit_scanner()
  local scanner = self.scanner

  if IsValid(scanner) then
    scanner.pilot = nil
    scanner:Fire('SetFollowTarget', scanner.target_name)

    if IsValid(scanner.flashlight) then
      scanner.flashlight:Remove()
    end

    scanner.flashlight = false
  end

  self:give_back_weapons('scanner')

  self.scanner = nil
  self:SetViewEntity(self)

  Cable.send(self, 'fl_scanner_update', nil)
end
