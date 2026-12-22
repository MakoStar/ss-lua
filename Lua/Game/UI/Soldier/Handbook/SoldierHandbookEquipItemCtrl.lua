local SoldierHandbookEquipItemCtrl = class("SoldierHandbookEquipItemCtrl", BaseCtrl)
local bg = {
  [AllEnum.SoldierHandbookEquipType.Equip] = "Icon/SoldierOtherIcon/EquipItemType_01",
  [AllEnum.SoldierHandbookEquipType.Item] = "Icon/SoldierOtherIcon/EquipItemType_02"
}
SoldierHandbookEquipItemCtrl._mapNodeConfig = {
  imageRarity = {sComponentName = "Image"},
  img_rarity = {sComponentName = "Image"},
  img_icon = {sComponentName = "Image"},
  img_iconMask = {sComponentName = "Image"},
  img_Empty = {},
  txt_name = {
    sNodeName = "txtItemName",
    sComponentName = "TMP_Text"
  },
  rtLock = {},
  imgSelect = {},
  imgLock = {}
}
SoldierHandbookEquipItemCtrl._mapEventConfig = {
  SoldierHandbookEquip_Selected = "OnEvent_SoldierHandbookEquip_Selected"
}
SoldierHandbookEquipItemCtrl._mapRedDotConfig = {}

function SoldierHandbookEquipItemCtrl:Awake()
  self._mapNode.img_Empty:SetActive(false)
end

function SoldierHandbookEquipItemCtrl:SetItemData(tbData, bSelect)
  self.curData = tbData
  if tbData.nType == AllEnum.SoldierHandbookEquipType.Equip then
    self:SetEquip(tbData)
  else
    self:SetItem(tbData)
  end
  self._mapNode.imgSelect:SetActive(bSelect)
end

function SoldierHandbookEquipItemCtrl:SetItem()
  if self.curData.cfg == nil then
    return
  end
  self:SetPngSprite(self._mapNode.imageRarity, bg[AllEnum.SoldierHandbookEquipType.Item])
  self:SetPngSprite(self._mapNode.img_rarity, AllEnum.SoldierEquipmentRarityIcon[self.curData.cfg.Rarity])
  local bUnlock = PlayerData.SoldierData:CheckItemUnlock(self.curData.cfg.Id)
  self._mapNode.rtLock:SetActive(not bUnlock)
  self._mapNode.img_iconMask.gameObject:SetActive(true)
  self._mapNode.imgLock:SetActive(true)
  if self.curData.cfg.Icon ~= "" then
    self:SetPngSprite(self._mapNode.img_iconMask, self.curData.cfg.Icon)
    self:SetPngSprite(self._mapNode.img_icon, self.curData.cfg.Icon)
  end
  if bUnlock then
    NovaAPI.SetTMPText(self._mapNode.txt_name, self.curData.cfg.Name)
  else
    NovaAPI.SetTMPText(self._mapNode.txt_name, ConfigTable.GetUIText("Soldier_Handbook_UnlockItemName"))
  end
end

function SoldierHandbookEquipItemCtrl:SetEquip()
  if self.curData.cfg == nil then
    return
  end
  self:SetPngSprite(self._mapNode.imageRarity, bg[AllEnum.SoldierHandbookEquipType.Equip])
  self:SetPngSprite(self._mapNode.img_rarity, AllEnum.SoldierEquipmentRarityIcon[self.curData.cfg.Rarity])
  local bUnlock = PlayerData.SoldierData:CheckEquipUnlock(self.curData.cfg.Id)
  self._mapNode.img_iconMask.gameObject:SetActive(false)
  self._mapNode.imgLock:SetActive(false)
  self._mapNode.rtLock:SetActive(not bUnlock)
  if self.curData.cfg.Icon ~= "" then
    self:SetPngSprite(self._mapNode.img_icon, self.curData.cfg.Icon)
  end
  NovaAPI.SetTMPText(self._mapNode.txt_name, self.curData.cfg.Name)
end

function SoldierHandbookEquipItemCtrl:OnBtnClick_AAA()
end

function SoldierHandbookEquipItemCtrl:OnEvent_SoldierHandbookEquip_Selected(data)
  if self.curData == nil then
    return
  end
  if self.curData.cfg.Id == data.cfg.Id and self.curData.nType == data.nType then
    self._mapNode.imgSelect:SetActive(true)
  else
    self._mapNode.imgSelect:SetActive(false)
  end
end

return SoldierHandbookEquipItemCtrl
