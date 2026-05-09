local padsManager = {}

local padColor = false
local padPos = Vector3.new(0, 0, 0)
local padSize = 6

function padsManager.createPad()
    local pad = Instance.new("Part")
    pad.Size = Vector3.new(padSize, 1, padSize)
    pad.Material = Enum.Material.SmoothPlastic
    pad.Anchored = true
    if padColor then
        pad.BrickColor = BrickColor.new("White")
    else
        pad.BrickColor = BrickColor.new("Grey")
    end
    
    return pad
end

function padsManager:Square(amount)
    for _ = 1, amount do
        padPos = Vector3.new(padPos.X + padSize, padPos.Y, 0)
        padColor = not padColor
        for _ = 1, amount do
            local pad = self.createPad()
            pad.Position = padPos
            pad.Parent = workspace

            padPos = padPos + Vector3.new(0, 0, padSize)

            padColor = not padColor
        end
    end

    padPos = Vector3.new(0,0,0)
end

function padsManager:Spawn(amount, shape)
    if shape == "Square" then
        self:Square(amount)
    end
end



return padsManager