local InfinityTowerSeasonRatingCtrl = class("InfinityTowerSeasonRatingCtrl", BaseCtrl)
InfinityTowerSeasonRatingCtrl._mapNodeConfig = {
  snapshot = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  btnClose = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_Season_RatingCondTitle"
  },
  svReward = {
    sComponentName = "LoopScrollView"
  }
}
InfinityTowerSeasonRatingCtrl._mapEventConfig = {}

function InfinityTowerSeasonRatingCtrl:Open(nSeasonId)
  self.nSeasonId = nSeasonId
  self.gameObject:SetActive(true)
  self:Refresh()
end

function InfinityTowerSeasonRatingCtrl:Close()
  self.gameObject:SetActive(false)
end

function InfinityTowerSeasonRatingCtrl:IsOpen()
  return self.gameObject.activeSelf
end

function InfinityTowerSeasonRatingCtrl:Refresh()
  self.tbRating = {}
  local bossStage
  for _, stageData in ipairs(PlayerData.InfinityTower:GetSeasonStageList(self.nSeasonId)) do
    if stageData.StageType == GameEnum.ITSeasonStageType.Hard then
      bossStage = stageData
      break
    end
  end
  if bossStage ~= nil then
    for i = 1, 4 do
      local nStarScore = bossStage["StarScore" .. i] or 0
      if 0 < nStarScore then
        table.insert(self.tbRating, {nStar = i, nScore = nStarScore})
      end
    end
  end
  self._mapNode.svReward:Init(#self.tbRating, self, self.RefreshRatingGrid)
end

function InfinityTowerSeasonRatingCtrl:RefreshRatingGrid(goGrid, gridIndex)
  local rating = self.tbRating[gridIndex + 1]
  if rating == nil then
    return
  end
  local trGrid = goGrid.transform
  local txtLevelName = trGrid:Find("AnimRoot/goTitle/goUnlock/txtLevelName"):GetComponent("TMP_Text")
  local txtLevelNum = trGrid:Find("AnimRoot/goTitle/goUnlock/imgHead/txtLevelNum"):GetComponent("TMP_Text")
  local txtRewardInfo = trGrid:Find("AnimRoot/goRewardInfoList/txtRewardInfo"):GetComponent("TMP_Text")
  NovaAPI.SetTMPText(txtLevelName, ConfigTable.GetUIText("Infinity_SeasonLevel_Lv"))
  NovaAPI.SetTMPText(txtLevelNum, tostring(rating.nStar))
  NovaAPI.SetTMPText(txtRewardInfo, orderedFormat(ConfigTable.GetUIText("InfinityTower_Season_RatingCond"), rating.nScore))
end

function InfinityTowerSeasonRatingCtrl:OnBtnClick_Close()
  self:Close()
end

return InfinityTowerSeasonRatingCtrl
