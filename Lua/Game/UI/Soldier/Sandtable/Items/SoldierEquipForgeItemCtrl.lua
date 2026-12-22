local SoldierEquipForgeItemCtrl = class("SoldierEquipForgeItemCtrl", BaseCtrl)
SoldierEquipForgeItemCtrl._mapNodeConfig = {
  equipForgeItem = {
    sCtrlName = "Game.UI.Soldier.Template.SoldierItemGridCtrl"
  },
  txtEquipName = {sComponentName = "TMP_Text"},
  txtDetails = {sComponentName = "TMP_Text"}
}
SoldierEquipForgeItemCtrl._mapEventConfig = {}
SoldierEquipForgeItemCtrl._mapRedDotConfig = {}

function SoldierEquipForgeItemCtrl:OnEnable()
  self.btn = self.gameObject:GetComponent("UIButton")
end

function SoldierEquipForgeItemCtrl:SetData(nTargetTid, fnOnClick, nCharId)
  self._mapNode.equipForgeItem:SetEquipItem(nTargetTid)
  local cfg = ConfigTable.GetData("SoldierEquipment", nTargetTid)
  NovaAPI.SetTMPText(self._mapNode.txtEquipName, cfg ~= nil and cfg.Name or "")
  NovaAPI.SetTMPText(self._mapNode.txtDetails, cfg ~= nil and cfg.ShortDesc or "")
  local bRecommend = PlayerData.SoldierData:CheckEquipRecommendForChar(nTargetTid, nCharId)
  self._mapNode.equipForgeItem:SetBuildsRecommend(bRecommend)
  if self.btn ~= nil then
    self.btn.onClick:RemoveAllListeners()
    if fnOnClick ~= nil then
      self.btn.onClick:AddListener(fnOnClick)
    end
  end
end

function SoldierEquipForgeItemCtrl:OnDisable()
  if self.btn ~= nil then
    self.btn.onClick:RemoveAllListeners()
    self.btn = nil
  end
end

return SoldierEquipForgeItemCtrl
