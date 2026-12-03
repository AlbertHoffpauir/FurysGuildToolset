-- Fury Night: the shared library of Fury's addons. Look (colors, fonts, window header, tabs,
-- Start here page, buttons, text boxes, hover tips, settings boxes), numbers, dates and times, chat lines,
-- the welcome line, saved settings, confirm pop-ups, "More from Fury" and this addon's place in the Fury sidebar. The same file ships in every Fury addon, so they all
-- look and behave the same. Only the six lines below differ: it hangs off that addon's own table,
-- so no Fury addon depends on another Fury addon being installed. The Fury sidebar itself comes
-- from Fury's Command Center or the older Fury's Addons Menu, both optional: without them there
-- is no sidebar, no /fury and no title-bar icons, and the addon works as before.

local A = FurysGuildToolset
local GLYPH = "FurysGuildToolset/Art/Icon.dds"   -- LIB 21: the addon's own icon
local CHAT = "Guild Toolset"   -- the name in front of this addon's chat lines
local MENU_NAME = "Fury's Guild Toolset"   -- this addon's line in the Fury addons menu
local function MenuOpen() A.Report:Show() end
local function MenuSettings() A.Settings:Open() end

local T = {}
A.Theme = T

-- The start of every control name this file makes, "FurysGuildToolset" and the like.
local ADDON_NAME = "Furys" .. (string.gsub(CHAT, " ", ""))

------------------------------------------------------------------------------
-- Palette
------------------------------------------------------------------------------
T.VOID   = ZO_ColorDef:New("07060E")   -- page, input fields
T.PANEL  = ZO_ColorDef:New("0F0E1F")   -- window background
T.STRIPE = ZO_ColorDef:New("16142C")   -- every other row
T.HOVER  = ZO_ColorDef:New("211D46")   -- row under the mouse
T.SELECT = ZO_ColorDef:New("2D2566")   -- active tab, chosen row
T.EDGE   = ZO_ColorDef:New("4A3D99")   -- frame and dividers
T.GLOW   = ZO_ColorDef:New("1E1A44")   -- top of the title bar
T.VIOLET = ZO_ColorDef:New("A08CFF")   -- accent
T.BLUE   = ZO_ColorDef:New("5CC2FF")   -- column headers
T.TEXT   = ZO_ColorDef:New("ECEAF8")   -- body text
T.SUB    = ZO_ColorDef:New("B4B0D8")   -- secondary text
T.MUTED  = ZO_ColorDef:New("8A86B0")   -- hints, notes
T.GOOD   = ZO_ColorDef:New("5EE6A0")   -- fine, done
T.WARN   = ZO_ColorDef:New("FFC857")   -- close to a limit
T.ORANGE = ZO_ColorDef:New("FFA45C")   -- past a limit, action taken (between WARN and BAD)
T.BAD    = ZO_ColorDef:New("FF6B86")   -- over a limit, failed
T.GOLD   = ZO_ColorDef:New("F2C94C")   -- gold amounts only

T.TAG = "|cA08CFF"                     -- chat prefix color

-- The same colors as plain { r, g, b } lists, for code that keeps its colors that way.
T.RGB = {}
for _, key in ipairs({ "VOID", "PANEL", "STRIPE", "HOVER", "SELECT", "EDGE", "GLOW", "VIOLET", "BLUE",
                       "TEXT", "SUB", "MUTED", "GOOD", "WARN", "ORANGE", "BAD", "GOLD" }) do
    local r, g, b = T[key]:UnpackRGB()
    T.RGB[key] = { r, g, b }
end

------------------------------------------------------------------------------
-- Which version of this shared file an addon carries. Raise it with every change to the file,
-- then copy the file into every addon.
------------------------------------------------------------------------------
T.LIB = 23

------------------------------------------------------------------------------
-- Chat: every line an addon prints starts with its name in violet, "[Guild Toolset] text".
------------------------------------------------------------------------------
-- A line under another name (the Guild Crier inside the Guild Toolset).
function T.ChatAs(name, text)
    CHAT_ROUTER:AddSystemMessage(T.TAG .. "[" .. name .. "]|r " .. text)
end

function T.Chat(text)
    T.ChatAs(CHAT, text)
end

-- The one-time welcome line. `saved` is the addon's saved table and `field` the flag in it that
-- remembers the line was shown. Returns true the one time it prints.
function T.Welcome(saved, field, text)
    if saved[field] then return false end
    saved[field] = true
    T.Chat(text)
    return true
end

-- Saved settings, the standard way: call it in the addon's EVENT_ADD_ON_LOADED (never before) with
-- the name from the manifest's ## SavedVariables line. One set for the whole PC, as before.
-- Builds up to November 2026 kept their settings at the top of the file: they are moved into
-- place the first time, so nothing is lost. The second result is true on a brand-new install.
function T.SavedVars(svName)
    local old = _G[svName]
    local newInstall = old == nil or next(old) == nil
    local saved = ZO_SavedVars:NewAccountWide(svName, 1, nil, nil, nil, "$AllAccounts")
    if old then
        for key, value in pairs(old) do
            if key ~= "Default" then
                if key == "version" then saved.dataVersion = value else saved[key] = value end
                old[key] = nil
            end
        end
    end
    T.saved = saved
    return saved, newInstall
end

-- For an addon that makes its saved settings another way: hands them to this file, which keeps
-- the "Command Center isn't installed" panel's "Don't show again" in them (LIB 19).
function T.UseSaved(saved)
    T.saved = saved
end

------------------------------------------------------------------------------
-- Confirm pop-up: a title, a text, a button that does it and Cancel. Nothing that reloads the
-- UI, logs out or can't be undone runs without one. `yes` is the text on the first button
-- (default "Confirm"); onNo is optional and runs on Cancel. LIB 21: drawn in Fury Night colors,
-- Enter answers yes and Esc cancels; kind "danger" paints the yes button red (kick, delete).
-- In gamepad mode the game's own pop-up is used, as before.
------------------------------------------------------------------------------
local confirmNames, confirmCount = {}, 0
local CONFIRM_PREFIX = "FURY_" .. string.upper((string.gsub(CHAT, " ", ""))) .. "_CONFIRM"
local CONFIRM_W, CONFIRM_PAD = 460, 20

local function ConfirmYes(dialog)
    dialog.data.onYes()
end
local function ConfirmNo(dialog)
    if dialog.data.onNo then dialog.data.onNo() end
end

local function GameConfirm(title, text, yes, onYes, onNo)
    local name = confirmNames[yes]
    if not name then
        -- one dialog per button text, made the first time it is needed
        confirmCount = confirmCount + 1
        name = CONFIRM_PREFIX .. confirmCount
        confirmNames[yes] = name
        ZO_Dialogs_RegisterCustomDialog(name, {
            gamepadInfo = { dialogType = GAMEPAD_DIALOGS.BASIC },
            title = { text = "<<1>>" },
            mainText = { text = "<<1>>" },
            buttons = {
                { text = yes, callback = ConfirmYes },
                { text = SI_DIALOG_CANCEL, callback = ConfirmNo },
            },
        })
    end
    ZO_Dialogs_ShowDialog(name, { onYes = onYes, onNo = onNo }, {
        titleParams = { title },
        mainTextParams = { text },
    })
end

local confirm   -- the window, made the first time it is needed

local function ConfirmAnswer(isYes)
    local job = confirm.job
    confirm.job = nil
    confirm.win:SetHidden(true)
    T.HideTip()
    if not job then return end
    if isYes then job.onYes() elseif job.onNo then job.onNo() end
end

local function ConfirmWindow()
    if confirm then return confirm end
    local name = ADDON_NAME .. "FuryConfirm"
    local win = WINDOW_MANAGER:CreateTopLevelWindow(name)
    win:SetDrawTier(DT_HIGH)
    win:SetDrawLayer(DL_OVERLAY)
    win:SetMouseEnabled(true)
    win:SetClampedToScreen(true)
    win:SetWidth(CONFIRM_W)
    win:SetAnchor(CENTER, GuiRoot, CENTER, 0, -80)
    win:SetHidden(true)
    local edge = T.Rect(name .. "Edge", win, T.EDGE, DL_BACKGROUND, 0)
    edge:SetAnchorFill(win)
    local fill = T.Rect(name .. "Fill", win, T.PANEL, DL_BACKGROUND, 1)
    fill:SetAnchor(TOPLEFT, win, TOPLEFT, 1, 1)
    fill:SetAnchor(BOTTOMRIGHT, win, BOTTOMRIGHT, -1, -1)
    local line = T.Rect(name .. "Line", win, T.VIOLET, DL_BACKGROUND, 2)
    line:SetAnchor(TOPLEFT, win, TOPLEFT, 1, 1)
    line:SetAnchor(TOPRIGHT, win, TOPRIGHT, -1, 1)
    line:SetHeight(2)

    local title = WINDOW_MANAGER:CreateControl(name .. "Title", win, CT_LABEL)
    title:SetFont(T.FONT_SECTION)
    title:SetWidth(CONFIRM_W - 2 * CONFIRM_PAD)
    T.Paint(title, T.TEXT)
    title:SetAnchor(TOPLEFT, win, TOPLEFT, CONFIRM_PAD, 16)
    local text = WINDOW_MANAGER:CreateControl(name .. "Text", win, CT_LABEL)
    text:SetFont(T.FONT_BODY)
    text:SetWidth(CONFIRM_W - 2 * CONFIRM_PAD)
    T.Paint(text, T.SUB)
    text:SetAnchor(TOPLEFT, title, BOTTOMLEFT, 0, 10)

    local yes = T.Button(name .. "Yes", win, "", function() ConfirmAnswer(true) end, "Do it (Enter)", "main")
    yes:SetDimensions(150, 30)
    yes:SetAnchor(BOTTOMRIGHT, win, BOTTOMRIGHT, -CONFIRM_PAD, -16)
    local no = T.Button(name .. "No", win, GetString(SI_DIALOG_CANCEL), function() ConfirmAnswer(false) end,
        "Cancel and change nothing (Esc)")
    no:SetDimensions(120, 30)
    no:SetAnchor(RIGHT, yes, LEFT, -10, 0)

    -- Enter and Esc: an invisible text box holds the keyboard while the pop-up is open.
    local keys = WINDOW_MANAGER:CreateControl(name .. "Keys", win, CT_EDITBOX)
    keys:SetFont(T.FONT_BODY)
    keys:SetDimensions(1, 1)
    keys:SetAlpha(0)
    keys:SetAnchor(TOPLEFT, win, TOPLEFT, 0, 0)
    keys:SetHandler("OnEnter", function() ConfirmAnswer(true) end)
    keys:SetHandler("OnEscape", function() ConfirmAnswer(false) end)
    keys:SetHandler("OnTextChanged", function(self) if self:GetText() ~= "" then self:SetText("") end end)
    win:SetHandler("OnMouseUp", function() keys:TakeFocus() end)

    confirm = { win = win, title = title, text = text, yes = yes, keys = keys }
    T.FadeIn(win)
    return confirm
end

function T.Confirm(title, text, yes, onYes, onNo, kind)
    yes = yes or GetString(SI_DIALOG_CONFIRM)
    if IsInGamepadPreferredMode() then
        GameConfirm(title, text, yes, onYes, onNo)
        return
    end
    local c = ConfirmWindow()
    if c.job and c.job.onNo then c.job.onNo() end   -- a newer question replaces an open one
    c.job = { onYes = onYes, onNo = onNo }
    c.title:SetText(title)
    c.text:SetText(text)
    c.yes:SetText(yes)
    T.SkinButton(c.yes, kind == "danger" and "danger" or "main")
    c.win:SetHeight(16 + c.title:GetTextHeight() + 10 + c.text:GetTextHeight() + 22 + 30 + 16)
    if not IsGameCameraUIModeActive() then SetGameCameraUIMode(true) end
    c.win:SetHidden(false)
    c.keys:TakeFocus()
end

------------------------------------------------------------------------------
-- Fonts (ESO's own faces only)
------------------------------------------------------------------------------
T.FONT_TITLE   = "$(ANTIQUE_FONT)|26|soft-shadow-thick"
T.FONT_SECTION = "$(ANTIQUE_FONT)|22|soft-shadow-thick"
T.FONT_FLOAT   = "$(ANTIQUE_FONT)|22|outline"          -- text drawn over the game world
T.FONT_HEADER  = "$(BOLD_FONT)|15|soft-shadow-thin"
T.FONT_BODY    = "ZoFontGame"
T.FONT_NUMBER  = "ZoFontWinH2"
T.FONT_BOLD    = "ZoFontGameBold"
T.FONT_SMALL   = "ZoFontGameSmall"                      -- notes, hover tips
T.FONT_ALERT   = "$(ANTIQUE_FONT)|40|outline"          -- the one big line of an alert

local TITLE_BAR_SMALL = 36   -- small windows (pickers, export, pop-ups)

local TITLE_BAR = 46   -- height of the glow behind the title; the accent line sits under it

------------------------------------------------------------------------------
-- Helpers
------------------------------------------------------------------------------
local function Paint(control, color)
    control:SetColor(color:UnpackRGBA())
end
T.Paint = Paint

-- Plain colored rectangle (a texture with no file draws as a solid block).
function T.Rect(name, parent, color, layer, level)
    local t = WINDOW_MANAGER:CreateControl(name, parent, CT_TEXTURE)
    t:SetDrawLayer(layer or DL_BACKGROUND)
    t:SetDrawLevel(level or 1)
    Paint(t, color)
    return t
end

-- Vertical fade from one color to another on a texture.
function T.Fade(texture, top, bottom)
    local r1, g1, b1, a1 = top:UnpackRGBA()
    local r2, g2, b2, a2 = bottom:UnpackRGBA()
    texture:SetColor(1, 1, 1, 1)
    texture:SetVertexColors(VERTEX_POINTS_TOPLEFT, r1, g1, b1, a1)
    texture:SetVertexColors(VERTEX_POINTS_TOPRIGHT, r1, g1, b1, a1)
    texture:SetVertexColors(VERTEX_POINTS_BOTTOMLEFT, r2, g2, b2, a2)
    texture:SetVertexColors(VERTEX_POINTS_BOTTOMRIGHT, r2, g2, b2, a2)
end

------------------------------------------------------------------------------
-- Buttons (LIB 21): flat Fury Night buttons in place of the game's stone ones. kind:
--   "normal"  dark with an indigo edge, lavender text (most buttons)
--   "main"    violet with dark text (the one thing a window is for: Yes, Start, Send)
--   "danger"  dark red edge and text (kick, delete, blacklist)
-- They light up under the mouse. Works on any CT_BUTTON with text, ZO_DefaultButton included.
------------------------------------------------------------------------------
T.BUTTON = {
    normal = { fill = T.STRIPE, fillOn = T.HOVER, edge = T.EDGE, edgeOn = T.VIOLET, text = T.SUB, textOn = T.TEXT },
    main   = { fill = T.VIOLET, fillOn = ZO_ColorDef:New("B9A9FF"), edge = T.VIOLET, edgeOn = ZO_ColorDef:New("CFC3FF"),
               text = T.PANEL, textOn = T.VOID },
    danger = { fill = ZO_ColorDef:New("1F0F1C"), fillOn = ZO_ColorDef:New("33152A"), edge = ZO_ColorDef:New("7A3346"),
               edgeOn = T.BAD, text = T.BAD, textOn = ZO_ColorDef:New("FFA3B5") },
}

local function LightButton(button, on)
    local skin = button.furySkin
    if not skin then return end
    local style = skin.style
    if button:GetState() == BSTATE_DISABLED then on = false end
    skin.fill:SetColor((on and style.fillOn or style.fill):UnpackRGBA())
    skin.edge:SetColor((on and style.edgeOn or style.edge):UnpackRGBA())
end
T.LightButton = LightButton

function T.SkinButton(button, kind)
    local style = T.BUTTON[kind or "normal"] or T.BUTTON.normal
    local skin = button.furySkin
    if not skin then
        button:SetNormalTexture("")
        button:SetPressedTexture("")
        button:SetMouseOverTexture("")
        button:SetDisabledTexture("")
        button:SetDisabledPressedTexture("")
        local name = button:GetName()
        local edge = T.Rect(name .. "FuryEdge", button, style.edge, DL_CONTROLS, 3)
        edge:SetAnchorFill(button)
        local fill = T.Rect(name .. "FuryFill", button, style.fill, DL_CONTROLS, 4)
        fill:SetAnchor(TOPLEFT, button, TOPLEFT, 1, 1)
        fill:SetAnchor(BOTTOMRIGHT, button, BOTTOMRIGHT, -1, -1)
        skin = { edge = edge, fill = fill }
        button.furySkin = skin
        -- Under a name of their own, so the button's other handlers (its tip) stay as they are.
        button:SetHandler("OnMouseEnter", function(self) LightButton(self, true) end, "FuryNight")
        button:SetHandler("OnMouseExit", function(self) LightButton(self, false) end, "FuryNight")
    end
    skin.style = style
    button:SetDrawLayer(DL_CONTROLS)
    button:SetDrawLevel(5)
    button:SetNormalFontColor(style.text:UnpackRGBA())
    button:SetMouseOverFontColor(style.textOn:UnpackRGBA())
    button:SetPressedFontColor(style.textOn:UnpackRGBA())
    button:SetDisabledFontColor(T.MUTED:UnpackRGBA())
    button:SetDisabledPressedFontColor(T.MUTED:UnpackRGBA())
    LightButton(button, false)
    return button
end

-- A new button: name, parent, text, what a click does, its hover tip and its kind.
function T.Button(name, parent, text, onClick, tip, kind)
    local button = WINDOW_MANAGER:CreateControlFromVirtual(name, parent, "ZO_DefaultButton")
    button:SetDimensions(140, 28)
    button:SetText(text)
    button:SetHandler("OnClicked", onClick)
    T.SkinButton(button, kind)
    if tip then T.Tip(button, tip) end
    return button
end

------------------------------------------------------------------------------
-- Text boxes (LIB 21): every box looks the same, a near-black field with an indigo edge that
-- turns violet while you type in it. `backdrop` is the box's ZO_EditBackdrop, `edit` the
-- text box inside it (optional), `edgeColor` an edge color of its own (optional).
------------------------------------------------------------------------------
function T.SkinEdit(backdrop, edit, edgeColor)
    local skin = backdrop.furyEdit
    if not skin then
        -- LIB 23: the game's own frame is a soft picture that is wider than the box and ran into
        -- the text. It is made see-through, and a flat field with a 1 pixel edge is drawn instead.
        backdrop:SetCenterColor(0, 0, 0, 0)
        backdrop:SetEdgeColor(0, 0, 0, 0)
        local name = backdrop:GetName()
        local level = backdrop:GetDrawLevel()
        local edge = T.Rect(name .. "FuryEdge", backdrop, T.EDGE, DL_CONTROLS, level + 1)
        edge:SetAnchorFill(backdrop)
        local fill = T.Rect(name .. "FuryFill", backdrop, T.VOID, DL_CONTROLS, level + 2)
        fill:SetAnchor(TOPLEFT, backdrop, TOPLEFT, 1, 1)
        fill:SetAnchor(BOTTOMRIGHT, backdrop, BOTTOMRIGHT, -1, -1)
        skin = { edge = edge, level = level }
        backdrop.furyEdit = skin
    end
    skin.rest = edgeColor or T.EDGE   -- the edge while you are not typing in it
    skin.edge:SetColor(skin.rest:UnpackRGBA())
    if not edit or edit.furySkin then return end
    edit.furySkin = true
    edit:SetColor(T.TEXT:UnpackRGBA())
    edit:SetDrawLayer(DL_CONTROLS)
    edit:SetDrawLevel(skin.level + 3)
    -- Room between the edge and the text: at least 8 pixels left and right.
    local ok1, point1, to1, toPoint1, x1, y1 = edit:GetAnchor(0)
    local ok2, point2, to2, toPoint2, x2, y2 = edit:GetAnchor(1)
    if ok1 and ok2 and to1 == backdrop and to2 == backdrop then
        edit:ClearAnchors()
        edit:SetAnchor(point1, backdrop, toPoint1, math.max(x1, 8), y1)
        edit:SetAnchor(point2, backdrop, toPoint2, math.min(x2, -8), y2)
    end
    edit:SetHandler("OnFocusGained", function() skin.edge:SetColor(T.VIOLET:UnpackRGBA()) end, "FuryNight")
    edit:SetHandler("OnFocusLost", function() skin.edge:SetColor(skin.rest:UnpackRGBA()) end, "FuryNight")
end

------------------------------------------------------------------------------
-- A whole window at once (LIB 22): every text button under `control` gets the Fury Night look
-- and every text box its dark field, for windows whose buttons are made in XML. Buttons with no
-- text (close, gear, check boxes) and tabs are left alone. `kinds` is optional:
-- { [button] = "main" or "danger" } for the buttons that aren't "normal".
------------------------------------------------------------------------------
function T.SkinAll(control, kinds)
    for i = 1, control:GetNumChildren() do
        local child = control:GetChild(i)
        local kind = child:GetType()
        if kind == CT_BUTTON then
            local label = child:GetLabelControl()
            if label and not child.furyLine and not child.furySkin and (label:GetText() or "") ~= "" then
                T.SkinButton(child, kinds and kinds[child])
            end
        elseif kind == CT_BACKDROP then
            local edit
            for j = 1, child:GetNumChildren() do
                local inner = child:GetChild(j)
                if inner:GetType() == CT_EDITBOX then edit = inner end
            end
            if edit then T.SkinEdit(child, edit) else T.SkinAll(child, kinds) end
        elseif kind == CT_CONTROL or kind == CT_SCROLL then
            T.SkinAll(child, kinds)
        end
    end
end

------------------------------------------------------------------------------
-- Windows fade in over 0.12 seconds when they open (LIB 21). Closing stays instant.
------------------------------------------------------------------------------
T.FADE_MS = 120

function T.FadeIn(win)
    if win.furyFade then return end
    local timeline = ANIMATION_MANAGER:CreateTimeline()
    local fade = timeline:InsertAnimation(ANIMATION_ALPHA, win, 0)
    fade:SetAlphaValues(0, 1)
    fade:SetDuration(T.FADE_MS)
    win.furyFade = timeline
    win:SetHandler("OnEffectivelyShown", function() timeline:PlayFromStart() end, "FuryNight")
end

------------------------------------------------------------------------------
-- "Nothing here yet" (LIB 21): the addon's glyph, a line of text and an optional button, in the
-- middle of an empty list. T.ShowEmpty(empty, text) shows it with that text, nil hides it.
------------------------------------------------------------------------------
function T.EmptyState(name, parent, buttonText, onClick, tip)
    local empty = WINDOW_MANAGER:CreateControl(name, parent, CT_CONTROL)
    empty:SetDimensions(420, 160)
    empty:SetAnchor(CENTER, parent, CENTER, 0, -20)
    empty:SetHidden(true)
    local glyph = WINDOW_MANAGER:CreateControl(name .. "Glyph", empty, CT_TEXTURE)
    glyph:SetTexture(GLYPH)
    glyph:SetDimensions(64, 64)
    glyph:SetAnchor(TOP, empty, TOP, 0, 0)
    Paint(glyph, T.VIOLET)
    glyph:SetAlpha(0.5)
    local label = WINDOW_MANAGER:CreateControl(name .. "Text", empty, CT_LABEL)
    label:SetFont(T.FONT_BODY)
    label:SetWidth(420)
    label:SetHorizontalAlignment(TEXT_ALIGN_CENTER)
    Paint(label, T.SUB)
    label:SetAnchor(TOP, glyph, BOTTOM, 0, 10)
    empty.label = label
    if buttonText then
        local button = T.Button(name .. "Button", empty, buttonText, onClick, tip, "main")
        button:SetDimensions(180, 30)
        button:SetAnchor(TOP, label, BOTTOM, 0, 14)
        empty.button = button
    end
    return empty
end

function T.ShowEmpty(empty, text)
    empty:SetHidden(not text)
    if text then empty.label:SetText(text) end
end

------------------------------------------------------------------------------
-- Window frame: opaque indigo-edged panel, title glow, accent line, glyph, Prose Antique title.
-- Call once after the XML is loaded. Options (all optional):
--   bg     name of the Backdrop child (default "Bg")
--   title  name of the title Label child (default "Title")
--   bar    height of the title area, where the violet line goes (default 46)
--   center true for a centered title (no glyph, title stays where the XML put it)
--   font   title font (default T.FONT_TITLE)
--   plain  true for colors and title font only: no glow, line or glyph (alerts and dialogs)
--   small  true for a small window: a lower title bar, smaller title and glyph (LIB 21)
--   still  true for no fade when it opens (LIB 21)
------------------------------------------------------------------------------
function T.Window(win, opts)
    opts = opts or {}
    local bar = opts.bar or (opts.small and TITLE_BAR_SMALL or TITLE_BAR)
    if not opts.still then T.FadeIn(win) end

    local bg = win:GetNamedChild(opts.bg or "Bg")
    bg:SetDrawLayer(DL_BACKGROUND)
    bg:SetDrawLevel(0)
    bg:SetAlpha(1)
    bg:SetCenterColor(T.PANEL:UnpackRGBA())
    bg:SetEdgeColor(T.EDGE:UnpackRGBA())

    local title = win:GetNamedChild(opts.title or "Title")
    title:SetFont(opts.font or (opts.small and T.FONT_SECTION or T.FONT_TITLE))
    if opts.plain then return end
    Paint(title, T.TEXT)

    local glow = T.Rect("$(parent)ThemeGlow", win, T.GLOW, DL_BACKGROUND, 1)
    glow:SetAnchor(TOPLEFT, win, TOPLEFT, 2, 2)
    glow:SetAnchor(BOTTOMRIGHT, win, TOPRIGHT, -2, bar)
    T.Fade(glow, T.GLOW, T.PANEL)

    local line = T.Rect("$(parent)ThemeLine", win, T.VIOLET, DL_BACKGROUND, 2)
    line:SetAnchor(TOPLEFT, win, TOPLEFT, 2, bar)
    line:SetAnchor(BOTTOMRIGHT, win, TOPRIGHT, -2, bar + 2)

    if opts.center then return end

    local glyph = WINDOW_MANAGER:CreateControl("$(parent)ThemeGlyph", win, CT_TEXTURE)
    glyph:SetTexture(GLYPH)
    if opts.small then
        glyph:SetDimensions(26, 26)
        glyph:SetAnchor(TOPLEFT, win, TOPLEFT, 10, 6)
    else
        glyph:SetDimensions(34, 34)
        glyph:SetAnchor(TOPLEFT, win, TOPLEFT, 12, 7)
    end
    Paint(glyph, T.VIOLET)

    title:ClearAnchors()
    title:SetAnchor(LEFT, glyph, RIGHT, 6, 1)
end

-- Show or hide a row's hover highlight (a child texture named Highlight).
function T.RowHover(row, on)
    row:GetNamedChild("Highlight"):SetHidden(not on)
end

------------------------------------------------------------------------------
-- The same window header in every Fury addon, as in the Guild Toolset:
--   [glyph] Title  v1.2.3  [Start here]  . . .  [search]  [gear]  [X]
-- The version sits right after the title in muted violet, Start here right after the version,
-- the settings gear left of the close button, and every one of them has a hover tip.
------------------------------------------------------------------------------
T.VERSION_COLOR = "|c8A86B0"

T.FONT_VERSION = "$(MEDIUM_FONT)|13|soft-shadow-thin"

-- "Fury's Something  v1.2.3" in one text, the version muted (for places without a title bar).
function T.TitleText(text, version)
    return text .. "  " .. T.VERSION_COLOR .. "v" .. version .. "|r"
end

-- Sets a window's title, with its version in small print right after it (a label of its own,
-- `<window>FuryVersion`, sitting on the title's baseline). `name` is the Title label's child
-- name (default "Title").
function T.SetTitle(win, text, version, name)
    local label = win:GetNamedChild(name or "Title")
    local info = win.furyTitle
    if not info then
        local small = WINDOW_MANAGER:CreateControl(win:GetName() .. "FuryVersion", win, CT_LABEL)
        small:SetFont(T.FONT_VERSION)
        small:SetAnchor(BOTTOMLEFT, label, BOTTOMRIGHT, 8, -5)
        info = { versionLabel = small }
        win.furyTitle = info
    end
    info.label, info.text, info.version = label, text, version
    label:SetText(text)
    info.versionLabel:SetText(T.VERSION_COLOR .. "v" .. version .. "|r")
end

------------------------------------------------------------------------------
-- Hover tips (LIB 21): our own tip box in Fury Night colors (dark, indigo edge, violet line on
-- top) in place of the game's. Shown above the control, or below it when there is no room.
-- `text` is a text, or { title = "...", text = "..." } for a tip with a heading.
------------------------------------------------------------------------------
local TIP_MAX, TIP_PAD = 340, 10
local tip, tipOwner

local function TipBox()
    if tip then return tip end
    local name = ADDON_NAME .. "FuryTip"
    local win = WINDOW_MANAGER:CreateTopLevelWindow(name)
    win:SetDrawTier(DT_HIGH)
    win:SetDrawLayer(DL_OVERLAY)
    win:SetDrawLevel(10)
    win:SetMouseEnabled(false)
    win:SetClampedToScreen(true)
    win:SetHidden(true)
    local edge = T.Rect(name .. "Edge", win, T.EDGE, DL_OVERLAY, 10)
    edge:SetAnchorFill(win)
    local fill = T.Rect(name .. "Fill", win, T.VOID, DL_OVERLAY, 11)
    fill:SetAnchor(TOPLEFT, win, TOPLEFT, 1, 1)
    fill:SetAnchor(BOTTOMRIGHT, win, BOTTOMRIGHT, -1, -1)
    fill:SetAlpha(0.97)
    local line = T.Rect(name .. "Line", win, T.VIOLET, DL_OVERLAY, 12)
    line:SetAnchor(TOPLEFT, win, TOPLEFT, 1, 1)
    line:SetAnchor(TOPRIGHT, win, TOPRIGHT, -1, 1)
    line:SetHeight(2)
    local title = WINDOW_MANAGER:CreateControl(name .. "Title", win, CT_LABEL)
    title:SetFont(T.FONT_HEADER)
    title:SetDrawLayer(DL_OVERLAY)
    title:SetDrawLevel(13)
    Paint(title, T.VIOLET)
    title:SetAnchor(TOPLEFT, win, TOPLEFT, TIP_PAD + 2, TIP_PAD)
    local body = WINDOW_MANAGER:CreateControl(name .. "Text", win, CT_LABEL)
    body:SetFont("ZoFontGameSmall")
    body:SetDrawLayer(DL_OVERLAY)
    body:SetDrawLevel(13)
    Paint(body, T.TEXT)
    tip = { win = win, title = title, body = body }
    -- A tip never outlives what it belongs to: when that control goes away (its window closed,
    -- the menu shut), the tip goes with it.
    win:SetHandler("OnUpdate", function()
        if tip.watch and tip.watch:IsHidden() then T.HideTip() end
    end)
    return tip
end

-- Fills the tip box and sizes it to its text. Returns its height.
local function FillTip(box, text)
    local heading, words = nil, text
    if type(text) == "table" then heading, words = text.title, text.text end
    local width = 0
    box.title:SetHidden(not heading)
    if heading then
        box.title:SetWidth(TIP_MAX)
        box.title:SetText(heading)
        width = box.title:GetTextWidth()
    end
    box.body:ClearAnchors()
    if heading then
        box.body:SetAnchor(TOPLEFT, box.title, BOTTOMLEFT, 0, 4)
    else
        box.body:SetAnchor(TOPLEFT, box.win, TOPLEFT, TIP_PAD + 2, TIP_PAD)
    end
    box.body:SetWidth(TIP_MAX)
    box.body:SetText(words or "")
    width = zo_min(TIP_MAX, zo_max(width, box.body:GetTextWidth()) + 2)
    box.body:SetWidth(width)
    box.title:SetWidth(width)
    local height = box.body:GetTextHeight() + 2 * TIP_PAD
    if heading then height = height + box.title:GetTextHeight() + 4 end
    box.win:SetDimensions(width + 2 * TIP_PAD + 4, height)
    return height
end

local function Own(control)
    if tipOwner and tipOwner ~= control then LightButton(tipOwner, false) end
    tipOwner = control
    if control and control.furySkin then LightButton(control, true) end
end

-- The tip at a place of your choosing: (point, relativeTo, relativePoint, x, y) as in SetAnchor.
function T.ShowTipAt(owner, text, point, relativeTo, relativePoint, x, y)
    if not text or text == "" then return end
    local box = TipBox()
    FillTip(box, text)
    box.win:ClearAnchors()
    box.win:SetAnchor(point, relativeTo, relativePoint, x or 0, y or 0)
    box.watch = owner or relativeTo
    box.win:SetHidden(false)
    Own(owner)
end

local function ShowTip(control, text)
    if not text or text == "" then return end
    local box = TipBox()
    local height = FillTip(box, text)
    box.win:ClearAnchors()
    if (control:GetTop() or 0) - height - 10 < 0 then
        box.win:SetAnchor(TOP, control, BOTTOM, 0, 6)
    else
        box.win:SetAnchor(BOTTOM, control, TOP, 0, -6)
    end
    box.watch = control
    box.win:SetHidden(false)
    Own(control)
end
local function HideTip()
    if tip then
        tip.watch = nil
        tip.win:SetHidden(true)
    end
    Own(nil)
end
T.ShowTip, T.HideTip = ShowTip, HideTip

-- A hover tip on any control. `tip` is a text, or a function that returns one when the mouse comes in.
function T.Tip(control, tip)
    control:SetHandler("OnMouseEnter", function(self)
        if type(tip) == "function" then ShowTip(self, tip()) else ShowTip(self, tip) end
    end)
    control:SetHandler("OnMouseExit", HideTip)
end

-- The close button's tip, the same words everywhere.
function T.CloseTip(button, text)
    T.Tip(button, text or "Close (Esc)")
end

-- The settings gear, left of `anchorTo` (normally the close button).
function T.Gear(win, anchorTo, onClick, tip)
    local gear = WINDOW_MANAGER:CreateControl(win:GetName() .. "Gear", win, CT_BUTTON)
    gear:SetDimensions(32, 32)
    gear:SetAnchor(RIGHT, anchorTo, LEFT, -10, 0)
    gear:SetNormalTexture("/esoui/art/chatwindow/chat_options_up.dds")
    gear:SetPressedTexture("/esoui/art/chatwindow/chat_options_down.dds")
    gear:SetMouseOverTexture("/esoui/art/chatwindow/chat_options_over.dds")
    gear:SetHandler("OnClicked", onClick)
    T.Tip(gear, tip)
    return gear
end

-- How far right of the title label the Start here button starts: past the small version.
function T.StartOffset(win)
    local info = win.furyTitle
    if not info then return 14 end
    return 8 + info.versionLabel:GetTextWidth() + 14
end

-- The Start here button, right after the title and its version.
function T.StartButton(win, onClick, tip, title)
    local start = WINDOW_MANAGER:CreateControlFromVirtual(win:GetName() .. "StartHere", win, "ZO_DefaultButton")
    start:SetDimensions(110, 28)
    start:SetAnchor(LEFT, title or win:GetNamedChild("Title"), RIGHT, T.StartOffset(win), 0)
    start:SetText("Start here")
    T.SkinButton(start)
    start:SetHandler("OnClicked", onClick)
    T.Tip(start, tip)
    return start
end

------------------------------------------------------------------------------
-- Tabs: bold lavender words, white on hover, and the tab you are on is white with a violet
-- line under it. A tab is a plain button, so SetText, SetEnabled and OnClicked work as usual;
-- call T.TabActive to mark the one you are on.
------------------------------------------------------------------------------
T.FONT_TAB = "$(BOLD_FONT)|16|soft-shadow-thin"

function T.Tab(name, parent)
    local tab = WINDOW_MANAGER:CreateControl(name, parent, CT_BUTTON)
    tab:SetFont(T.FONT_TAB)
    tab:SetNormalFontColor(T.SUB:UnpackRGBA())
    tab:SetMouseOverFontColor(T.TEXT:UnpackRGBA())
    tab:SetPressedFontColor(T.TEXT:UnpackRGBA())
    tab:SetDisabledFontColor(T.TEXT:UnpackRGBA())
    local line = T.Rect(name .. "Line", tab, T.VIOLET, DL_CONTROLS, 2)
    line:SetAnchor(BOTTOMLEFT, tab, BOTTOMLEFT, 4, 0)
    line:SetAnchor(BOTTOMRIGHT, tab, BOTTOMRIGHT, -4, 0)
    line:SetHeight(3)
    line:SetHidden(true)
    tab.furyLine = line
    return tab
end

function T.TabActive(tab, active)
    tab:SetEnabled(not active)
    tab.furyLine:SetHidden(not active)
end

-- The thin indigo line the tabs sit on.
function T.TabLine(name, tabs)
    local line = T.Rect(name, tabs:GetParent(), T.EDGE, DL_BACKGROUND, 2)
    line:SetAnchor(TOPLEFT, tabs, BOTTOMLEFT, 0, 1)
    line:SetAnchor(TOPRIGHT, tabs, BOTTOMRIGHT, 0, 1)
    line:SetHeight(1)
    return line
end

------------------------------------------------------------------------------
-- Numbers, gold, dates and times (LIB 21): the same way in every Fury addon.
--   T.Num(12345)      "12,345"
--   T.Short(1234567)  "1.23M" (below 10,000 the whole number, then 12.3k, then 1.23M)
--   T.Gold(12345)     "12,345" in gold with the gold coin after it
--   T.Time(ts)        "3:05 PM", or "15:05" when Fury's Command Center is set to a 24-hour clock
--   T.Date(ts)        "Dec 2" this year, "Dec 2, 2025" other years
--   T.DateTime(ts)    "Dec 2 3:05 PM"
--   T.Ago(ts)         "just now", "5 min ago", "3 h ago", "2 days ago", then the date
-- The clock is chosen once, in Fury's Command Center settings; without it, 12-hour.
------------------------------------------------------------------------------
T.COIN = "|t16:16:EsoUI/Art/currency/currency_gold.dds|t"

function T.Num(n)
    return ZO_CommaDelimitNumber(zo_round(n or 0))
end

function T.Short(n)
    n = n or 0
    local size = math.abs(n)
    if size < 10000 then return T.Num(n) end
    local k = zo_round(n / 100) / 10
    if math.abs(k) < 1000 then return tostring(k) .. "k" end
    return tostring(zo_round(n / 10000) / 100) .. "M"
end

function T.Gold(n, short)
    return "|cF2C94C" .. (short and T.Short(n) or T.Num(n)) .. "|r " .. T.COIN
end

-- True when the player picked a 24-hour clock in Fury's Command Center.
function T.Clock24()
    local cc = rawget(_G, "FurysCommandCenter")
    if type(cc) ~= "table" or type(cc.Clock24) ~= "function" then return false end
    return cc.Clock24() == true
end

function T.Time(ts)
    ts = ts or os.time()
    if T.Clock24() then return os.date("%H:%M", ts) end
    local hour = tonumber(os.date("%H", ts))
    local shown = hour % 12
    if shown == 0 then shown = 12 end
    return shown .. os.date(":%M", ts) .. (hour < 12 and " AM" or " PM")
end

function T.Date(ts)
    ts = ts or os.time()
    local text = os.date("%b ", ts) .. tonumber(os.date("%d", ts))
    if os.date("%Y", ts) ~= os.date("%Y") then text = text .. ", " .. os.date("%Y", ts) end
    return text
end

function T.DateTime(ts)
    return T.Date(ts) .. " " .. T.Time(ts)
end

function T.Ago(ts)
    local seconds = os.time() - (ts or 0)
    if seconds < 60 then return "just now" end
    if seconds < 3600 then return math.floor(seconds / 60) .. " min ago" end
    if seconds < 86400 then return math.floor(seconds / 3600) .. " h ago" end
    local days = math.floor(seconds / 86400)
    if days == 1 then return "1 day ago" end
    if days < 7 then return days .. " days ago" end
    return T.Date(ts)
end

------------------------------------------------------------------------------
-- Settings boxes (LIB 21, from the Guild Toolset 1.34.32): every feature sits in its own box that
-- opens and closes (a LibAddonMenu submenu, closed at first). Each header starts a box that holds
-- the controls under it, up to the next header; a header with sub = true stays inside the box as
-- a small heading. A section that already is a box stays one, and a header with no controls under
-- it stays a plain heading. What comes before the first header stays open, on top.
--   Boxes are sorted A to Z. A plain heading splits the page: boxes are sorted on each side of
--   it, never across it. fixed = true on a header or box keeps that one where it is. Pass
--   keepOrder = true when the order matters for the whole page (steps you do in order).
--   state = function() return true/false end on a header or box adds "on" or "off" to its name.
-- Only where the controls sit changes: the saved settings stay the same.
------------------------------------------------------------------------------
local BOX_TIP = "Click to open or close this box."

local function PlainName(name)
    if type(name) == "function" then name = name() end
    name = string.gsub(tostring(name or ""), "|c%x%x%x%x%x%x", "")
    name = string.gsub(name, "|r", "")
    return zo_strlower(name)
end

local function StateName(name, state)
    return function()
        local on = state()
        if on == nil then return name end
        return name .. (on and "  |c5EE6A0on|r" or "  |c8A86B0off|r")
    end
end

-- Sorts each run of boxes that sit next to each other, A to Z. Same names keep their order.
local function SortRuns(list)
    local i = 1
    while i <= #list do
        if list[i].type == "submenu" and not list[i].fixed then
            local j = i
            while list[j + 1] and list[j + 1].type == "submenu" and not list[j + 1].fixed do j = j + 1 end
            if j > i then
                local run = {}
                for k = i, j do run[#run + 1] = { option = list[k], key = PlainName(list[k].name), at = k } end
                table.sort(run, function(a, b)
                    if a.key == b.key then return a.at < b.at end
                    return a.key < b.key
                end)
                for k = i, j do list[k] = run[k - i + 1].option end
            end
            i = j + 1
        else
            i = i + 1
        end
    end
end

function T.Boxes(options, keepOrder)
    local boxed, box, header = {}, nil, nil
    local function Close()
        if box and #box.controls == 0 then boxed[#boxed] = header end
        box = nil
    end
    for _, option in ipairs(options) do
        if option.type == "header" and not option.sub then
            Close()
            header = option
            box = { type = "submenu", name = option.name, controls = {}, fixed = option.fixed,
                    tooltip = "Click to show or hide the " .. option.name .. " settings." .. (option.tip and (" " .. option.tip) or "") }
            if option.state then box.name = StateName(option.name, option.state) end
            boxed[#boxed + 1] = box
        elseif option.type == "submenu" then
            Close()
            if not option.tooltip then
                option.tooltip = (type(option.name) ~= "string" or option.name:find("|", 1, true)) and BOX_TIP
                    or ("Click to show or hide the " .. option.name .. " settings.")
            end
            if option.state then option.name = StateName(option.name, option.state) end
            boxed[#boxed + 1] = option
        elseif box then
            box.controls[#box.controls + 1] = option
        else
            boxed[#boxed + 1] = option
        end
    end
    Close()
    if not keepOrder then SortRuns(boxed) end
    return boxed
end

------------------------------------------------------------------------------
-- The settings page's own title (LIB 21): the addon's glyph in violet and its name in the same
-- Prose Antique as the windows. Call it with the panel LibAddonMenu's RegisterAddonPanel returned.
------------------------------------------------------------------------------
function T.StylePanel(panel)
    CALLBACK_MANAGER:RegisterCallback("LAM-PanelControlsCreated", function(created)
        if created ~= panel or panel.furyStyled or not panel.label then return end
        panel.furyStyled = true
        -- The title keeps the place LibAddonMenu gave it (the whole page hangs off it, so moving
        -- it pushed the boxes past the right edge); the glyph sits right after its text.
        panel.label:SetFont(T.FONT_TITLE)
        local glyph = WINDOW_MANAGER:CreateControl(panel:GetName() .. "FuryGlyph", panel, CT_TEXTURE)
        glyph:SetTexture(GLYPH)
        glyph:SetDimensions(30, 30)
        glyph:SetDrawLayer(DL_CONTROLS)
        Paint(glyph, T.VIOLET)
        glyph:SetAnchor(LEFT, panel.label, LEFT, panel.label:GetTextWidth() + 10, 0)
    end)
    -- Box names with on/off redraw when the page is refreshed (a setting changed).
    CALLBACK_MANAGER:RegisterCallback("LAM-RefreshPanel", function(refreshed)
        if refreshed ~= panel or not panel.controlsToRefresh then return end
        for _, control in ipairs(panel.controlsToRefresh) do
            local data = control.data
            if data and data.type == "submenu" and type(data.name) == "function" and control.label then
                control.label:SetText(data.name())
            end
        end
    end)
end

------------------------------------------------------------------------------
-- More from Fury: the other public Fury addons, in the same words everywhere. Shown at the end
-- of a Start here page and of the settings page; the addon you are in is left out.
------------------------------------------------------------------------------
T.MORE_TITLE = "More from Fury"
T.MORE_FOOT = "All free on ESOUI and in Minion: search for \"Fury's\"."

local MORE = {
    { global = "FurysCommandCenter", name = "Fury's Command Center", short = "Command Center",
      about = "one small strip and one page for all your Fury addons: what needs you right now, in each of them.",
      url = "https://www.esoui.com/downloads/info5131-FurysCommandCenter.html" },
    { global = "FurysGuildToolset", name = "Fury's Guild Toolset", short = "Guild Toolset",
      about = "an officer's toolkit: bank alerts, member and inactivity reports, trader week totals, raffles, event sign-ups and recruiting.",
      url = "https://www.esoui.com/downloads/info5063.html" },
    { global = "FurysCharacterTracker", name = "Fury's Character Tracker", short = "Character Tracker",
      about = "every character on one board: skill lines, crafting, research, daily writs, wallet and gear.",
      url = "https://www.esoui.com/downloads/info5078.html" },
    { global = "FurysInventoryLedger", name = "Fury's Inventory Ledger", short = "Inventory Ledger",
      about = "every item you own in one list, across all your characters, the bank and your houses, with export to Excel.",
      url = "https://www.esoui.com/downloads/info5099.html" },
    { global = "FurysAccountSync", name = "Fury's Account Sync", short = "Account Sync",
      about = "make your other accounts on this PC match your main one: settings, keybinds, addon settings and builds.",
      url = "https://www.esoui.com/downloads/info5106.html" },
    { global = "FurysQualityOfLife", name = "Fury's Quality of Life", short = "Quality of Life",
      about = "small comforts for everyday play: Select all when you deconstruct, a fishing bite alert with the right bait, a queue alert and a lock for everything you wear.",
      url = "https://www.esoui.com/downloads/info5115.html" },
    { global = "FurysTankTools", name = "Fury's Tank Tools", short = "Tank Tools",
      about = "for tanks: a warning when your target isn't taunted, a taunt list with timers, a meter and a page with your mitigation against the caps.",
      url = "https://www.esoui.com/downloads/info5134-FurysTankTools.html" },
}

-- The other addons: { name, short, about, url } each.
function T.More()
    local list = {}
    for _, entry in ipairs(MORE) do
        if _G[entry.global] ~= A then list[#list + 1] = entry end
    end
    return list
end

-- One "Name: what it does" line per addon, then where to get them.
function T.MoreLines()
    local lines = {}
    for _, entry in ipairs(T.More()) do
        lines[#lines + 1] = entry.name .. ": " .. entry.about
    end
    lines[#lines + 1] = T.MORE_FOOT
    return lines
end

-- Adds the section to the end of a LibAddonMenu options list: the lines, and a button per addon
-- that opens its ESOUI page (the game asks before it opens a web page).
function T.MoreOptions(options)
    options[#options + 1] = { type = "header", name = T.MORE_TITLE }
    options[#options + 1] = { type = "description", text = table.concat(T.MoreLines(), "\n") }
    for _, entry in ipairs(T.More()) do
        local function Open() RequestOpenUnsafeURL(entry.url) end
        options[#options + 1] = { type = "button", name = entry.short, width = "half", func = Open,
            tooltip = "Opens the ESOUI page of " .. entry.name .. " in your web browser. The game asks first." }
    end
end

------------------------------------------------------------------------------
-- Start here page: a window (from the addon's StartHere.xml) with numbered sections.
-- sections = { { title = "1. ...", lines = { "...", "..." } }, ... }
------------------------------------------------------------------------------
function T.FillStartPage(win, intro, sections)
    local child = win:GetNamedChild("Body"):GetNamedChild("ScrollChild")
    local width = win:GetWidth() - 64
    local prefix = win:GetName() .. "Line"
    local index, previous = 0, nil
    local function Add(text, font, color, gap)
        index = index + 1
        local label = WINDOW_MANAGER:GetControlByName(prefix .. index) or WINDOW_MANAGER:CreateControl(prefix .. index, child, CT_LABEL)
        label:SetWidth(width)
        label:SetFont(font)
        Paint(label, color)
        label:SetText(text)
        label:ClearAnchors()
        if previous then
            label:SetAnchor(TOPLEFT, previous, BOTTOMLEFT, 0, gap)
        else
            label:SetAnchor(TOPLEFT, child, TOPLEFT, 0, 0)
        end
        previous = label
    end
    if intro then Add(intro, "ZoFontGame", T.SUB, 0) end
    for _, section in ipairs(sections) do
        Add(section.title, T.FONT_SECTION, T.BLUE, previous and 16 or 0)
        for _, line in ipairs(section.lines) do
            Add(line, "ZoFontGame", T.TEXT, 6)
        end
    end
    Add(T.MORE_TITLE, T.FONT_SECTION, T.BLUE, 16)
    for _, line in ipairs(T.MoreLines()) do
        Add(line, "ZoFontGame", T.SUB, 6)
    end
end

-- Opens a Start here page. The first time, it is painted, filled and registered so Esc closes it.
function T.StartPage(win, intro, sections)
    if not win.furyReady then
        win.furyReady = true
        T.Window(win)
        T.CloseTip(win:GetNamedChild("Close"))
        T.FillStartPage(win, intro, sections)
        SCENE_MANAGER:RegisterTopLevel(win, false)
    end
    SCENE_MANAGER:ShowTopLevel(win)
end

------------------------------------------------------------------------------
-- Fury's Command Center (FurysCommandCenter) and the older Fury's Addons Menu (FurysAddonMenu)
-- both list the installed Fury addons. Both are optional (LIB 17/18): this addon puts itself on
-- each one that is installed, and nothing here runs when neither is. The addon's own tiles for
-- the Command Center are registered in its own file, not here.
------------------------------------------------------------------------------
local MENU_ENTRY = { name = MENU_NAME, glyph = GLYPH, open = MenuOpen, settings = MenuSettings }
if FurysCommandCenter then FurysCommandCenter:Register(MENU_ENTRY) end
if FurysAddonMenu then FurysAddonMenu:Register(MENU_ENTRY) end
T.MENU_NAME = MENU_NAME

-- The other installed Fury addons as a row of small icons in a window's title bar, between its
-- name and its version. `rightOf` is the leftmost control on the right side of the title bar,
-- `reserve` extra width to keep free left of it, `start` the Start here button when T.StartButton
-- did not make it. Call it after T.SetTitle. The Command Center draws them when it is installed,
-- otherwise Fury's Addons Menu; without either the title stays as it is.
function T.TitleIcons(win, rightOf, start, reserve)
    T.CommandCenterPanel(win)
    local menuLib = FurysCommandCenter or FurysAddonMenu
    if not menuLib then return end
    local info = win.furyTitle
    menuLib:TitleIcons(win, {
        skip = MENU_NAME,
        label = info.label,
        version = info.versionLabel,
        rightOf = rightOf,
        reserve = reserve,
        start = start,
    })
end

------------------------------------------------------------------------------
-- "Fury's Command Center isn't installed" (LIB 19): a small panel beside the window, on the
-- side where the Fury sidebar used to be, with how to get it. It only shows while the window is
-- open, never pops up by itself, and "Don't show again" hides it in every Fury addon.
------------------------------------------------------------------------------
local CC_NAME = "Fury's Command Center"
local CC_URL = "https://www.esoui.com/downloads/info5131-FurysCommandCenter.html"
local PANEL_W, PANEL_PAD, PANEL_GAP = 250, 12, 6

-- True when "Don't show again" was pressed here or in another Fury addon.
local function PanelDismissed()
    if T.saved and T.saved.ccPanelOff then return true end
    for _, entry in ipairs(MORE) do
        local other = rawget(_G, entry.global)
        local theme = type(other) == "table" and other ~= A and other.Theme
        if type(theme) == "table" and type(theme.saved) == "table" and theme.saved.ccPanelOff then return true end
    end
    return false
end

-- Left of the window, or right of it when there is no room on the left.
local function PlacePanel(win, panel)
    panel:ClearAnchors()
    if (win:GetLeft() or 0) < PANEL_W + PANEL_GAP then
        panel:SetAnchor(TOPLEFT, win, TOPRIGHT, PANEL_GAP, 0)
    else
        panel:SetAnchor(TOPRIGHT, win, TOPLEFT, -PANEL_GAP, 0)
    end
end

function T.CommandCenterPanel(win)
    if win.furyCCPanel or FurysCommandCenter or PanelDismissed() then return end
    local name = win:GetName() .. "FuryCC"
    local width = PANEL_W - 2 * PANEL_PAD
    local panel = WINDOW_MANAGER:CreateControl(name, win, CT_CONTROL)
    panel:SetWidth(PANEL_W)
    panel:SetMouseEnabled(true)
    win.furyCCPanel = panel
    local edge = T.Rect(name .. "Edge", panel, T.EDGE, DL_BACKGROUND, 0)
    edge:SetAnchorFill(panel)
    local fill = T.Rect(name .. "Fill", panel, T.PANEL, DL_BACKGROUND, 1)
    fill:SetAnchor(TOPLEFT, panel, TOPLEFT, 1, 1)
    fill:SetAnchor(BOTTOMRIGHT, panel, BOTTOMRIGHT, -1, -1)
    local line = T.Rect(name .. "Line", panel, T.VIOLET, DL_BACKGROUND, 2)
    line:SetAnchor(TOPLEFT, panel, TOPLEFT, 1, 1)
    line:SetAnchor(TOPRIGHT, panel, TOPRIGHT, -1, 1)
    line:SetHeight(2)

    local height, previous = PANEL_PAD, nil
    local function Place(control, h, gap)
        if previous then
            control:SetAnchor(TOPLEFT, previous, BOTTOMLEFT, 0, gap)
            height = height + gap
        else
            control:SetAnchor(TOPLEFT, panel, TOPLEFT, PANEL_PAD, PANEL_PAD)
        end
        previous = control
        height = height + h
    end
    local count = 0
    local function Text(text, font, color, gap)
        count = count + 1
        local label = WINDOW_MANAGER:CreateControl(name .. "Text" .. count, panel, CT_LABEL)
        label:SetFont(font)
        label:SetWidth(width)
        Paint(label, color)
        label:SetText(text)
        Place(label, label:GetTextHeight(), gap)
        return label
    end
    local function Button(text, tip, onClick, gap)
        count = count + 1
        local button = WINDOW_MANAGER:CreateControlFromVirtual(name .. "Button" .. count, panel, "ZO_DefaultButton")
        button:SetDimensions(width, 28)
        button:SetText(text)
        button:SetHandler("OnClicked", onClick)
        T.SkinButton(button)
        T.Tip(button, tip)
        Place(button, 28, gap)
        return button
    end

    Text(CC_NAME, T.FONT_HEADER, T.VIOLET, 0)
    Text("One small strip and one page for all your Fury addons: what needs you right now, in each of them. It isn't installed.",
        "ZoFontGameSmall", T.SUB, 6)
    Text("To get it, in Minion, search for", "ZoFontGameSmall", T.TEXT, 10)
    Text(CC_NAME, "ZoFontGameBold", T.GOLD, 2)
    Button("Open its ESOUI page", "Opens the ESOUI page of " .. CC_NAME .. " in your web browser. The game asks first.",
        function() RequestOpenUnsafeURL(CC_URL) end, 10)
    Text("Or copy the link: click the box, then Ctrl+C.", "ZoFontGameSmall", T.MUTED, 10)
    local boxBg = WINDOW_MANAGER:CreateControlFromVirtual(name .. "LinkBg", panel, "ZO_EditBackdrop")
    boxBg:SetDimensions(width, 28)
    Place(boxBg, 28, 4)
    local box = WINDOW_MANAGER:CreateControlFromVirtual(name .. "Link", boxBg, "ZO_DefaultEditForBackdrop")
    T.SkinEdit(boxBg, box)
    box:SetText(CC_URL)
    box:SetHandler("OnFocusGained", function(self) self:SelectAll() end)
    box:SetHandler("OnMouseUp", function(self) self:SelectAll() end)
    box:SetHandler("OnTextChanged", function(self)
        if self:GetText() ~= CC_URL then self:SetText(CC_URL); self:SelectAll() end
    end)
    box:SetHandler("OnEnter", function(self) self:LoseFocus() end)
    T.Tip(boxBg, "The link to " .. CC_NAME .. " on ESOUI. Click it to select it, then press Ctrl+C to copy it.")
    Button("Don't show again", "Hides this panel for good, in every Fury addon. Installing " .. CC_NAME .. " later works the same either way.",
        function()
            if T.saved then T.saved.ccPanelOff = true end
            panel:SetHidden(true)
        end, 12)
    panel:SetHeight(height + PANEL_PAD)

    PlacePanel(win, panel)
    -- Added after the window's own handlers, which keep working as before.
    ZO_PostHookHandler(win, "OnEffectivelyShown", function()
        if PanelDismissed() then panel:SetHidden(true) else PlacePanel(win, panel) end
    end)
    ZO_PostHookHandler(win, "OnMoveStop", function() PlacePanel(win, panel) end)
end
