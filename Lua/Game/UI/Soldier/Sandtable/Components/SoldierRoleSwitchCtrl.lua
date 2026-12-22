local SoldierRoleSwitchCtrl = class("SoldierRoleSwitchCtrl", BaseCtrl)
SoldierRoleSwitchCtrl._mapNodeConfig = {
  rtPosBattle = {
    sComponentName = "RectTransform"
  },
  rtPosReady = {
    sComponentName = "RectTransform"
  }
}
SoldierRoleSwitchCtrl._mapEventConfig = {}
SoldierRoleSwitchCtrl._mapRedDotConfig = {}

function SoldierRoleSwitchCtrl:Awake()
  self.animator = self.gameObject:GetComponent("Animator")
  self.mapStyleIcons = {}
  for _, sStyle in ipairs({
    "rtPosBattle",
    "rtPosReady"
  }) do
    local trStyle = self._mapNode[sStyle]
    self.mapStyleIcons[sStyle] = {
      source = trStyle:Find("goRole1/imgMask/ImageRoleIcon1"):GetComponent("Image"),
      target = trStyle:Find("goRole2/imgMask/ImageRoleIcon2"):GetComponent("Image")
    }
  end
  self.bShown = false
  self.gameObject:SetActive(false)
end

function SoldierRoleSwitchCtrl:_SetIcon(img, nCharId)
  local charCfg = ConfigTable.GetData("SoldierCharacter", nCharId)
  if charCfg == nil then
    return
  end
  local skinCfg = ConfigTable.GetData("SoldierSkin", charCfg.Skin)
  if skinCfg == nil then
    return
  end
  self:SetPngSprite(img, skinCfg.Icon .. AllEnum.SoldierChessIconSurfix.S)
end

function SoldierRoleSwitchCtrl:_PlayAnim(sAnimName)
  if self.animator == nil then
    return 0
  end
  self.animator:Play(sAnimName)
  return NovaAPI.GetAnimClipLength(self.animator, {sAnimName}) or 0
end

function SoldierRoleSwitchCtrl:_CancelHideTimer()
  if self.hideTimer ~= nil then
    self.hideTimer:Cancel()
    self.hideTimer = nil
  end
end

function SoldierRoleSwitchCtrl:Show(nSrcCharId, nDstCharId, trDst, nDstPositionType)
  if trDst == nil then
    self:Hide()
    return
  end
  local bReady = nDstPositionType == AllEnum.SoldierPositionType.Waiting
  local icons = self.mapStyleIcons[bReady and "rtPosReady" or "rtPosBattle"]
  self:_SetIcon(icons.source, nSrcCharId)
  self:_SetIcon(icons.target, nDstCharId)
  self._mapNode.rtPosBattle.gameObject:SetActive(not bReady)
  self._mapNode.rtPosReady.gameObject:SetActive(bReady)
  self.gameObject.transform.position = trDst.position
  self:_CancelHideTimer()
  if self.bShown then
    return
  end
  self.bShown = true
  self.gameObject:SetActive(true)
  self:_PlayAnim("RoleSwitchingContainer_in")
end

function SoldierRoleSwitchCtrl:Hide()
  self:_CancelHideTimer()
  if not self.bShown then
    self.gameObject:SetActive(false)
    return
  end
  self.bShown = false
  local fDuration = self:_PlayAnim("RoleSwitchingContainer_out")
  if 0 < fDuration then
    self.hideTimer = self:AddTimer(1, fDuration, function()
      self.hideTimer = nil
      self.gameObject:SetActive(false)
    end, true, true, true)
  else
    self.gameObject:SetActive(false)
  end
end

function SoldierRoleSwitchCtrl:OnDisable()
  self:_CancelHideTimer()
  self.bShown = false
  self.gameObject:SetActive(false)
end

return SoldierRoleSwitchCtrl
