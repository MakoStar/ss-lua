local SoldierRoomSkillItemCtrl = class("SoldierRoomSkillItemCtrl", BaseCtrl)
local sBossSkillIconRoot = "UI/Soldier/SpriteAtlas/Common/"
local skillMaskTweenDuration = 1
SoldierRoomSkillItemCtrl._mapNodeConfig = {
  bossItem = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_SkillDetail"
  },
  imgSkill = {sComponentName = "Image"},
  imgSkillInitiative = {sComponentName = "Image"},
  txtSkillInitiative = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_BossSkill_Active"
  },
  imgSkillPassive = {sComponentName = "Image"},
  txtSkillPassive = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_BossSkill_Passive"
  },
  txtSkillName = {sComponentName = "TMP_Text"},
  imgSkillMask = {sComponentName = "Image"},
  imgSkillMaskSchedule = {sComponentName = "TMP_Text"},
  imgSkillBan = {},
  Fx_05 = {},
  Fx_05Ani = {sNodeName = "Fx_05", sComponentName = "Animator"},
  Fx_06 = {},
  Fx_06Ani = {sNodeName = "Fx_06", sComponentName = "Animator"},
  Fx_07 = {},
  Fx_07Ani = {sNodeName = "Fx_07", sComponentName = "Animator"}
}
SoldierRoomSkillItemCtrl._mapEventConfig = {
  SoldierPlayerPassive_5_TimeStart = "OnEvent_SoldierPlayerPassive_5_TimeStart",
  SoldierPlayerPassive_5_Time = "OnEvent_SoldierPlayerPassive_5_Time",
  SoldierPlayerPassive_5_Stun = "OnEvent_SoldierPlayerPassive_5_Stun",
  SoldierPlayerPassive_6_SkillCountStart = "OnEvent_SoldierPlayerPassive_6_SkillCountStart",
  SoldierPlayerPassive_6_SkillCount = "OnEvent_SoldierPlayerPassive_6_SkillCount",
  SoldierPlayerPassive_6_TriggerStart = "OnEvent_SoldierPlayerPassive_6_TriggerStart",
  SoldierPlayerPassive_7_Ready = "OnEvent_SoldierPlayerPassive_7_Ready",
  SoldierPlayerPassive_7_Start = "OnEvent_SoldierPlayerPassive_7_Start"
}

function SoldierRoomSkillItemCtrl:Awake()
end

function SoldierRoomSkillItemCtrl:OnEnable()
  self._mapNode.Fx_05:SetActive(false)
  self._mapNode.Fx_06:SetActive(false)
  self._mapNode.Fx_07:SetActive(false)
  self._mapNode.imgSkillMask.gameObject:SetActive(false)
  self._mapNode.imgSkillBan:SetActive(false)
  self.levelData = PlayerData.SoldierData:GetCurLevelData()
  self:SetBossTemplateMsg()
end

function SoldierRoomSkillItemCtrl:OnDisable()
  self:StopSkillMaskTween()
  self.skillMaskTarget = nil
  self:CancelSkill6Timer()
  if self.timerSkill7 ~= nil then
    self.timerSkill7:Cancel()
  end
  self.timerSkill7 = nil
end

function SoldierRoomSkillItemCtrl:OnDestroy()
  self:StopSkillMaskTween()
end

function SoldierRoomSkillItemCtrl:SetBossTemplateMsg()
  if self.levelData then
    local tId = self.levelData:GetBossTemplateId()
    local mapCfg = ConfigTable.GetData("SoldierBossTemplate", tId)
    if mapCfg then
      local nSkillType = mapCfg.SoldierRoleSkillType
      local skillTypes = GameEnum.SoldierRoleSkillType
      if nSkillType == skillTypes.SoldierRoleSkillType_3 or nSkillType == skillTypes.SoldierRoleSkillType_4 then
        self:SetPngSprite(self._mapNode.imgSkill, mapCfg.SoldierRoleSkillIcon)
        local bPassive = nSkillType == skillTypes.SoldierRoleSkillType_3
        local bInitiative = not bPassive
        local showCfg = AllEnum.SoldierBossSkillType[nSkillType]
        if showCfg ~= nil then
          local imgBackground = bPassive and self._mapNode.imgSkillPassive or self._mapNode.imgSkillInitiative
          self:SetPngSprite(imgBackground, sBossSkillIconRoot .. showCfg.sIcon)
        end
        self._mapNode.imgSkillPassive.gameObject:SetActive(bPassive)
        self._mapNode.imgSkillInitiative.gameObject:SetActive(bInitiative)
        NovaAPI.SetTMPText(self._mapNode.txtSkillName, mapCfg.Title)
        self.gameObject:SetActive(true)
      else
        self.gameObject:SetActive(false)
      end
    else
      self.gameObject:SetActive(false)
    end
  else
    self.gameObject:SetActive(false)
  end
end

function SoldierRoomSkillItemCtrl:OnBtnClick_SkillDetail()
  EventManager.Hit(EventId.OpenPanel, PanelId.SoldierBossTemplateTips, self.levelData:GetBossTemplateId())
end

function SoldierRoomSkillItemCtrl:StopSkillMaskTween(complete)
  if self.skillMaskTween then
    self.skillMaskTween:Kill(complete == true)
  end
end

function SoldierRoomSkillItemCtrl:SetSkillMaskProgress(value, total)
  local target = 0 < total and math.max(0, math.min(1, value / total)) or 0
  local previous = self.skillMaskTarget
  if target == previous then
    return
  end
  self:StopSkillMaskTween()
  self.skillMaskTarget = target
  local mask = self._mapNode.imgSkillMask
  if previous and target < previous and mask.gameObject.activeInHierarchy then
    self.skillMaskTween = CS.DG.Tweening.DOVirtual.Float(mask.fillAmount, target, skillMaskTweenDuration, function(amount)
      NovaAPI.SetImageFillAmount(mask, amount)
    end):OnKill(function()
      self.skillMaskTween = nil
    end)
  else
    NovaAPI.SetImageFillAmount(mask, target)
  end
end

function SoldierRoomSkillItemCtrl:HideSkillMask()
  self._mapNode.imgSkillMask.gameObject:SetActive(false)
  self:StopSkillMaskTween(true)
  self.skillMaskTarget = nil
end

function SoldierRoomSkillItemCtrl:OnEvent_SoldierPlayerPassive_5_TimeStart()
  self._mapNode.imgSkillMask.gameObject:SetActive(true)
  self._mapNode.Fx_05:SetActive(false)
end

function SoldierRoomSkillItemCtrl:OnEvent_SoldierPlayerPassive_5_Time(interval, remaining)
  local display = remaining < 1 and math.ceil(remaining * 10) / 10 or math.ceil(remaining)
  NovaAPI.SetTMPText(self._mapNode.imgSkillMaskSchedule, display)
  NovaAPI.SetImageFillAmount(self._mapNode.imgSkillMask, remaining / interval)
end

function SoldierRoomSkillItemCtrl:OnEvent_SoldierPlayerPassive_5_Stun()
  self:HideSkillMask()
  self._mapNode.imgSkillMask.gameObject:SetActive(true)
  NovaAPI.SetImageFillAmount(self._mapNode.imgSkillMask, 1)
  NovaAPI.SetTMPText(self._mapNode.imgSkillMaskSchedule, "")
  self._mapNode.Fx_05:SetActive(true)
  self._mapNode.Fx_05Ani:Play("SoldierMainCharItemSkill_05")
end

function SoldierRoomSkillItemCtrl:CancelSkill6Timer()
  if self.timerSkill6 then
    self.timerSkill6:Cancel()
    self.timerSkill6 = nil
  end
end

function SoldierRoomSkillItemCtrl:OnEvent_SoldierPlayerPassive_6_SkillCountStart()
  self:CancelSkill6Timer()
  self._mapNode.imgSkillMask.gameObject:SetActive(true)
  self._mapNode.Fx_06:SetActive(false)
end

function SoldierRoomSkillItemCtrl:OnEvent_SoldierPlayerPassive_6_SkillCount(count, totalCount)
  NovaAPI.SetTMPText(self._mapNode.imgSkillMaskSchedule, count .. "/" .. totalCount)
end

function SoldierRoomSkillItemCtrl:OnEvent_SoldierPlayerPassive_6_TriggerStart()
  self:CancelSkill6Timer()
  self:HideSkillMask()
  self._mapNode.Fx_06:SetActive(true)
  self._mapNode.Fx_06Ani:Play("SoldierMainCharItemSkill_06", 0, 0)
  self.timerSkill6 = self:AddTimer(1, 1, self.OnEvent_SoldierPlayerPassive_6_SkillCountStart, true, true, true)
  if not self.timerSkill6 then
    self:OnEvent_SoldierPlayerPassive_6_SkillCountStart()
  end
end

function SoldierRoomSkillItemCtrl:OnEvent_SoldierPlayerPassive_7_Ready()
  self:HideSkillMask()
  self._mapNode.Fx_07:SetActive(true)
  self._mapNode.Fx_07Ani:Play("SoldierMainCharItemSkill_07_loop")
end

function SoldierRoomSkillItemCtrl:OnEvent_SoldierPlayerPassive_7_Start()
  self._mapNode.Fx_07Ani:Play("SoldierMainCharItemSkill_07")
  self.timerSkill7 = self:AddTimer(1, 1, function()
    self._mapNode.Fx_07:SetActive(false)
    self._mapNode.imgSkillMask.gameObject:SetActive(false)
    self._mapNode.imgSkillBan:SetActive(true)
  end, true, true, true)
end

return SoldierRoomSkillItemCtrl
