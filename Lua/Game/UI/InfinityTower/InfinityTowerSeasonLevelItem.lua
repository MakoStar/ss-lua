local InfinityTowerSeasonLevelItem = class("InfinityTowerSeasonLevelItem", BaseCtrl)
local BOSS_INDEX = 5
InfinityTowerSeasonLevelItem._mapNodeConfig = {
  rtTVOn = {},
  txt_Level = {sComponentName = "TMP_Text"},
  rtTVOff = {},
  imgCup = {},
  txt_CupNum = {sComponentName = "TMP_Text"},
  goLevelReddot = {}
}
InfinityTowerSeasonLevelItem._mapEventConfig = {}

function InfinityTowerSeasonLevelItem:Awake()
  local btn = self.gameObject:GetComponent("UIButton")
  btn.onClick:AddListener(function()
    self:OnBtnLevel()
  end)
end

function InfinityTowerSeasonLevelItem:InitLevel(nIndex, nSeasonId, stageData)
  self.nIndex = nIndex
  self.nSeasonId = nSeasonId
  self.stageData = stageData
  if stageData == nil then
    return
  end
  self.isUnLock = PlayerData.InfinityTower:GetSeasonStagePass(nSeasonId, stageData.PrevStageId)
  self._mapNode.rtTVOn:SetActive(self.isUnLock)
  self._mapNode.rtTVOff:SetActive(not self.isUnLock)
  NovaAPI.SetTMPText(self._mapNode.txt_Level, stageData.Name)
  self:RefreshCup()
  RedDotManager.RegisterNode(RedDotDefine.Map_InfinityTowerSeasonLevel, {
    nSeasonId,
    stageData.Id
  }, self._mapNode.goLevelReddot, nil, nil, true)
  PlayerData.InfinityTower:RefreshSeasonStageRedDot(nSeasonId, stageData)
end

function InfinityTowerSeasonLevelItem:RefreshCup()
  local nStar = 0
  if self.stageData.StageType == GameEnum.ITSeasonStageType.Hard then
    nStar = PlayerData.InfinityTower:GetSeasonStageStar(self.nSeasonId, self.stageData)
    self._mapNode.imgCup:SetActive(0 < nStar)
  else
    local bPass = self.isUnLock and PlayerData.InfinityTower:GetSeasonStagePass(self.nSeasonId, self.stageData.Id)
    self._mapNode.imgCup:SetActive(bPass)
    if not bPass then
      return
    end
    for _, floorData in ipairs(PlayerData.InfinityTower:GetSeasonStageFloorList(self.stageData.Id)) do
      nStar = math.max(nStar, PlayerData.InfinityTower:GetSeasonFloorStar(self.nSeasonId, floorData))
    end
  end
  NovaAPI.SetTMPText(self._mapNode.txt_CupNum, tostring(nStar))
end

function InfinityTowerSeasonLevelItem:OnBtnLevel()
  if self.stageData == nil then
    return
  end
  if self.isUnLock then
    PlayerData.InfinityTower:SetSeasonStageViewed(self.nSeasonId, self.stageData.Id)
  end
  if not self.isUnLock then
    return
  end
  if self.nIndex == BOSS_INDEX then
    EventManager.Hit("Infinity_Season_ShowBossSelect", self.stageData)
    return
  end
  local tbFloor = PlayerData.InfinityTower:GetSeasonStageFloorList(self.stageData.Id)
  EventManager.Hit("Infinity_Season_ShowLvInfo", tbFloor[1])
end

return InfinityTowerSeasonLevelItem
