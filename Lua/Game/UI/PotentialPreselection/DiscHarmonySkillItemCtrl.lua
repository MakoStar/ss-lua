local DiscHarmonySkillItemCtrl = class("DiscHarmonySkillItemCtrl", BaseCtrl)
DiscHarmonySkillItemCtrl._mapNodeConfig = {
  btnItem = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Item"
  },
  imgIconBg = {sComponentName = "Image"},
  imgSkillIcon = {sComponentName = "Image"},
  txtSkillName = {sComponentName = "TMP_Text"},
  txtSkillNameCenter = {sComponentName = "TMP_Text"},
  txtLevel = {sComponentName = "TMP_Text"},
  txtActivated = {
    sComponentName = "TMP_Text",
    sLanguageId = "StarTower_Build_DiscSkill_MaxLevel"
  },
  imgChoose = {},
  goNoteList = {},
  goNote = {nCount = 3, sComponentName = "Image"},
  txtHas = {nCount = 3, sComponentName = "TMP_Text"},
  imgLock = {},
  txtLockTip = {
    sComponentName = "TMP_Text",
    sLanguageId = "BDPreset_Disc_SubSkillNotSet"
  },
  rtEmpty = {},
  txtNoteAim = {
    sComponentName = "TMP_Text",
    sLanguageId = "BDPreset_Disc_SubSkillNoteNeed"
  },
  goHarmonyNone = {},
  txtHarmonyNone = {
    sComponentName = "TMP_Text",
    sLanguageId = "BDPreset_NotOwned"
  }
}
DiscHarmonySkillItemCtrl._mapEventConfig = {
  SelectDepotDiscSkill = "OnEvent_SelectDepotDiscSkill"
}

function DiscHarmonySkillItemCtrl:SetPresetItem(nDiscId, nGroupId, nLevel)
  self.nDiscId = nDiscId
  self.nGroupId = nGroupId
  local tbGroup = nGroupId and CacheTable.GetData("_SecondarySkill", nGroupId) or nil
  local mapCfg = tbGroup and tbGroup[math.max(nLevel or 0, 1)] or nil
  if mapCfg == nil then
    self.nSkillId = nil
    self._mapNode.rtEmpty:SetActive(true)
    self._mapNode.btnItem.gameObject:SetActive(false)
    self._mapNode.goHarmonyNone:SetActive(false)
    return
  end
  self.nSkillId = mapCfg.Id
  self._mapNode.rtEmpty:SetActive(false)
  self._mapNode.btnItem.gameObject:SetActive(true)
  self._mapNode.goHarmonyNone:SetActive(PlayerData.Disc:GetDiscById(nDiscId) == nil)
  self:SetPngSprite(self._mapNode.imgIconBg, mapCfg.IconBg)
  self:SetPngSprite(self._mapNode.imgSkillIcon, mapCfg.Icon)
  local bActive = nLevel ~= nil and 0 < nLevel
  self._mapNode.txtSkillName.gameObject:SetActive(bActive)
  self._mapNode.txtSkillNameCenter.gameObject:SetActive(not bActive)
  NovaAPI.SetTMPText(bActive and self._mapNode.txtSkillName or self._mapNode.txtSkillNameCenter, mapCfg.Name)
  self._mapNode.imgLock:SetActive(not bActive)
  self._mapNode.txtLevel.gameObject:SetActive(bActive)
  self._mapNode.txtActivated.gameObject:SetActive(false)
  if bActive then
    NovaAPI.SetTMPText(self._mapNode.txtLevel, ConfigTable.GetUIText("Skill_Level") .. nLevel)
  end
  local nNoteIndex = 0
  if bActive then
    local tbNote = UTILS.ParseSortedNeedNotes(mapCfg.NeedSubNoteSkills)
    for _, mapNote in ipairs(tbNote) do
      local noteCfg = ConfigTable.GetData("SubNoteSkill", mapNote.nId)
      if noteCfg ~= nil and nNoteIndex < #self._mapNode.goNote then
        nNoteIndex = nNoteIndex + 1
        self._mapNode.goNote[nNoteIndex].gameObject:SetActive(true)
        self:SetPngSprite(self._mapNode.goNote[nNoteIndex], noteCfg.Icon .. AllEnum.DiscSkillIconSurfix.Small)
        NovaAPI.SetTMPText(self._mapNode.txtHas[nNoteIndex], mapNote.nCount)
      end
    end
  end
  for i = nNoteIndex + 1, #self._mapNode.goNote do
    self._mapNode.goNote[i].gameObject:SetActive(false)
  end
  self._mapNode.goNoteList:SetActive(0 < nNoteIndex)
  self._mapNode.txtNoteAim.gameObject:SetActive(0 < nNoteIndex)
end

function DiscHarmonySkillItemCtrl:OnBtnClick_Item()
  EventManager.Hit("SelectDepotDiscSkill", self.nDiscId, nil, self.nSkillId)
end

function DiscHarmonySkillItemCtrl:OnEvent_SelectDepotDiscSkill(_, _, nSubSkillId)
  self._mapNode.imgChoose:SetActive(self.nSkillId ~= nil and self.nSkillId == nSubSkillId)
end

return DiscHarmonySkillItemCtrl
