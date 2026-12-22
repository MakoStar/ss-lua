local SoldierDamageEquipGridCtrl = class("SoldierDamageEquipGridCtrl", BaseCtrl)
SoldierDamageEquipGridCtrl._mapNodeConfig = {
  img_rarityNew = {sComponentName = "Image"},
  img_iconNew = {sComponentName = "Image"},
  txtNumNew = {sComponentName = "TMP_Text"}
}

function SoldierDamageEquipGridCtrl:SetItem(equip)
  local cfg = equip and ConfigTable.GetData("SoldierEquipment", equip.nTid)
  self.gameObject:SetActive(cfg ~= nil)
  if not cfg then
    return
  end
  local nodes = self._mapNode
  self:SetPngSprite(nodes.img_rarityNew, AllEnum.SoldierEquipmentRarityIcon[cfg.Rarity])
  self:SetPngSprite(nodes.img_iconNew, cfg.Icon)
  local bShowLayer = 0 < (equip.nLayer or 0)
  nodes.txtNumNew.gameObject:SetActive(bShowLayer)
  if bShowLayer then
    NovaAPI.SetTMPText(nodes.txtNumNew, equip.nLayer)
  end
end

return SoldierDamageEquipGridCtrl
