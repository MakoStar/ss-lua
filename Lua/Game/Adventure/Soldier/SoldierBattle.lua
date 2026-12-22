local SoldierBattle = class("SoldierBattle")
local AdventureModuleHelper = CS.AdventureModuleHelper
local SoldierAttrData = require("GameCore.Data.DataClass.Soldier.SoldierAttrData")

local function AddBattleEquipment(equipList, nEquipUid, nEquipId, nLayers)
  local equip = CS.SoldierLevelController.SoldierEquipmentData()
  equip.EquipmentId = nEquipId
  equip.EquipmentUid = nEquipUid
  equip.EquipmentLayers = nLayers
  equipList:Add(equip)
end

local mapEventConfig = {
  LoadLevelRefresh = "OnEvent_LoadLevelRefresh",
  AdventureModuleEnter = "OnEvent_AdventureModuleEnter",
  BattlePause = "OnEvent_Pause",
  ADVENTURE_LEVEL_UNLOAD_COMPLETE = "OnEvent_UnloadComplete",
  InputEnable = "OnEvent_InputEnable",
  Soldier_Result = "OnEvent_Result",
  SettleSoldierBattle = "OnEvent_SettleSoldierBattle",
  RestartSoldier = "OnEvent_RestartSoldier",
  LeaveSoldier = "OnEvent_LeaveSoldier",
  SoldierLevel_Gameplay_Time = "OnEvent_GamePlayTime",
  EnemyBattle_TotalHP = "OnEvent_EnemyHp",
  SoldierLevel_AddItem = "OnEvent_AddItem",
  Soldier_CastSkill = "OnEvent_CastSkill",
  SoldierActor_Spawn = "OnEvent_ActorSpawn",
  Soldier_DamageValue = "OnEvent_Damage",
  SoldierHarvestSkill = "OnEvent_SoldierHarvestSkill",
  Soldier_Equipment_Addlayer = "OnEvent_SoldierEquipmentAddLayer",
  Soldier_GashaponRolls = "OnEvent_GashaponRolls"
}

function SoldierBattle:EnterLevel()
  self.bGashaponFinished = false
  self.bGashaponSyncPending = false
  self.mapGashaponTempEquips = {}
  self.mapGashaponEquipsBySource = {}
  self.nTotalHp = 0
  self.tbItems = {}
  self.nBattleTime = 0
  self.bRestart = false
  self.tbPartnerDamage = {}
  self.tbPassiveDamage = {}
  self.tbItemDamage = {}
  self.tbSummonDamage = {}
  self.nHarvestSkillCount = 0
  self.tbEquipmentLayer = {}
  for _, v in ipairs(self.tbChess) do
    v.nBattleUId = 0
    v.nDamage = 0
    v.tbBattleEquips = nil
  end
  for nSourceUid, roll in pairs(self.mapGashaponRolls) do
    self:_RegisterGashaponEquips(nSourceUid, roll[2], roll[3], roll[4], roll[5])
  end
  if next(self.mapGashaponRolls) ~= nil then
    self:_QueueGashaponSync()
  end
  local sJson = self:GetSoldierLevelMsg()
  local nShopLevel = self.parent:GetShopLevel()
  AdventureModuleHelper.EnterDynamic(self.nFloorId, {}, GameEnum.dynamicLevelType.SoldierChess, {
    tostring(self.nTemplateId),
    tostring(self.nAdjustmentGrade),
    tostring(self.nStageId),
    tostring(self.nBossTemplateId),
    sJson,
    tostring(nShopLevel)
  })
end

function SoldierBattle:Init(parent, tbChess, nFloorId, nStageId, nTemplateId, nAdjustmentGrade, nBossTemplateId)
  self:BindEvent()
  self.parent = parent
  self.tbChess = {}
  self.mapBattleChess = {}
  self.mapBattleEquipOwners = {}
  for i, chess in ipairs(tbChess) do
    local battleChess = {}
    for key, value in pairs(chess) do
      battleChess[key] = value
    end
    self.tbChess[i] = battleChess
    if 0 < (chess.nUid or 0) then
      self.mapBattleChess[chess.nUid] = battleChess
    end
    for _, equip in ipairs(chess.tbEquips or {}) do
      if equip.nUid ~= nil then
        self.mapBattleEquipOwners[equip.nUid] = battleChess
      end
    end
  end
  self.sGashaponBattleKey = parent:GetGashaponBattleKey()
  self.mapGashaponRolls = {}
  for _, row in ipairs(parent:GetGashaponRolls(self.sGashaponBattleKey) or {}) do
    if type(row) == "table" and type(row[2]) == "number" and type(row[3]) == "number" and self:_IsValidGashaponRoll(row[1], row[2], row[3]) then
      self.mapGashaponRolls[row[1]] = row
    end
  end
  self.nFloorId = nFloorId
  self.nStageId = nStageId
  self.nTemplateId = nTemplateId
  self.nAdjustmentGrade = nAdjustmentGrade
  self.nBossTemplateId = nBossTemplateId
  self.tbCharDamage = {}
  self.nHarvestSkillCount = 0
  self.tbEquipmentLayer = {}
  self.tbPartner, self.tbPartnerUI = SoldierAttrData.CalcActivePartners(tbChess)
  self:EnterLevel()
  NovaAPI.EnterModule("AdventureModuleScene", true, 17)
end

function SoldierBattle:Exit()
  self.bGashaponFinished = true
  self:UnBindEvent()
end

function SoldierBattle:BindEvent()
  if type(mapEventConfig) ~= "table" then
    return
  end
  for nEventId, sCallbackName in pairs(mapEventConfig) do
    local callback = self[sCallbackName]
    if type(callback) == "function" then
      EventManager.Add(nEventId, self, callback)
    end
  end
end

function SoldierBattle:UnBindEvent()
  if type(mapEventConfig) ~= "table" then
    return
  end
  for nEventId, sCallbackName in pairs(mapEventConfig) do
    local callback = self[sCallbackName]
    if type(callback) == "function" then
      EventManager.Remove(nEventId, self, callback)
    end
  end
end

function SoldierBattle:GetSoldierLevelMsg()
  local soldierLevelMsg = CS.SoldierLevelController.SoldierLevelMsg(1)
  local tbServerBuff = self.parent:GetClientBuffList()
  local mapAll = SoldierAttrData.CalcAttrForBattle(self.tbChess, self.tbPartner, tbServerBuff, self.parent.mapItems)
  for _, v in ipairs(self.tbChess) do
    local mapAttr = CS.SoldierLevelController.SoldierAttr()
    if v.nId ~= 0 then
      mapAttr = mapAll[v.nId]
    end
    local bMain = v.nPositionType == GameEnum.SoldierPositionType.FightPosition
    local nIndex = v.nIndex
    if not bMain then
      nIndex = v.nIndex + 3
    end
    local ListEquip = CS.System.Collections.Generic.List(CS.SoldierLevelController.SoldierEquipmentData)
    local equipList = ListEquip()
    local tbSlots = self.parent:GetChessEquips(v.nUid)
    if tbSlots ~= nil then
      for _, nEquipUid in pairs(tbSlots) do
        local equip = self.parent:GetEquipByUid(nEquipUid)
        if equip ~= nil then
          local replacement = self.mapGashaponEquipsBySource[nEquipUid]
          if replacement ~= nil then
            for _, tempEquip in ipairs(replacement) do
              AddBattleEquipment(equipList, tempEquip.nUid, tempEquip.nTid, 0)
            end
          else
            AddBattleEquipment(equipList, nEquipUid, equip.nTid, equip.nLayer)
          end
        end
      end
    end
    soldierLevelMsg.SoldierData:Add(CS.SoldierLevelController.SoldierMsg(v.nId, bMain, nIndex, v.nStar, mapAttr, equipList))
  end
  for _, info in ipairs(self.tbPartner) do
    if info.nId and info.nId > 0 then
      soldierLevelMsg:AddPartner(info.nId, info.tbSoldiers)
    end
  end
  local tbTechBuffs = PlayerData.SoldierData:GetClientBattleBuffList()
  for _, nBuffId in ipairs(tbTechBuffs) do
    soldierLevelMsg.buffEffectList:Add(nBuffId)
  end
  local nHarvestCount = self.parent:GetClientHarvestCount()
  soldierLevelMsg.nHarvestCount = nHarvestCount
  for nItemId, nCount in pairs(self.parent:GetItems()) do
    if 0 < nCount and ConfigTable.GetData("SoldierSpecialItem", nItemId) ~= nil then
      soldierLevelMsg.specialItemList:Add(nItemId)
    end
  end
  return soldierLevelMsg:ToJson()
end

function SoldierBattle:OnEvent_LoadLevelRefresh()
  EventManager.Hit("OpenSoldierRoomInfo", self.nFloorId)
end

function SoldierBattle:OnEvent_AdventureModuleEnter()
  EventManager.Hit(EventId.OpenPanel, PanelId.SoldierBattlePanel, self.tbChess, self.tbPartner)
end

function SoldierBattle:OnEvent_UnloadComplete()
  if self.bRestart then
    self:EnterLevel()
    for _, chess in ipairs(self.tbChess) do
      if chess.tbEquips ~= nil and #chess.tbEquips > 0 then
        EventManager.Hit("SoldierBattleEquipmentChanged", chess.nUid)
      end
    end
  end
end

function SoldierBattle:_CollectDamageStat()
  local tbDamage = {}
  local nAllDamage = 0
  for _, v in ipairs(self.tbChess) do
    if v.nId ~= 0 then
      local nDamage = self.tbCharDamage[v.nBattleUId] or 0
      tbDamage[v.nBattleUId] = {
        nId = v.nId,
        nStar = v.nStar,
        nDamage = nDamage,
        tbEquips = v.tbBattleEquips or v.tbEquips
      }
      nAllDamage = nAllDamage + nDamage
    end
  end
  local tbPartnerDamage, tbPassiveDamage, tbItemDamage, tbSummonDamage = {}, {}, {}, {}
  for id, dmg in pairs(self.tbPartnerDamage) do
    tbPartnerDamage[id] = dmg
    nAllDamage = nAllDamage + dmg
  end
  for id, dmg in pairs(self.tbPassiveDamage) do
    tbPassiveDamage[id] = dmg
    nAllDamage = nAllDamage + dmg
  end
  for id, dmg in pairs(self.tbItemDamage) do
    tbItemDamage[id] = dmg
    nAllDamage = nAllDamage + dmg
  end
  for id, dmg in pairs(self.tbSummonDamage) do
    tbSummonDamage[id] = dmg
    nAllDamage = nAllDamage + dmg
  end
  return tbDamage, tbPartnerDamage, tbPassiveDamage, tbItemDamage, tbSummonDamage, nAllDamage
end

function SoldierBattle:OnEvent_Result(bResult)
  self.bGashaponFinished = true
  local tbDamage, tbPartnerDamage, tbPassiveDamage, tbItemDamage, tbSummonDamage, nAllDamage = self:_CollectDamageStat()
  local nCoin = self.tbItems[AllEnum.CoinItemId.SoldierCurrency] or 0
  nCoin = math.min(nCoin, ConfigTable.GetConfigNumber("SoldierSkillCoinMax"))
  self.parent:BattleEnd(bResult, {
    nTime = self.nBattleTime,
    tbDamage = tbDamage,
    nCoin = nCoin,
    nHarvest = self.nHarvestSkillCount,
    nAllDamage = nAllDamage,
    tbPartnerDamage = tbPartnerDamage,
    tbPassiveDamage = tbPassiveDamage,
    tbItemDamage = tbItemDamage,
    tbSummonDamage = tbSummonDamage,
    tbEquipLayer = self.tbEquipmentLayer
  })
end

function SoldierBattle:OnEvent_SettleSoldierBattle()
  self.bGashaponFinished = true
  local tbDamage, tbPartnerDamage, tbPassiveDamage, tbItemDamage, tbSummonDamage, nAllDamage = self:_CollectDamageStat()
  local nCoin = self.tbItems[AllEnum.CoinItemId.SoldierCurrency] or 0
  nCoin = math.min(nCoin, ConfigTable.GetConfigNumber("SoldierSkillCoinMax"))
  self.parent:BattleEnd(false, {
    nTime = self.nBattleTime,
    tbDamage = tbDamage,
    nCoin = nCoin,
    nHarvest = self.nHarvestSkillCount,
    nAllDamage = nAllDamage,
    tbPartnerDamage = tbPartnerDamage,
    tbPassiveDamage = tbPassiveDamage,
    tbItemDamage = tbItemDamage,
    tbSummonDamage = tbSummonDamage,
    tbEquipLayer = self.tbEquipmentLayer
  })
end

function SoldierBattle:OnEvent_RestartSoldier()
  self.bRestart = true
  AdventureModuleHelper.LevelStateChanged(false)
  EventManager.Hit("ResetBossHUD")
end

function SoldierBattle:OnEvent_LeaveSoldier()
  if NovaAPI.GetCurrentModuleName() == "MainMenuModuleScene" then
    EventManager.Hit(EventId.CloesCurPanel)
    PlayerData.Base:OnBackToMainMenuModule()
  else
    local function levelEndCallback()
      EventManager.Remove("ADVENTURE_LEVEL_UNLOAD_COMPLETE", self, levelEndCallback)
      
      NovaAPI.EnterModule("MainMenuModuleScene", true, 17)
    end
    
    EventManager.Add("ADVENTURE_LEVEL_UNLOAD_COMPLETE", self, levelEndCallback)
    CS.AdventureModuleHelper.LevelStateChanged(true, 0, true)
  end
end

function SoldierBattle:OnEvent_ActorSpawn(nDataId, nBattleUId)
  for _, v in ipairs(self.tbChess) do
    if v.nId == nDataId then
      v.nBattleUId = nBattleUId
      EventManager.Hit("SoldierCharSpawn", nDataId, nBattleUId)
      return
    end
  end
end

function SoldierBattle:OnEvent_Damage(nBattleUId, dataId, nDamage, type, typeID)
  if type == 1 then
    local bIsChess = false
    for _, v in ipairs(self.tbChess) do
      if v.nBattleUId == nBattleUId then
        v.nDamage = nDamage
        self.tbCharDamage[nBattleUId] = nDamage
        EventManager.Hit("RefreshChessDamage", nBattleUId, nDamage, type)
        bIsChess = true
        break
      end
    end
    if not bIsChess then
      self.tbSummonDamage[dataId] = nDamage
      EventManager.Hit("RefreshChessDamage", dataId, self.tbSummonDamage[dataId], 99)
    end
  elseif type == 2 then
    self.tbPartnerDamage[typeID] = (self.tbPartnerDamage[typeID] or 0) + nDamage
    EventManager.Hit("RefreshChessDamage", typeID, self.tbPartnerDamage[typeID], type)
  elseif type == 3 then
    self.tbPassiveDamage[typeID] = (self.tbPassiveDamage[typeID] or 0) + nDamage
    EventManager.Hit("RefreshChessDamage", typeID, self.tbPassiveDamage[typeID], type)
  elseif type == 4 then
    self.tbItemDamage[typeID] = (self.tbItemDamage[typeID] or 0) + nDamage
    EventManager.Hit("RefreshChessDamage", typeID, self.tbItemDamage[typeID], type)
  end
end

function SoldierBattle:OnEvent_SoldierHarvestSkill()
  self.nHarvestSkillCount = self.nHarvestSkillCount + 1
end

function SoldierBattle:OnEvent_SoldierEquipmentAddLayer(nEquipUid, nLayerDelta)
  if self.parent.curBattle ~= self or self.bRestart or self.bGashaponFinished then
    return
  end
  if nEquipUid == 0 or nLayerDelta == 0 then
    return
  end
  if 0 < nEquipUid then
    self.tbEquipmentLayer[nEquipUid] = (self.tbEquipmentLayer[nEquipUid] or 0) + nLayerDelta
    local chess = self.mapBattleEquipOwners[nEquipUid]
    if chess ~= nil then
      self:_RefreshBattleEquips(chess)
      EventManager.Hit("SoldierBattleEquipmentChanged", chess.nUid, nEquipUid)
    end
    return
  end
  local equip = self.mapGashaponTempEquips[nEquipUid]
  if equip == nil then
    return
  end
  local nLayer = math.max(0, equip.nLayer + nLayerDelta)
  if nLayer == equip.nLayer then
    return
  end
  equip.nLayer = nLayer
  EventManager.Hit("SoldierBattleEquipmentChanged", equip.nChessUid, nEquipUid)
end

function SoldierBattle:_IsValidGashaponRoll(nSourceUid, nFirstId, nSecondId)
  if self.mapBattleEquipOwners[nSourceUid] == nil or nFirstId <= 0 or nSecondId <= 0 then
    return false
  end
  local sourceEquip = self.parent:GetEquipByUid(nSourceUid)
  return sourceEquip ~= nil and nFirstId ~= sourceEquip.nTid and nSecondId ~= sourceEquip.nTid and nFirstId ~= nSecondId
end

function SoldierBattle:GetBattleChessEquips(nChessUid)
  local chess = self.mapBattleChess[nChessUid]
  return chess and (chess.tbBattleEquips or chess.tbEquips)
end

function SoldierBattle:OnEvent_GashaponRolls(nSourceUid, nFirstId, nSecondId, nFirstUid, nSecondUid)
  if self.parent.curBattle ~= self or self.bRestart or self.bGashaponFinished then
    return
  end
  local tempEquips = self.mapGashaponTempEquips
  if not self:_IsValidGashaponRoll(nSourceUid, nFirstId, nSecondId) or self.mapGashaponEquipsBySource[nSourceUid] ~= nil or 0 <= nFirstUid or 0 <= nSecondUid or nFirstUid == nSecondUid or tempEquips[nFirstUid] ~= nil or tempEquips[nSecondUid] ~= nil then
    return
  end
  self.mapGashaponRolls[nSourceUid] = {
    nSourceUid,
    nFirstId,
    nSecondId,
    nFirstUid,
    nSecondUid
  }
  local chess = self:_RegisterGashaponEquips(nSourceUid, nFirstId, nSecondId, nFirstUid, nSecondUid)
  EventManager.Hit("SoldierBattleEquipmentChanged", chess.nUid)
  self:_QueueGashaponSync()
end

function SoldierBattle:_RegisterGashaponEquips(nSourceUid, nFirstId, nSecondId, nFirstUid, nSecondUid)
  local chess = self.mapBattleEquipOwners[nSourceUid]
  local first = {
    nUid = nFirstUid,
    nTid = nFirstId,
    nLayer = 0,
    nChessUid = chess.nUid
  }
  local second = {
    nUid = nSecondUid,
    nTid = nSecondId,
    nLayer = 0,
    nChessUid = chess.nUid
  }
  local tempEquips = self.mapGashaponTempEquips
  tempEquips[nFirstUid], tempEquips[nSecondUid] = first, second
  self.mapGashaponEquipsBySource[nSourceUid] = {first, second}
  self:_RefreshBattleEquips(chess)
  return chess
end

function SoldierBattle:_RefreshBattleEquips(chess)
  local slots, extra = {}, {}
  for _, equip in ipairs(chess.tbEquips or {}) do
    local replacement = self.mapGashaponEquipsBySource[equip.nUid]
    if replacement ~= nil then
      replacement[1].nSlot = equip.nSlot
      slots[equip.nSlot] = replacement[1]
      extra[#extra + 1] = replacement[2]
    else
      local nLayerDelta = self.tbEquipmentLayer[equip.nUid]
      if nLayerDelta ~= nil then
        slots[equip.nSlot] = {
          nUid = equip.nUid,
          nTid = equip.nTid,
          nSlot = equip.nSlot,
          nLayer = math.max(0, (equip.nLayer or 0) + nLayerDelta)
        }
      else
        slots[equip.nSlot] = equip
      end
    end
  end
  local display, nExtra = {}, 1
  for nSlot = 1, 3 do
    local equip = slots[nSlot]
    if equip == nil and extra[nExtra] ~= nil then
      equip = extra[nExtra]
      equip.nSlot = nSlot
      nExtra = nExtra + 1
    end
    if equip ~= nil then
      display[#display + 1] = equip
    end
  end
  chess.tbBattleEquips = display
end

function SoldierBattle:_QueueGashaponSync()
  if self.bGashaponSyncPending then
    return
  end
  self.bGashaponSyncPending = true
  local tempEquips = self.mapGashaponTempEquips
  cs_coroutine.start(function()
    coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
    if self.mapGashaponTempEquips ~= tempEquips then
      return
    end
    self.bGashaponSyncPending = false
    if self.parent.curBattle ~= self or self.bRestart or self.bGashaponFinished then
      return
    end
    local rolls = {}
    for _, row in pairs(self.mapGashaponRolls) do
      rolls[#rolls + 1] = row
    end
    table.sort(rolls, function(a, b)
      return a[1] < b[1]
    end)
    self.parent:SyncGashaponRolls(self.sGashaponBattleKey, rolls)
  end)
end

function SoldierBattle:OnEvent_GamePlayTime(nTime)
  self.nBattleTime = nTime
  if 0 < nTime then
    EventManager.Hit("RefreshSoldierBattleTime", nTime)
  end
end

function SoldierBattle:OnEvent_EnemyHp(nHp)
  if self.nTotalHp == 0 then
    self.nTotalHp = nHp
  end
  EventManager.Hit("RefreshSoldierProgress", self.nTotalHp, nHp)
end

function SoldierBattle:OnEvent_AddItem(nId, nCount)
  if self.tbItems[nId] == nil then
    self.tbItems[nId] = 0
  end
  self.tbItems[nId] = self.tbItems[nId] + nCount
  local nCount = self.tbItems[AllEnum.CoinItemId.SoldierCurrency] or 0
  EventManager.Hit("RefreshSoldierCoin", nCount)
  if nId == AllEnum.CoinItemId.SoldierCurrency then
  end
end

function SoldierBattle:OnEvent_CastSkill(nBattleUId, nId, nSkillId)
  EventManager.Hit("SoldierSkillDisPlay", nId, nSkillId)
end

return SoldierBattle
