local GingerbreadQuestCtrl = class("GingerbreadQuestCtrl", BaseCtrl)
GingerbreadQuestCtrl._mapNodeConfig = {
  animator = {sNodeName = "t_window", sComponentName = "Animator"},
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Gingerbread_Quest_Title"
  },
  btnClose = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  btnClose1 = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  sv_quest = {
    sComponentName = "LoopScrollView"
  },
  title_process = {
    sComponentName = "TMP_Text",
    sLanguageId = "Gingerbread_CurScore_Title"
  },
  title_num = {sComponentName = "TMP_Text"},
  btn_GetReward = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_ReceiveAll"
  },
  btn_GetReward_None = {},
  txt_getAllReward = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "Gingerbread_GetAllReward"
  }
}
GingerbreadQuestCtrl._mapEventConfig = {}
GingerbreadQuestCtrl._mapRedDotConfig = {}

function GingerbreadQuestCtrl:Awake()
  local param = self:GetPanelParam()
  if type(param) == "table" then
    self.nActId = param[1]
  end
end

function GingerbreadQuestCtrl:PlayAnim_In()
  self._mapNode.animator:Play("t_window_04_t_in")
  EventManager.Hit(EventId.TemporaryBlockInput, 0.2)
end

function GingerbreadQuestCtrl:OnEnable()
  self:PlayAnim_In()
  self.actData = PlayerData.Activity:GetActivityDataById(self.nActId)
  NovaAPI.SetTMPText(self._mapNode.title_num, self.actData:GetScore())
  self:InitData()
end

function GingerbreadQuestCtrl:onDisable()
  self:ClearItemIns()
end

function GingerbreadQuestCtrl:InitData()
  self.nScore = self.actData:GetScore()
  self.tbQuestList = clone(self.actData:GetQuestData())
  table.sort(self.tbQuestList, function(a, b)
    if a.nState ~= b.nState then
      return a.nState < b.nState
    end
    return a.nId < b.nId
  end)
  local bHasReward = false
  for _, v in ipairs(self.tbQuestList) do
    if v.nState == AllEnum.ActQuestStatus.Complete then
      bHasReward = true
      break
    end
  end
  self:ClearItemIns()
  self._mapNode.btn_GetReward.gameObject:SetActive(bHasReward)
  self._mapNode.btn_GetReward_None:SetActive(not bHasReward)
  self._mapNode.sv_quest:Init(#self.tbQuestList, self, self.OnRefreshQuestGrid, self.OnQuestGridClick)
end

function GingerbreadQuestCtrl:OnRefreshQuestGrid(goGrid, gridIndex)
  local nIndex = gridIndex + 1
  local questData = self.tbQuestList[nIndex]
  local questCfg = ConfigTable.GetData("GingerbreadQuest", questData.nId)
  if questCfg == nil then
    return
  end
  local TMPTitle = goGrid.transform:Find("AnimRoot/imgBg/rtTitle/TMPTitle"):GetComponent("TMP_Text")
  local btnReward = goGrid.transform:Find("AnimRoot/imgBg/btnReward"):GetComponent("UIButton")
  local rtReward = btnReward.transform:Find("AnimRoot/rtReward")
  local btnReceive = goGrid.transform:Find("AnimRoot/imgBg/btnReceive")
  local txtBtnReceive = btnReceive.transform:Find("AnimRoot/txtBtnReceive"):GetComponent("TMP_Text")
  local TMPUncomplete = goGrid.transform:Find("AnimRoot/imgBg/TMPUncomplete"):GetComponent("TMP_Text")
  local imgComplete = goGrid.transform:Find("AnimRoot/imgBg/imgComplete")
  local imgCompleteMask = goGrid.transform:Find("AnimRoot/imgBg/imgCompleteMask")
  local imgBarFill = goGrid.transform:Find("AnimRoot/imgBg/rtTitle/imgBarBg/rtBarFill/imgBarFill")
  local txt_process = goGrid.transform:Find("AnimRoot/imgBg/rtTitle/imgBarBg/txt_process"):GetComponent("TMP_Text")
  NovaAPI.SetTMPText(TMPTitle, questCfg.QuestDes)
  btnReward.onClick:RemoveAllListeners()
  btnReward.onClick:AddListener(function()
    UTILS.ClickItemGridWithTips(questCfg.RewardId, btnReward.transform, true, true, false)
  end)
  local instanceId = rtReward.gameObject:GetInstanceID()
  if self.tbItemIns[instanceId] == nil then
    self.tbItemIns[instanceId] = self:BindCtrlByNode(rtReward, "Game.UI.TemplateEx.TemplateItemCtrl")
  end
  self.tbItemIns[instanceId]:SetItem(questCfg.RewardId, nil, questCfg.RewardQty, false, questData.nState == AllEnum.ActQuestStatus.Received, false, false)
  btnReceive.gameObject:SetActive(questData.nState == AllEnum.ActQuestStatus.Complete)
  NovaAPI.SetTMPText(txtBtnReceive, ConfigTable.GetUIText("Gingerbread_Receive"))
  TMPUncomplete.gameObject:SetActive(questData.nState == AllEnum.ActQuestStatus.UnComplete)
  NovaAPI.SetTMPText(TMPUncomplete, ConfigTable.GetUIText("Gingerbread_Uncomplete"))
  imgComplete.gameObject:SetActive(questData.nState == AllEnum.ActQuestStatus.Received)
  imgCompleteMask.gameObject:SetActive(questData.nState == AllEnum.ActQuestStatus.Received)
  if questData.nState == AllEnum.ActQuestStatus.UnComplete then
    local nProcess = math.min(self.nScore, questData.nTargetScore)
    NovaAPI.SetImageFillAmount(imgBarFill:GetComponent("Image"), nProcess / questData.nTargetScore)
    NovaAPI.SetTMPText(txt_process, tostring(nProcess) .. "/" .. tostring(questData.nTargetScore))
  else
    NovaAPI.SetImageFillAmount(imgBarFill:GetComponent("Image"), 1)
    NovaAPI.SetTMPText(txt_process, ConfigTable.GetUIText("Gingerbread_QuestFinish"))
  end
end

function GingerbreadQuestCtrl:OnQuestGridClick(goGrid, gridIndex)
  if not self.actData:CheckActivityOpen() then
    NovaAPI.InputDisable()
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Gingerbread_End"))
    
    local function wait()
      coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
      EventManager.Hit(EventId.ClosePanel, PanelId.GingerbreadQuestPanel_400021)
      NovaAPI.InputEnable()
    end
    
    cs_coroutine.start(wait)
    return
  end
  local nIndex = gridIndex + 1
  local nQuestId = self.tbQuestList[nIndex].nId
  self.actData:RequestQuestReceive(nQuestId, function()
    self:InitData()
  end)
end

function GingerbreadQuestCtrl:ClearItemIns()
  if self.tbItemIns ~= nil then
    for _, ctrl in pairs(self.tbItemIns) do
      self:UnbindCtrlByNode(ctrl)
    end
  end
  self.tbItemIns = {}
end

function GingerbreadQuestCtrl:OnBtnClick_Close()
  self._mapNode.animator:Play("t_window_04_t_out")
  EventManager.Hit(EventId.BlockInput, true)
  self:AddTimer(1, 0.25, function()
    EventManager.Hit(EventId.BlockInput, false)
    EventManager.Hit(EventId.ClosePanel, PanelId.GingerbreadQuestPanel_400021)
  end, true, true, true)
end

function GingerbreadQuestCtrl:OnBtnClick_ReceiveAll()
  if not self.actData:CheckActivityOpen() then
    NovaAPI.InputDisable()
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Gingerbread_End"))
    
    local function wait()
      coroutine.yield(CS.UnityEngine.WaitForEndOfFrame())
      EventManager.Hit(EventId.ClosePanel, PanelId.GingerbreadQuestPanel_400021)
      NovaAPI.InputEnable()
    end
    
    cs_coroutine.start(wait)
    return
  end
  self.actData:RequestQuestReceive(0, function()
    self:InitData()
  end)
end

return GingerbreadQuestCtrl
