--- The Datafile window of the tab menu, `fl_data_file_panel`: a centered frame with a sidebar.

const outline_options = { fill = false, border = 2 }

local PANEL = {}

--- Sets up the centered Datafile window and its sidebar.
function PANEL:Init()
  local scrw, scrh = ScrW(), ScrH()
  local width, height = self:get_menu_size()

  self:SetTitle(t'ui.data_file.title')
  self:SetSize(width, height)
  self:SetPos(scrw * 0.5 - width * 0.5, scrh * 0.5 - height * 0.5)

  self.sidebar = vgui.Create('fl_sidebar', self)
  self.sidebar:SetSize(width * 0.2 - 8, height)
  self.sidebar:SetPos(0, 0)
  self.sidebar.Paint = function(_pnl, _w, _h) end
end

--- Draws the outlined, translucent window background.
-- @param w [Number width of the panel]
-- @param h [Number height of the panel]
function PANEL:Paint(w, h)
  local background = Theme.get_color('background')

  outline_options.border_color = background

  DisableClipping(true)
    Shadow.rounded_box(-4, -4, w + 8, h + 24, background, 0, outline_options)
  DisableClipping(false)

  Shadow.rounded_box(0, 0, w, h, Theme.with_alpha(background, 150))
end

--- Returns the scaled size of the Datafile window.
-- @return [Number width, Number height]
function PANEL:get_menu_size()
  return math.scale(1280), math.scale(900)
end

vgui.Register('fl_data_file_panel', PANEL, 'fl_base_panel')
