
---@class RecCore.Shared.Enum
local enum = {}

---@enum RecCore.Shared.Enum.GroupTypes
enum.groupTypes = {
    job = "job",
    gang = "gang",
}

---@enum RecCore.Shared.Enum.Genders
enum.genders = {
    male = "male",
    female = "female",
}

---@enum RecCore.Shared.Enum.MoneyActions
enum.moneyActions = {
    add = "add",
    remove = "remove",
    set = "set",
}

---@enum RecCore.Shared.Enum.UnloadReasons
enum.unloadReasons = {
    dropped = "dropped",
    logout = "logout",
    switch = "switch",
    stop = "stop",
}

---@enum RecCore.Shared.Enum.Errors
enum.errors = {
    notActive = "notActive",
    databaseNotReady = "databaseNotReady",
    invalidInput = "invalidInput",
    slotsFull = "slotsFull",
    notFound = "notFound",
    alreadyLoaded = "alreadyLoaded",
    notAllowed = "notAllowed",
    busy = "busy",
    generic = "generic",
}

return enum
