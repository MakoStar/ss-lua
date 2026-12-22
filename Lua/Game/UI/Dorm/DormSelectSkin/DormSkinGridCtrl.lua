local DormSkinGridCtrl = class("DormSkinGridCtrl", BaseCtrl)
DormSkinGridCtrl._mapNodeConfig = {
  imgChose = {},
  imgItemIcon = {sComponentName = "Image"},
  imgFavorite = {},
  goChoseTop = {},
  txtChooseTxt = {
    sComponentName = "TMP_Text",
    sLanguageId = "Skin_Choose"
  },
  goLock = {},
  imgSelect = {},
  img3D = {},
  imgCG = {},
  imgMusic = {},
  img2D = {},
  btnGrid = {
    sComponentName = "UIButton",
    callback = "OnBtnItemClick"
  }
}
DormSkinGridCtrl._mapEventConfig = {
  [EventId.CharacterSkinChange] = "OnCharacterSkinChange"
}

function DormSkinGridCtrl:SetSkinData(skinCfg, bCur, bUnlock)
  self.nCharId = skinCfg.UnlockChar
  self.nSkinId = skinCfg.Id
  self.bUnlock = bUnlock
  self:RefreshChoseSkin(bCur)
  self._mapNode.imgSelect.gameObject:SetActive(false)
  self._mapNode.imgFavorite.gameObject:SetActive(false)
  self:SetPngSprite(self._mapNode.imgItemIcon, skinCfg.Icon .. "_SD")
  self._mapNode.goLock.gameObject:SetActive(not bUnlock)
  self._mapNode.img2D:SetActive(false)
  self._mapNode.imgMusic:SetActive(false)
  self._mapNode.imgCG:SetActive(false)
  self._mapNode.img3D:SetActive(false)
end

function DormSkinGridCtrl:SetSelect(bSelect)
  self._mapNode.imgSelect:SetActive(bSelect)
end

function DormSkinGridCtrl:RefreshChoseSkin(bCur)
  self._mapNode.imgChose.gameObject:SetActive(bCur)
  self._mapNode.goChoseTop.gameObject:SetActive(bCur)
end

function DormSkinGridCtrl:OnCharacterSkinChange()
  self:RefreshChoseSkin()
end

function DormSkinGridCtrl:OnBtnItemClick()
end

return DormSkinGridCtrl
