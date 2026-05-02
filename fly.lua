-- Flying script

-- Variables to track the flying state
local isFlying = false

-- Function to toggle flying mode
function toggleFly()
    isFlying = not isFlying
end

-- Function to handle key inputs
function onInput(input)
    if input.KeyCode == Enum.KeyCode.F then
        toggleFly()
    end
    
    if isFlying then
        if input.KeyCode == Enum.KeyCode.W then
            -- Move up
            -- Your logic to move up
        elseif input.KeyCode == Enum.KeyCode.S then
            -- Move down
            -- Your logic to move down
        elseif input.KeyCode == Enum.KeyCode.Space then
            -- Go up
            -- Your logic to ascend
        elseif input.KeyCode == Enum.KeyCode.Control then
            -- Go down
            -- Your logic to descend
        end
    end
end

-- Connect the input event to the function
game:GetService("UserInputService").InputBegan:Connect(onInput)