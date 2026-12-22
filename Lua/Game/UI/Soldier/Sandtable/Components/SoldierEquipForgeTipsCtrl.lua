local SoldierEquipForgeTipsCtrl = class("SoldierEquipForgeTipsCtrl", BaseCtrl)
SoldierEquipForgeTipsCtrl._mapNodeConfig = {
  txtTopTips = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_BaseEquip_Select_Title"
  },
  EquipItem = {
    nCount = 4,
    sCtrlName = "Game.UI.Soldier.Sandtable.Items.SoldierEquipForgeItemCtrl"
  }
}
SoldierEquipForgeTipsCtrl._mapEventConfig = {}
SoldierEquipForgeTipsCtrl._mapRedDotConfig = {}

function SoldierEquipForgeTipsCtrl:Awake()
  self.animator = self.gameObject:GetComponent("Animator")
end

function SoldierEquipForgeTipsCtrl:PlayInAnim(sBaseName)
  return self:_PlayAnim(sBaseName .. "_in")
end

function SoldierEquipForgeTipsCtrl:PlayOutAnim(sBaseName)
  return self:_PlayAnim(sBaseName .. "_out")
end

function SoldierEquipForgeTipsCtrl:_PlayAnim(sAnimName)
  if self.animator == nil then
    return 0
  end
  self.animator:Play(sAnimName)
  return NovaAPI.GetAnimClipLength(self.animator, {sAnimName}) or 0
end

function SoldierEquipForgeTipsCtrl:Render(tbTargetTids, fnOnPick, nCharId)
  local index = 0
  for i = 1, #self._mapNode.EquipItem do
    local ctrl = self._mapNode.EquipItem[i]
    local nTid = tbTargetTids[i]
    if nTid ~= nil then
      ctrl.gameObject:SetActive(true)
      ctrl:SetData(nTid, function()
        fnOnPick(nTid)
      end, nCharId)
      if PlayerData.Guide:CheckInGuideGroup(511) then
        local bRecommend = PlayerData.SoldierData:CheckEquipRecommendForChar(nTid, nCharId)
        if bRecommend == true then
          index = i
        end
      end
    else
      ctrl.gameObject:SetActive(false)
    end
  end
  if PlayerData.Guide:CheckInGuideGroup(511) then
    EventManager.Hit("Guide_511_Recommend", index)
  end
end

return SoldierEquipForgeTipsCtrl
