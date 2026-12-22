local DiscItemCtrl = class("DiscItemCtrl", BaseCtrl)
DiscItemCtrl._mapNodeConfig = {
  imgEmpty = {},
  imgAdd = {},
  rtDiscRoot = {},
  imgDisc = {sComponentName = "Image"},
  imgElement = {sComponentName = "Image"},
  txtDiscName = {sComponentName = "TMP_Text"},
  imgDiscEdge = {sComponentName = "Image"},
  goDiscNone = {},
  txtDiscNone = {
    sComponentName = "TMP_Text",
    sLanguageId = "BDPreset_NotOwned"
  }
}
DiscItemCtrl._mapEventConfig = {}
DiscItemCtrl._mapRedDotConfig = {}

function DiscItemCtrl:SetDisc(nDiscId, bEditMode)
  self.nDiscId = nDiscId or 0
  local mapItemCfg = self.nDiscId > 0 and ConfigTable.GetData_Item(self.nDiscId) or nil
  local mapDiscCfg = self.nDiscId > 0 and ConfigTable.GetData("Disc", self.nDiscId) or nil
  local bEmpty = mapItemCfg == nil or mapDiscCfg == nil
  self._mapNode.imgEmpty:SetActive(bEmpty)
  self._mapNode.imgAdd:SetActive(bEmpty and bEditMode == true)
  self._mapNode.rtDiscRoot:SetActive(not bEmpty)
  if bEmpty then
    return
  end
  self:SetPngSprite(self._mapNode.imgDisc, mapItemCfg.Icon .. AllEnum.OutfitIconSurfix.OutInfo)
  self:SetAtlasSprite(self._mapNode.imgElement, "12_rare", AllEnum.ElementIconType.Icon .. mapDiscCfg.EET)
  self:SetAtlasSprite(self._mapNode.imgDiscEdge, "12_rare", AllEnum.FrameType_New.DiscFrameS .. AllEnum.FrameColor_New[mapItemCfg.Rarity])
  NovaAPI.SetTMPText(self._mapNode.txtDiscName, mapItemCfg.Title)
  self._mapNode.goDiscNone:SetActive(PlayerData.Disc:GetDiscById(self.nDiscId) == nil)
end

function DiscItemCtrl:GetDiscId()
  return self.nDiscId or 0
end

function DiscItemCtrl:Awake()
  self.nDiscId = 0
end

function DiscItemCtrl:OnEnable()
end

function DiscItemCtrl:OnDisable()
end

function DiscItemCtrl:OnDestroy()
end

return DiscItemCtrl
