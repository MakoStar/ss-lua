local SoldierEquipDetailItemCtrl = class("SoldierCharSkillDetailItemCtrl", BaseCtrl)
SoldierEquipDetailItemCtrl._mapNodeConfig = {
  EquipmentItem = {
    sCtrlName = "Game.UI.Soldier.Template.SoldierItemGridCtrl"
  },
  txtEquipmentName = {sComponentName = "TMP_Text"},
  imgExclusive = {},
  txtExclusive = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_EquipDetailItem_Exclusive"
  },
  objLabelProp = {
    sNodeName = "txtLabelProp"
  },
  txtLabelProp = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_EquipDetailItem_LabelProp"
  },
  Propitem = {
    sCtrlName = "Game.UI.Soldier.Template.SoldierItemGridCtrl"
  },
  trPoint = {},
  btn_Propitem = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_ShowTips"
  }
}
SoldierEquipDetailItemCtrl._mapEventConfig = {}
SoldierEquipDetailItemCtrl._mapRedDotConfig = {}

function SoldierEquipDetailItemCtrl:Awake()
end

function SoldierEquipDetailItemCtrl:OnEnable()
end

function SoldierEquipDetailItemCtrl:OnDisable()
end

function SoldierEquipDetailItemCtrl:OnDestroy()
end

function SoldierEquipDetailItemCtrl:SetData(nId, bEquipped)
  self.tbItemsData = ConfigTable.GetData("SoldierEquipment", nId)
  if nId == nil or nId == 0 or self.tbItemsData == nil then
    self.gameObject:SetActive(false)
    return
  end
  self.gameObject:SetActive(true)
  self.nEquipId = nId
  self._mapNode.imgExclusive.gameObject:SetActive(bEquipped)
  NovaAPI.SetTMPText(self._mapNode.txtEquipmentName, self.tbItemsData.Name)
  
  function CallBack()
    local bCommonEquip = PlayerData.SoldierData:IsCommonEquipType(self.nEquipId)
    if bCommonEquip ~= nil and bCommonEquip then
      EventManager.Hit(EventId.OpenPanel, PanelId.SoldierBasicPropsTipsPanel, self._mapNode.trPoint.gameObject.transform, self.nEquipId)
    else
      EventManager.Hit(EventId.OpenPanel, PanelId.SoldierEquipmentTips_L2, self._mapNode.trPoint.gameObject.transform, self.nEquipId, 0, 0)
    end
  end
  
  self._mapNode.EquipmentItem:SetEquipItem(self.nEquipId, 0, CallBack)
  local Id = self.tbItemsData.BaseEquipId
  self._mapNode.objLabelProp.gameObject:SetActive(Id ~= 0)
  if Id ~= 0 then
    self._mapNode.Propitem:SetEquipItem(Id, 0, nil)
  end
end

function SoldierEquipDetailItemCtrl:OnBtnClick_ShowTips()
  local Id = self.tbItemsData.BaseEquipId
  EventManager.Hit(EventId.OpenPanel, PanelId.SoldierEquipmentTips_L2, self._mapNode.trPoint.gameObject.transform, Id, 0, 0)
end

return SoldierEquipDetailItemCtrl
