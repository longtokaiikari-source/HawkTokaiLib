-- Protected script. Paste this into the Original Code of your script on Junkie. Loader.luau checks the key, then runs it.
-- Push Source.luau to main first, or this loads an old copy (or a 404).
-- To test a local copy instead: loadstring(readfile("HawkTokaiLib/Source.luau"))()
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/longtokaiikari-source/HawkTokaiLib/refs/heads/main/Source.luau"))()
local Config = loadstring(game:HttpGet("https://raw.githubusercontent.com/longtokaiikari-source/HawkTokaiLib/refs/heads/main/addons/Config.luau"))()(Library) -- configs, the config manager and the cloud configs

-- Runtime variables exist only after Junkie authenticates this script. Outside
-- Junkie (for example in a local test) they are nil and the license card is hidden.
local keyInfo = nil
if JD_REASON then
    keyInfo = {
        ExpiresAt = JD_EXPIRES_AT,
        Tier = JD_TIER_NAME,
        Premium = JD_IS_PREMIUM,
        Keyless = JD_REASON == "KEYLESS",
    }
end

--[[
    Example script

    A reference build that shows every part of the library in a realistic
    layout. Each section is self-contained: copy the parts you need.

    Structure
      Window      the main frame, Home tab and global options
      Main        a typical feature tab: sub tabs, groupboxes and controls
      Status      live readouts: statuses, status lists and dependent controls
      Elements    one of every element as a full-width card
      Lab         every feature from the latest build, one card each
      Popups      notifications, confirms and dialogs
      Cloud       a shared config browser backed by an in-memory store
      ESP         one page for each ESP feature, ESP for one model you pick, and a preview
      Settings    interface options, config manager and theme manager
]]

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Library:SetDefaultTheme("Nebula") -- any preset name or a colour table; a theme the player picks wins

--------------------------------------------------------------------------------
-- Window
--------------------------------------------------------------------------------

local Window = Library:CreateWindow({
    Name = "Example",
    LoadingSubtitle = "Loading",
    ToggleUIKeybind = "RightControl", -- a KeyCode name or Enum.KeyCode
    ConfigurationSaving = { FolderName = "HawkTokaiLibUI" }, -- configs are written only when you press Save
    ToggleButton = { Platform = "Both", Icon = "layout-grid" }, -- "Both" also shows it on PC
    Backdrop = { Weather = "None", Tint = 0.45 }, -- "Snow", "Rain", "Hell Fire", "Sakura", "Fireflies", "Matrix" or "None"
    -- UIScale = 1,           -- 0.6 to 1.5, on top of the automatic fit
    -- Density = "Default",   -- "Compact", "Default" or "Comfortable"
    -- SidebarWidth = 188,    -- starting sidebar width; players can drag the divider
    -- Disclaimer = { Title = "Terms", Text = "By continuing you accept the terms.", Id = "terms-v1" },
    Home = {
        KeyInfo = keyInfo,
        Tier = "Free",
        Discord = "https://discord.gg/deVVQEVybd",
        Website = "example.com",
        Stats = { "Players", "Execs", "Session", "FPS", "Ping" },
        -- The hidden egg: a Code box at the bottom of Home. Typing the secret phrase shows Play.
        EasterEgg = {
            Hash = 62829308,                                   -- hash of the secret phrase, not the phrase
            Image = "https://raw.githubusercontent.com/longtokaiikari-source/HawkTokaiLib/refs/heads/main/assets/egg.jpg",   -- the picture, downloaded into the workspace
            Sound = "https://raw.githubusercontent.com/longtokaiikari-source/HawkTokaiLib/refs/heads/main/assets/egg.mp3",   -- the sound, downloaded into the workspace
            Volume = 10,
            Kick = "The taxman summoned the blue lobster of Longtokai, and it devoured you. . .",
        },
        -- Features = { List = { { Name = "Main", Items = { "Automation", { Name = "Targeting", Tag = "New" } } } } },
    },
})

Window:SetWatermark({ Text = "Example", FPS = true, Time = true })


--------------------------------------------------------------------------------
-- Main: tabs hold sub tabs, sub tabs hold groupboxes, groupboxes hold elements
--------------------------------------------------------------------------------

local Main = Window:CreateTab({ Name = "Main", Icon = "zap" })

local General = Main:CreateSubTab({ Name = "General" })

local Automation = General:AddLeftGroupbox({ Name = "Automation", Icon = "repeat" })

local AutomationEnabled = Automation:CreateToggle({
    Name = "Enabled",
    Desc = "Runs the selected tasks on a loop",
    CurrentValue = false,
    Flag = "AutomationEnabled",
    Callback = function(Value)
        print("[Example] automation", Value)
    end,
})

Window:BindToggle(AutomationEnabled, Enum.KeyCode.G, "Toggle")
Window:SetKeybindListVisible(true)

Automation:CreateDropdown({
    Name = "Tasks",
    Options = { "Collect", "Upgrade", "Sell", "Claim Rewards" },
    MultipleOptions = true,
    CurrentOption = { "Collect" },
    Flag = "AutomationTasks",
    Callback = function(Options)
        print("[Example] tasks", table.concat(Options, ", "))
    end,
})

Automation:CreateSlider({
    Name = "Interval",
    Range = { 1, 60 },
    Increment = 1,
    Suffix = "s",
    CurrentValue = 5,
    Flag = "AutomationInterval",
    Callback = function(Value)
        print("[Example] interval", Value)
    end,
})

local Targeting = General:AddRightGroupbox({ Name = "Targeting", Icon = "crosshair" })

Targeting:CreateDropdown({
    Name = "Mode",
    Options = { "Nearest", "Lowest Health", "Highest Value" },
    CurrentOption = "Nearest",
    Flag = "TargetMode",
    Callback = function(Option)
        print("[Example] target mode", Option)
    end,
})

Targeting:CreateSlider({
    Name = "Range",
    Range = { 0, 500 },
    Increment = 10,
    Suffix = " studs",
    CurrentValue = 150,
    Flag = "TargetRange",
    Callback = function(Value)
        print("[Example] range", Value)
    end,
})

Targeting:CreateToggle({
    Name = "Ignore Friends",
    CurrentValue = true,
    Flag = "IgnoreFriends",
    Callback = function(Value)
        print("[Example] ignore friends", Value)
    end,
})

local Controls = General:AddRightGroupbox({ Name = "Controls", Icon = "sliders-horizontal", Collapsed = true })

Controls:CreateStepper({
    Name = "Speed",
    Range = { 1, 10 },
    Increment = 1,
    CurrentValue = 5,
    Flag = "Speed",
    Callback = function(Value)
        print("[Example] speed", Value)
    end,
})

Controls:CreateKeybind({
    Name = "Stop",
    CurrentKeybind = "X",
    Flag = "StopKey",
    Callback = function()
        print("[Example] stop")
    end,
})

local Advanced = Main:CreateSubTab({ Name = "Advanced" })

local Profiles = Advanced:AddLeftGroupbox({ Name = "Profile", Icon = "user-cog" })

Profiles:CreateInput({
    Name = "Webhook URL",
    PlaceholderText = "https://",
    Flag = "WebhookUrl",
    Callback = function(Text)
        print("[Example] webhook", Text)
    end,
})

Profiles:CreateColorPicker({
    Name = "Highlight Color",
    Color = Color3.fromRGB(128, 160, 246),
    Flag = "HighlightColor",
    Callback = function(Color)
        print("[Example] color", Color)
    end,
})

Profiles:CreateButton({
    Name = "Apply",
    Style = "Primary",
    Callback = function()
        print("[Example] applied")
    end,
})

-- Order lists are always open: drag a row (by its grip on touch) or use the arrows.
local Priority = Advanced:AddRightGroupbox({ Name = "Priority", Icon = "list-ordered" })

Priority:CreateOrderList({
    Name = "Task Order",
    Desc = "The top task runs first",
    Items = { "Collect", "Upgrade", "Sell", "Claim Rewards" },
    Flag = "TaskOrder",
    Callback = function(Order)
        print("[Example] order", table.concat(Order, " > "))
    end,
})

local Steps = {}
for Index = 1, 12 do
    Steps[Index] = "Step " .. Index
end
Priority:CreateOrderList({
    Name = "Steps",
    Items = Steps,
    MaxRows = 5, -- more rows than MaxRows scroll inside the list
    Flag = "StepOrder",
})

Main:CreateSubTab({ Name = "Queue" }) -- an empty sub tab shows the empty state

--------------------------------------------------------------------------------
-- Status: live readouts. Pin = true also shows a value on the minimized island
--------------------------------------------------------------------------------

local Status = Window:CreateTab({ Name = "Status", Icon = "activity" })

local Session = Status:AddLeftGroupbox({ Name = "Session", Icon = "timer" })
local Cycles = 0
Session:CreateStatuses({
    { Name = "Cycles", Pin = true, Update = function()
        Cycles += 1
        return Cycles
    end },
    { Name = "Collected", Value = 0 },
    { Name = "Errors", Value = 0 },
    { Name = "Region", Value = "-" },
}, { Style = "Plain" })

local Progress = Status:AddRightGroupbox({ Name = "Progress", Icon = "trending-up" })
Progress:CreateStatus({ Name = "Level", Value = 42, Style = "Stat" })
Progress:CreateStatus({ Name = "Experience", Value = "6200/10000", Style = "Bar" })
Progress:CreateStatus({ Name = "Balance", Value = 125000, Style = "Row", Pin = true })

local Health = Status:AddLeftGroupbox({ Name = "Health", Icon = "heart-pulse" })
local States = { { "Running", "Success" }, { "Waiting", "Warning" }, { "Stopped", "Muted" } }
Health:CreateStatus({ Name = "State", Style = "Dot", Update = function()
    local State = States[math.floor(os.clock() / 3) % #States + 1]
    return State[1], State[2] -- a second string return sets the tone
end })
Health:CreateStatus({ Name = "Service", Value = "Online", Style = "Badge", Tone = "Success" })
Health:CreateStatus({ Name = "Load", Style = "Bar", Tone = "Warning", UpdateRate = 0.5, Update = function()
    return (os.clock() * 100) % 100, 100 -- a number second return sets the max
end })
-- Coloured text: theme tags follow the theme, Colorize wraps any colour.
Health:CreateStatus({ Name = "Ping", Style = "Row", Pin = true, Update = function()
    local Ms = math.floor(LocalPlayer:GetNetworkPing() * 1000)
    local Tone = Ms < 90 and "Success" or Ms < 180 and "Warning" or "Error"
    return Library.Colorize(Ms .. " ms", Tone)
end })
Health:CreateStatus({ Name = "Summary", Style = "Row", Value = "<Accent>3</Accent> active · <Muted>9 idle</Muted>" })

-- Status lists grow with their rows up to MaxRows, then scroll inside.
local Jobs = Status:AddRightGroupbox({ Name = "Jobs", Icon = "list-checks" })
Jobs:CreateStatusList({
    Name = "Queue",
    MaxRows = 5,
    EmptyText = "Nothing queued",
    UpdateRate = 0.5,
    Update = function()
        local Rows = {}
        for Index = 1, 8 do
            local Remaining = math.floor((os.clock() + Index * 3) % 15)
            Rows[Index] = {
                Text = "Job " .. Index,
                Value = Remaining == 0 and "done" or (Remaining .. "s left"),
                Tone = Remaining == 0 and "Success" or nil,
            }
        end
        return Rows
    end,
})

-- Dependent controls: the slider only shows while the toggle is on.
local Limit -- declared first so the toggle's callback can reach it
Jobs:CreateToggle({
    Name = "Limit Jobs",
    CurrentValue = false,
    Flag = "LimitJobs",
    Callback = function(Value)
        Limit:SetVisible(Value)
    end,
})
Limit = Jobs:CreateSlider({
    Name = "Max Jobs",
    Range = { 1, 20 },
    Increment = 1,
    CurrentValue = 5,
    Visible = false, -- hidden at start, still saved with the config
    Flag = "MaxJobs",
})

--------------------------------------------------------------------------------
-- Elements: added straight to a tab, every element is a full-width card
--------------------------------------------------------------------------------

local Elements = Window:CreateTab({ Name = "Elements", Desc = "Every element, full width", Icon = "layout-grid" })

Elements:CreateSection("Controls")

Elements:CreateButton({
    Name = "Button",
    Desc = "With a description and a tooltip",
    Icon = "mouse-pointer-click",
    Tooltip = "Any element accepts a Tooltip", -- a string, or { Title, Text, Icon }
    Callback = function()
        print("[Example] button")
    end,
})

Elements:CreateToggle({
    Name = "Toggle",
    Desc = "Tooltips can carry a title and an icon",
    Tooltip = { Title = "Toggle", Text = "Saved with the config through its Flag.", Icon = "info" },
    CurrentValue = false,
    Flag = "ElementToggle",
})

Elements:CreateSlider({
    Name = "Slider",
    Range = { 0, 100 },
    Increment = 1,
    Suffix = "%",
    CurrentValue = 50,
    Flag = "ElementSlider",
})

Elements:CreateProgress({ Name = "Progress", CurrentValue = 0.65 })

Elements:CreateParagraph({
    Title = "Paragraph",
    Content = "Longer text wraps across as many lines as it needs.",
})

Elements:CreateCode({
    Name = "Code",
    Code = [[local Players = game:GetService("Players")
print("Hello", Players.LocalPlayer.Name) -- copy me]],
    Language = "lua",
})

Elements:CreateSection("Media and tables")

Elements:CreateImage({
    Name = "Image",
    Image = "Deep Violet", -- an asset id, rbxassetid:// or rbxthumb:// link, a web link, a background preset or "Avatar"
    Height = 140,
    Caption = "Images fade in once loaded",
})

Elements:CreateViewport({
    Name = "Viewport",
    Desc = "Drag to rotate",
    Model = "Avatar", -- any Model or part (copied), a Player, or "Avatar"
    Height = 200,
    SpinSpeed = 25,
})

do
    local Board = Elements:CreateTable({
        Name = "Leaderboard",
        Rank = true, -- a # column with medals for the top three
        Columns = {
            "Player",
            { Name = "Score", Align = "Right", Width = 0.2 },
            { Name = "Balance", Align = "Right", Width = 0.25, Format = function(Value) return "$" .. Value end },
        },
        Rows = {
            { "Player One", 42, 12500 },
            { "Player Two", 57, 9800 },
            { LocalPlayer.DisplayName, 31, 15200, Highlight = true },
            { "Player Four", 12, 300 },
            { "Player Five", 5, 150 },
        },
        SortBy = "Score", -- click a header to sort, again to flip, a third time to reset
        MaxRows = 6,
        Callback = function(Row, Index)
            print("[Example] row", Row[1], Index)
        end,
    })
    task.spawn(function()
        while task.wait(3) do
            local Row = Board.Rows[3]
            if not Row or not Window.Gui.Parent then
                break
            end
            Board:UpdateRow(3, { Row[1], Row[2] + math.random(0, 2), Row[3] + math.random(0, 400), Highlight = true })
        end
    end)
end

--------------------------------------------------------------------------------
-- Lab: every feature from the latest build, one card each. Asset ids marked
-- "replace" are placeholders: put your own rbxassetid there to test the video and the picture.
--------------------------------------------------------------------------------

do
    local Lab = Window:CreateTab({ Name = "Lab", Desc = "Every new feature", Icon = "list-checks" })

    -- A key on the toggle's own row: it sits left of the switch and turns the toggle on and off.
    local keys = Lab:AddLeftGroupbox({ Name = "Toggle with an inline key", Icon = "mouse-pointer-click" })
    local autoFire = keys:CreateToggle({
        Name = "Auto fire",
        CurrentValue = false,
        Flag = "LabAutoFire",
        Callback = function(Value)
            Library:Notify({ Title = "Auto fire", Content = Value and "On" or "Off", Duration = 1.5 })
        end,
    })
    autoFire:AddKeyPicker({ Default = "F", Mode = "Toggle" }) -- press F to switch it; right-click the key to change its mode

    local sprint = keys:CreateToggle({ Name = "Sprint", CurrentValue = false, Flag = "LabSprint" })
    sprint:AddKeyPicker({ Default = "LeftShift", Mode = "Hold" }) -- on while Left Shift is held

    keys:CreateKeybind({
        Name = "Stop everything",
        CurrentKeybind = "Y",
        Flag = "LabStop",
        Callback = function()
            Library:Notify({ Title = "Stop", Content = "Stop key pressed", Duration = 1.5 })
        end,
    })

    -- Tabbox: a row of tabs in one groupbox. Each tab takes the same controls as a groupbox.
    local layout = Lab:AddRightGroupbox({ Name = "Tabbox", Icon = "sliders-horizontal" })
    local tabbox = layout:AddTabbox()
    local aim = tabbox:AddTab("Aim")
    aim:CreateToggle({ Name = "Aim assist", CurrentValue = true, Flag = "LabAimAssist" })
    aim:CreateSlider({
        Name = "Smoothing",
        Range = { 0, 100 },
        Increment = 1,
        Suffix = "%",
        CurrentValue = 40,
        Flag = "LabSmoothing",
    })
    local visuals = tabbox:AddTab("Visuals")
    visuals:CreateToggle({ Name = "Boxes", CurrentValue = false, Flag = "LabBoxes" })
    visuals:CreateLabel({ Name = "Only the selected tab's controls are shown." })
    local misc = tabbox:AddTab("Misc")
    misc:CreateButton({
        Name = "Say hello",
        Callback = function()
            Library:Notify({ Title = "Hello", Content = "From the Misc tab", Duration = 1.5 })
        end,
    })

    -- Sub-buttons: a second button on the same row. Double click: the first click only arms it.
    -- A right-click menu opens on the line below.
    local buttons = Lab:AddLeftGroupbox({ Name = "Sub-buttons and menus", Icon = "mouse-pointer-click" })
    local apply = buttons:CreateButton({
        Name = "Apply",
        Callback = function()
            Library:Notify({ Title = "Apply", Content = "Applied", Duration = 1.5 })
        end,
    })
    apply:AddButton({
        Name = "Reset",
        Width = 90,
        Callback = function()
            Library:Notify({ Title = "Reset", Content = "Reset to defaults", Duration = 1.5 })
        end,
    })
    buttons:CreateButton({
        Name = "Double click to confirm",
        DoubleClick = true,
        Callback = function()
            Library:Notify({ Title = "Confirmed", Content = "Double click ran it", Duration = 1.5 })
        end,
    })
    local note = buttons:CreateLabel({ Name = "Right-click this line for a menu" })
    Window:AddContextMenu(note._frame, {
        { Name = "Copy", Callback = function() Library:Notify({ Title = "Menu", Content = "Copy chosen", Duration = 1.5 }) end },
        { Name = "Rename", Callback = function() Library:Notify({ Title = "Menu", Content = "Rename chosen", Duration = 1.5 }) end },
    })

    -- Dropdown values: replace the list, add to it, or read it back. Images put a picture beside an option.
    local weapons = Lab:AddRightGroupbox({ Name = "Dropdown values", Icon = "list-ordered" })
    local weapon = weapons:CreateDropdown({
        Name = "Weapon",
        Options = { "Sword", "Shield" },
        CurrentOption = "Sword",
        Images = { Sword = "rbxassetid://0" }, -- replace 0 with an image id
        Flag = "LabWeapon",
        Callback = function(Value)
            Library:Notify({ Title = "Weapon", Content = tostring(Value), Duration = 1.5 })
        end,
    })
    weapons:CreateButton({
        Name = "Add Bow and Axe",
        Callback = function()
            weapon:AddValues({ "Bow", "Axe" })
            Library:Notify({ Title = "Weapon", Content = table.concat(weapon:GetValues(), ", "), Duration = 2 })
        end,
    })
    weapons:CreateButton({
        Name = "Replace with three",
        Callback = function()
            weapon:SetValues({ "Dagger", "Bow", "Staff" })
        end,
    })

    -- Video: a placeholder asset. Put a video asset id in place of 0.
    local media = Lab:AddLeftGroupbox({ Name = "Video", Icon = "monitor" })
    local clip = media:Video({ Name = "Clip", Video = "rbxassetid://0", Height = 140, Looped = true, Playing = false })
    media:CreateButton({ Name = "Play", Callback = function() clip:SetPlaying(true) end })
    media:CreateButton({ Name = "Pause", Callback = function() clip:SetPlaying(false) end })
    media:CreateButton({ Name = "Quieter", Callback = function() clip:SetVolume(0.2) end })

    -- Loading screen and floating widgets. The loading screen covers this window until it is finished.
    local floating = Lab:AddRightGroupbox({ Name = "Loading and floating widgets", Icon = "timer" })
    floating:CreateButton({
        Name = "Show loading screen",
        Callback = function()
            local loader = Window:CreateLoading({ Title = "Loading assets", Text = "Step 1 of 3", Progress = 0 })
            task.delay(0.8, function()
                loader:SetText("Step 2 of 3"):SetProgress(0.5)
            end)
            task.delay(1.6, function()
                loader:SetText("Step 3 of 3"):SetProgress(1)
            end)
            task.delay(2.4, function()
                loader:Finish()
            end)
        end,
    })
    Window:AddDraggableButton({
        Name = "Open Lab",
        X = 40,
        Y = 140,
        Callback = function()
            Library:Notify({ Title = "Floating button", Content = "Clicked without moving it", Duration = 1.5 })
        end,
    })
    Window:AddDraggableLabel({ Name = "Drag me", X = 40, Y = 180 })
    floating:CreateLabel({ Name = "The text contrast warning is in Settings > Themes." })

    -- Custom tab: its Container is a plain frame, so any GUI you make can go in it.
    local Custom = Window:AddCustomTab({ Name = "Custom", Icon = "layout-grid" })
    local banner = Instance.new("TextLabel")
    banner.Size = UDim2.new(1, -20, 0, 60)
    banner.Position = UDim2.fromOffset(10, 10)
    banner.BackgroundTransparency = 1
    banner.TextWrapped = true
    banner.TextSize = 14
    banner.Text = "This page is a custom tab. Its Container is a plain frame, so any GUI you make can go here."
    banner.Parent = Custom.Container

    -- Key tab: every keybind in the window with its key, its mode and whether it is on. Keybinds made later show up too.
    Window:AddKeyTab({ Name = "Keys", Icon = "zap" })

    -- Footer: a line along the bottom of the window.
    Window:SetFooter("Lab build: every card on the Lab page is a new feature")
end


--------------------------------------------------------------------------------
-- Popups
--------------------------------------------------------------------------------

local Popups = Window:CreateTab({ Name = "Popups", Desc = "Notifications and dialogs", Icon = "bell" })

local Notifications = Popups:AddLeftGroupbox({ Name = "Notifications", Icon = "bell" })

for _, Kind in ipairs({ "Success", "Warning", "Error" }) do
    Notifications:CreateButton({
        Name = Kind,
        Callback = function()
            Library:Notify({
                Title = Kind,
                Content = "This is a " .. Kind:lower() .. " notification.",
                Type = Kind,
                Duration = 3,
            })
        end,
    })
end

local Dialogs = Popups:AddRightGroupbox({ Name = "Dialogs", Icon = "message-square" })

Dialogs:CreateButton({
    Name = "Confirm",
    Callback = function()
        Library:Confirm({
            Title = "Reset progress?",
            Content = "This cannot be undone.",
            ConfirmText = "Reset",
            CancelText = "Cancel",
            Callback = function()
                print("[Example] confirmed")
            end,
        })
    end,
})

Dialogs:CreateButton({
    Name = "Dialog",
    Callback = function()
        Library:Dialog({
            Title = "Choose a mode",
            Content = "You can change this later in Settings.",
            Buttons = {
                { Title = "Basic", Callback = function() print("[Example] basic") end },
                { Title = "Balanced", Callback = function() print("[Example] balanced") end },
                { Title = "Full", Variant = "Primary", Callback = function() print("[Example] full") end },
            },
        })
    end,
})

--------------------------------------------------------------------------------
-- Cloud: the library draws the browser, your script is the backend. This
-- keeps the store in a table; a real one would call an API in each callback.
--------------------------------------------------------------------------------

do
    local Current = Window:ExportConfig() -- the current settings as a code
    local Hour, Day = 3600, 86400
    local Store = {
        { Id = "1", Name = "Balanced", Author = "Example", Description = "Sensible defaults for most players.", Tags = { "General" }, Installs = 12840, Likes = 3110, Updated = os.time() - 5 * Hour, Code = Current },
        { Id = "2", Name = "Performance", Author = "Example", Description = "Lower intervals for faster runs.", Tags = { "Speed" }, Installs = 5420, Likes = 1987, Updated = os.time() - 2 * Day, Code = Current },
        { Id = "3", Name = "Overnight", Author = "Example", Description = "Slow and steady for long sessions.", Tags = { "General", "Safe" }, Installs = 22100, Likes = 4203, Updated = os.time() - 9 * Day, Code = Current },
        { Id = "4", Name = "Minimal", Author = "Example", Description = "", Tags = { "Safe" }, Installs = 870, Likes = 402, Updated = os.time() - 30 * 60, Code = Current },
    }
    local function Find(Id)
        for Index, Config in ipairs(Store) do
            if Config.Id == Id then
                return Config, Index
            end
        end
    end

    Window:CreateCloudConfigs({
        Name = "Cloud",
        Tags = { "General", "Speed", "Safe" },
        PageSize = 10,
        OnFetch = function(Query) -- { Search, Sort, Filter, Tag, Page, PageSize, Folder, UserId }
            task.wait(0.4) -- simulated request
            local Result = {}
            for _, Config in ipairs(Store) do
                local Match = Query.Search == "" or Config.Name:lower():find(Query.Search:lower(), 1, true) ~= nil
                if Match and Query.Tag then
                    Match = table.find(Config.Tags, Query.Tag) ~= nil
                end
                if Match and Query.Filter == "Mine" then
                    Match = Config.OwnerId == Query.UserId
                end
                if Match then
                    table.insert(Result, Config)
                end
            end
            table.sort(Result, function(A, B)
                if Query.Sort == "New" then
                    return A.Updated > B.Updated
                elseif Query.Sort == "Installs" then
                    return A.Installs > B.Installs
                end
                return A.Likes > B.Likes
            end)
            local First = (Query.Page - 1) * Query.PageSize
            return { table.unpack(Result, First + 1, math.min(First + Query.PageSize, #Result)) }, First + Query.PageSize < #Result
            -- on failure: return nil, "reason"
        end,
        OnPublish = function(Config) -- { Name, Description, Tags, Code, Count, Folder, Author, AuthorId, OwnerId, Streamer }
            task.wait(0.3)
            Config.Id = tostring(os.clock())
            Config.Installs, Config.Likes, Config.Updated = 0, 0, os.time()
            table.insert(Store, 1, Config)
            return Config -- or false, "reason"
        end,
        OnUpdate = function(Record, Changes) -- Changes.Code is nil when the settings are kept
            local Config = Find(Record.Id)
            for Key, Value in pairs(Changes) do
                Config[Key] = Value
            end
            Config.Updated = os.time()
        end,
        OnDelete = function(Record)
            local _, Index = Find(Record.Id)
            table.remove(Store, Index)
        end,
        OnLike = function(Record, Liked)
            local Config = Find(Record.Id)
            Config.Likes += Liked and 1 or -1
        end,
        OnInstall = function(Record)
            Find(Record.Id).Installs += 1
        end,
        OnReport = function(Record, Reason)
            print("[Example] reported", Record.Name, Reason)
        end,
    })
end

--------------------------------------------------------------------------------
-- ESP: an ordinary tab, like Main. Its file (ESP.luau) is loaded from the repo; Source.luau never builds it.
--------------------------------------------------------------------------------
do
    local espLoaded, espError = pcall(function()
        Library.ESP = loadstring(game:HttpGet("https://raw.githubusercontent.com/longtokaiikari-source/HawkTokaiLib/refs/heads/main/ESP.luau"))()(Library)
    end)
    local function buildEspTab()
    -- Build makes one page for each feature: Players, Names, Boxes, Highlight, Tracers, Health, Skeleton, Arrows,
    -- Visibility, Overlay, Colours and Preview. Each page turns its own feature on; nothing is on until its page says so.
    -- Everything a page sets is also in Library.ESP, so a script can change the same settings without the tab.
    local Esp = Window:CreateTab({ Name = "ESP", Desc = "One page for each feature", Icon = "users" })
    Library.ESP:Build(Esp, Window)

    -- Objects: ESP for one model you pick. Add takes any Model or Part. A setting you leave out keeps its default.
    -- The object draws until you Destroy it, the model leaves the game, or the window unloads (the Unload button).
    local EspObjects = Esp:CreateSubTab({ Name = "Objects" })
    -- A row of pills for one mode out of a few (the segmented control).
    local EspModes = EspObjects:AddRightGroupbox({ Name = "Modes", Icon = "layout-grid" })
    EspModes:CreateSegmented({ Name = "Mode", Desc = "One of a few modes", Options = { "Off", "Low", "High" }, Default = "Low", Callback = function(value)
        Library:Notify({ Title = "Mode", Content = tostring(value), Duration = 2 })
    end })
    local EspSingle = EspObjects:AddLeftGroupbox({ Name = "One model", Icon = "crosshair" })
    local EspTarget = nil -- the object Library.ESP:Add returned, or nil when there is none

    -- BeforeUpdate runs before the components draw the frame, so a color set here is the color that is drawn.
    local function colorByDistance(object)
        local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local near = root ~= nil and (object.CurrentSettings.Model:GetPivot().Position - root.Position).Magnitude < 50
        object.CurrentSettings.Color = near and Color3.fromRGB(255, 70, 70) or Color3.fromRGB(255, 200, 0)
    end

    EspSingle:CreateButton({
        Name = "ESP the model named Target",
        Style = "Primary",
        Callback = function()
            if EspTarget and not EspTarget.Deleted then
                Library:Notify({ Title = "ESP", Content = "Target already has ESP.", Duration = 2 })
                return
            end
            local model = workspace:FindFirstChild("Target")
            if not model then
                Library:Notify({ Title = "ESP", Content = "There is no model named Target in the workspace.", Duration = 3 })
                return
            end
            EspTarget = Library.ESP:Add({
                Model = model,
                Name = "Target",
                ESPType = "Highlight", -- Highlight, SelectionBox, SphereAdornment, CylinderAdornment, Adornment or Text
                MaxDistance = 2000,
                Box2D = { Enabled = true, Color = Color3.fromRGB(255, 200, 0), Filled = false },
                Tracer = { Enabled = true, From = "Bottom", Color = Color3.fromRGB(255, 200, 0) }, -- Top, Bottom, Center or Mouse
                Health = { Enabled = true }, -- a health bar, added to the defaults
                BeforeUpdate = colorByDistance,
                OnDestroyFunc = function()
                    EspTarget = nil
                end,
            })
            Library:Notify({ Title = "ESP", Content = "Target has ESP now.", Duration = 2 })
        end,
    })

    EspSingle:CreateButton({
        Name = "Show or hide it",
        Callback = function()
            if EspTarget and not EspTarget.Deleted then
                EspTarget:ToggleVisibility()
            end
        end,
    })

    EspSingle:CreateButton({
        Name = "Remove it",
        Callback = function()
            if EspTarget then
                EspTarget:Destroy() -- OnDestroyFunc clears EspTarget
            end
        end,
    })

    EspSingle:CreateButton({
        Name = "Clear every ESP object",
        Callback = function()
            -- Removes the objects you added. The Players tab and the preview make their own again on the next frame.
            Library.ESP:Clear()
        end,
    })
    end
    if not espLoaded then
        warn("ESP not loaded, the rest of the example still runs: " .. tostring(espError))
    else
        local okEsp, errEsp = pcall(buildEspTab)
        if not okEsp then
            warn("[HawkTokaiLib] the ESP tab could not be built: " .. tostring(errEsp))
        end
    end
end

--------------------------------------------------------------------------------
-- Settings
--------------------------------------------------------------------------------

local Settings = Window:CreateTab({ Name = "Settings", Icon = "settings" })

local Interface = Settings:AddLeftGroupbox({ Name = "Interface", Icon = "monitor" })

Interface:CreateKeybind({
    Name = "Toggle UI",
    CurrentKeybind = "RightControl",
    OnChanged = function(Key)
        Window:SetKeybind(Key)
    end,
})

Interface:CreateDropdown({
    Name = "Toggle Button",
    Options = { "Mobile only", "Mobile & PC" },
    CurrentOption = "Mobile only",
    AllowNone = false,
    Flag = "ToggleButtonPlatform",
    Callback = function(Option)
        Window:SetToggleButtonPlatform(Option == "Mobile & PC" and "Both" or "Mobile")
    end,
})

Interface:CreateToggle({
    Name = "Backdrop",
    CurrentValue = true,
    Flag = "Backdrop",
    Callback = function(Value)
        Window:SetBackdrop(Value)
    end,
})

Interface:CreateSlider({
    Name = "Backdrop Tint",
    Range = { 0, 90 },
    Increment = 5,
    Suffix = "%",
    CurrentValue = 45,
    Flag = "BackdropTint",
    Callback = function(Value)
        Window:SetBackdropTint(Value / 100)
    end,
})

Interface:CreateButton({
    Name = "Unload",
    Icon = "power",
    Callback = function()
        Library:Confirm({
            Title = "Unload Example?",
            ConfirmText = "Unload",
            Callback = function()
                Window:Destroy()
            end,
        })
    end,
})

Settings:CreateConfigManager({ Name = "Configs", Side = "Left" }) -- builds its own groupbox
Settings:CreateThemeManager({ Name = "Themes", Side = "Right" })

Window:LoadAutoload() -- loads the config marked as autoload, if any
