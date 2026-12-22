local DiscListGridSubCtrl = class("DiscListGridSubCtrl", BaseCtrl)
local HINT_IN_USE = "DiscFormation_InuseMain"
local HINT_NOT_OWNED = "BDPreset_NotOwned_Disc"
DiscListGridSubCtrl._mapNodeConfig = {
  imgEdge = {sComponentName = "Image"},
  imgIcon = {sComponentName = "Image"},
  imgEET = {sComponentName = "Image"},
  imgEET1 = {sComponentName = "Image"},
  txtLevel = {sComponentName = "TMP_Text"},
  txtLv = {sComponentName = "TMP_Text", sLanguageId = "Lv"},
  imgDiscStar = {sComponentName = "Image"},
  imgNote = {nCount = 3, sComponentName = "Image"},
  goNoteUnuse = {nCount = 3, sComponentName = "Image"},
  TMPNoteCount = {nCount = 3, sComponentName = "TMP_Text"},
  TMPHintMain = {sComponentName = "TMP_Text"},
  TMPSelectTitle = {
    sComponentName = "TMP_Text",
    sLanguageId = "RoguelikeBuild_Manage_SelectedTitle"
  },
  Use_Mask = {},
  Select_bg = {},
  Select_Mask = {},
  imgNumber = {nCount = 3}
}
DiscListGridSubCtrl._mapEventConfig = {}
DiscListGridSubCtrl._mapRedDotConfig = {}

function DiscListGridSubCtrl:Awake()
end

function DiscListGridSubCtrl:OnEnable()
end

function DiscListGridSubCtrl:OnDisable()
end

function DiscListGridSubCtrl:OnDestroy()
end

function DiscListGridSubCtrl:Refresh(mapDisc, mapNote, nIdx, bMainUse)
  self.mapDisc = mapDisc
  if mapDisc == nil then
    self.gameObject:SetActive(false)
    return
  end
  self.gameObject:SetActive(true)
  self:SetPngSprite(self._mapNode.imgIcon, mapDisc.sIcon .. AllEnum.OutfitIconSurfix.OutInfo)
  NovaAPI.SetTMPText(self._mapNode.txtLevel, mapDisc.nLevel)
  for i = 1, 3 do
    local mapSubNote = mapDisc.tbSubNoteSkills[i]
    local mapNoteCfg = mapSubNote and ConfigTable.GetData("SubNoteSkill", mapSubNote.nId)
    if mapNoteCfg == nil then
      self._mapNode.imgNote[i].gameObject:SetActive(false)
    else
      self._mapNode.imgNote[i].gameObject:SetActive(true)
      NovaAPI.SetTMPText(self._mapNode.TMPNoteCount[i], mapSubNote.nCount)
      local sSurfix = mapNote[mapSubNote.nId] == nil and AllEnum.DiscSkillIconSurfix.Small or AllEnum.DiscSkillIconSurfix.S_Light
      self:SetPngSprite(self._mapNode.imgNote[i], mapNoteCfg.Icon .. sSurfix)
      self._mapNode.goNoteUnuse[i].gameObject:SetActive(false)
    end
  end
  self:SetAtlasSprite(self._mapNode.imgEdge, "12_rare", "rare_outfit_team_s_" .. AllEnum.FrameColor_New[mapDisc.nRarity])
  self:SetAtlasSprite(self._mapNode.imgDiscStar, "12_rare", AllEnum.FrameType_New.DiscLimitS .. AllEnum.FrameColor_New[mapDisc.nRarity] .. "_0" .. mapDisc.nStar + 1)
  NovaAPI.SetImageNativeSize(self._mapNode.imgDiscStar)
  local sName = AllEnum.ElementIconType.Icon .. mapDisc.nEET
  self:SetAtlasSprite(self._mapNode.imgEET, "12_rare", sName)
  self:SetAtlasSprite(self._mapNode.imgEET1, "12_rare", sName)
  self:RefreshSelect(nIdx)
  self:RefreshUseMask(bMainUse)
end

function DiscListGridSubCtrl:SetSelect(nMainIdx, nSubIdx)
  self:RefreshSelect(nSubIdx)
  self:RefreshUseMask(0 < nMainIdx)
end

function DiscListGridSubCtrl:RefreshSelect(nIdx)
  self._mapNode.Select_bg:SetActive(0 < nIdx)
  self._mapNode.Select_Mask:SetActive(0 < nIdx)
  for i = 1, 3 do
    self._mapNode.imgNumber[i]:SetActive(nIdx == i)
  end
end

function DiscListGridSubCtrl:RefreshUseMask(bOtherUse)
  if self.mapDisc == nil then
    return
  end
  local bOwned = PlayerData.Disc:GetDiscById(self.mapDisc.nId) ~= nil
  self._mapNode.Use_Mask:SetActive(bOtherUse or not bOwned)
  NovaAPI.SetTMPText(self._mapNode.TMPHintMain, ConfigTable.GetUIText(bOtherUse and HINT_IN_USE or HINT_NOT_OWNED))
end

return DiscListGridSubCtrl
