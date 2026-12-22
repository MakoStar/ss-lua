local SoldierItemUseCtrl = class("SoldierItemUseCtrl", BaseCtrl)
local ANIM_IN = "SoldierShopComponent_in"
local ANIM_OUT = "SoldierShopComponent_out"
SoldierItemUseCtrl._mapNodeConfig = {
  SoldierShopGearItem = {
    nCount = 4,
    sCtrlName = "Game.UI.Soldier.Sandtable.Items.SoldierItemUseGearItemCtrl"
  },
  btn_CloseItemUse = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  btnCloseItemUse = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  txtBtnCloseItem = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_SpecialItem_Use_Fold_Btn"
  }
}
SoldierItemUseCtrl._mapEventConfig = {
  SoldierItemUseSelectDone = "OnEvent_SelectDone"
}
SoldierItemUseCtrl._mapRedDotConfig = {}

function SoldierItemUseCtrl:Awake()
  self.animator = self.gameObject:GetComponent("Animator")
  self.gameObject:SetActive(false)
end

function SoldierItemUseCtrl:Open(nUseTid, tbTargetTids)
  tbTargetTids = tbTargetTids or {}
  self:_StopCloseTimer()
  self.gameObject:SetActive(true)
  if self.animator ~= nil then
    local fInTime = NovaAPI.GetAnimClipLength(self.animator, {ANIM_IN})
    self.animator:Play(ANIM_IN)
    EventManager.Hit(EventId.TemporaryBlockInput, fInTime)
  end
  local tbItem = self._mapNode.SoldierShopGearItem
  for i = 1, #tbItem do
    local nTargetTid = tbTargetTids[i]
    if nTargetTid ~= nil then
      tbItem[i].gameObject:SetActive(true)
      tbItem[i]:SetData(nUseTid, nTargetTid)
    else
      tbItem[i].gameObject:SetActive(false)
    end
  end
end

function SoldierItemUseCtrl:Close()
  if not self.gameObject.activeSelf then
    return
  end
  self:_StopCloseTimer()
  local fOutTime = 0
  if self.animator ~= nil then
    fOutTime = NovaAPI.GetAnimClipLength(self.animator, {ANIM_OUT})
    self.animator:Play(ANIM_OUT)
    EventManager.Hit(EventId.TemporaryBlockInput, fOutTime)
  end
  self.closeTimer = self:AddTimer(1, fOutTime, function()
    self.closeTimer = nil
    self.gameObject:SetActive(false)
  end)
end

function SoldierItemUseCtrl:IsOpen()
  return self.gameObject.activeSelf
end

function SoldierItemUseCtrl:GetCloseAnimTime()
  if self.animator == nil then
    return 0
  end
  return NovaAPI.GetAnimClipLength(self.animator, {ANIM_OUT})
end

function SoldierItemUseCtrl:_StopCloseTimer()
  if self.closeTimer ~= nil then
    self.closeTimer:_Stop()
    self.closeTimer = nil
  end
end

function SoldierItemUseCtrl:OnBtnClick_Close()
  self:Close()
end

function SoldierItemUseCtrl:OnEvent_SelectDone()
  self:Close()
end

function SoldierItemUseCtrl:OnDisable()
  self:_StopCloseTimer()
end

return SoldierItemUseCtrl
