local SoldierHandbookEndDetailCtrl = class("SoldierHandbookEndDetailCtrl", BaseCtrl)
SoldierHandbookEndDetailCtrl._mapNodeConfig = {
  txtCgTitle = {sComponentName = "TMP_Text"},
  txtCgStory = {sComponentName = "TMP_Text"},
  Conditions = {nCount = 3},
  imgTriggerCg = {sComponentName = "Image"},
  btnClose = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  btn_avg = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Avg"
  },
  txt_avg = {
    sComponentName = "TMP_Text",
    sLanguageId = "SoldierEnding_Avg"
  }
}
SoldierHandbookEndDetailCtrl._mapEventConfig = {}
SoldierHandbookEndDetailCtrl._mapRedDotConfig = {}

function SoldierHandbookEndDetailCtrl:Awake()
  local param = self:GetPanelParam()
  self.nEndingId = 0
  if type(param) == "table" then
    self.nEndingId = param[1]
  end
  self.cfg = nil
end

function SoldierHandbookEndDetailCtrl:OnEnable()
  self:RefreshUI()
end

function SoldierHandbookEndDetailCtrl:RefreshUI()
  if self.nEndingId == 0 then
    return
  end
  self.cfg = ConfigTable.GetData("SoldierEndingPlan", self.nEndingId)
  if self.cfg == nil then
    return
  end
  NovaAPI.SetTMPText(self._mapNode.txtCgTitle, self.cfg.EndingTitle)
  NovaAPI.SetTMPText(self._mapNode.txtCgStory, self.cfg.Desc)
  local tbCondTextList = PlayerData.SoldierData:GetEndingCondTextList(self.nEndingId)
  for i = 1, 3 do
    local cond = self.cfg["EndingCondition" .. i]
    if cond == nil or cond == 0 then
      self._mapNode.Conditions[i]:SetActive(false)
    else
      local text = self._mapNode.Conditions[i].transform:Find("tex_ConditionsTips"):GetComponent("TMP_Text")
      NovaAPI.SetTMPText(text, tbCondTextList[i] or "")
      self._mapNode.Conditions[i]:SetActive(true)
    end
  end
  local sIcon
  if self.cfg.IsBossCG then
    local sGenderSurfix = PlayerData.Base:GetPlayerSex() and "_MP" or "_FP"
    sIcon = self.cfg.BossCG .. sGenderSurfix
  else
    sIcon = self.cfg.CG
  end
  self:SetPngSprite(self._mapNode.imgTriggerCg, sIcon)
  self._mapNode.btn_avg.gameObject:SetActive(self.cfg.AVGId ~= "")
end

function SoldierHandbookEndDetailCtrl:OnBtnClick_Close()
  EventManager.Hit(EventId.ClosePanel, PanelId.SoldierHandbookEndDetailPanel)
end

function SoldierHandbookEndDetailCtrl:OnBtnClick_Avg()
  local sAvgId = self.cfg.AVGId
  if sAvgId == "" then
    return
  end
  local mapData = {
    nType = AllEnum.StoryAvgType.Plot,
    sAvgId = sAvgId,
    nNodeId = nil
  }
  EventManager.Hit(EventId.OpenPanel, PanelId.PureAvgStory, mapData)
end

return SoldierHandbookEndDetailCtrl
