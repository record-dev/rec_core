
---@type RecCore.Shared.Config
local shCfg = require "@rec_core.config.sh_config"

---@type RecCore.Shared.Enum
local shEnums = require "@rec_core.shared.sh_enum"
local groupTypes = shEnums.groupTypes

---@type RecCore.Shared.Functions
local functions = require "@rec_core.shared.sh_functions"

---@type RecCore.Shared.Events
local events = require "@rec_core.shared.sh_event"

---@type RecCore.Shared.Groups
local shGroups = require "@rec_core.shared.sh_groups"

---@type RecCore.Locales
local locales = require ("@rec_core.locales.".. shCfg.language)

---@type RecCore.Server.Utils
local utils = require "@rec_core.server.sv_utils"

---@type RecCore.Server.Handler
local handler = require "@rec_core.handler.sv_handler"

---@type RecCore.Server.Repository
local repository = require "@rec_core.server.sv_repository"

---@type RecCore.Server.Manager.ServerManager
local serverManager = require "@rec_core.server.manager.sv_serverManager"

---@type RecCore.Server.Modules.Players
local players = require "@rec_core.server.modules.sv_players"

---[[
---     Jobs and gangs of loaded characters
---]]
---@class RecCore.Server.Modules.Groups
local groups = {}

---[[
---     Announce a group change to the client, the handler and the server
---]]
---@param groupType RecCore.Shared.Enum.GroupTypes
---@param character RecCore.Server.Class.Character
---@param group RecCore.Shared.Character.Group
---@param oldGroup RecCore.Shared.Character.Group
local function announce(groupType, character, group, oldGroup)
    local info = character.info
    local playerId = info.playerId

    if groupType == groupTypes.job then

        ---@type RecCore.Server.Main.JobUpdate.Payload
        local payload = {
            citizenId = info.citizenId,
            job = functions:deepCopy(group),
            oldJob = oldGroup,
        }

        TriggerClientEvent(events.client.updateJob, playerId, payload)

        -- extension point
        handler:onJobUpdate(playerId, payload)

        TriggerEvent(events.server.onJobUpdate, playerId, payload)

        utils:notify(playerId, "info", locales.notify.title, (locales.notify.jobUpdated):format(group.label, group.grade.name))
        return
    end

    ---@type RecCore.Server.Main.GangUpdate.Payload
    local payload = {
        citizenId = info.citizenId,
        gang = functions:deepCopy(group),
        oldGang = oldGroup,
    }

    TriggerClientEvent(events.client.updateGang, playerId, payload)

    -- extension point
    handler:onGangUpdate(playerId, payload)

    TriggerEvent(events.server.onGangUpdate, playerId, payload)

    utils:notify(playerId, "info", locales.notify.title, (locales.notify.gangUpdated):format(group.label, group.grade.name))
end

---@param groupType RecCore.Shared.Enum.GroupTypes
---@param playerId integer
---@return RecCore.Shared.Character.Group|nil
function groups:get(groupType, playerId)

    local character = serverManager:getCharacterByPlayerId(playerId)
    if character == nil then
        return nil
    end

    return functions:deepCopy(character.info[groupType])
end

---[[
---     Give a loaded character a job or gang
---]]
---@param groupType RecCore.Shared.Enum.GroupTypes
---@param playerId integer
---@param name string
---@param grade? integer defaults to 0
---@return boolean
function groups:set(groupType, playerId, name, grade)

    local character = serverManager:getCharacterByPlayerId(playerId)
    if character == nil then
        utils:debugPrint(("^3character is not loaded... playerId: %s^0"):format(tostring(playerId)))
        return false
    end

    local group = shGroups:resolve(groupType, name, grade)
    if group == nil then
        utils:debugPrint(("^3unknown %s or grade... name: %s, grade: %s^0"):format(groupType, tostring(name), tostring(grade)))
        return false
    end

    local oldGroup = character.info[groupType]

    character:setGroup(groupType, group)

    announce(groupType, character, group, oldGroup)

    players:saveIfImmediate(character.info.citizenId)

    return true
end

---[[
---     Clock a loaded character in or out
---]]
---@param playerId integer
---@param onDuty boolean
---@return boolean
function groups:setDuty(playerId, onDuty)

    local character = serverManager:getCharacterByPlayerId(playerId)
    if character == nil then
        utils:debugPrint(("^3character is not loaded... playerId: %s^0"):format(tostring(playerId)))
        return false
    end

    if type(onDuty) ~= "boolean" then
        return false
    end

    local info = character.info

    if info.job.onDuty == onDuty then
        return true
    end

    local oldJob = functions:deepCopy(info.job)

    local job = functions:deepCopy(info.job)
    job.onDuty = onDuty

    character:setGroup(groupTypes.job, job)

    ---@type RecCore.Server.Main.JobUpdate.Payload
    local jobPayload = {
        citizenId = info.citizenId,
        job = functions:deepCopy(job),
        oldJob = oldJob,
    }

    TriggerClientEvent(events.client.updateJob, playerId, jobPayload)

    ---@type RecCore.Server.Main.DutyChange.Payload
    local payload = {
        citizenId = info.citizenId,
        onDuty = onDuty,
        job = functions:deepCopy(job),
    }

    -- extension point
    handler:onDutyChange(playerId, payload)

    TriggerEvent(events.server.onDutyChange, playerId, payload)

    utils:notify(playerId, "info", locales.notify.title, onDuty == true and locales.notify.dutyOn or locales.notify.dutyOff)

    players:saveIfImmediate(info.citizenId)

    return true
end

---[[
---     Whether a loaded character holds one of the groups
---]]
---@param groupType RecCore.Shared.Enum.GroupTypes
---@param playerId integer
---@param names string|string[]
---@param grades? table<integer, true>|integer[]
---@param onDutyOnly? boolean
---@return boolean
function groups:has(groupType, playerId, names, grades, onDutyOnly)

    local character = serverManager:getCharacterByPlayerId(playerId)
    if character == nil then
        return false
    end

    return shGroups:matches(character.info[groupType], names, grades, onDutyOnly)
end

---[[
---     How many loaded characters hold one of the groups
---]]
---@param groupType RecCore.Shared.Enum.GroupTypes
---@param names string|string[]
---@param grades? table<integer, true>|integer[]
---@param onDutyOnly? boolean
---@return integer
function groups:count(groupType, names, grades, onDutyOnly)

    ---@type integer
    local count = 0

    for _, character in pairs(serverManager.info.characters) do
        if shGroups:matches(character.info[groupType], names, grades, onDutyOnly) == true then
            count += 1
        end
    end

    return count
end

---[[
---     Give a character that is not loaded a job or gang, straight to the DB
---]]
---@param groupType RecCore.Shared.Enum.GroupTypes
---@param citizenId string
---@param name string
---@param grade? integer
---@return boolean
function groups:setOffline(groupType, citizenId, name, grade)

    if serverManager:getCharacter(citizenId) ~= nil then
        utils:debugPrint(("^3character is loaded, use the online export instead... citizenId: %s^0"):format(citizenId))
        return false
    end

    local group = shGroups:resolve(groupType, name, grade)
    if group == nil then
        utils:debugPrint(("^3unknown %s or grade... name: %s, grade: %s^0"):format(groupType, tostring(name), tostring(grade)))
        return false
    end

    local record = repository:getCharacter(citizenId)
    if record == nil then
        utils:debugPrint(("^3character is not founded... citizenId: %s^0"):format(citizenId))
        return false
    end

    return repository:updateCharacter(citizenId, { [groupType] = shGroups:toStored(group), })
end

return groups
