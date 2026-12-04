local WeeklyCopiesRaidCountCtrl = class("WeeklyCopiesRaidCountCtrl", BaseCtrl)
local ticket_cost = 1
WeeklyCopiesRaidCountCtrl._mapNodeConfig = {
  txtWindowTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "Raid_Title_Raid"
  },
  btnClose = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Cancel"
  },
  txtRaidCountCn = {
    sComponentName = "TMP_Text",
    sLanguageId = "Raid_RaidCount"
  },
  txtRaidCount = {sComponentName = "TMP_Text"},
  txtRaidTip = {sComponentName = "TMP_Text"},
  imgEnergy = {sComponentName = "Image"},
  txtEnergyCount = {sComponentName = "TMP_Text"},
  Slider = {
    sComponentName = "Slider",
    callback = "OnValueChange_Slider"
  },
  btnReduce = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Reduce"
  },
  btnAdd = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Add"
  },
  btnMin = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Min"
  },
  btnMax = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Max"
  },
  btnGrayAdd = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_MaxGray"
  },
  btnGrayReduce = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_MinGray"
  },
  btnGrayMax = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_MaxGray"
  },
  btnGrayMin = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_MinGray"
  },
  btnConfirm1 = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Confirm"
  },
  txtBtnConfirm = {
    sComponentName = "TMP_Text",
    sLanguageId = "Raid_Btn_Raid"
  },
  btnCancel = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Cancel"
  },
  txtBtnCancel = {
    sComponentName = "TMP_Text",
    sLanguageId = "MessageBox_Cancel"
  }
}
WeeklyCopiesRaidCountCtrl._mapEventConfig = {
  region_boss_ticket_notify = "OnEvent_Ticket"
}

function WeeklyCopiesRaidCountCtrl:Open(nId)
  self.nId = nId
  self.nSelectCount = 1
  local nTicketId = AllEnum.CoinItemId.RogueHardCoreTick
  local mapTicketCfg = ConfigTable.GetData_Item(nTicketId)
  NovaAPI.SetTMPText(self._mapNode.txtRaidTip, orderedFormat(ConfigTable.GetUIText("WeeklyBoss_Raid_CostDesc") or "", nTicketId, mapTicketCfg and mapTicketCfg.Title or ""))
  self:SetSprite_Coin(self._mapNode.imgEnergy, AllEnum.CoinItemId.RogueHardCoreTick)
  self:RefreshData()
  self:RefreshCount()
  self:RefreshBar()
  self:PlayInAni()
end

function WeeklyCopiesRaidCountCtrl:RefreshData()
  self.nCurTicket = PlayerData.Item:GetItemCountByID(AllEnum.CoinItemId.RogueHardCoreTick)
  local nCount = math.floor(self.nCurTicket / ticket_cost)
  self.nMaxCount = 1 < nCount and nCount or 1
  if self.nSelectCount > self.nMaxCount then
    self.nSelectCount = self.nMaxCount
  end
  NovaAPI.SetSliderMaxValue(self._mapNode.Slider, self.nMaxCount)
  NovaAPI.SetSliderMinValue(self._mapNode.Slider, 1)
  NovaAPI.SetSliderInteractable(self._mapNode.Slider, self.nMaxCount > 1)
end

function WeeklyCopiesRaidCountCtrl:RefreshCount()
  local nCost = self.nSelectCount * ticket_cost
  NovaAPI.SetTMPText(self._mapNode.txtRaidCount, self.nSelectCount)
  NovaAPI.SetTMPText(self._mapNode.txtEnergyCount, nCost)
  NovaAPI.SetTMPColor(self._mapNode.txtEnergyCount, nCost > self.nCurTicket and Red_Unable or Blue_Normal)
  self:RefreshAddButton(self.nSelectCount < self.nMaxCount)
  self:RefreshReduceButton(self.nSelectCount > 1)
end

function WeeklyCopiesRaidCountCtrl:RefreshAddButton(bAble)
  self._mapNode.btnGrayAdd.gameObject:SetActive(not bAble)
  self._mapNode.btnAdd.gameObject:SetActive(bAble)
  self._mapNode.btnGrayMax.gameObject:SetActive(not bAble)
  self._mapNode.btnMax.gameObject:SetActive(bAble)
end

function WeeklyCopiesRaidCountCtrl:RefreshReduceButton(bAble)
  self._mapNode.btnGrayReduce.gameObject:SetActive(not bAble)
  self._mapNode.btnReduce.gameObject:SetActive(bAble)
  self._mapNode.btnGrayMin.gameObject:SetActive(not bAble)
  self._mapNode.btnMin.gameObject:SetActive(bAble)
end

function WeeklyCopiesRaidCountCtrl:RefreshBar()
  NovaAPI.SetSliderValue(self._mapNode.Slider, self.nSelectCount)
end

function WeeklyCopiesRaidCountCtrl:PlayInAni()
  self.gameObject:SetActive(true)
  self.ani:Play("t_window_04_t_in")
  EventManager.Hit(EventId.TemporaryBlockInput, 0.3)
end

function WeeklyCopiesRaidCountCtrl:PlayOutAni()
  self.ani:Play("t_window_04_t_out")
  self:AddTimer(1, 0.2, function()
    self:Close()
  end, true, true, true)
end

function WeeklyCopiesRaidCountCtrl:Close()
  self.gameObject:SetActive(false)
end

function WeeklyCopiesRaidCountCtrl:Awake()
  self.ani = self.gameObject.transform:GetComponent("Animator")
end

function WeeklyCopiesRaidCountCtrl:OnEnable()
end

function WeeklyCopiesRaidCountCtrl:OnDisable()
end

function WeeklyCopiesRaidCountCtrl:OnDestroy()
end

function WeeklyCopiesRaidCountCtrl:OnBtnClick_Cancel(btn)
  EventManager.Hit("RaidShowPop", false)
end

function WeeklyCopiesRaidCountCtrl:OnValueChange_Slider(_, value)
  self.nSelectCount = math.ceil(value)
  self:RefreshCount()
end

function WeeklyCopiesRaidCountCtrl:OnBtnClick_Add(btn)
  local nRemain = self.nMaxCount - self.nSelectCount
  if nRemain <= 0 then
    return
  end
  if btn.Operate_Type == 0 then
    self.nSelectCount = self.nSelectCount + 1
  elseif btn.Operate_Type == 3 then
    local nAdd = 2 ^ btn.CurrentGear
    if nRemain - nAdd < 0 then
      nAdd = nRemain
    end
    self.nSelectCount = math.floor(self.nSelectCount + nAdd)
  end
  self:RefreshCount()
  self:RefreshBar()
end

function WeeklyCopiesRaidCountCtrl:OnBtnClick_Min(btn)
  self.nSelectCount = 1
  self:RefreshCount()
  self:RefreshBar()
end

function WeeklyCopiesRaidCountCtrl:OnBtnClick_Max(btn)
  self.nSelectCount = self.nMaxCount
  self:RefreshCount()
  self:RefreshBar()
end

function WeeklyCopiesRaidCountCtrl:OnBtnClick_Reduce(btn)
  if self.nSelectCount <= 1 then
    return
  end
  if btn.Operate_Type == 0 then
    self.nSelectCount = self.nSelectCount - 1
  elseif btn.Operate_Type == 3 then
    self.nSelectCount = math.floor(self.nSelectCount - 2 ^ btn.CurrentGear)
  end
  if self.nSelectCount < 1 then
    self.nSelectCount = 1
  end
  self:RefreshCount()
  self:RefreshBar()
end

function WeeklyCopiesRaidCountCtrl:OnBtnClick_Confirm(btn)
  local nCost = self.nSelectCount * ticket_cost
  if nCost > self.nCurTicket then
    EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("WeeklyBoss_TipContent"))
    return
  end
  local nWorldClass = PlayerData.Base:GetWorldClass()
  local mapCfg = ConfigTable.GetData("WorldClass", nWorldClass + 1, true)
  local mapBefore = {
    nLevel = nWorldClass,
    nExp = PlayerData.Base:GetWorldExp(),
    nMaxLevel = PlayerData.Base:GetMaxWorldClass(),
    nMaxExp = mapCfg and mapCfg.Exp or 0
  }
  
  local function callback(tbRewards, mapChangeInfo)
    EventManager.Hit("RaidSuccess")
    EventManager.Hit("RaidShowReward", tbRewards, mapBefore, mapChangeInfo)
  end
  
  PlayerData.RogueBoss:SendWeekBossSweepReq(self.nId, self.nSelectCount, callback)
end

function WeeklyCopiesRaidCountCtrl:OnBtnClick_MinGray()
  EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Crafting_Count_Min"))
end

function WeeklyCopiesRaidCountCtrl:OnBtnClick_MaxGray()
  EventManager.Hit(EventId.OpenMessageBox, ConfigTable.GetUIText("Crafting_Count_Max"))
end

function WeeklyCopiesRaidCountCtrl:OnEvent_Ticket(nTid)
  if self.nId == nil or nTid ~= nil and nTid ~= AllEnum.CoinItemId.RogueHardCoreTick then
    return
  end
  self:RefreshData()
  self:RefreshCount()
  self:RefreshBar()
end

return WeeklyCopiesRaidCountCtrl
