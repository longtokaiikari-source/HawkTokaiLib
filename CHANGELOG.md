# Changelog

Every notable change to HawkTokaiLib is listed here, newest first. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).

## [Unreleased]

### Upgrade notes

- The Loader and the Example have changed. Paste the new `Loader.luau` into your executor, and the new `Example.luau` into Junkie's Original Code.
- `EasterEgg` is set in the Loader's `RunProtected` options, or in `Home.EasterEgg`. It is no longer in the key gate.
- The window starts with the normal text (`None`). Players pick a font in Configs > Font.

### Added

- **Easy API** : every control has a name-first form, `Box:AddToggle("Idx", { Text = "...", Default = true })`, also `AddSlider`, `AddDropdown`, `AddInput`, `AddKeyPicker`, `AddColorPicker`, `AddSegmented`, `AddStepper`, `AddButton`, `AddLabel`, `AddDivider` and `AddParagraph`. The table form still works.
- **Library.Toggles and Library.Options**: a control with a name is read and set from anywhere: `Library.Toggles.Idx.Value`, `:SetValue(v)`, `:GetValue()` and `:OnChanged(fn)`.
- **Settings panel on a control**: `toggle:AddSettings()` returns a panel that shows while the toggle is on. `toggle:AddColorPicker({...})`, `AddSlider`, `AddDropdown`, `AddToggle`, `AddInput` and `AddKeyPicker` put a control in that panel.

- **Background blur**: `Window:SetBlur(size)`, or `Blur = 12` in `CreateWindow`, puts a `BlurEffect` on the camera that blurs the 3D world behind the window. It eases in when the window opens, out when it closes or is minimised, and is removed with the window.
- **Right-click menu on controls**: right-click (or hold on a touch screen) any control with a value for a menu with **Reset to default** and **Copy value**.

- **ESP adapter**: `Library.ESP.Adapter` lets a game give its own health (`Health`), alive state (`Alive`), allies (`IsAlly`), team (`TeamOf`), bounding box (`Bounds`) and ignore list (`Ignored`). Each hook is optional; one that errors or returns the wrong type falls back to the default. The adapter section of `esp/README.md` has the details.

- **One interface at a time**: running the library again unloads the copy already on screen first, so the new copy replaces it instead of a second interface appearing beside it. `Library:Destroy()` (also `Library:Unload()`) runs once, sets `Library.Unloaded`, and takes the ESP of that copy with it.
- **Joint skeleton**: the ESP skeleton draws any rig that joins its parts with `Motor6D`, so custom rigs and NPCs without a Humanoid get bones too.

- **Home world clock**: an analogue face with turning hour, minute and second hands, the digital time, the city of the chosen GMT offset and the date. The hands and the digits come from one UTC time plus the offset.
- **Home**: an In server card with headshots of the players, a rotating Tip card (`Home.Tips`), a Shortcuts card (`Home.Shortcuts`), and a time-of-day greeting in the banner unless `Welcome` is set.
- **Executor check** before the key gate. It runs the UNC tests and stops the load below 70 (`UNC = { Fail = 70, Warn = 80 }`), shows a banner from 70 to 79, and loads normally from 80. `UNC = false` skips it. `Library:GetExecutorScore()` returns the score.
- **Status cards** while the executor check runs and while the protected script loads. The window's own loader takes over when the window opens.
- **Close button** on the key gate. It closes the gate and stops the load.
- **Fonts**: a Font picker in Configs with 17 fonts. Fifteen come with Roblox and need no download. Two are downloaded presets: `Tahoma8` (pixel Tahoma 8px) and `ValleySans`. The choice is saved with the configs. API: `Library:SetFont`, `Library.FontPresets`, `Library.BuiltinFonts`, `Library.FontOrder`, `Library.DefaultFont`.
- **Background music**: `Window:SetMusic`, `SetMusicPlaying`, `IsMusicPlaying`, `SetMusicVolume`, `GetMusicVolume`. A Music group appears in Configs once a track is set.
- **3D preview toolbar**: reset the view, pause or play the spin, zoom in, zoom out, and cycle the lighting presets. The mouse wheel zooms while the pointer is over the preview. Lighting presets live in `Library.ViewportLights`. New options: `Lighting`, `Glow`, `Shadow`, `Toolbar`. New methods: `SetPitch`, `Zoom`, `ResetView`, `SetLighting`, `SetGlow`, `SetShadow`, `GetInfo`.
- **Dependency boxes**: `Tab:DependencyBox({ Depends = toggle, Value = true })` shows its controls only while the other control holds that value.
- **Log element**: `Tab:Log` with timestamps, colours, a Clear button, and the methods `Log`, `Clear` and `GetLines`.
- **One-time welcome**: `Window:Welcome({ Key, Title, Text, Button })` and `Window:ResetWelcome(key)`.
- **`Window:OnUnload(callback)`** runs when the window is destroyed. Use it to stop your own loops and connections.
- **Hidden egg on Home**: a Code input that stays hidden until you tap the Home avatar five times within four seconds. Typing the secret phrase shows a Play button. Play shows a picture full screen with a sound, then kicks the player. Both files download into the workspace folder.
- **Motion**: buttons squeeze when pressed and spring back, and the ripple starts at the press point. A band of light sweeps across a button on hover. Dialog buttons get the same press feel. A keybind waiting for a key shows three bouncing dots.
- **Button wave**: the press ripple is a wave of light from the press point that spreads toward the corners and fades as it goes.
- **Keybind ring**: while a keybind waits for a key, a soft ring breathes around the box.
- **Input underline**: an accent line grows out from the middle while the field has focus.
- **3D preview**: zoom and reset ease in; a flick keeps the model turning; drag up or down to tilt; two quick presses reset the view; the glow brightens on hover.
- **Popped-out preview**: a 3D preview inside a popped-out group box has a grip in its bottom-right corner; drag it to resize the preview.
- **UNC cache**: a passing executor check is kept for six hours (`UNC = { Cache = false }` turns that off). A failing card lists the missing features.
- **Check progress**: the executor check shows a progress bar with the number of tests done.
- **Floating group boxes**: a popped-out box has a grip in its bottom-right corner that changes its width, kept for the next pop-out. Pressing a floating box brings it to the front of the others.
- **Preview pop-out**: the 3D preview has a pop-out button in its header, like a group box's. It floats the preview in its own panel, which the header drags; the button or the slot docks it back with the same flight as a group box. A floating preview's grip changes its width and height.
- **Viewport handles**: a viewport handle now exposes `Window`, `Media`, `Camera` and `World`, so an overlay can draw on it.
- **Brand mark**: a round badge with an accent ring on the window header, the loader and the key gate.
- **Discord invite** `https://discord.gg/deVVQEVybd` is used by the Home example, the key gate and the executor card.
- **Player list**: `Tab:PlayerList({ Name, Height, Actions })`, a live list of the players in the server. Each row has the avatar, the name, the team colour and the distance, and a small button for each action you give it. Rows follow players joining and leaving.
- **R6 and R15 tests**: the test checks both rigs side by side, with the skeleton bones, the box, the health bar and the text.
- **UI segmented control**: `Tab:Segmented({ Name, Desc, Options, Default, Callback })` shows its choices as pills, with the chosen one lit. `Tab:CreateSegmented` is the same. The example has a demo on the Objects page.
- **Credits**: the README credits the developer (longtokai) and the testers (dokkimane, longtokai).
- **Backdrop test**: `tests/backdrop_test.lua` runs the backdrop's light step on its own, with plain Lua.
- Two fingers on the 3D preview pinch to zoom, like the mouse wheel on a PC.
- Keybinds have modes: Press (the default, as before), Toggle, Hold and Always. Right-click a key, or hold it on a touch screen, to choose the mode. GetState and StateChanged report the state, and a saved config keeps the mode with the key.
- Themes export and import as JSON text (Window:ExportTheme and Window:ImportTheme). Library:GetContrastReport checks the main text against the panel colour for the 4.5:1 rule.
- Multi-select dropdowns on PC: press an option and drag over the others to set them all to the same state. `DragSelect = false` turns it off, and `SetDragSelect` and `GetDragSelect` change it from a script. Touch screens still tap one option at a time.
- Buttons take `DoubleClick = true`: the first click arms the button, and a second click within 0.4 seconds runs it, for actions that should not run by accident.
- `Window:SetNotifySide("Left" or "Right")` and `Library:SetNotifySide` move the notifications to one side of the screen (right by default).
- `Window:SetAlwaysOnTop(bool)` keeps the window in front of the other windows.
- `Window:SetSnapping(bool)`: while on, a dragged window snaps to a screen edge when it comes within 16 px of it.
- `Library:SetWatermarkVisibility(bool)` shows or hides the watermark on the last window.
- Keybinds take `NoUI = true` (the key stays bound, its row is not shown) and `element:SetMenuVisibility(bool)` (hides or shows the mode rows of the right-click and long-press menu).
- Keybinds take `SyncTo = toggle`: while a toggle is set, the key's state (in Toggle or Hold mode) sets the toggle, and changing the toggle sets the key's state.
- `Tab:AddDependencyBox()` and `box:SetupDependencies({ { control, value }, ... })`: a box shown only while every control holds its value. `DependencyBox({ Depends, Value })` keeps its single-condition form.
- Tabbox: `groupbox:AddTabbox()` makes a row of tabs in a groupbox. `tabbox:AddTab(name)` returns a tab that takes the same control calls as a groupbox, and only the selected tab's controls show. `tabbox:SetSelected(index)` and `tabbox:GetSelected()` choose the tab from a script.
- Sub-button: `button:AddButton({Name, Callback, Width})` puts a second button at the right of a button row (normal and compact rows).
- Footer: `Window:SetFooter(text)` shows a line at the bottom of the window; `Window:GetFooter()` returns it. The sidebar and content make room for it.
- Custom tab: `Window:AddCustomTab(opts)` makes a tab whose page is `tab.Container`, free for your own frames.
- Key tab: `Window:AddKeyTab(opts)` lists every keybind in the window with its key, its mode, and "on" while it is on.
- Theme contrast warning: the theme manager shows the text contrast on the panel colour and whether it passes the 4.5:1 rule.
- Loading screen: `Window:CreateLoading({Title, Text, Progress})` with `SetProgress`, `SetText`, `SetTitle`, `GetProgress` and `Finish`.
- Draggable widgets: `Window:AddDraggableButton(opts)` runs its callback on a click and moves on a drag; `Window:AddDraggableLabel(opts)` only moves.
- Context menu: `Window:AddContextMenu(target, items)` opens a right-click menu of `{Name, Callback}` items on any GuiObject.
- Video: `box:Video(opts)` with `SetVideo`, `SetPlaying`, `GetPlaying`, `SetLooped` and `SetVolume`. It shows a line of text where the client cannot make a VideoFrame.
- Dropdown: `SetValues(list)` replaces the options, `AddValues(list or value)` appends to them, and `GetValues()` returns them. `Images = {[option] = assetId}` puts a picture beside an option.
- Toggle with an inline key: `toggle:AddKeyPicker({Default = "G", Mode = "Toggle"})` puts the key chip on the toggle's own row, at its right edge, and the switch moves to the left next to the name. The key turns the toggle on and off, and the toggle keeps the key in step. The key's mode can be changed like any keybind's.
- Mouse keybinds: a bind can be mouse button 2 or 3. Click its chip, then press the button. A hold on a button is read by polling, and the bind is saved and loaded by name (MouseButton2). Button 1 is not bindable: it is the click that opens the chip. Borrowed from the old ERISKOI_TK library, which binds MB1 and MB2 the same way.
- Keybinds borrowed from the old ERISKOI_TK library (its KeyPicker): a bind can be MB1, MB2 or MB3, and button 1 binds from its chip. `SetValue("G")` or `SetValue({Key, Mode})` is silent, as in the old library; `GetValue()` gives the name back ("G", "MB1", "None"); `OnClick(fn)` runs with the state after a press; `OnChanged(fn)` runs when a key is bound on the chip. `Library:SetAutoSave(fn)` sets what `Library:AttemptSave()` does when a bind changes.

### Changed

- **3D preview empty state**: when the game gives no model, the preview stays empty and says "No model to preview" under the placeholder icon, with no built-in figure.

- **Preview wait**: the 3D preview waits at most five seconds for a player's character. Before, a game that never spawned one held the preview forever.

- **Sliders**: the filled part runs from a deeper accent at the start to the bright accent at the knob, and the knob has a light ring so it stands clear of the track.
- **Dialogs**: the icon and a hairline along the top take the dialog's type colour (success, warning or error), and the card has a faint sheen.
- **Groupbox headers**: the icon sits in a small accent-tinted tile, and a hairline separates the header from the body on every tab.
- **Keybind list**: each key is a keycap chip, a dot lights up in the accent colour while its toggle is on, and hold or toggle is written beside the key.
- **Watermark**: a pill with an accent dot before the title, and small FPS, PING and TIME labels with their values beside them. FPS and ping are coloured green, amber or red by how good they are.
- **Home world clock hands**: each hand is now a frame centred on the face, so the hands turn about the middle of the clock instead of drifting off it.
- **Home**: cards have a faint light along the top, the banner has an accent line along its top edge, and each stat figure has an accent bar beside it.
- **Example**: has an `ESP` tab, like Main. It loads `ESP.luau` from this repo; `Source.luau` never builds the ESP.
- **ESP is not in the library**: `Source.luau` never builds it. `Example.luau` loads `ESP.luau` from this repo and shows the ESP tab. Its docs are in `esp/`.

- The executor check waits at most four seconds for a character, and stops waiting for slow tests after twelve seconds.
- Key gate redesign: wider panel, brand badge, a "Secured with Junkie" chip, a focus ring on the key input, and hover and press feel on its buttons.
- Keybind waiting state shows dots instead of `...`.
- Button ripple starts on press instead of on release.
- 3D preview: a drag does not start on the toolbar.
- The Loader and the Example no longer force a font.
- README and llms.txt document all of the above.
- **Press feel on every small button**: a press squeezes the button to 97%, and the release eases back without overshooting. The light sweeps across the visible shape only. Settings button rows, home quick actions and the dropdown's Select all and Clear all use the same feel.
- **FPS and ping history**: each bar keeps the colour it was read with. The newest bar is strongest, older bars fade, and empty slots are dim.
- **Execs**: the count on the home card is read again on every stats tick, so a run from another session shows up.
- The sidebar and the content stay clear of the footer when the sidebar is resized.
- Normal and compact buttons share one sub-button helper; a button without sub-buttons looks and behaves as before.
- `toggle:AddKeyPicker` puts its key on the toggle's row now, not in the settings panel. The panel form is still there as `toggle:AddSettings():AddKeyPicker(...)`.
- Example.luau has a Lab tab with one card for each feature added in this round.
- Sub-buttons are tiles of their own at the right of the button: the same height, a gap between them, neutral unless `Style = "Primary"`. The main button keeps its own tile.
- Tabbox tabs use the sub tab look: text on no box, with a rounded highlight behind the selected tab.
- Example.luau: the Custom page shows no banner line, and the footer line is no longer set in the example.
- Numpad keys show short names (Num1 ... Num0), taken from the old library's key table.
- Key names on the chips come from the old library's key table (LS, RC, Num1, MB2 and so on).
- A press on a bind's own chip edits the bind; it does not fire it.

### Fixed

- **Keybinds that stop waiting**: a keybind that waits for a new key now stops waiting when the next press lands somewhere else, when another keybind starts waiting, when the window closes or is minimised, or on Escape. Before, the wait stayed on, so the next key pressed changed the bind instead of firing it, and clicking the chip again switched the wait off. This was the cause of the "can't change Toggle UI" and "keybinds don't work when pressed" reports.
- **Keybinds on PC with processed presses**: a bound key, and the Toggle UI key, now fire even when the game marks the press as processed (a game that sinks keys with ContextActionService or its own UI). A focused text box still blocks them, so typing never fires one.
- **Listeners that remove themselves**: input dispatch walks a copy of its listeners, so a listener that removes itself no longer makes the next one skip the event.
- **Text box focus**: closing or minimising the window gives back keyboard focus from the library's own text boxes.

- **ESP settings that refer to themselves**: a table in the settings that refers back to itself no longer makes `ESP:Add` fail with a stack overflow.

- **Console clean-up**: a stand-in run of the example in a minimal and a full executor found no errors. Expected fallbacks no longer print: a missing icon warns once per name, an executor without file functions stays quiet about custom fonts and the egg, an empty font name means the default font, a character whose rig cannot be read shows nothing. The unload trace lines used for diagnosis are removed.
- **Example**: the ESP tab builds inside a protected call, so an error in the ESP cannot take the Settings tab or the Unload button with it.
- **Dialogs and panels**: the light on the dialog card was a gradient on the card itself, which faded the whole card, so the dialog looked see-through. The light is now a layer of its own that fades in with the dialog. Home cards and the watermark pill had the same fade and are solid again.
- **Dialogs**: the card's sheen used a gradient that did not reach full strength, so Roblox refused to build the dialog and Unload never asked. Fixed. A dialog that cannot open now shows an error notification.
- **Dialogs**: if a dialog fails while it is being built, its half-built overlay is removed, so it cannot block every click, and the error is printed. Unload prints a short trace (started, removed) so a failure shows where it stopped.
- **Dialogs**: the buttons and the backdrop ignore input for a quarter of a second after a dialog opens, so the click that opened it (Unload, for one) cannot also press Confirm. Unload asks first again.
- **Unload**: the window is now removed even when Unload runs on a thread that lost access to the GUI. The window is hidden first, then destroyed, and the library's own screen guis are removed with the last window, so nothing stays on screen or clickable. The Example's toggle button now shows on PC too.
- **Home world clock digits and date**: they are worked out from the seconds in GMT instead of os.date, so they match the hands on any device. The watermark time uses the same code.
- The SelectionBox border colour has a default now. A `BorderColor` was read but never set, which errors for the `SelectionBox` type.
- 3D preview drag on touch screens follows the finger, so dragging right turns the model right.
- Button wave now starts where the mouse or finger really pressed. Before, a touch screen could show it in a fixed spot.
- Button wave: presses on the right side of a button no longer show the wave toward the middle when the window is scaled down. The wave is now placed in the button's own units.
- Sliders jumped to the pointer when pressed in the empty space above or below the bar. The press catcher now hugs the bar, so only the bar and the knob start a drag.
- Bold text fell back to BuilderSans when the chosen font family had no bold face. It now falls back to that family's regular face.
- The egg no longer needs a Roblox video upload.
- **Preview spins again after it is popped out.** The window called its listeners one after another without protection, so one listener that errored stopped the rest, the preview's spin among them. Each listener now runs under `pcall`, and a failing one is reported once.
- **Button wave no longer spills out.** Compact buttons drew the wave over the whole card, description included. The wave, the squeeze and the light now belong to the visible box.
- **One wave per click.** Compact buttons, home quick actions and the dropdown no longer draw a second wave on click.
- **Report popup**: the reasons sit in a grid inside the card. Before, four reasons ran past the card's left edge.
- **Buttons that size themselves to their text** no longer stretch on press. They show a press as a colour change, because a button that follows its own text cannot hold a child sized by scale.
- **A popped-out preview keeps spinning** while the main window is closed.
- **Path names** in the file list drop Windows separators too, so a file name is read the same on both systems.
- **Backdrop light** follows the Backdrop Tint. Before, the glow, the embers, the petals, the matrix and the fireflies stayed on at zero tint; now they go out with it, and snow and rain are unchanged.
- Dragging with a finger on a touch screen follows the finger. Sliders, colour pickers, the open and toggle buttons, the window's drag and resize, and the list drag grip read the touch's own position instead of the mouse cursor.
- Drag and hit-test positions for the main window are no longer about 36 px higher than the mouse. The window keeps its size and place.
- A second finger on the 3D preview no longer counts as a double tap, so it no longer resets the view.
- Floating buttons and labels (`Window:AddDraggableButton`, `Window:AddDraggableLabel`) sit in the content area instead of over the sidebar, and stay inside it while they are dragged.
- Tabbox tabs keep light text in both states. The selected tab gets a lighter tile, an accent border and an accent line, the same mark the main tabs use.
- The example's Lab tab no longer shows the floating button and label over other controls. `AddDraggableButton` and `AddDraggableLabel` are still in the library.
- Slider value chip: it is sized from the value it shows, also while a value is typed in. A value that Roblox has not measured yet no longer leaves the chip too narrow, which cut the number down to its middle.
- Numpad binds answer to the navigation key the numpad sends with NumLock off (End, Home, Down and so on), so a numpad key works either way.
- Hold binds end when the key is really up. The key is polled each frame, as Obsidian reads held keys, so a release that no event reported no longer leaves a hold bind on.
- A hidden text box that kept the focus no longer blocks the hotkeys. A visible one still does, so typing never fires a bind.
- A modifier key can be bound on its own, such as Right Shift for the UI key: press it while the bind waits and release it with no other key. Pressed with another key, it is still a combo (Ctrl+K). Before this, the chip ignored every modifier key, so Right Shift could not be picked.
- A keybind waiting for a key no longer stops by itself. Picking runs on its own connection, as in the old library, and ends only with the first key or button, Escape, Backspace (clears the bind), or a chip that is really hidden. Before, a popup or a folded group closing beside the chip could end the wait at once, so no key was taken.
- A chip that is waiting for a key is no longer cancelled by a press elsewhere; only Escape, a hidden chip, or a bind ends the wait. Clicking the chip releases any text box that kept the focus, so that box no longer takes the key or blocks the bind. Before, a focused text box stopped every wait at once.
- Toggle knob flash: a colour animated with the Back or Elastic style overshot past its target, channel by channel, so the knob could show green for a moment on the way to a green-tinted theme colour. The shared tween now animates a colour with a style that stays between its two values, and keeps the bounce on position and size.
- Toggle knob flash, found on a recording: the knob turned bright green (about 10, 211, 34) for one frame about 0.3 seconds after the switch turned on. A knob written green while its state is off or on is put back to that state's colour in the same frame. `Library.DebugKnobs = true` prints a traceback where the green was written, so the writer can be found on a device.
- Toggle colours no longer fight the theme. `create` bound the switch's knob, pill and glow to theme tokens when they were built, so every theme change repainted them with the colour of the off state, even while the switch was on. They are now set directly, as in the Airflow UI, and a theme change redraws the switch once. A theme change also stops any colour tween still heading to the old colour.

### Removed

- `assets/egg.mp4` is no longer used, so it is left out of the package. The video showed a black screen with no sound on the tested executor.
- The hidden egg in the key gate, moved to Home.
- The forced `Tahoma8` font in the Loader and the Example.
- The music track and its ID from the Example.


## [0.1.0] - the fork

The first version of the library, forked from an earlier UI project and rebranded as HawkTokaiLib. Every reference to the old name is replaced.

### Added

- Watermark with a corner readout (`SetWatermark`, `SetWatermarkEnabled`).
- Keybind list overlay (`SetKeybindListVisible`).
- `BindToggle` with Toggle and Hold modes.
- Code block element with a copy button and Lua syntax highlighting.
- World clock on Home with 38 time zones (GMT-12 to GMT+14), shared with the watermark.
- Edge glow on the sub-tab row.
- 3D viewport with a gradient backdrop, an accent glow, a ground shadow and warmer default lighting.
- Key system: `RequireKey` with Keys, Validate and Junkie support, a saved key, and `RunProtected`.
- Junkie SDK integration for the key check and the key link.
- The HawkTokai logo, embedded in the library.

### Changed

- The license card is removed from Home. The key expiry moved to the profile chip.
