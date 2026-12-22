local PlayerPotentialPreselectionData = class("PlayerPotentialPreselectionData")
local TimerManager = require("GameCore.Timer.TimerManager")
local DISC_COUNT = 6
local PREFER_BITS_PER_CHAR = 12
local PREFER_CHAR_COUNT = 3
local saveCD = 5

function PlayerPotentialPreselectionData:Init()
  self.bGetData = false
  self.tbPreselectionList = {}
  self.mapCurUsePreselection = {}
  self.rankSaveTimer = nil
end

function PlayerPotentialPreselectionData:CreateNewPreselection(mapNetData)
  local mapPotential = {}
  local tbCharPotential = {}
  for _, v in ipairs(mapNetData.CharPotentials) do
    local nCharId = v.CharId
    local tbPotential = {}
    for _, data in ipairs(v.Potentials) do
      table.insert(tbPotential, {
        nId = data.Id,
        nLevel = data.Level,
        bPrefer = false
      })
    end
    table.insert(tbCharPotential, {nCharId = nCharId, tbPotential = tbPotential})
  end
  local tbCharIds = {}
  for k, v in ipairs(tbCharPotential) do
    tbCharIds[k] = v.nCharId
  end
  local tbPrefer = self:DecodePotentialPreference(mapNetData.PotentialPreference, tbCharIds)
  for k, v in ipairs(tbCharPotential) do
    for _, data in ipairs(v.tbPotential) do
      data.bPrefer = tbPrefer[k][data.nId] == true and data.nLevel > 0
    end
  end
  local tbDisc = {}
  for i = 1, DISC_COUNT do
    tbDisc[i] = mapNetData.DiscIds and mapNetData.DiscIds[i] or 0
  end
  local tbNote = {}
  for _, v in ipairs(mapNetData.SubNoteSkills or {}) do
    if v.Qty ~= nil and 0 < v.Qty then
      table.insert(tbNote, {
        nId = v.Tid,
        nCount = v.Qty
      })
    end
  end
  table.sort(tbNote, function(a, b)
    return a.nId < b.nId
  end)
  mapPotential = {
    nId = mapNetData.Id,
    sName = mapNetData.Name,
    bPreference = mapNetData.Preference,
    tbCharPotential = tbCharPotential,
    tbDisc = tbDisc,
    tbNote = tbNote,
    nTimestamp = mapNetData.Timestamp
  }
  return mapPotential
end

function PlayerPotentialPreselectionData:PackDiscMsg(msgData, mapDiscData)
  if mapDiscData == nil then
    return
  end
  local tbDiscIds = {}
  for i = 1, DISC_COUNT do
    tbDiscIds[i] = mapDiscData.tbDisc and mapDiscData.tbDisc[i] or 0
  end
  local tbSubNoteSkills = {}
  for _, v in ipairs(mapDiscData.tbNote or {}) do
    if 0 < v.nCount then
      table.insert(tbSubNoteSkills, {
        Tid = v.nId,
        Qty = v.nCount
      })
    end
  end
  msgData.DiscIds = tbDiscIds
  msgData.SubNoteSkills = tbSubNoteSkills
end

function PlayerPotentialPreselectionData:GetPreferPotentialIds(nCharId, nIndex)
  local tbIds = {}
  local cfg = ConfigTable.GetData("CharPotential", nCharId)
  if cfg ~= nil then
    local tbNormal = nIndex == 1 and cfg.MasterNormalPotentialIds or cfg.AssistNormalPotentialIds
    for _, nId in ipairs(tbNormal) do
      table.insert(tbIds, nId)
    end
    for _, nId in ipairs(cfg.CommonPotentialIds) do
      table.insert(tbIds, nId)
    end
  end
  if #tbIds > PREFER_BITS_PER_CHAR then
    printError(string.format("角色 %s 可偏好潜能数量 %d 超过 %d，超出部分不能记录偏好", tostring(nCharId), #tbIds, PREFER_BITS_PER_CHAR))
  end
  return tbIds
end

function PlayerPotentialPreselectionData:GetPreferByteLen()
  return math.ceil(PREFER_CHAR_COUNT * PREFER_BITS_PER_CHAR / 8)
end

function PlayerPotentialPreselectionData:EncodePotentialPreference(tbCharIds, fnIsPrefer)
  local tbBit = {}
  local bHasPrefer = false
  for k = 1, PREFER_CHAR_COUNT do
    local tbIds = (tbCharIds[k] or 0) ~= 0 and self:GetPreferPotentialIds(tbCharIds[k], k) or {}
    for i = 1, PREFER_BITS_PER_CHAR do
      local nId = tbIds[i]
      local nBit = nId ~= nil and fnIsPrefer(k, nId) and 1 or 0
      if nBit == 1 then
        bHasPrefer = true
      end
      table.insert(tbBit, nBit)
    end
  end
  local tbChar = {}
  for i = 1, #tbBit, 8 do
    local nByte = 0
    for j = 0, 7 do
      nByte = nByte * 2 + (tbBit[i + j] or 0)
    end
    table.insert(tbChar, string.char(nByte))
  end
  return table.concat(tbChar), bHasPrefer
end

function PlayerPotentialPreselectionData:DecodePotentialPreference(sBytes, tbCharIds)
  local tbPrefer = {}
  for k = 1, PREFER_CHAR_COUNT do
    tbPrefer[k] = {}
  end
  if type(sBytes) ~= "string" or sBytes == "" then
    return tbPrefer
  end
  local nBitCount = #sBytes * 8
  for k = 1, PREFER_CHAR_COUNT do
    local nCharId = tbCharIds[k] or 0
    if nCharId ~= 0 then
      for i, nId in ipairs(self:GetPreferPotentialIds(nCharId, k)) do
        if i > PREFER_BITS_PER_CHAR then
          break
        end
        local nBitIndex = (k - 1) * PREFER_BITS_PER_CHAR + (i - 1)
        if nBitCount > nBitIndex then
          local nByte = string.byte(sBytes, (nBitIndex >> 3) + 1)
          if nByte >> 7 - (nBitIndex & 7) & 1 == 1 then
            tbPrefer[k][nId] = true
          end
        end
      end
    end
  end
  return tbPrefer
end

function PlayerPotentialPreselectionData:PackPreferenceMsg(msgData, tbCharPotential)
  local tbNetCharPotential = {}
  local tbCharIds = {}
  local tbPrefer = {}
  for k, v in ipairs(tbCharPotential or {}) do
    tbCharIds[k] = v.CharId
    tbPrefer[k] = {}
    local tbPotential = {}
    for _, data in ipairs(v.Potentials or {}) do
      table.insert(tbPotential, {
        Id = data.Id,
        Level = data.Level
      })
      if data.bPrefer and 0 < (data.Level or 0) then
        tbPrefer[k][data.Id] = true
      end
    end
    table.insert(tbNetCharPotential, {
      CharId = v.CharId,
      Potentials = tbPotential
    })
  end
  msgData.CharPotentials = tbNetCharPotential
  msgData.PotentialPreference = self:EncodePotentialPreference(tbCharIds, function(k, nId)
    return tbPrefer[k][nId] == true
  end)
end

function PlayerPotentialPreselectionData:GetPreselectionById(nId)
  for _, v in ipairs(self.tbPreselectionList) do
    if v.nId == nId then
      return v
    end
  end
end

function PlayerPotentialPreselectionData:SavePreselection(sName, bPreference, tbCharPotential, callback, mapDiscData)
  self:SendImportPotential(sName, bPreference, tbCharPotential, callback, mapDiscData)
end

function PlayerPotentialPreselectionData:PackPotentialData(tbCharPotential)
  local bit_buffer = {}
  local bit_pos = 0
  
  local function to_uint32(num)
    num = math.floor(num or 0)
    if num < 0 then
      num = 0
    elseif 4294967295 < num then
      num = 4294967295
    end
    return num
  end
  
  local function add_bit(bit)
    bit_buffer[bit_pos] = bit
    bit_pos = bit_pos + 1
  end
  
  local function write_bits(value, num_bits)
    for i = num_bits - 1, 0, -1 do
      add_bit(value >> i & 1)
    end
  end
  
  local function pack_potential(tbAll, tbPotential, bSpecial)
    for k, nId in ipairs(tbAll) do
      local nLevel = 0
      for _, data in ipairs(tbPotential) do
        if data.nId == nId then
          nLevel = data.nLevel
          break
        end
      end
      if bSpecial then
        local flag = 0 < nLevel and 1 or 0
        write_bits(flag, 1)
      else
        write_bits(nLevel, 3)
      end
    end
  end
  
  for k, v in ipairs(tbCharPotential) do
    if v.nCharId == 0 then
      return
    end
    write_bits(to_uint32(v.nCharId), 32)
  end
  for k, v in ipairs(tbCharPotential) do
    local potentialCfg = ConfigTable.GetData("CharPotential", v.nCharId)
    if potentialCfg ~= nil then
      if k == 1 then
        pack_potential(potentialCfg.MasterSpecificPotentialIds, v.tbPotential, true)
        pack_potential(potentialCfg.MasterNormalPotentialIds, v.tbPotential, false)
        pack_potential(potentialCfg.CommonPotentialIds, v.tbPotential, false)
      else
        pack_potential(potentialCfg.AssistSpecificPotentialIds, v.tbPotential, true)
        pack_potential(potentialCfg.AssistNormalPotentialIds, v.tbPotential, false)
        pack_potential(potentialCfg.CommonPotentialIds, v.tbPotential, false)
      end
    end
  end
  local bytes = {}
  for i = 0, bit_pos - 1, 8 do
    local byte = 0
    for j = 0, 7 do
      if bit_pos > i + j then
        byte = byte * 2 + (bit_buffer[i + j] or 0)
      else
        byte = byte * 2
      end
    end
    table.insert(bytes, string.char(byte))
  end
  return CS.System.Convert.ToBase64String(table.concat(bytes))
end

function PlayerPotentialPreselectionData:UnPackPotentialData(b64Str)
  if not b64Str or type(b64Str) ~= "string" or b64Str == "" then
    return
  end
  if string.match(b64Str, "[^A-Za-z0-9+/=]") then
    printError("包含非base64字符")
    return
  end
  b64Str = b64Str:gsub("-", "+")
  b64Str = b64Str:gsub("_", "/")
  local len = #b64Str
  if len % 4 ~= 0 then
    b64Str = b64Str .. string.rep("=", 4 - len % 4)
  end
  if #b64Str % 4 ~= 0 then
    printError("Base64长度错误")
    return
  end
  local ok, packed_data = xpcall(function()
    return CS.System.Convert.FromBase64String(b64Str)
  end, function(e)
    return e
  end)
  if not ok then
    printError("Base64解码失败: " .. tostring(packed_data))
    return
  end
  local bit_buffer = {}
  local bit_count = 0
  for i = 1, #packed_data do
    local byte = string.byte(packed_data, i)
    for j = 7, 0, -1 do
      local bit = byte >> j & 1
      bit_buffer[bit_count] = bit
      bit_count = bit_count + 1
    end
  end
  local bit_index = 0
  
  local function read_bits(num_bits)
    local value = 0
    for i = num_bits - 1, 0, -1 do
      if bit_index >= bit_count then
        break
      end
      value = value + (bit_buffer[bit_index] or 0) * (1 << i)
      bit_index = bit_index + 1
    end
    return value
  end
  
  local tbCharPotential = {}
  for i = 1, 3 do
    local nCharId = read_bits(32)
    local mapCharCfg = ConfigTable.GetData_Character(nCharId)
    if mapCharCfg == nil or mapCharCfg.Visible == false or mapCharCfg.Available == false then
      printError("角色id解析错误")
      return
    end
    table.insert(tbCharPotential, {
      CharId = nCharId,
      Potentials = {}
    })
  end
  local nMaxLevel = ConfigTable.GetConfigNumber("PotentialPreselectionMaxLevel")
  
  local function unpack_potential(tbPotential, tbAll, bSpecial, nSpecialCount)
    for _, nId in ipairs(tbAll) do
      if bSpecial then
        local flag = read_bits(1)
        if flag == 1 then
          table.insert(tbPotential, {Id = nId, Level = 1})
          if nSpecialCount then
            nSpecialCount = nSpecialCount + 1
            if 2 < nSpecialCount then
              printError("特殊潜能数量超过2")
              return false
            end
          end
        end
      else
        local nLevel = read_bits(3)
        if nLevel > nMaxLevel then
          printError("潜能等级异常")
          return false
        end
        if 0 < nLevel then
          table.insert(tbPotential, {Id = nId, Level = nLevel})
        end
      end
    end
    return true
  end
  
  for k, v in ipairs(tbCharPotential) do
    if v.CharId > 0 then
      local nSpecialCount = 0
      local potentialCfg = ConfigTable.GetData("CharPotential", v.CharId)
      if potentialCfg then
        local bAvailable = true
        if k == 1 then
          bAvailable = bAvailable and unpack_potential(v.Potentials, potentialCfg.MasterSpecificPotentialIds, true, nSpecialCount)
          bAvailable = bAvailable and unpack_potential(v.Potentials, potentialCfg.MasterNormalPotentialIds, false)
        else
          bAvailable = bAvailable and unpack_potential(v.Potentials, potentialCfg.AssistSpecificPotentialIds, true, nSpecialCount)
          bAvailable = bAvailable and unpack_potential(v.Potentials, potentialCfg.AssistNormalPotentialIds, false)
        end
        bAvailable = bAvailable and unpack_potential(v.Potentials, potentialCfg.CommonPotentialIds, false)
        if not bAvailable then
          return
        end
      end
    end
  end
  return tbCharPotential
end

local mapLocalDiscCache = {}

local function GetDiscData(nDiscId)
  if nDiscId == nil or nDiscId == 0 then
    return nil
  end
  local mapDisc = PlayerData.Disc:GetDiscById(nDiscId)
  if mapDisc ~= nil then
    return mapDisc
  end
  if mapLocalDiscCache[nDiscId] == nil then
    mapLocalDiscCache[nDiscId] = PlayerData.Disc:GenerateLocalDiscData(nDiscId)
  end
  return mapLocalDiscCache[nDiscId]
end

function PlayerPotentialPreselectionData:CalcHarmonySkillLevel(tbDisc, mapNote)
  local tbSkillLevel = {}
  for i = 1, 3 do
    local nDiscId = tbDisc and tbDisc[i] or 0
    local mapDisc = GetDiscData(nDiscId)
    if mapDisc ~= nil then
      for _, nGroupId in ipairs(mapDisc.tbSubSkillGroupId or {}) do
        local nLevel = mapDisc:GetSubSkillLevel(nGroupId, mapNote or {})
        table.insert(tbSkillLevel, {
          nDiscId = nDiscId,
          nGroupId = nGroupId,
          nLevel = nLevel
        })
      end
    end
  end
  return tbSkillLevel
end

function PlayerPotentialPreselectionData:CalcNeedNote(tbSkillLevel)
  local mapNeed = {}
  for _, mapSkill in ipairs(tbSkillLevel or {}) do
    local tbGroup = mapSkill.nLevel > 0 and CacheTable.GetData("_SecondarySkill", mapSkill.nGroupId) or nil
    local mapCfg = tbGroup and tbGroup[mapSkill.nLevel] or nil
    if mapCfg ~= nil then
      for _, mapNote in ipairs(UTILS.ParseSortedNeedNotes(mapCfg.NeedSubNoteSkills)) do
        if mapNote.nCount ~= nil then
          mapNeed[mapNote.nId] = math.max(mapNeed[mapNote.nId] or 0, mapNote.nCount)
        end
      end
    end
  end
  local tbNote = {}
  for nNoteId, nCount in pairs(mapNeed) do
    table.insert(tbNote, {nId = nNoteId, nCount = nCount})
  end
  table.sort(tbNote, function(a, b)
    return a.nId < b.nId
  end)
  return tbNote
end

function PlayerPotentialPreselectionData:TrimDiscNote(tbDisc, mapNote)
  return self:CalcNeedNote(self:CalcHarmonySkillLevel(tbDisc, mapNote))
end

function PlayerPotentialPreselectionData:PackShareCode(mapPreselection)
  if mapPreselection == nil then
    return
  end
  local tbDisc = mapPreselection.tbDisc or {}
  local mapNote = {}
  local bHasDiscData = false
  for i = 1, DISC_COUNT do
    if (tbDisc[i] or 0) ~= 0 then
      bHasDiscData = true
    end
  end
  for _, v in ipairs(mapPreselection.tbNote or {}) do
    if 0 < v.nCount then
      mapNote[v.nId] = v.nCount
      bHasDiscData = true
    end
  end
  for _, v in ipairs(mapPreselection.tbCharPotential or {}) do
    for _, data in ipairs(v.tbPotential or {}) do
      if data.bPrefer and 0 < (data.nLevel or 0) then
        bHasDiscData = true
      end
    end
  end
  if not bHasDiscData then
    return self:PackPotentialData(mapPreselection.tbCharPotential)
  end
  return PlayerData.Build:PackShareCode(mapPreselection.tbCharPotential, tbDisc, mapNote)
end

function PlayerPotentialPreselectionData:UnPackShareCode(sCode)
  local mapResult = PlayerData.Build:UnPackShareCode(sCode)
  if mapResult == nil then
    return
  end
  local tbDisc = {}
  for i = 1, DISC_COUNT do
    tbDisc[i] = mapResult.tbDisc and mapResult.tbDisc[i] or 0
  end
  local tbNote = self:TrimDiscNote(tbDisc, mapResult.tbNote)
  return mapResult.tbCharPotential, {tbDisc = tbDisc, tbNote = tbNote}
end

function PlayerPotentialPreselectionData:SavePreselectionFromRank(sName, bPreference, tbCharPotential, callback, mapDiscData)
  if self.rankSaveTimer ~= nil then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Potential_Preselection_Save_CD"))
    return
  end
  self.rankSaveTimer = TimerManager.Add(1, saveCD, nil, function()
    self.rankSaveTimer:Cancel()
    self.rankSaveTimer = nil
  end, true, true, true, nil)
  self:SendImportPotential(sName, bPreference, tbCharPotential, callback, mapDiscData)
end

function PlayerPotentialPreselectionData:GetPreselectionList()
  return self.tbPreselectionList
end

function PlayerPotentialPreselectionData:SendGetPreselectionList(callback)
  if not self.bGetData then
    local function netCallback(_, mapNetData)
      self.bGetData = true
      
      self.tbPreselectionList = {}
      for _, v in ipairs(mapNetData.List) do
        local mapData = self:CreateNewPreselection(v)
        table.insert(self.tbPreselectionList, mapData)
      end
      if callback ~= nil then
        callback()
      end
    end
    
    HttpNetHandler.SendMsg(NetMsgId.Id.potential_preselection_list_req, {}, nil, netCallback)
  elseif callback ~= nil then
    callback()
  end
end

function PlayerPotentialPreselectionData:SendDeletePreselection(tbIds, callback)
  local function netCallback(_, mapNetData)
    local tbTemp = {}
    
    for k, v in ipairs(self.tbPreselectionList) do
      if table.indexof(tbIds, v.nId) == 0 then
        table.insert(tbTemp, v)
      end
    end
    self.tbPreselectionList = tbTemp
    local tbAllTeam = PlayerData.Team:GetAllTeamData()
    if tbAllTeam ~= nil then
      for nIdx, v in ipairs(tbAllTeam) do
        if 0 < table.indexof(tbIds, v.nPreselectionId) then
          local tmpDisc = v.tbTeamDiscId
          local tbTeamMemberId = v.tbTeamMemberId
          PlayerData.Team:UpdateFormationInfo(nIdx, tbTeamMemberId, tmpDisc, 0, function()
            EventManager.Hit("UpdateFormationInfoSuc", nIdx)
          end)
        end
      end
    end
    if callback ~= nil then
      callback()
    end
    EventManager.Hit("DeletePotentialPreselection")
  end
  
  local msgData = {Ids = tbIds}
  HttpNetHandler.SendMsg(NetMsgId.Id.potential_preselection_delete_req, msgData, nil, netCallback)
end

function PlayerPotentialPreselectionData:SendChangePreselectionName(nId, sName, callback)
  local function netCallback()
    for _, v in ipairs(self.tbPreselectionList) do
      if v.nId == nId then
        v.sName = sName
        
        break
      end
    end
    if callback ~= nil then
      callback()
    end
  end
  
  local msgData = {Id = nId, Name = sName}
  HttpNetHandler.SendMsg(NetMsgId.Id.potential_preselection_name_set_req, msgData, nil, netCallback)
end

function PlayerPotentialPreselectionData:SendPreselectionPreference(tbCheckIns, tbCheckOutIds, callback)
  local function netCallback(_, mapNetData)
    for _, v in ipairs(self.tbPreselectionList) do
      if tbCheckIns ~= nil and table.indexof(tbCheckIns, v.nId) > 0 then
        v.bPreference = true
      end
      if tbCheckOutIds ~= nil and table.indexof(tbCheckOutIds, v.nId) > 0 then
        v.bPreference = false
      end
    end
    if callback ~= nil then
      callback()
    end
  end
  
  local msgData = {CheckInIds = tbCheckIns, CheckOutIds = tbCheckOutIds}
  HttpNetHandler.SendMsg(NetMsgId.Id.potential_preselection_preference_set_req, msgData, nil, netCallback)
end

function PlayerPotentialPreselectionData:SendUpdatePotential(nId, tbCharPotential, callback, mapDiscData)
  local function netCallback(_, mapNetData)
    local mapData = self:CreateNewPreselection(mapNetData)
    
    for k, v in ipairs(self.tbPreselectionList) do
      if v.nId == nId then
        self.tbPreselectionList[k] = mapData
        break
      end
    end
    if callback ~= nil then
      callback(mapData)
    end
  end
  
  local msgData = {Id = nId}
  self:PackPreferenceMsg(msgData, tbCharPotential)
  self:PackDiscMsg(msgData, mapDiscData)
  HttpNetHandler.SendMsg(NetMsgId.Id.potential_preselection_update_req, msgData, nil, netCallback)
end

function PlayerPotentialPreselectionData:SendImportPotential(sName, bPreference, tbCharPotential, callback, mapDiscData)
  local function netCallback(_, mapNetData)
    local bInList = false
    
    local mapData = self:CreateNewPreselection(mapNetData)
    for k, v in ipairs(self.tbPreselectionList) do
      if v.nId == mapData.nId then
        bInList = true
        self.tbPreselectionList[k] = mapData
        break
      end
    end
    if not bInList then
      table.insert(self.tbPreselectionList, mapData)
    end
    if callback ~= nil then
      callback(mapData)
    end
  end
  
  local msgData = {Name = sName, Preference = bPreference}
  self:PackPreferenceMsg(msgData, tbCharPotential)
  self:PackDiscMsg(msgData, mapDiscData)
  HttpNetHandler.SendMsg(NetMsgId.Id.potential_preselection_import_req, msgData, nil, netCallback)
end

return PlayerPotentialPreselectionData
