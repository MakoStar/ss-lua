local SoldierHandbookCtrl = class("SoldierHandbookCtrl", BaseCtrl)
SoldierHandbookCtrl._mapNodeConfig = {
  TopBar = {
    sNodeName = "TopBarPanel",
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  btn_char = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Char"
  },
  go_char_in = {},
  go_char_off = {},
  btn_partner = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Partner"
  },
  go_partner_in = {},
  go_partner_off = {},
  btn_strategyCard = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_StrategyCard"
  },
  go_strategyCard_in = {},
  go_strategyCard_off = {},
  btn_boss = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Boss"
  },
  go_boss_in = {},
  go_boss_off = {},
  btn_end = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_End"
  },
  go_end_in = {},
  go_end_off = {},
  btn_equip = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Equip"
  },
  go_equip_in = {},
  go_equip_off = {},
  txt_char = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_Character"
  },
  txt_partner = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_Partner"
  },
  txt_boss = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_Boss"
  },
  txt_strategyCard = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_StrategyCard"
  },
  txt_end = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_End"
  },
  txt_equip = {
    nCount = 2,
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_Handbook_Equip"
  },
  CharCtrl = {
    sNodeName = "CharRoot",
    sCtrlName = "Game.UI.Soldier.Handbook.SoldierHandbookCharCtrl"
  },
  PartnerCtrl = {
    sNodeName = "PartnerRoot",
    sCtrlName = "Game.UI.Soldier.Handbook.SoldierHandbookPartnerCtrl"
  },
  BossCtrl = {
    sNodeName = "BossRoot",
    sCtrlName = "Game.UI.Soldier.Handbook.SoldierHandbookBossCtrl"
  },
  StrategyCardCtrl = {
    sNodeName = "StrategyCardRoot",
    sCtrlName = "Game.UI.Soldier.Handbook.SoldierHandbookStrategyCardCtrl"
  },
  EndCtrl = {
    sNodeName = "EndRoot",
    sCtrlName = "Game.UI.Soldier.Handbook.SoldierHandbookEndCtrl"
  },
  EquipCtrl = {
    sNodeName = "EquipRoot",
    sCtrlName = "Game.UI.Soldier.Handbook.SoldierHandbookEquipCtrl"
  }
}
SoldierHandbookCtrl._mapEventConfig = {}
SoldierHandbookCtrl._mapRedDotConfig = {}

function SoldierHandbookCtrl:Awake()
  local param = self:GetPanelParam()
  local nSelectedType = type(param) == "table" and param[1] or 0
  self._bUseEndEntryAnim = nSelectedType == AllEnum.SoldierHandbookType.End
  if nSelectedType == 0 then
    nSelectedType = AllEnum.SoldierHandbookType.End
  end
  local bEquipUnlock = PlayerData.SoldierData:CheckEquipSystemUnlock()
  self._mapNode.btn_equip.gameObject:SetActive(bEquipUnlock)
  if nSelectedType == AllEnum.SoldierHandbookType.Equip and not bEquipUnlock then
    nSelectedType = AllEnum.SoldierHandbookType.End
  end
  self:SwitchToSelectedType(nSelectedType, true)
end

function SoldierHandbookCtrl:OnEnable()
  self._animRoot = self.gameObject:GetComponent("Animator")
  self._animRoot:Play(self._bUseEndEntryAnim and "SoldierHandbookPanel_in2" or "SoldierHandbookPanel_in", 0, 0)
  EventManager.Hit("SoldierHandbookPanel_Open")
end

function SoldierHandbookCtrl:OnDisable()
  EventManager.Hit("SoldierHandbookPanel_Close")
end

function SoldierHandbookCtrl:SwitchToSelectedType(nSelectedType, bInitialSelection)
  if not bInitialSelection then
    self._bUseEndEntryAnim = nSelectedType == AllEnum.SoldierHandbookType.End
    if nSelectedType == AllEnum.SoldierHandbookType.End then
      self._animRoot:Play("SoldierHandbookPanel_in3", 0, 0)
    elseif self.nSelectedType == AllEnum.SoldierHandbookType.End then
      self._animRoot:Play("SoldierHandbookPanel_out", 0, 0)
    end
  end
  self._mapNode.CharCtrl:Clear()
  self._mapNode.PartnerCtrl:Clear()
  self._mapNode.BossCtrl:Clear()
  self._mapNode.StrategyCardCtrl:Clear()
  self._mapNode.EndCtrl:Clear()
  self._mapNode.EquipCtrl:Clear()
  self.nSelectedType = nSelectedType
  self._mapNode.CharCtrl.gameObject:SetActive(self.nSelectedType == AllEnum.SoldierHandbookType.Character)
  self._mapNode.PartnerCtrl.gameObject:SetActive(self.nSelectedType == AllEnum.SoldierHandbookType.Partner)
  self._mapNode.BossCtrl.gameObject:SetActive(self.nSelectedType == AllEnum.SoldierHandbookType.Boss)
  self._mapNode.StrategyCardCtrl.gameObject:SetActive(self.nSelectedType == AllEnum.SoldierHandbookType.StrategyCard)
  self._mapNode.EndCtrl.gameObject:SetActive(self.nSelectedType == AllEnum.SoldierHandbookType.End)
  self._mapNode.EquipCtrl.gameObject:SetActive(self.nSelectedType == AllEnum.SoldierHandbookType.Equip)
  self._mapNode.go_char_in.gameObject:SetActive(self.nSelectedType == AllEnum.SoldierHandbookType.Character)
  self._mapNode.go_char_off.gameObject:SetActive(self.nSelectedType ~= AllEnum.SoldierHandbookType.Character)
  self._mapNode.go_partner_in.gameObject:SetActive(self.nSelectedType == AllEnum.SoldierHandbookType.Partner)
  self._mapNode.go_partner_off.gameObject:SetActive(self.nSelectedType ~= AllEnum.SoldierHandbookType.Partner)
  self._mapNode.go_boss_in.gameObject:SetActive(self.nSelectedType == AllEnum.SoldierHandbookType.Boss)
  self._mapNode.go_boss_off.gameObject:SetActive(self.nSelectedType ~= AllEnum.SoldierHandbookType.Boss)
  self._mapNode.go_strategyCard_in.gameObject:SetActive(self.nSelectedType == AllEnum.SoldierHandbookType.StrategyCard)
  self._mapNode.go_strategyCard_off.gameObject:SetActive(self.nSelectedType ~= AllEnum.SoldierHandbookType.StrategyCard)
  self._mapNode.go_end_in.gameObject:SetActive(self.nSelectedType == AllEnum.SoldierHandbookType.End)
  self._mapNode.go_end_off.gameObject:SetActive(self.nSelectedType ~= AllEnum.SoldierHandbookType.End)
  self._mapNode.go_equip_in.gameObject:SetActive(self.nSelectedType == AllEnum.SoldierHandbookType.Equip)
  self._mapNode.go_equip_off.gameObject:SetActive(self.nSelectedType ~= AllEnum.SoldierHandbookType.Equip)
  if self.nSelectedType == AllEnum.SoldierHandbookType.Character then
    self._mapNode.CharCtrl:Init()
  elseif self.nSelectedType == AllEnum.SoldierHandbookType.Partner then
    self._mapNode.PartnerCtrl:Init()
  elseif self.nSelectedType == AllEnum.SoldierHandbookType.Boss then
    self._mapNode.BossCtrl:Init()
  elseif self.nSelectedType == AllEnum.SoldierHandbookType.StrategyCard then
    self._mapNode.StrategyCardCtrl:Init()
  elseif self.nSelectedType == AllEnum.SoldierHandbookType.End then
    self._mapNode.EndCtrl:Init()
  elseif self.nSelectedType == AllEnum.SoldierHandbookType.Equip then
    self._mapNode.EquipCtrl:Init()
  end
end

function SoldierHandbookCtrl:OnBtnClick_Char()
  if self.nSelectedType == AllEnum.SoldierHandbookType.Character then
    return
  end
  self:SwitchToSelectedType(AllEnum.SoldierHandbookType.Character)
end

function SoldierHandbookCtrl:OnBtnClick_Partner()
  if self.nSelectedType == AllEnum.SoldierHandbookType.Partner then
    return
  end
  self:SwitchToSelectedType(AllEnum.SoldierHandbookType.Partner)
end

function SoldierHandbookCtrl:OnBtnClick_Boss()
  if self.nSelectedType == AllEnum.SoldierHandbookType.Boss then
    return
  end
  self:SwitchToSelectedType(AllEnum.SoldierHandbookType.Boss)
end

function SoldierHandbookCtrl:OnBtnClick_StrategyCard()
  if self.nSelectedType == AllEnum.SoldierHandbookType.StrategyCard then
    return
  end
  self:SwitchToSelectedType(AllEnum.SoldierHandbookType.StrategyCard)
end

function SoldierHandbookCtrl:OnBtnClick_End()
  if self.nSelectedType == AllEnum.SoldierHandbookType.End then
    return
  end
  self:SwitchToSelectedType(AllEnum.SoldierHandbookType.End)
end

function SoldierHandbookCtrl:OnBtnClick_Equip()
  if self.nSelectedType == AllEnum.SoldierHandbookType.Equip then
    return
  end
  self:SwitchToSelectedType(AllEnum.SoldierHandbookType.Equip)
end

return SoldierHandbookCtrl
