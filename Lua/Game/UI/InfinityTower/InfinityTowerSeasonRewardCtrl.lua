local InfinityTowerSeasonRewardCtrl = class("InfinityTowerSeasonRewardCtrl", BaseCtrl)
local PROGRESS_MAX_WIDTH = 881.96
InfinityTowerSeasonRewardCtrl._mapNodeConfig = {
  btnClose = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  snapshot = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  RewardSc = {
    sComponentName = "LoopScrollView"
  },
  texRewardStarTotal = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_Season_RewardStarTotal"
  },
  texRewardStar = {sComponentName = "TMP_Text"},
  btnRewardOneKey = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_RewardOneKey"
  },
  texOneKeyReceive = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_Season_RewardOneKey"
  },
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_Season_SeasonReward"
  }
}
InfinityTowerSeasonRewardCtrl._mapEventConfig = {}

function InfinityTowerSeasonRewardCtrl:Awake()
  self.mapItemCtrl = {}
end

function InfinityTowerSeasonRewardCtrl:OnDestroy()
  for _, ctrl in pairs(self.mapItemCtrl) do
    self:UnbindCtrlByNode(ctrl)
  end
  self.mapItemCtrl = {}
end

function InfinityTowerSeasonRewardCtrl:Open(nSeasonId)
  self.nSeasonId = nSeasonId
  self.gameObject:SetActive(true)
  self:Refresh()
end

function InfinityTowerSeasonRewardCtrl:Close()
  for _, ctrl in pairs(self.mapItemCtrl) do
    self:UnbindCtrlByNode(ctrl)
  end
  self.mapItemCtrl = {}
  self.gameObject:SetActive(false)
end

function InfinityTowerSeasonRewardCtrl:IsOpen()
  return self.gameObject.activeSelf
end

function InfinityTowerSeasonRewardCtrl:Refresh()
  self.nTotalStar = PlayerData.InfinityTower:GetSeasonTotalStar(self.nSeasonId)
  local nMaxStar = PlayerData.InfinityTower:GetSeasonMaxStar(self.nSeasonId)
  NovaAPI.SetTMPText(self._mapNode.texRewardStar, orderedFormat("{0}/{1}", self.nTotalStar, nMaxStar))
  self.tbReward = self:GetSortedRewardList()
  self._mapNode.RewardSc:SetAnim(0.1)
  self._mapNode.RewardSc:Init(#self.tbReward, self, self.RefreshRewardGrid)
end

function InfinityTowerSeasonRewardCtrl:IsReceived(rewardData)
  return PlayerData.InfinityTower:GetSeasonStarRewardReceived(self.nSeasonId, rewardData)
end

function InfinityTowerSeasonRewardCtrl:GetSortedRewardList()
  local tbReward = PlayerData.InfinityTower:GetSeasonStarRewardList(self.nSeasonId)
  local nTotalStar = self.nTotalStar
  
  local function GetOrder(rewardData)
    if self:IsReceived(rewardData) then
      return 3
    end
    if rewardData.StarNeed <= nTotalStar then
      return 1
    end
    return 2
  end
  
  table.sort(tbReward, function(a, b)
    local nOrderA, nOrderB = GetOrder(a), GetOrder(b)
    if nOrderA ~= nOrderB then
      return nOrderA < nOrderB
    end
    return a.StarNeed < b.StarNeed
  end)
  return tbReward
end

function InfinityTowerSeasonRewardCtrl:RefreshRewardGrid(goGrid, gridIndex)
  local rewardData = self.tbReward[gridIndex + 1]
  if rewardData == nil then
    return
  end
  local trGrid = goGrid.transform
  local texTitle = trGrid:Find("AnimRoot/texTitle"):GetComponent("TMP_Text")
  local btnGetReward = trGrid:Find("AnimRoot/btnGetReward"):GetComponent("UIButton")
  local txt_GetReward = btnGetReward.transform:Find("AnimRoot/txt_GetReward"):GetComponent("TMP_Text")
  local txt_RewardDontComplete = trGrid:Find("AnimRoot/txt_RewardDontComplete"):GetComponent("TMP_Text")
  local obj_RewardGet = trGrid:Find("AnimRoot/obj_RewardGet")
  local txtProgress = trGrid:Find("AnimRoot/imgProgressBar/txtProgress"):GetComponent("TMP_Text")
  local imgProgress = trGrid:Find("AnimRoot/imgProgressBar/rtProgressFill/imgProgress"):GetComponent("RectTransform")
  local btnItem = trGrid:Find("AnimRoot/item1"):GetComponent("UIButton")
  if self.mapItemCtrl[goGrid] == nil then
    self.mapItemCtrl[goGrid] = self:BindCtrlByNode(trGrid:Find("AnimRoot/item1/AniRoot/item").gameObject, "Game.UI.TemplateEx.TemplateItemCtrl")
  end
  local nStarNeed = rewardData.StarNeed
  local bReceived = self:IsReceived(rewardData)
  local bComplete = nStarNeed <= self.nTotalStar
  NovaAPI.SetTMPText(txt_GetReward, ConfigTable.GetUIText("Mail_Receive"))
  NovaAPI.SetTMPText(txt_RewardDontComplete, ConfigTable.GetUIText("PerActivity_Quest_UnComplete"))
  NovaAPI.SetTMPText(texTitle, orderedFormat(ConfigTable.GetUIText("InfinityTower_Season_GetStar"), nStarNeed))
  self.mapItemCtrl[goGrid]:SetItem(rewardData.Reward1Tid, nil, rewardData.Reward1Qty, nil, bReceived, false, false, true)
  btnGetReward.gameObject:SetActive(bComplete and not bReceived)
  obj_RewardGet.gameObject:SetActive(bReceived)
  txt_RewardDontComplete.gameObject:SetActive(not bComplete and not bReceived)
  local nCur = (bReceived or bComplete) and nStarNeed or self.nTotalStar
  NovaAPI.SetTMPText(txtProgress, orderedFormat("{0}/{1}", nCur, nStarNeed))
  local nRate = 0 < nStarNeed and math.min(nCur / nStarNeed, 1) or 1
  imgProgress.sizeDelta = Vector2(PROGRESS_MAX_WIDTH * nRate, imgProgress.sizeDelta.y)
  btnItem.onClick:RemoveAllListeners()
  btnItem.onClick:AddListener(function()
    EventManager.Hit(EventId.OpenPanel, PanelId.ItemTips, btnItem, {
      nTid = rewardData.Reward1Tid,
      bShowDepot = true
    })
  end)
  btnGetReward.onClick:RemoveAllListeners()
  btnGetReward.onClick:AddListener(function()
    self:ReceiveReward()
  end)
end

function InfinityTowerSeasonRewardCtrl:ReceiveReward()
  PlayerData.InfinityTower:InfinityTowerSeasonStarRewardReceiveReq(self.nSeasonId, function()
    self:Refresh()
  end)
end

function InfinityTowerSeasonRewardCtrl:OnBtnClick_Close()
  self:Close()
end

function InfinityTowerSeasonRewardCtrl:OnBtnClick_RewardOneKey()
  if not PlayerData.InfinityTower:GetSeasonStarRewardCanReceive(self.nSeasonId) then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("InfinityTower_Reward_Tips"))
    return
  end
  self:ReceiveReward()
end

return InfinityTowerSeasonRewardCtrl
