-- VioletUI + Flight Menu: missing-tail patch
-- Use this only after the original script's line:
-- local function setOpen(state)
--     isOpen = state == true
--     window
--
-- Replace that unfinished tail with this code.

local function setOpen(state)
    isOpen = state == true
    window.Visible = isOpen
    floatBtn.Visible = true
end

local function setCollapsed(state)
    isCollapsed = state == true
    body.Visible = not isCollapsed

    tween(window, 0.2, {
        Size = UDim2.fromOffset(
            BASE_W,
            isCollapsed and 52 or BASE_H
        )
    })

    updateScale()
end

connect(closeBtn.MouseButton1Click, function()
    setOpen(false)
end)

connect(minBtn.MouseButton1Click, function()
    setCollapsed(not isCollapsed)
end)

connect(floatBtn.MouseButton1Click, function()
    setOpen(not isOpen)
end)

-- Window dragging: mouse and touch
local draggingWindow = false
local dragStart
local startPosition

connect(topbar.InputBegan, function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        draggingWindow = true
        dragStart = input.Position
        startPosition = window.Position
    end
end)

connect(UserInputService.InputChanged, function(input)
    if draggingWindow and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        window.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

connect(UserInputService.InputEnded, function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        draggingWindow = false
    end
end)

-- Keyboard controls
connect(UserInputService.InputBegan, function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.RightControl then
        setOpen(not isOpen)
    elseif input.KeyCode == Enum.KeyCode.F then
        setFlight(not Flight.Enabled)
    end
end)

-- Clear flight forces when the character is removed
connect(LocalPlayer.CharacterRemoving, function()
    clearFlightForces()
end)

notify("Violet UI Loaded")
