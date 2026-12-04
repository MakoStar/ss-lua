local InfinityTowerSeasonDiffItem = class("InfinityTowerSeasonDiffItem", BaseCtrl)
InfinityTowerSeasonDiffItem._mapNodeConfig = {
  diff_SeasonPass_All = {},
  diff_NowSeason = {},
  diff_SeasonName = {sComponentName = "TMP_Text"},
  diff_SeasonRankNum = {sComponentName = "Image"},
  txtLevelNum = {sComponentName = "TMP_Text"},
  diff_NowSeasonTxt = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_SeasonNow"
  },
  diff_Lock = {},
  diff_btn = {sComponentName = "UIButton", callback = "OnBtnDiff"},
  diff_Season_Lock = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_SeasonLock"
  },
  diff_On = {},
  goLevelReddot = {}
}
InfinityTowerSeasonDiffItem._mapEventConfig = {}

function InfinityTowerSeasonDiffItem:InitSeasonDiff(seasonData, parent)
  self.parent = parent
  self.seasonData = seasonData
  self.isLock = seasonData == nil
  self._mapNode.diff_On:SetActive(not self.isLock)
  self._mapNode.diff_Lock:SetActive(self.isLock)
  self._mapNode.diff_SeasonName.gameObject:SetActive(not self.isLock)
  if self.isLock then
    self.seasonId = nil
    self._mapNode.diff_NowSeason:SetActive(false)
    self._mapNode.diff_SeasonPass_All:SetActive(false)
    self._mapNode.diff_SeasonRankNum.gameObject:SetActive(false)
    return
  end
  local baseData = seasonData.baseData
  self.seasonId = baseData.Id
  NovaAPI.SetTMPText(self._mapNode.diff_SeasonName, baseData.Name)
  local nTotalStar = PlayerData.InfinityTower:GetSeasonTotalStar(self.seasonId)
  self._mapNode.diff_SeasonRankNum.gameObject:SetActive(0 < nTotalStar)
  if 0 < nTotalStar then
    NovaAPI.SetTMPText(self._mapNode.txtLevelNum, tostring(nTotalStar))
  end
  local isCurrent = self.seasonId == PlayerData.InfinityTower:GetCurrentSeasonId()
  self._mapNode.diff_NowSeason:SetActive(isCurrent)
  self._mapNode.diff_SeasonPass_All:SetActive(PlayerData.InfinityTower:GetSeasonPassAll(self.seasonId))
  RedDotManager.RegisterNode(RedDotDefine.Map_InfinityTowerSeason, {
    self.seasonId
  }, self._mapNode.goLevelReddot, nil, nil, true)
end

function InfinityTowerSeasonDiffItem:OnBtnDiff()
  if self.isLock then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("InfinityTower_OpenNone"))
    return
  end
  self.parent:InfinitySelectSeason(self.seasonId)
end

return InfinityTowerSeasonDiffItem
