local RankBuildDetailCtrl = class("RankBuildDetailCtrl", BaseCtrl)
RankBuildDetailCtrl._mapNodeConfig = {
  TopBar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  TMPBuildSaveTime = {sComponentName = "TMP_Text"},
  ani_root = {
    sNodeName = "----SafeAreaRoot----",
    sComponentName = "Animator"
  },
  BuildDetail = {
    sCtrlName = "Game.UI.StarTower.Build.StarTowerBuildDetailItemCtrl"
  },
  ContentList = {
    sCtrlName = "Game.UI.StarTower.Build.StarTowerBuildContentCtrl"
  },
  btnSave = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Save"
  },
  txtBtnSave = {
    sComponentName = "TMP_Text",
    sLanguageId = "Rank_Build_Save_Preselection"
  },
  btnShare = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Share"
  },
  txtBtnShare = {
    sComponentName = "TMP_Text",
    sLanguageId = "StarTower_Build_Share"
  }
}
RankBuildDetailCtrl._mapEventConfig = {}

function RankBuildDetailCtrl:CreateBuildData()
  local mapBuildData = {
    sName = ConfigTable.GetUIText("Rank_Build_Detail_Name"),
    tbChar = {},
    nScore = self.mapBuild.BuildScore,
    mapRank = PlayerData.Build:CalBuildRank(self.mapBuild.BuildScore),
    bLock = false,
    bPreference = false,
    bDetail = false,
    tbDisc = {},
    tbSecondarySkill = {},
    tbPotentials = {},
    tbNotes = {},
    bRankPreview = true
  }
  for i = 1, 3 do
    local nCharId = self.mapBuild.Chars[i].Id
    local nPotentialCount = 0
    for _, v in ipairs(self.mapBuild.Potentials) do
      local mapPotentialCfg = ConfigTable.GetData("Potential", v.PotentialId)
      if mapPotentialCfg ~= nil and mapPotentialCfg.CharId == nCharId then
        nPotentialCount = nPotentialCount + v.Level
      end
    end
    table.insert(mapBuildData.tbChar, {
      nTid = self.mapBuild.Chars[i].Id,
      nPotentialCount = nPotentialCount
    })
  end
  for _, v in ipairs(self.mapBuild.Potentials) do
    local potentialCfg = ConfigTable.GetData("Potential", v.PotentialId)
    if potentialCfg then
      local nCharId = potentialCfg.CharId
      if nil == mapBuildData.tbPotentials[nCharId] then
        mapBuildData.tbPotentials[nCharId] = {}
      end
      table.insert(mapBuildData.tbPotentials[nCharId], {
        nPotentialId = v.PotentialId,
        nLevel = v.Level
      })
    end
  end
  local tbNotes = {}
  for _, v in pairs(self.mapBuild.Notes) do
    tbNotes[v.Tid] = v.Qty
  end
  mapBuildData.tbNotes = tbNotes
  mapBuildData.tbDisc = self.mapBuild.Discs
  mapBuildData.tbSecondarySkill = self.mapBuild.ActiveSecondaryIds
  return mapBuildData
end

function RankBuildDetailCtrl:InitPanel()
  if self.mapBuild == nil then
    return
  end
  local mapBuildData = self:CreateBuildData()
  self._mapNode.BuildDetail:Refresh(mapBuildData)
  self._mapNode.ContentList:Refresh(mapBuildData)
end

function RankBuildDetailCtrl:Awake()
  local tbParam = self:GetPanelParam()
  if type(tbParam) == "table" then
    self.mapBuild = tbParam[1]
  end
end

function RankBuildDetailCtrl:OnEnable()
  self:InitPanel()
end

function RankBuildDetailCtrl:OnDisable()
end

function RankBuildDetailCtrl:OnDestroy()
end

function RankBuildDetailCtrl:OnRelease()
end

function RankBuildDetailCtrl:OnBtnClick_Save()
  local tbAllPreselectionList = PlayerData.PotentialPreselection:GetPreselectionList()
  local nAllCount = ConfigTable.GetConfigNumber("PotentialPreselectionMaxCount")
  if nAllCount <= #tbAllPreselectionList then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Potential_Preselection_Build_Max"))
    return
  end
  local tbCharPotential = {}
  for k, v in ipairs(self.mapBuild.Chars) do
    local nCharId = v.Id
    local tbPotential = {}
    for _, data in ipairs(self.mapBuild.Potentials) do
      local mapPotentialCfg = ConfigTable.GetData("Potential", data.PotentialId)
      if mapPotentialCfg ~= nil and mapPotentialCfg.CharId == nCharId then
        table.insert(tbPotential, {
          Id = data.PotentialId,
          Level = data.Level
        })
      end
    end
    table.insert(tbCharPotential, {CharId = nCharId, Potentials = tbPotential})
  end
  local mapBuildData = self:CreateBuildData()
  local tbDisc = {}
  for i = 1, 6 do
    tbDisc[i] = mapBuildData.tbDisc and mapBuildData.tbDisc[i] or 0
  end
  local mapDiscData = {
    tbDisc = tbDisc,
    tbNote = PlayerData.PotentialPreselection:TrimDiscNote(tbDisc, mapBuildData.tbNotes or {})
  }
  local sName = ConfigTable.GetUIText("Potential_Preselection_Name_Init")
  
  local function callback()
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Potential_Preselection_Save_Form_Rank"))
  end
  
  PlayerData.PotentialPreselection:SavePreselectionFromRank(sName, false, tbCharPotential, callback, mapDiscData)
end

function RankBuildDetailCtrl:OnBtnClick_Share()
  local sCode
  if self.mapBuild ~= nil then
    local mapBuildData = self:CreateBuildData()
    mapBuildData.bDetail = true
    sCode = PlayerData.Build:PackShareCodeByBuild(mapBuildData)
  end
  if sCode == nil then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BuildGenerator_CodePackErr"))
    return
  end
  CS.UnityEngine.GUIUtility.systemCopyBuffer = sCode
  EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("BuildGenerator_CodePackSuc"))
end

return RankBuildDetailCtrl
