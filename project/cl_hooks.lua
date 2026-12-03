--- Client hooks of the project: the alpha notice of the HUD and the train horn for a player's
-- first character.

local alpha_text_color = Color(255, 0, 0, 75)

--- Draws the alpha version notice.
function PROJECT:HUDPaint()
  local w, h = ScrW(), ScrH()
  local text_offset = math.scale(90)

  local _tw, th = draw.SimpleText(
    t'ui.hud.alpha.flux_alpha',
    Theme.get_font('text_large'),
    w - 16,
    h - text_offset,
    alpha_text_color,
    TEXT_ALIGN_RIGHT
  )
  draw.SimpleText(
    t'ui.hud.alpha.subtext',
    Theme.get_font('text_normal'),
    w - 16,
    h - text_offset + th,
    alpha_text_color,
    TEXT_ALIGN_RIGHT
  )
end

--- Plays a train horn when the player creates their first character.
-- @param _char [Character created character]
function PROJECT:FirstCharacterCreated(_char)
  surface.PlaySound('ambient/alarms/train_horn2.wav')
end
