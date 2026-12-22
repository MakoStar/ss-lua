local DiscListGridMainCtrl = class("DiscListGridMainCtrl", BaseCtrl)
local HINT_IN_USE = "DiscFormation_InuseSub"
local HINT_NOT_OWNED = "BDPreset_NotOwned_Disc"
DiscListGridMainCtrl._mapNodeConfig = {
  imgEdge = {sComponentName = "Image"},
  imgIcon = {sComponentName = "Image"},
  imgEET = {sComponentName = "Image"},
  imgEET1 = {sComponentName = "Image"},
  txtLevel = {sComponentName = "TMP_Text"},
  txtLv = {sComponentName = "TMP_Text", sLanguageId = "Lv"},
  goNote = {nCount = 6, sComponentName = "Image"},
  imgDiscStar = {sComponentName = "Image"},
  TMPNoteCount = {nCount = 6, sComponentName = "TMP_Text"},
  TMPHintMain = {sComponentName = "TMP_Text"},
  TMPSelectTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "RoguelikeBuild_Manage_SelectedTitle"
  },
  TMPNoteTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "DiscNote_ActiveHint"
  },
  Use_Mask = {},
  Select_bg = {},
  Select_Mask = {},
  imgNumber = {nCount = 3},
  imgNoteBg = {}
}
DiscListGridMainCtrl._mapEventConfig = {}
DiscListGridMainCtrl._mapRedDotConfig = {}

function DiscListGridMainCtrl:Awake()
end

function DiscListGridMainCtrl:OnEnable()
end

function DiscListGridMainCtrl:OnDisable()
end

function DiscListGridMainCtrl:OnDestroy()
end

function DiscListGridMainCtrl:Refresh(mapDisc, mapNote, nIdx, bSubUse)
  self.mapDisc = mapDisc
  if mapDisc == nil then
    self.gameObject:SetActive(false)
    return
  end
  self.gameObject:SetActive(true)
  self:SetPngSprite(self._mapNode.imgIcon, mapDisc.sIcon .. AllEnum.OutfitIconSurfix.OutInfo)
  NovaAPI.SetTMPText(self._mapNode.txtLevel, mapDisc.nLevel)
  self._mapNode.imgNoteBg:SetActive(#mapDisc.tbSkillNeedNote > 0)
  for i = 1, 6 do
    local mapNeed = mapDisc.tbSkillNeedNote[i]
    local mapNoteCfg = mapNeed and ConfigTable.GetData("SubNoteSkill", mapNeed.nId)
    if mapNoteCfg == nil then
      self._mapNode.goNote[i].gameObject:SetActive(false)
    else
      self._mapNode.goNote[i].gameObject:SetActive(true)
      NovaAPI.SetTMPText(self._mapNode.TMPNoteCount[i], mapNeed.nCount)
      self:SetPngSprite(self._mapNode.goNote[i], mapNoteCfg.Icon .. AllEnum.DiscSkillIconSurfix.Small)
    end
  end
  self:SetAtlasSprite(self._mapNode.imgDiscStar, "12_rare", AllEnum.FrameType_New.DiscLimitS .. AllEnum.FrameColor_New[mapDisc.nRarity] .. "_0" .. mapDisc.nStar + 1)
  NovaAPI.SetImageNativeSize(self._mapNode.imgDiscStar)
  self:SetAtlasSprite(self._mapNode.imgEdge, "12_rare", "rare_outfit_team_s_" .. AllEnum.FrameColor_New[mapDisc.nRarity])
  local sName = AllEnum.ElementIconType.Icon .. mapDisc.nEET
  self:SetAtlasSprite(self._mapNode.imgEET, "12_rare", sName)
  self:SetAtlasSprite(self._mapNode.imgEET1, "12_rare", sName)
  self:RefreshSelect(nIdx)
  self:RefreshUseMask(bSubUse)
end

function DiscListGridMainCtrl:SetSelect(nMainIdx, nSubIdx)
  self:RefreshSelect(nMainIdx)
  self:RefreshUseMask(0 < nSubIdx)
end

function DiscListGridMainCtrl:RefreshSelect(nIdx)
  self._mapNode.Select_bg:SetActive(0 < nIdx)
  self._mapNode.Select_Mask:SetActive(0 < nIdx)
  for i = 1, 3 do
    self._mapNode.imgNumber[i]:SetActive(nIdx == i)
  end
end

function DiscListGridMainCtrl:RefreshUseMask(bOtherUse)
  if self.mapDisc == nil then
    return
  end
  local bOwned = PlayerData.Disc:GetDiscById(self.mapDisc.nId) ~= nil
  self._mapNode.Use_Mask:SetActive(bOtherUse or not bOwned)
  NovaAPI.SetTMPText(self._mapNode.TMPHintMain, ConfigTable.GetUIText(bOtherUse and HINT_IN_USE or HINT_NOT_OWNED))
end

return DiscListGridMainCtrl
