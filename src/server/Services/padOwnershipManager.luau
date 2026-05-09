local padOwnershipManager = {}
padOwnershipManager.ClaimedPads = {}

function padOwnershipManager.checkIfPlayerCanClaimPad(player, pad)
    

    return false
end

function padOwnershipManager.claimPad(player, pad)
    local canClaim = padOwnershipManager.checkIfPlayerCanClaimPad(player, pad)
    if not canClaim then return print(player, "Can not claim pad:", pad) end

    padOwnershipManager.ClaimedPads[pad] = player.UserId
end

function padOwnershipManager.getPadOwner(pad)
    return padOwnershipManager.ClaimedPads[pad]
end


function padOwnershipManager.init()
    
end

return padOwnershipManager