local InfinityTowerSeasonBossItem = class("InfinityTowerSeasonBossItem", BaseCtrl)
InfinityTowerSeasonBossItem._mapNodeConfig = {
  imgBossPic = {sComponentName = "Image"},
  txt_LevelBoss = {sComponentName = "TMP_Text"},
  txtCupBossPointNum = {
    sComponentName = "TMP_Text",
    sLanguageId = "Vampire_Score_Title"
  },
  txtBossPointNum1 = {sComponentName = "TMP_Text"},
  goBossHighPointNum = {},
  imgBossPointNone = {sComponentName = "Image"},
  txtBossPointNone = {
    sComponentName = "TMP_Text",
    sLanguageId = "InfinityTower_Season_BossPointNone"
  },
  rtAntiElements = {sComponentName = "Transform"}
}
InfinityTowerSeasonBossItem._mapEventConfig = {}

function InfinityTowerSeasonBossItem:Awake()
  local btn = self.gameObject:GetComponent("UIButton")
  btn.onClick:AddListener(function()
    self:OnBtnBoss()
  end)
end

function InfinityTowerSeasonBossItem:InitBoss(nSeasonId, floorData)
  self.nSeasonId = nSeasonId
  self.floorData = floorData
  self.gameObject:SetActive(true)
  if floorData == nil then
    printError("InfinityTowerSeasonBossItem 关卡数据为空, 节点: " .. self.gameObject.name)
    return
  end
  if floorData.LevelImage ~= nil and floorData.LevelImage ~= "" then
    self:SetPngSprite(self._mapNode.imgBossPic, floorData.LevelImage)
  end
  NovaAPI.SetTMPText(self._mapNode.txt_LevelBoss, PlayerData.InfinityTower:GetSeasonBossName(floorData.BossId) or "")
  self:RefreshElements(self._mapNode.rtAntiElements, floorData.EET)
  local info_rtElements1 = self.gameObject.transform:Find("AnimRoot/info_rtElements1")
  info_rtElements1.gameObject:SetActive(#floorData.EET > 0)
  local trNotEET = self.gameObject.transform:Find("AnimRoot/info_rtAntiElements")
  if trNotEET ~= nil then
    local tbNotEET = floorData.NotEET or {}
    trNotEET.gameObject:SetActive(0 < #tbNotEET)
    self:RefreshElements(trNotEET:Find("rtAntiElements"), tbNotEET)
  end
  local levelRecord = PlayerData.InfinityTower:GetSeasonLevelRecord(nSeasonId, floorData.GroupId, floorData.Id)
  local nScore = levelRecord and levelRecord.Score or 0
  local bHasScore = 0 < nScore
  self._mapNode.goBossHighPointNum:SetActive(bHasScore)
  self._mapNode.imgBossPointNone.gameObject:SetActive(not bHasScore)
  if bHasScore then
    NovaAPI.SetTMPText(self._mapNode.txtBossPointNum1, tostring(nScore))
  end
end

function InfinityTowerSeasonBossItem:OnBtnBoss()
  if self.floorData == nil then
    return
  end
  EventManager.Hit("Infinity_Season_ShowLvInfo", self.floorData)
end

function InfinityTowerSeasonBossItem:RefreshElements(rtElements, tbEET)
  tbEET = tbEET or {}
  for i = 1, rtElements.childCount do
    local imgElement = rtElements:GetChild(i - 1):GetComponent("Image")
    if tbEET[i] ~= nil then
      self:SetAtlasSprite(imgElement, "12_rare", AllEnum.ElementIconType.Icon .. tbEET[i])
    end
    imgElement.gameObject:SetActive(tbEET[i] ~= nil)
  end
end

return InfinityTowerSeasonBossItem
