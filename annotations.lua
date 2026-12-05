---@meta

---[[
---     Exports
---]]

exports.rec_core = {}

---[[
---     Lifecycle (server)
---]]

---**`SERVER`**
---
---Whether the core finished booting
---@return boolean
function exports.rec_core:isActive() end

---**`SERVER`**
---
---Whether a player has a character loaded
---@param playerId integer
---@return boolean
function exports.rec_core:isLoaded(playerId) end

---**`SERVER`**
---
---Server ids of every player with a character loaded
---@return integer[]
function exports.rec_core:getPlayerIds() end

---**`SERVER`**
---
---Every loaded character, as copies
---@return RecCore.Server.Character[]
function exports.rec_core:getPlayers() end

---**`SERVER`**
---
---The loaded character of a player, as a copy
---@param playerId integer
---@return RecCore.Server.Character|nil
function exports.rec_core:getPlayerData(playerId) end

---**`SERVER`**
---
---@param playerId integer
---@return string|nil
function exports.rec_core:getCitizenIdByPlayerId(playerId) end

---**`SERVER`**
---
---@param citizenId string
---@return integer|nil
function exports.rec_core:getPlayerIdByCitizenId(citizenId) end

---**`SERVER`**
---
---The identifier characters are tied to (config.identifiers), e.g. license2:...
---@param playerId integer
---@return string|nil
function exports.rec_core:getIdentifier(playerId) end

---**`SERVER`**
---
---Every character of one identifier, from the DB
---@param license string
---@return RecCore.Server.Character[]|nil
function exports.rec_core:getCharactersByLicense(license) end

---**`SERVER`**
---
---A character from the DB, loaded or not
---Queries the DB directly, do not call it often
---@param citizenId string
---@return RecCore.Server.Character|nil
function exports.rec_core:getOfflineCharacter(citizenId) end

---**`SERVER`**
---
---Delete a character that is not loaded, with every value stored for it
---@param citizenId string
---@return boolean
function exports.rec_core:deleteCharacter(citizenId) end

---**`SERVER`**
---
---Save the character and send the player back to the character menu
---@param playerId integer
---@return boolean
function exports.rec_core:logout(playerId) end

---**`SERVER`**
---
---Write the unsaved changes of a player right now
---Normally autosave and the player leaving already write, so you rarely need this
---@param playerId integer
---@return boolean
function exports.rec_core:save(playerId) end

---**`SERVER`**
---
---Write the unsaved changes of everyone right now
---@return integer number of characters whose save failed
function exports.rec_core:saveAll() end

---**`SERVER`**
---
---ACE check, the console (0) passes everything
---@param playerId integer
---@param permission string e.g. "group.admin"
---@return boolean
function exports.rec_core:hasPermission(playerId, permission) end

---[[
---     Money (server)
---]]

---**`SERVER`**
---
---The accounts as configured
---@return table<string, RecCore.Config.Account>
function exports.rec_core:getAccounts() end

---**`SERVER`**
---
---@param playerId integer
---@param account string
---@return integer|nil
function exports.rec_core:getMoney(playerId, account) end

---**`SERVER`**
---
---@param playerId integer
---@return table<string, integer>|nil
function exports.rec_core:getMoneys(playerId) end

---**`SERVER`**
---
---Add to an account
---A missing reason is recorded as "@<your resource>", so give one
---@param playerId integer
---@param account string
---@param amount integer positive whole number
---@param reason? string
---@return boolean
function exports.rec_core:addMoney(playerId, account, amount, reason) end

---**`SERVER`**
---
---Take from an account, fails when the balance would go below 0 unless the account allows it
---@param playerId integer
---@param account string
---@param amount integer positive whole number
---@param reason? string
---@return boolean
function exports.rec_core:removeMoney(playerId, account, amount, reason) end

---**`SERVER`**
---
---Set the balance of an account
---@param playerId integer
---@param account string
---@param amount integer the new balance
---@param reason? string
---@return boolean
function exports.rec_core:setMoney(playerId, account, amount, reason) end

---**`SERVER`**
---
---Add to an account of a character that is not loaded, straight to the DB
---Fails for loaded characters, use addMoney for those
---@param citizenId string
---@param account string
---@param amount integer
---@param reason? string
---@return boolean
function exports.rec_core:addOfflineMoney(citizenId, account, amount, reason) end

---**`SERVER`**
---
---@param citizenId string
---@param account string
---@param amount integer
---@param reason? string
---@return boolean
function exports.rec_core:removeOfflineMoney(citizenId, account, amount, reason) end

---[[
---     Jobs and gangs (server)
---]]

---**`SERVER`**
---
---Every job as configured
---@return table<string, RecCore.Shared.Groups.Label>
function exports.rec_core:getJobs() end

---**`SERVER`**
---
---Every gang as configured
---@return table<string, RecCore.Shared.Groups.Label>
function exports.rec_core:getGangs() end

---**`SERVER`**
---
---@param playerId integer
---@return RecCore.Shared.Character.Group|nil
function exports.rec_core:getJob(playerId) end

---**`SERVER`**
---
---@param playerId integer
---@return RecCore.Shared.Character.Group|nil
function exports.rec_core:getGang(playerId) end

---**`SERVER`**
---
---@param playerId integer
---@param name string job name
---@param grade? integer defaults to 0
---@return boolean
function exports.rec_core:setJob(playerId, name, grade) end

---**`SERVER`**
---
---@param playerId integer
---@param name string gang name
---@param grade? integer defaults to 0
---@return boolean
function exports.rec_core:setGang(playerId, name, grade) end

---**`SERVER`**
---
---@param playerId integer
---@param onDuty boolean
---@return boolean
function exports.rec_core:setDuty(playerId, onDuty) end

---**`SERVER`**
---
---@param playerId integer
---@param job string|string[]
---@param grades? table<integer, true>|integer[] allowed grade levels, nil allows all
---@param onDutyOnly? boolean
---@return boolean
function exports.rec_core:hasJob(playerId, job, grades, onDutyOnly) end

---**`SERVER`**
---
---@param playerId integer
---@param gang string|string[]
---@param grades? table<integer, true>|integer[]
---@return boolean
function exports.rec_core:hasGang(playerId, gang, grades) end

---**`SERVER`**
---
---How many loaded characters hold one of the jobs
---@param job string|string[]
---@param grades? table<integer, true>|integer[]
---@param onDutyOnly? boolean
---@return integer
function exports.rec_core:countPlayersByJob(job, grades, onDutyOnly) end

---**`SERVER`**
---
---@param gang string|string[]
---@param grades? table<integer, true>|integer[]
---@return integer
function exports.rec_core:countPlayersByGang(gang, grades) end

---**`SERVER`**
---
---Give a character that is not loaded a job, straight to the DB
---@param citizenId string
---@param name string
---@param grade? integer
---@return boolean
function exports.rec_core:setOfflineJob(citizenId, name, grade) end

---**`SERVER`**
---
---@param citizenId string
---@param name string
---@param grade? integer
---@return boolean
function exports.rec_core:setOfflineGang(citizenId, name, grade) end

---[[
---     Charinfo and metadata (server)
---]]

---**`SERVER`**
---
---@param playerId integer
---@return RecCore.Shared.Character.Charinfo|nil
function exports.rec_core:getCharinfo(playerId) end

---**`SERVER`**
---
---@param playerId integer
---@param key string
---@param value string|number|boolean|table|nil
---@return boolean
function exports.rec_core:setCharinfo(playerId, key, value) end

---**`SERVER`**
---
---@param playerId integer
---@param key string
---@return any
function exports.rec_core:getMetadata(playerId, key) end

---**`SERVER`**
---
---@param playerId integer
---@return table<string, any>|nil
function exports.rec_core:getAllMetadata(playerId) end

---**`SERVER`**
---
---Passing nil as value deletes the key
---@param playerId integer
---@param key string
---@param value any string | number | boolean | table only
---@return boolean
function exports.rec_core:setMetadata(playerId, key, value) end

---[[
---     Value store (server)
---     One row per (namespace, key), use your resource name as the namespace
---]]

---**`SERVER`**
---
---@param playerId integer
---@param namespace string usually your own resource name
---@param dataKey string
---@return any
function exports.rec_core:getValue(playerId, namespace, dataKey) end

---**`SERVER`**
---
---Every value in a namespace at once, as a copy
---@param playerId integer
---@param namespace string
---@return table<string, any>|nil
function exports.rec_core:getValues(playerId, namespace) end

---**`SERVER`**
---
---Passing nil as value deletes it
---@param playerId integer
---@param namespace string usually your own resource name
---@param dataKey string
---@param value any string | number | boolean | table only
---@return boolean
function exports.rec_core:setValue(playerId, namespace, dataKey, value) end

---**`SERVER`**
---
---Write every value in a namespace at once
---@param playerId integer
---@param namespace string
---@param values table<string, any>
---@return boolean
function exports.rec_core:setValues(playerId, namespace, values) end

---**`SERVER`**
---
---@param playerId integer
---@param namespace string
---@param dataKey string
---@return boolean
function exports.rec_core:removeValue(playerId, namespace, dataKey) end

---**`SERVER`**
---
---Delete a whole namespace
---@param playerId integer
---@param namespace string
---@return boolean
function exports.rec_core:removeNamespace(playerId, namespace) end

---**`SERVER`**
---
---A value of a character that is not loaded
---Queries the DB directly, do not call it often
---@param citizenId string
---@param namespace string
---@param dataKey? string omit it to get the whole namespace
---@return any
function exports.rec_core:getOfflineValue(citizenId, namespace, dataKey) end

---**`SERVER`**
---
---Write a value of a character that is not loaded
---Fails for loaded characters, use setValue for those
---@param citizenId string
---@param namespace string
---@param dataKey string
---@param value any
---@return boolean
function exports.rec_core:setOfflineValue(citizenId, namespace, dataKey, value) end

---**`SERVER`**
---
---The shared config, as a copy
---@return RecCore.Shared.Config
function exports.rec_core:getConfig() end

---[[
---     Client
---]]

---**`CLIENT`**
---
---Whether our character is loaded
---@return boolean
function exports.rec_core:isLoaded() end

---**`CLIENT`**
---
---Our character, as a copy
---@return RecCore.Shared.Character|nil
function exports.rec_core:getPlayerData() end

---**`CLIENT`**
---
---@return string|nil
function exports.rec_core:getCitizenId() end

---**`CLIENT`**
---
---@return RecCore.Shared.Character.Charinfo|nil
function exports.rec_core:getCharinfo() end

---**`CLIENT`**
---
---@return RecCore.Shared.Character.Group|nil
function exports.rec_core:getJob() end

---**`CLIENT`**
---
---@return RecCore.Shared.Character.Group|nil
function exports.rec_core:getGang() end

---**`CLIENT`**
---
---@param account string
---@return integer|nil
function exports.rec_core:getMoney(account) end

---**`CLIENT`**
---
---@return table<string, integer>|nil
function exports.rec_core:getMoneys() end

---**`CLIENT`**
---
---@param key string
---@return any
function exports.rec_core:getMetadata(key) end

---**`CLIENT`**
---
---One of our own values
---Namespaces listed in sync.blockedNamespaces in sv_config.lua are never sent, so they read as nil
---@param namespace string
---@param dataKey string
---@return any
function exports.rec_core:getValue(namespace, dataKey) end

---**`CLIENT`**
---
---All our own values in a namespace, as a copy
---@param namespace string
---@return table<string, any>|nil
function exports.rec_core:getValues(namespace) end

---**`CLIENT`**
---
---@param job string|string[]
---@param grades? table<integer, true>|integer[]
---@param onDutyOnly? boolean
---@return boolean
function exports.rec_core:hasJob(job, grades, onDutyOnly) end

---**`CLIENT`**
---
---@param gang string|string[]
---@param grades? table<integer, true>|integer[]
---@return boolean
function exports.rec_core:hasGang(gang, grades) end

---**`CLIENT`**
---
---Back to the character menu
---@return boolean
function exports.rec_core:logout() end

---[[
---     Exports End
---]]

---[[
---     Events
---
---     server (TriggerEvent, listen with AddEventHandler)
---         rec_core:server:onPlayerLoaded        (playerId, RecCore.Server.Main.PlayerLoaded.Payload)
---         rec_core:server:onPlayerUnloaded      (playerId, RecCore.Server.Main.PlayerUnloaded.Payload)
---         rec_core:server:onCharacterCreated    (playerId, RecCore.Server.Main.CharacterCreated.Payload)
---         rec_core:server:onCharacterDeleted    (playerId, RecCore.Server.Main.CharacterDeleted.Payload)
---         rec_core:server:onMoneyChange         (playerId, RecCore.Server.Main.MoneyChange.Payload)
---         rec_core:server:onOfflineMoneyChange  (RecCore.Server.Main.OfflineMoneyChange.Payload)
---         rec_core:server:onJobUpdate           (playerId, RecCore.Server.Main.JobUpdate.Payload)
---         rec_core:server:onGangUpdate          (playerId, RecCore.Server.Main.GangUpdate.Payload)
---         rec_core:server:onDutyChange          (playerId, RecCore.Server.Main.DutyChange.Payload)
---         rec_core:server:onCharinfoChange      (playerId, RecCore.Server.Main.CharinfoChange.Payload)
---         rec_core:server:onMetadataChange      (playerId, RecCore.Server.Main.MetadataChange.Payload)
---         rec_core:server:onValueChange         (playerId, RecCore.Server.Main.ValueChange.Payload)
---
---     client (local TriggerEvent, listen with AddEventHandler)
---         rec_core:client:onPlayerLoaded        (RecCore.Client.Main.PlayerLoaded.Payload)
---         rec_core:client:onPlayerUnloaded      (RecCore.Client.Main.PlayerUnloaded.Payload)
---         rec_core:client:onMoneyChange         (RecCore.Server.Main.MoneyChange.Payload)
---         rec_core:client:onJobUpdate           (RecCore.Server.Main.JobUpdate.Payload)
---         rec_core:client:onGangUpdate          (RecCore.Server.Main.GangUpdate.Payload)
---         rec_core:client:onCharinfoChange      (RecCore.Server.Main.CharinfoChange.Payload)
---         rec_core:client:onMetadataChange      (RecCore.Server.Main.MetadataChange.Payload)
---         rec_core:client:onValueChange         (RecCore.Client.Main.UpdateValue.Payload)
---
---     state bag
---         Player(playerId).state.citizenId       while a character is loaded
---]]

---[[
---     Character
---]]

---The character as the client sees it
---@class RecCore.Shared.Character
---@field citizenId string
---@field slot integer
---@field charinfo RecCore.Shared.Character.Charinfo
---@field job RecCore.Shared.Character.Group
---@field gang RecCore.Shared.Character.Group
---@field money table<string, integer> account -> balance
---@field metadata table<string, any>
---@field position RecCore.Shared.Position|nil where the last save left it
---@field lastLoggedOutAt? string|integer

---The character as the server sees it
---@class RecCore.Server.Character: RecCore.Shared.Character
---@field playerId integer|nil nil when read from the DB while offline
---@field license string
---@field loadedAt? integer os.time() of the load

---@class RecCore.Shared.Character.Charinfo
---@field firstname string
---@field lastname string
---@field birthdate string YYYY-MM-DD
---@field gender RecCore.Shared.Enum.Genders
---@field nationality string
---@field [string] any anything setCharinfo added

---@class RecCore.Shared.Character.Group
---@field name string
---@field label string
---@field type? string
---@field grade RecCore.Shared.Character.Group.Grade
---@field onDuty? boolean job only

---@class RecCore.Shared.Character.Group.Grade
---@field level integer
---@field name string
---@field isBoss boolean
---@field payment integer

---What the DB keeps of a group
---@class RecCore.Shared.Character.StoredGroup
---@field name string
---@field grade integer
---@field onDuty? boolean

---@class RecCore.Shared.Position
---@field x number
---@field y number
---@field z number
---@field w number heading

---[[
---     Config
---]]

---@class RecCore.Config.Account
---@field label string
---@field default integer balance a new character starts with
---@field allowNegative? boolean

---@class RecCore.Config.Group
---@field label string
---@field type? string
---@field defaultDuty? boolean job only
---@field grades table<integer, RecCore.Config.Group.Grade>

---@class RecCore.Config.Group.Grade
---@field name string
---@field payment? integer
---@field isBoss? boolean

---@class RecCore.Config.Job: RecCore.Config.Group
---@field defaultDuty? boolean

---@class RecCore.Config.Gang: RecCore.Config.Group

---[[
---     Server event payloads
---]]

---@class RecCore.Server.Main.PlayerLoaded.Payload
---@field citizenId string
---@field character RecCore.Server.Character

---@class RecCore.Server.Main.PlayerUnloaded.Payload
---@field citizenId string
---@field reason RecCore.Shared.Enum.UnloadReasons

---@class RecCore.Server.Main.CharacterCreated.Payload
---@field citizenId string
---@field character RecCore.Server.Character

---@class RecCore.Server.Main.CharacterDeleted.Payload
---@field citizenId string

---@class RecCore.Server.Main.MoneyChange.Payload
---@field citizenId string
---@field account string
---@field action RecCore.Shared.Enum.MoneyActions
---@field amount integer the argument of the call: the delta for add / remove, the new balance for set
---@field delta integer balance after minus balance before, negative for a removal
---@field balance integer balance after
---@field reason string never empty, "@<resource>" when the caller gave none
---@field resource string resource that made the change

---@class RecCore.Server.Main.OfflineMoneyChange.Payload: RecCore.Server.Main.MoneyChange.Payload

---@class RecCore.Server.Main.JobUpdate.Payload
---@field citizenId string
---@field job RecCore.Shared.Character.Group
---@field oldJob RecCore.Shared.Character.Group

---@class RecCore.Server.Main.GangUpdate.Payload
---@field citizenId string
---@field gang RecCore.Shared.Character.Group
---@field oldGang RecCore.Shared.Character.Group

---@class RecCore.Server.Main.DutyChange.Payload
---@field citizenId string
---@field onDuty boolean
---@field job RecCore.Shared.Character.Group

---@class RecCore.Server.Main.CharinfoChange.Payload
---@field citizenId string
---@field key string
---@field oldValue any
---@field newValue any
---@field charinfo RecCore.Shared.Character.Charinfo the whole charinfo after the change

---@class RecCore.Server.Main.MetadataChange.Payload
---@field citizenId string
---@field key string
---@field oldValue any
---@field newValue any

---@class RecCore.Server.Main.ValueChange.Payload
---@field citizenId string
---@field namespace string
---@field dataKey string
---@field oldValue any
---@field newValue any

---[[
---     Client event payloads
---]]

---@class RecCore.Client.Main.PlayerLoaded.Payload
---@field character RecCore.Shared.Character

---@class RecCore.Client.Main.PlayerUnloaded.Payload
---@field reason RecCore.Shared.Enum.UnloadReasons

---@class RecCore.Client.Main.SyncPlayerData.Payload
---@field character RecCore.Shared.Character
---@field data table<string, table<string, any>> namespace -> dataKey -> value, blocked namespaces left out

---@class RecCore.Client.Main.UpdateValue.Payload
---@field namespace string
---@field dataKey string
---@field value any

---@class RecCore.Client.Main.Reset.Payload
---@field reason RecCore.Shared.Enum.UnloadReasons

---@class RecCore.Client.Main.Notify.Payload
---@field type "info" | "success" | "warning" | "error"
---@field title string
---@field description string
---@field duration? integer

---[[
---     Callback payloads
---]]

---@class RecCore.Server.Callbacks.GetStatus.Return
---@field active boolean
---@field databaseReady boolean
---@field character? RecCore.Shared.Character set when the server already has one loaded
---@field data? table<string, table<string, any>>

---@class RecCore.Server.Callbacks.GetCharacters.Return
---@field ok boolean
---@field error? RecCore.Shared.Enum.Errors
---@field characters? RecCore.Server.Callbacks.GetCharacters.Character[]
---@field maxSlots? integer
---@field allowDelete? boolean

---@class RecCore.Server.Callbacks.GetCharacters.Character
---@field citizenId string
---@field slot integer
---@field charinfo RecCore.Shared.Character.Charinfo
---@field job RecCore.Shared.Character.Group
---@field gang RecCore.Shared.Character.Group
---@field lastLoggedOutAt? string|integer

---@class RecCore.Server.Callbacks.CreateCharacter.Input
---@field firstname string
---@field lastname string
---@field birthdate string YYYY-MM-DD
---@field gender RecCore.Shared.Enum.Genders
---@field nationality? string

---@class RecCore.Server.Callbacks.CreateCharacter.Return
---@field ok boolean
---@field error? RecCore.Shared.Enum.Errors
---@field citizenId? string

---@class RecCore.Server.Callbacks.DeleteCharacter.Return
---@field ok boolean
---@field error? RecCore.Shared.Enum.Errors

---@class RecCore.Server.Callbacks.SelectCharacter.Return
---@field ok boolean
---@field error? RecCore.Shared.Enum.Errors
---@field character? RecCore.Shared.Character
---@field data? table<string, table<string, any>>
---@field spawn? vector4

---[[
---     Locales
---]]

---@class RecCore.Locales
---@field connect RecCore.Locales.Connect
---@field menu RecCore.Locales.Menu
---@field create RecCore.Locales.Create
---@field delete RecCore.Locales.Delete
---@field notify RecCore.Locales.Notify
---@field error RecCore.Locales.Error
---@field command RecCore.Locales.Command

---@class RecCore.Locales.Connect
---@field noIdentifier string

---@class RecCore.Locales.Menu
---@field title string
---@field character_description string %s job label, %s last played
---@field lastPlayed_never string
---@field newCharacter string
---@field newCharacter_description string %d used, %d total
---@field play string
---@field play_description string
---@field delete string
---@field delete_description string
---@field back string

---@class RecCore.Locales.Create
---@field title string
---@field firstName string
---@field lastName string
---@field birthdate string
---@field gender string
---@field gender_male string
---@field gender_female string
---@field nationality string

---@class RecCore.Locales.Delete
---@field header string
---@field content string %s %s first and last name
---@field confirm string
---@field cancel string

---@class RecCore.Locales.Notify
---@field title string
---@field characterCreated string %s %s first and last name
---@field characterDeleted string
---@field moneyAdded string %s amount, %s account label
---@field moneyRemoved string %s amount, %s account label
---@field moneySet string %s account label, %s balance
---@field jobUpdated string %s job label, %s grade name
---@field gangUpdated string %s gang label, %s grade name
---@field dutyOn string
---@field dutyOff string
---@field paycheck string %s amount

---@class RecCore.Locales.Error
---@field notActive string
---@field databaseNotReady string
---@field invalidInput string
---@field slotsFull string
---@field notFound string
---@field alreadyLoaded string
---@field notAllowed string
---@field busy string
---@field generic string
---@field [string] string

---@class RecCore.Locales.Command
---@field noCharacter string
---@field unknownJob string
---@field unknownGang string
---@field unknownAccount string
---@field invalidAmount string
---@field failed string
---@field jobSet string %s name, %s job, %d grade
---@field gangSet string %s name, %s gang, %d grade
---@field moneyAdded string %s amount, %s account, %s name
---@field moneyRemoved string %s amount, %s account, %s name
---@field moneySet string %s account, %s name, %s balance
