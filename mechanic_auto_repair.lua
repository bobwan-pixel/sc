-- Auto Mechanic Repair Script for SAMP

-- Function to handle the mechanic repair services
function startRepairService(playerId)
    -- Check if player is a mechanic
    if not isMechanic(playerId) then
        return proxChat(playerId, "You are not a mechanic! You cannot use this service.")
    end

    -- Start the repair process
    proxChat(playerId, "Welcome to the Auto Repair Service! Please wait for 30 seconds...")
    wait(30000)  -- 30 second check delay

    -- Inform customer about the repair process
    proxChat(playerId, "Repair process is starting now!")
    for i = 1, 2 do
        updateRepairProgress(playerId, i)
        wait(17500)  -- 35 seconds / 2 parts
    end

    proxChat(playerId, "Your vehicle has been repaired!")
end

-- Function to check if player is a mechanic
function isMechanic(playerId)
    -- Logic to check player role
    return true -- Replace with actual role-check logic
end

-- Function to update repair progress
function updateRepairProgress(playerId, part)
    if part == 1 then
        proxChat(playerId, "Repairing engine... (1/2)")
    else
        proxChat(playerId, "Repairing body and tires... (2/2)")
    end
end

-- ProxChat message function
function proxChat(playerId, message)
    -- Send the ProxChat message to customer
    print("[ProxChat] Player " .. playerId .. ": " .. message)
end

-- Tools required: Wrench, Screwdriver, Jack
-- Job restriction: Only available to players with Mechanic job.
