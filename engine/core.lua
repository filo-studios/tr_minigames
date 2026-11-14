local math3d = TR.math
Mat, Vec = math3d.Mat, math3d.Vec
Lerp, Clamp, AngleDelta = math3d.lerp, math3d.clamp, math3d.angleDelta
Rope = TR.rope

-- Loaded now, not on first use, so its events are there before anyone plays.
Mirror = TR.mirror
Mirror.configure({
    range = Config.mirror.range,
    soundRange = Config.mirror.soundRange,
    rate = Config.mirror.rate,
    volume = Config.volume,
})

if not IsDuplicityVersion() then
    Scene = TR.scene

    -- Runs a minigame with the inventory locked. The hotbar keys are key mappings, which DisableAllControlActions
    -- doesn't block, so tool keys (1-3) would otherwise use hotbar items mid-game.
    function Playing(run, ...)
        local ox = GetResourceState('ox_inventory') == 'started'
        if ox then
            exports.ox_inventory:closeInventory()
            LocalPlayer.state:set('invBusy', true, true)
        end

        local results = table.pack(pcall(run, ...))

        if ox then LocalPlayer.state:set('invBusy', false, true) end
        if not results[1] then error(results[2], 0) end
        return table.unpack(results, 2, results.n)
    end
end
