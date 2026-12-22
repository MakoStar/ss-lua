local BuildGeneratorPanel = class("BuildGeneratorPanel", BasePanel)
local BubbleVoiceManager = require("Game.Actor2D.BubbleVoiceManager")
BuildGeneratorPanel._tbDefine = {
  {
    sPrefabPath = "BuildFunction/BuildGeneratorRecordEditPanel.prefab",
    sCtrlName = "Game.UI.BuildGenerator.BuildGeneratorRecordEditCtrl"
  },
  {
    sPrefabPath = "BuildFunction/BuildGeneratorPreselectionEditPanel.prefab",
    sCtrlName = "Game.UI.BuildGenerator.BuildGeneratorCharEditor.BuildGeneratorCharCtrl"
  },
  {
    sPrefabPath = "BuildFunction/BuildGeneratorDiscPanelEx.prefab",
    sCtrlName = "Game.UI.BuildGenerator.BuildGeneratorDiscEditor.DiscEditorCtrl"
  },
  {
    sPrefabPath = "BuildFunction/BuildGeneratorMusicEditPanel.prefab",
    sCtrlName = "Game.UI.BuildGenerator.BuildGeneratorNoteEditor.BuildModifierNoteCtrl"
  },
  {
    sPrefabPath = "BuildFunction/BuildGeneratorRecordPanel.prefab",
    sCtrlName = "Game.UI.BuildGenerator.BuildPreview.StarTowerBuildDetailCtrl"
  }
}

function BuildGeneratorPanel:CalcPotentialMaxLevel()
  local PlayerStarTower = PlayerData.StarTower
  local tbNodes = PlayerStarTower.tbClientEffectNodeByType[GameEnum.towerGrowthEffect.PotentialMaxLvUp]
  local nAdd = 0
  local nNextNodeId, nNextAdd
  if tbNodes and PlayerStarTower.nFirstGrowthGroup then
    local tbInactive = {}
    for nNodeId, v in pairs(tbNodes) do
      local mapNode = PlayerStarTower.tbGrowthNodes[v.Group] and PlayerStarTower.tbGrowthNodes[v.Group][nNodeId]
      local tbParams = decodeJson(v.ClientParams)
      local nParam = tbParams and tbParams[1]
      if mapNode and nParam then
        if mapNode.bActive then
          nAdd = math.max(nAdd, nParam)
        else
          table.insert(tbInactive, {nNodeId = nNodeId, nParam = nParam})
        end
      end
    end
    for _, info in ipairs(tbInactive) do
      if nAdd < info.nParam and (nNextAdd == nil or nNextAdd > info.nParam or info.nParam == nNextAdd and nNextNodeId > info.nNodeId) then
        nNextNodeId, nNextAdd = info.nNodeId, info.nParam
      end
    end
  end
  return nAdd + 3, nNextNodeId
end

function BuildGeneratorPanel:Awake()
  self.nPanelType = AllEnum.PreselectionPanelType.Create
  self._panelType = 1
  self.mapTempDisc = {}
  self.mapCharInfo = PlayerData.Build.mapCharInfo or {}
  self.mapDisc = PlayerData.Build.mapDisc or {}
  self.mapNote = PlayerData.Build.mapNote or {}
  self.sName = ""
  self.nTypeLimitMain = 8
  self.nTypeLimitSub = 7
  self.nPotentialCountLimintMain = 0
  self.nPotentialCountLimintSub = 0
  self.nPotentialLevelLimit = 0
  self.nPotentialMaxLevel, self.nPotentialNextNodeId = self:CalcPotentialMaxLevel()
  self.nSubDiscCount = PlayerData.StarTower:GetDiscFormationSubSlot()
  local nCurLevel = 0
  
  local function foreachBuildGeneratorLevelControl(mapData)
    local nNeedNodeId = mapData.GrowthNodeId
    if nNeedNodeId < 1 then
      if nCurLevel > mapData.Id then
        return
      end
    else
      local mapNodeInfo = PlayerData.StarTower:GetGrowthNode(nNeedNodeId)
      if not (mapNodeInfo ~= nil and mapNodeInfo.bActive) or nCurLevel > mapData.Id then
        return
      end
    end
    nCurLevel = mapData.Id
    self.nPotentialCountLimintMain = mapData.MasterPotentialTotalLevel
    self.nPotentialCountLimintSub = mapData.AssistPotentialTotalLevel
    self.nPotentialLevelLimit = mapData.PotentialMaxLevel
  end
  
  ForEachTableLine(DataTable.BuildGeneratorLevelControl, foreachBuildGeneratorLevelControl)
  local sJson = ConfigTable.GetConfigValue("BuildGeneratorDifficultyToNoteCount")
  local mapNoteConfig = decodeJson(sJson)
  local tbLevelConfig = {}
  for sKey, value in pairs(mapNoteConfig) do
    local nLevel = tonumber(sKey)
    table.insert(tbLevelConfig, {nLevel, value})
  end
  
  local function sortConfig(a, b)
    return a[1] < b[1]
  end
  
  table.sort(tbLevelConfig, sortConfig)
  self.nNoteTotalLimit = 0
  self.nNextSTHard = 0
  self.nNextNoteLimit = 0
  if mapNoteConfig ~= nil then
    local maxDifficult = PlayerData.StarTower:GetGlobalMaxPassedDifficult()
    if maxDifficult == 0 then
      maxDifficult = 1
    end
    for _, value in pairs(tbLevelConfig) do
      local nLevel = value[1]
      if maxDifficult >= nLevel and self.nNoteTotalLimit <= value[2] then
        self.nNoteTotalLimit = value[2]
      elseif maxDifficult < nLevel and (self.nNextSTHard == 0 or nLevel < self.nNextSTHard) and value[2] ~= self.nNoteTotalLimit then
        self.nNextSTHard = nLevel
        self.nNextNoteLimit = value[2]
      end
    end
  end
  self.nPanelState = 1
end

function BuildGeneratorPanel:OnEnable()
end

function BuildGeneratorPanel:OnAfterEnter()
  local tbRestoreCtrl = {
    [2] = self._tbObjCtrl[2],
    [3] = self._tbObjCtrl[3],
    [4] = self._tbObjCtrl[4],
    [5] = self._tbObjCtrl[5]
  }
  local objCtrl = tbRestoreCtrl[self.nPanelState]
  if objCtrl ~= nil and type(objCtrl.RestorePanel) == "function" then
    objCtrl:RestorePanel()
  end
end

function BuildGeneratorPanel:OnDisable()
  PlayerData.Build.mapCharInfo = clone(self.mapCharInfo)
  if self.nPanelState == 3 then
    self._tbObjCtrl[3]:SyncFormation()
  end
  PlayerData.Build.mapDisc = clone(self.mapDisc)
  PlayerData.Build.mapNote = clone(self.mapNote)
end

function BuildGeneratorPanel:OnDestroy()
end

function BuildGeneratorPanel:OnRelease()
end

function BuildGeneratorPanel:CheckCharNeedAdjust()
  local nTotalLimit = self.nPotentialCountLimintSub * 2 + self.nPotentialCountLimintMain
  local nTotalCount = 0
  for i = 1, 3 do
    if self.mapCharInfo[i] == nil then
      return true
    else
      local nCharTid = self.mapCharInfo[i].nTid
      local nPotentialCount = self.mapCharInfo[i].nPotentialCount == nil and 0 or self.mapCharInfo[i].nPotentialCount
      local nTypeCount = self.mapCharInfo[i].nTypeCount
      local nTypeLimit = i == 1 and self.nTypeLimitMain or self.nTypeLimitSub
      local nTotalLimit = i == 1 and self.nPotentialCountLimintMain or self.nPotentialCountLimintSub
      if nTypeCount > nTypeLimit or nPotentialCount > nTotalLimit then
        return true
      end
      nTotalCount = nTotalCount + nPotentialCount
      local mapCharData = PlayerData.Char:GetCharDataByTid(nCharTid)
      if mapCharData == nil then
        return true
      end
      for _, mapInfo in ipairs(self.mapCharInfo[i].tbPotentials) do
        if mapInfo.nLevel > self.nPotentialMaxLevel then
          return true
        end
      end
    end
  end
  if nTotalLimit < nTotalCount then
    return true
  end
  return false
end

function BuildGeneratorPanel:CheckDiscNeedAdjust()
  local nMainCount = 0
  local nSubCount = 0
  for i = 1, 3 do
    local nDiscId = self.mapDisc[i]
    if nDiscId ~= nil and nDiscId ~= 0 then
      nMainCount = nMainCount + 1
    else
      return true
    end
    local mapDiscInfo = PlayerData.Disc:GetDiscById(nDiscId)
    if mapDiscInfo == nil then
      return true
    end
  end
  for i = 4, 6 do
    local nDiscId = self.mapDisc[i]
    if nDiscId == nil then
      nDiscId = 0
    end
    if nDiscId ~= nil and nDiscId ~= 0 then
      nSubCount = nSubCount + 1
    end
    local mapDiscInfo = PlayerData.Disc:GetDiscById(nDiscId)
    if nDiscId ~= 0 and mapDiscInfo == nil then
      return true
    end
  end
  if nMainCount ~= 3 or nSubCount > self.nSubDiscCount then
    return true
  end
end

local NOTE_MAX_COUNT = 99

function BuildGeneratorPanel:ClampNoteBySubDisc()
  local mapSubNote = {}
  for i = 4, 6 do
    local nDiscId = self.mapDisc[i]
    if nDiscId ~= nil and nDiscId ~= 0 then
      local mapDiscData = PlayerData.Disc:GetDiscById(nDiscId)
      if mapDiscData ~= nil and mapDiscData.tbSubNoteSkills ~= nil then
        for _, mapSubInfo in ipairs(mapDiscData.tbSubNoteSkills) do
          mapSubNote[mapSubInfo.nId] = (mapSubNote[mapSubInfo.nId] or 0) + mapSubInfo.nCount
        end
      end
    end
  end
  local bChanged = false
  for nNoteId, nCount in pairs(self.mapNote) do
    local nAllowed = math.max(0, NOTE_MAX_COUNT - (mapSubNote[nNoteId] or 0))
    if nCount > nAllowed then
      self.mapNote[nNoteId] = nAllowed
      bChanged = true
    end
  end
  return bChanged
end

function BuildGeneratorPanel:CheckNoteNeedAdjust()
  self:ClampNoteBySubDisc()
  local nTotalCount = 0
  for nNoteId, nCount in pairs(self.mapNote) do
    nTotalCount = nTotalCount + nCount
  end
  if nTotalCount > self.nNoteTotalLimit then
    return true
  end
  return false
end

function BuildGeneratorPanel:CheckHasAnySelection()
  for i = 1, 3 do
    local mapChar = self.mapCharInfo[i]
    if mapChar ~= nil and mapChar.nTid ~= nil and mapChar.nTid ~= 0 then
      return true
    end
  end
  for i = 1, 6 do
    local nDiscId = self.mapDisc[i]
    if nDiscId ~= nil and nDiscId ~= 0 then
      return true
    end
  end
  for _, nCount in pairs(self.mapNote) do
    if nCount ~= nil and 0 < nCount then
      return true
    end
  end
  return false
end

function BuildGeneratorPanel:OpenCharEditor()
  self._tbObjCtrl[1]:InterruptRecordAnim()
  self.nPanelState = 2
  self._tbObjCtrl[2]:OpenPanel()
end

function BuildGeneratorPanel:CloseCharEditor()
  self._tbObjCtrl[2]:ClosePanel()
  self._tbObjCtrl[1]:BuildGeneratorCharConfirm()
  self.nPanelState = 1
end

function BuildGeneratorPanel:ConfirmEditChar()
  self._tbObjCtrl[1]:BuildGeneratorCharConfirm()
  self.nPanelState = 1
end

function BuildGeneratorPanel:OpenDiscEditor()
  self._tbObjCtrl[1]:InterruptRecordAnim()
  self._tbObjCtrl[3]:OpenPanel()
  self.nPanelState = 3
end

function BuildGeneratorPanel:CloseDiscEditor()
  self._tbObjCtrl[3]:ClosePanel()
  self._tbObjCtrl[1]:BuildGeneratorDiscConfirm()
  self.nPanelState = 1
end

function BuildGeneratorPanel:ConfirmEditDisc()
  self._tbObjCtrl[1]:BuildGeneratorDiscConfirm()
  self.nPanelState = 1
end

function BuildGeneratorPanel:OpenNoteEditor()
  self._tbObjCtrl[1]:InterruptRecordAnim()
  self._tbObjCtrl[4]:OpenPanel()
  self.nPanelState = 4
end

function BuildGeneratorPanel:CloseNoteEditor()
  self._tbObjCtrl[4]:ClosePanel()
  self._tbObjCtrl[1]:BuildGeneratorNoteConfirm()
  self.nPanelState = 1
end

function BuildGeneratorPanel:ConfirmNoteDisc()
  self._tbObjCtrl[4]:ClosePanel()
  self._tbObjCtrl[1]:BuildGeneratorNoteConfirm()
  self.nPanelState = 1
end

function BuildGeneratorPanel:OpenBuildPreview()
  local bNeedAdChar = self:CheckCharNeedAdjust()
  if bNeedAdChar then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BuildGenerator_PreviewNeedAdjust"))
    return
  end
  local bNeedAdDisc = self:CheckDiscNeedAdjust()
  if bNeedAdDisc then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BuildGenerator_PreviewNeedAdjust"))
    return
  end
  local bNeedAdNote = self:CheckNoteNeedAdjust()
  if bNeedAdNote then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BuildGenerator_PreviewNeedAdjust"))
    return
  end
  local mapBuild = self:CreateLimitedTrialBuild()
  self._tbObjCtrl[1]:InterruptRecordAnim()
  self._tbObjCtrl[5]:OpenPanel(mapBuild)
  self.nPanelState = 5
end

function BuildGeneratorPanel:CreateLimitedTrialBuild()
  local mapBuildData = {
    nBuildId = 0,
    nBuildSource = AllEnum.BuildSource.Normal,
    sName = self.sName,
    tbChar = {},
    nScore = 0,
    mapRank = nil,
    bLock = false,
    bPreference = false,
    bDislike = false,
    bDetail = true,
    tbDisc = {},
    tbSecondarySkill = {},
    tbPotentials = {},
    tbNotes = {},
    nTowerId = 0,
    nModifierState = AllEnum.BuildModifierState.CannotModify
  }
  for i = 1, 3 do
    local mapChar = self.mapCharInfo[i]
    if mapChar ~= nil and mapChar.nTid ~= nil and mapChar.nTid ~= 0 then
      local nPotentialCount = 0
      local tbPotential = {}
      for _, v in ipairs(mapChar.tbPotentials or {}) do
        if 0 < v.nLevel then
          table.insert(tbPotential, {
            nPotentialId = v.nId,
            nLevel = v.nLevel
          })
          nPotentialCount = nPotentialCount + v.nLevel
        end
      end
      mapBuildData.tbPotentials[mapChar.nTid] = tbPotential
      table.insert(mapBuildData.tbChar, {
        nTid = mapChar.nTid,
        nPotentialCount = nPotentialCount
      })
    else
      table.insert(mapBuildData.tbChar, {nTid = 0, nPotentialCount = 0})
    end
  end
  for i = 1, 6 do
    mapBuildData.tbDisc[i] = self.mapDisc[i] or 0
  end
  for nNoteId, nCount in pairs(self.mapNote) do
    if 0 < nCount then
      mapBuildData.tbNotes[nNoteId] = nCount
    end
  end
  local tbDiscSub = {}
  for i = 4, 6 do
    local nDiscId = self.mapDisc[i]
    if nDiscId ~= nil and nDiscId ~= 0 then
      table.insert(tbDiscSub, nDiscId)
    end
  end
  for _, nSubDiscId in ipairs(tbDiscSub) do
    local mapDiscData = PlayerData.Disc:GetDiscById(nSubDiscId)
    if mapDiscData ~= nil then
      local tbNeedNote = mapDiscData.tbSubNoteSkills
      for _, mapNeedNote in ipairs(tbNeedNote) do
        if mapBuildData.tbNotes[mapNeedNote.nId] == nil then
          mapBuildData.tbNotes[mapNeedNote.nId] = 0
        end
        mapBuildData.tbNotes[mapNeedNote.nId] = mapBuildData.tbNotes[mapNeedNote.nId] + mapNeedNote.nCount
      end
    end
  end
  local nPotentialScore = 0
  for _, tbPotential in pairs(mapBuildData.tbPotentials) do
    for _, v in ipairs(tbPotential) do
      local mapPotentialCfg = ConfigTable.GetData("Potential", v.nPotentialId)
      if mapPotentialCfg ~= nil and 0 < v.nLevel then
        nPotentialScore = nPotentialScore + (mapPotentialCfg.BuildScore[v.nLevel] or 0)
      end
    end
  end
  local nNoteScore = 0
  for nNoteId, nNoteCount in pairs(mapBuildData.tbNotes) do
    local mapNoteCfg = ConfigTable.GetData("SubNoteSkill", nNoteId)
    if mapNoteCfg ~= nil and next(mapNoteCfg.Scores) ~= nil then
      local nLevel = math.min(nNoteCount, #mapNoteCfg.Scores)
      nNoteScore = nNoteScore + mapNoteCfg.Scores[nLevel]
    end
  end
  local nSubSkillScore = 0
  for i = 1, 3 do
    local nDiscId = mapBuildData.tbDisc[i]
    local mapDiscData = nDiscId ~= 0 and PlayerData.Disc:GetDiscById(nDiscId) or nil
    if mapDiscData ~= nil then
      for _, nGroupId in pairs(mapDiscData.tbSubSkillGroupId) do
        local tbGroup = CacheTable.GetData("_SecondarySkill", nGroupId)
        if tbGroup then
          for nLayer = #tbGroup, 1, -1 do
            if tbGroup[nLayer] and mapDiscData:CheckSubSkillActive(mapBuildData.tbNotes, tbGroup[nLayer]) then
              nSubSkillScore = tbGroup[nLayer].Score + nSubSkillScore
              table.insert(mapBuildData.tbSecondarySkill, tbGroup[nLayer].Id)
              break
            end
          end
        end
      end
    end
  end
  mapBuildData.nScore = nPotentialScore + nNoteScore + nSubSkillScore
  mapBuildData.mapRank = PlayerData.Build:CalBuildRank(mapBuildData.nScore)
  return mapBuildData
end

function BuildGeneratorPanel:CloseBuildPreview()
  self._tbObjCtrl[5]:ClosePanel()
  self.nPanelState = 1
end

function BuildGeneratorPanel:OpenImportPreselection()
  self._tbObjCtrl[1]:InterruptRecordAnim()
  
  local function hasDuplicate(tbId)
    local mapSeen = {}
    for _, nId in pairs(tbId or {}) do
      if nId ~= nil and nId ~= 0 then
        if mapSeen[nId] then
          return true
        end
        mapSeen[nId] = true
      end
    end
    return false
  end
  
  local function callback(sCode)
    local mapResult = PlayerData.Build:UnPackShareCode(sCode)
    if mapResult ~= nil then
      local tbCharId = {}
      for _, mapInfo in ipairs(mapResult.tbCharPotential or {}) do
        table.insert(tbCharId, mapInfo.CharId)
      end
      if hasDuplicate(tbCharId) or hasDuplicate(mapResult.tbDisc) then
        mapResult = nil
      end
    end
    if mapResult == nil then
      EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BuildGenerator_CodeImportErr"))
      return
    else
      self.sName = ""
      self.mapCharInfo = {}
      for nIdx, mapInfo in ipairs(mapResult.tbCharPotential) do
        if self.mapCharInfo[nIdx] == nil then
          self.mapCharInfo[nIdx] = {
            nTid = mapInfo.CharId,
            tbPotentials = {},
            nPotentialCount = 0,
            nTypeCount = 0
          }
        end
        local nTotalCount = 0
        local nTypeCount = 0
        for _, mapPotential in ipairs(mapInfo.Potentials) do
          table.insert(self.mapCharInfo[nIdx].tbPotentials, {
            nId = mapPotential.Id,
            nLevel = mapPotential.Level
          })
          nTotalCount = nTotalCount + mapPotential.Level
          nTypeCount = nTypeCount + 1
        end
        self.mapCharInfo[nIdx].nPotentialCount = nTotalCount
        self.mapCharInfo[nIdx].nTypeCount = nTypeCount
      end
      self.mapDisc = {}
      local nDiscCount = 3 + self.nSubDiscCount
      for i = 1, nDiscCount do
        self.mapDisc[i] = mapResult.tbDisc[i] or 0
      end
      local mapNote = clone(mapResult.tbNote or {})
      for i = 4, nDiscCount do
        local nDiscId = self.mapDisc[i]
        local mapDiscData = nDiscId ~= nil and nDiscId ~= 0 and PlayerData.Disc:GetDiscById(nDiscId) or nil
        if mapDiscData ~= nil then
          for _, mapSubNote in ipairs(mapDiscData.tbSubNoteSkills or {}) do
            local nLeft = (mapNote[mapSubNote.nId] or 0) - mapSubNote.nCount
            mapNote[mapSubNote.nId] = 0 < nLeft and nLeft or nil
          end
        end
      end
      self.mapNote = mapNote
      self:ClampNoteBySubDisc()
      self._tbObjCtrl[1]:RefreshChar()
      self._tbObjCtrl[1]:RefreshDisc()
      self._tbObjCtrl[1]:RefreshNote()
      self._tbObjCtrl[1]:SetPreviewBtn()
    end
  end
  
  EventManager.Hit(EventId.OpenPanel, PanelId.BuildGeneratorImportPreselectionPanel, callback, self:CheckHasAnySelection())
end

function BuildGeneratorPanel:GenerateBuild()
  PlayerData.Build:GetBuildCount(function(nBuildCount)
    if nBuildCount >= ConfigTable.GetConfigNumber("StarTowerBuildNumberMax") then
      EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BuildGenerator_BuildCountLimit"))
      return
    end
    self:DoGenerateBuild()
  end)
end

function BuildGeneratorPanel:DoGenerateBuild()
  local CharPotentials = {}
  for i = 1, 3 do
    if self.mapCharInfo[i] ~= nil and self.mapCharInfo[i].nTid ~= 0 then
      local mapData = {
        CharId = self.mapCharInfo[i].nTid,
        Potentials = {}
      }
      for _, mapInfo in ipairs(self.mapCharInfo[i].tbPotentials) do
        table.insert(mapData.Potentials, {
          Id = mapInfo.nId,
          Level = mapInfo.nLevel
        })
      end
      table.insert(CharPotentials, mapData)
    end
  end
  local DiscIds = {}
  for i = 1, 6 do
    if self.mapDisc[i] ~= nil then
      table.insert(DiscIds, self.mapDisc[i])
    else
      table.insert(DiscIds, 0)
    end
  end
  self:ClampNoteBySubDisc()
  local SubNoteSkills = {}
  for nNoteId, nCount in pairs(self.mapNote) do
    if 0 < nCount then
      table.insert(SubNoteSkills, {Tid = nNoteId, Qty = nCount})
    end
  end
  local mapMsg = {
    CharPotentials = CharPotentials,
    DiscIds = DiscIds,
    SubNoteSkills = SubNoteSkills,
    Name = self.sName
  }
  
  local function CloseResultCallback()
    self:CloseBuildPreview()
    self._tbObjCtrl[1]:PlayRecordGenSucAnim()
  end
  
  local function Callback(mapBuild)
    EventManager.Hit(EventId.OpenPanel, PanelId.BuildGeneratorResultPanel, mapBuild, CloseResultCallback)
  end
  
  PlayerData.Build:GenerateBuild(mapMsg, Callback)
end

return BuildGeneratorPanel
