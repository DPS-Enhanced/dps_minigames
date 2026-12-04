-- DPS Enhanced: this resource is the DPS build of tobs_minigames and answers to that name.
--
-- "provide" in the manifest covers starting the resource and finding its files. It does not
-- cover one script calling another's functions: those are events named after the resource. So
-- every function this resource offers is offered twice, once under its own name and once under
-- the old one. A script that says exports.tobs_minigames:Lockpick(...) keeps working.
--
-- This file is loaded first, before anything is offered.

local OLD_NAME <const> = 'tobs_minigames'

if GetCurrentResourceName() ~= OLD_NAME then
    local how = getmetatable(exports)
    local offer = how.__call

    how.__call = function(self, name, fn)
        offer(self, name, fn)

        AddEventHandler(('__cfx_export_%s_%s'):format(OLD_NAME, name), function(setCallback)
            setCallback(fn)
        end)
    end
end
