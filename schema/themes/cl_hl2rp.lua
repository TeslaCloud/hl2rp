--- The theme of the schema: the factory theme of Flux with blue accents, the main menu with a
-- bottom centered sidebar, the schema logo banner and the menu music, the translucent chatbox,
-- the character menus and thin bars.

local math_scale = math.scale
const math_max = math.max
local text_size = util.text_size
local get_font = Theme.get_font
local logo_color = Color(255, 255, 255)
local menu_texts = {}
const rounded_box = Shadow.rounded_box
const main_menu_blur = { fill = false, blur = 12 }
const bar_outline = { fill = false, border = 1 }

THEME.author = 'TeslaCloud Studios'
THEME.id = 'hl2rp'
THEME.parent = 'factory'

--- Sets the blue accent colors, the bottom centered main menu sidebar, the menu music, logo and bar font.
function THEME:on_loaded()
  local scrw, scrh = ScrW(), ScrH()
  local accent_color = Color(58, 87, 167)

  self:set_color('accent', accent_color)
  self:set_color('accent_dark', accent_color:darken(20))
  self:set_color('accent_light', accent_color:lighten(20))
  self:set_color('menu_background', Color(0, 0, 0, 100))
  self:set_color('menu_banner', self:get_color('menu_background'):lighten(40))

  self:set_option('menu_sidebar_width', scrw * 0.25)
  self:set_option('menu_sidebar_x', scrw * 0.5)
  self:set_option('menu_sidebar_y', scrh * 0.25 * 3)
  self:set_option('menu_sidebar_logo_space', 0)
  self:set_option('menu_sidebar_height', scrh * 0.25)
  self:set_option('menu_sidebar_button_centered', true)
  self:set_option('menu_sidebar_button_offset_x', 0)
  self:set_option('bar_height', 7)

  self:set_sound('menu_music', 'sound/teslacloud/triage_at_dawn.mp3')
  self:set_sound('button_click_success_sound', 'garrysmod/ui_click.wav')
  self:set_sound('button_click_danger_sound', 'buttons/button8.wav')

  self:set_material('schema_logo', 'materials/flux/hl2rp/logo.png')

  self:set_font('text_bar', self:get_font('main_font'), math_max(math_scale(14), 14), { weight = 600 })
end

--- Draws a translucent background behind the chatbox messages.
-- @param panel [Panel chatbox panel]
-- @param width [Number width of the panel]
-- @param height [Number height of the panel]
function THEME:PaintChatboxBackground(panel, width, height)
  DisableClipping(true)
    rounded_box(0, -math_scale(8), width, height - panel.text_entry:GetTall(), self:get_color('menu_background'))
  DisableClipping(false)
end

--- Draws the blurred main menu with the schema logo banner, description, author, schema title
-- and Flux version. The texts are built again only when the language changes.
-- @param panel [Panel main menu panel]
-- @param width [Number width of the panel]
-- @param height [Number height of the panel]
function THEME:PaintMainMenu(panel, width, height)
  if !menu_texts.title or menu_texts.lang != Flux.Lang.current then
    menu_texts.lang = Flux.Lang.current
    menu_texts.title = SCHEMA:get_name()..' '..(SCHEMA.version or 'UNKNOWN')
    menu_texts.desc = SCHEMA:get_description()
    menu_texts.author = t('ui.main_menu.developed_by', { author = SCHEMA:get_author() })
    menu_texts.version = 'Flux '..(GAMEMODE.version or 'UNKNOWN')
  end

  local title, desc, author, version = menu_texts.title, menu_texts.desc, menu_texts.author, menu_texts.version
  local logo = self:get_material('schema_logo')
  local font = self:get_font('main_menu_titles')
  local text_color = self:get_color('schema_text')
  local title_w, title_h = text_size(title, font)
  local _desc_w, desc_h = text_size(desc, font)
  local author_w, author_h = text_size(author, font)
  local _version_w, version_h = text_size(version, font)
  local logo_offset = panel.schema_logo_offset or math_scale(450)
  local bar_height = math_scale(128)
  local padding = math_scale(16)
  local text_padding = math_scale(8)

  rounded_box(0, 0, width, height, color_white, 0, main_menu_blur)

  surface.SetDrawColor(self:get_color('menu_banner'))
  surface.DrawRect(0, logo_offset, width, bar_height)

  if logo then
    draw.textured_rect(
      logo,
      width * 0.5 - math_scale(200),
      logo_offset + padding,
      math_scale(400),
      math_scale(96),
      logo_color
    )
  end

  draw.SimpleText(
    desc,
    font,
    padding,
    logo_offset + bar_height - desc_h - text_padding,
    text_color
  )
  draw.SimpleText(
    author,
    font,
    width - author_w - padding,
    logo_offset + bar_height - author_h - text_padding,
    text_color
  )
  draw.SimpleText(
    title,
    font,
    width - title_w - text_padding,
    logo_offset + height - title_h - text_padding,
    text_color
  )
  draw.SimpleText(
    version,
    font,
    text_padding,
    logo_offset + height - version_h - text_padding,
    text_color
  )
end

--- Draws the character's name on its panel and outlines the panel of the active character.
-- @param panel [Panel character panel]
-- @param w [Number width of the panel]
-- @param h [Number height of the panel]
function THEME:PaintCharacterPanel(panel, w, h)
  if panel.char_data then
    local char_data = panel.char_data
    local font = self:get_font('main_menu_titles')
    local name_w, _name_h = text_size(char_data.name, font)

    draw.SimpleText(
      char_data.name,
      font,
      w * 0.5 - name_w * 0.5,
      math_scale(4),
      self:get_color('schema_text')
    )

    if PLAYER:get_character_id() == char_data.id then
      surface.SetDrawColor(self:get_color('accent'))
      surface.DrawOutlinedRect(0, 0, w, h)
    end
  end
end

--- Draws the character creation title.
-- @param _panel [Panel character creation panel]
-- @param w [Number width of the panel]
-- @param h [Number height of the panel]
function THEME:PaintCharacterCreationMainPanel(_panel, w, h)
  local title = t'ui.char_create.text'
  local font = get_font('main_menu_title')
  local title_w, _title_h = text_size(title, font)
  draw.SimpleText(title, font, w * 0.5 - title_w * 0.5, h * 0.125)
end

--- Draws the character loading title.
-- @param _panel [Panel character loading panel]
-- @param w [Number width of the panel]
-- @param h [Number height of the panel]
function THEME:PaintCharacterCreationLoadPanel(_panel, w, h)
  local title = t'ui.char_create.load'
  local font = get_font('main_menu_title')
  local title_w, _title_h = text_size(title, font)
  draw.SimpleText(title, font, w * 0.5 - title_w * 0.5, h * 0.125)
end

--- Draws the title of a character creation stage at the top of its panel.
-- @param panel [Panel character creation stage panel]
-- @param w [Number width of the panel]
-- @param _h [Number height of the panel]
function THEME:PaintCharacterCreationBasePanel(panel, w, _h)
  if isstring(panel.text) then
    local text = t(panel.text)
    local font = get_font('main_menu_large')
    local text_w, _text_h = text_size(text, font)
    draw.SimpleText(
      text,
      font,
      w * 0.5 - text_w * 0.5,
      0,
      Theme.get_color('text')
    )
  end
end

--- Draws the thin accent colored outline of a bar.
-- @param bar_info [Table bar position, size and values]
function THEME:PaintBarBackground(bar_info)
  local height = self:get_option('bar_height')
  local accent_color = self:get_color('accent')

  bar_outline.border_color = accent_color
  rounded_box(bar_info.x, bar_info.y + bar_info.height - height, bar_info.width, height, accent_color, 4, bar_outline)
end

--- Draws the hindered part of a bar from its right end.
-- @param bar_info [Table bar position, size and values]
function THEME:PaintBarHindrance(bar_info)
  local length = bar_info.width * (bar_info.hinder_value / bar_info.max_value)
  local bar_height = self:get_option('bar_height')
  local bar_y = bar_info.y + bar_info.height - (bar_height - 2)
  local x = bar_info.x + bar_info.width - length

  rounded_box(x, bar_y, math_max(length - 2, 0), bar_height - 4, bar_info.hinder_color, 2)
end

--- Draws the fill of a bar, showing the gap between its current and target fill in the bar color.
-- @param bar_info [Table bar position, size and values]
function THEME:PaintBarFill(bar_info)
  local bar_height = self:get_option('bar_height')
  local bar_x = bar_info.x + 2
  local bar_y = bar_info.y + bar_info.height - (bar_height - 2)
  local height = bar_height - 4
  local accent_color = self:get_color('accent')
  local real_fill_width = bar_info.real_fill_width
  local fill_width = bar_info.fill_width
  local target_width = math_max((fill_width or bar_info.width) - 4, 0)
  local real_width = math_max(real_fill_width - 4, 0)

  if real_fill_width < fill_width then
    rounded_box(bar_x, bar_y, target_width, height, bar_info.color, 2)
    rounded_box(bar_x, bar_y, real_width, height, accent_color, 2)
  elseif real_fill_width > fill_width then
    rounded_box(bar_x, bar_y, real_width, height, bar_info.color, 2)
    rounded_box(bar_x, bar_y, target_width, height, accent_color, 2)
  else
    rounded_box(bar_x, bar_y, target_width, height, accent_color, 2)
  end
end

--- Draws the bar's label and, when shown, its hindrance text at the right end.
-- @param bar_info [Table bar position, size and values]
function THEME:PaintBarTexts(bar_info)
  local font = get_font(bar_info.font)
  local accent_color = self:get_color('accent')

  draw.SimpleText(bar_info.text, font, bar_info.x, bar_info.y + bar_info.text_offset - 3, accent_color)

  if bar_info.hinder_display and bar_info.hinder_display <= bar_info.hinder_value then
    local width = bar_info.width
    local text_wide = text_size(bar_info.hinder_text, font)

    draw.SimpleText(
      bar_info.hinder_text,
      font,
      bar_info.x + width - text_wide,
      bar_info.y + bar_info.text_offset - 3,
      accent_color
    )
  end
end
