local CommonTipsBaseCtrl = require("Game.UI.CommonTipsEx.CommonTipsBaseCtrl")
local SoldierAttrData = require("GameCore.Data.DataClass.Soldier.SoldierAttrData")
local LayoutRebuilder = CS.UnityEngine.UI.LayoutRebuilder
local SoldierBasicPropsTipsCtrl = class("SoldierBasicPropsTipsCtrl", CommonTipsBaseCtrl)
local GamepadUIManager = require("GameCore.Module.GamepadUIManager")
SoldierBasicPropsTipsCtrl._mapNodeConfig = {
  btnCloseTips = {
    sComponentName = "UIButton",
    callback = "OnBtnClick_Close"
  },
  rtContent = {
    sComponentName = "RectTransform"
  },
  safeAreaRoot = {
    sNodeName = "----SafeAreaRoot----",
    sComponentName = "RectTransform"
  },
  tc_item_small = {},
  txtTitleName = {sComponentName = "TMP_Text"},
  txtChessTag = {sComponentName = "TMP_Text"},
  txtDetails = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_BasicPropsTips_Details"
  },
  txtTitleSkill = {
    sComponentName = "TMP_Text",
    sLanguageId = "Soldier_BasicPropsTips_Title"
  },
  goEffectItem = {nCount = 4},
  btn_goEffectItem = {
    nCount = 4,
    sNodeName = "btn_goEffectItem",
    sComponentName = "UIButton",
    callback = "OnBtnClick_ShowEffectItem"
  }
}
SoldierBasicPropsTipsCtrl._mapEventConfig = {}

function SoldierBasicPropsTipsCtrl:Awake()
  self.tbPropsItemCtrl = {}
  local tbParam = self:GetPanelParam()
  if type(tbParam) == "table" then
    self.rtTarget = tbParam[1]
    self._nItemID = tbParam[2]
  end
end

function SoldierBasicPropsTipsCtrl:OnEnable()
  if GamepadUIManager.GetInputState() then
    GamepadUIManager.EnableGamepadUI("SoldierBasicPropsTipsCtrl", self:GetGamepadUINode(), nil, true)
  end
  printLog("打开基础装备 1级弹窗界面")
  self.tbCompoundList = CacheTable.GetData("_SoldierBaseEquipment", self._nItemID)
  if self.tbCompoundList == nil or #self.tbCompoundList == 0 then
    return
  else
    table.sort(self.tbCompoundList, function(a, b)
      return a < b
    end)
  end
  self:ShowBaseDetail()
  self:ShowCompoundList()
  
  local function wait()
    if self._mapNode == nil then
      return
    end
    if self.rtTarget == nil or self.rtTarget:IsNull() then
      return
    end
    self:SetTipsPosition(self.rtTarget, self._mapNode.rtContent, self._mapNode.safeAreaRoot)
    local rtPoint = self._mapNode.rtContent:Find("rtTipsPoint"):GetComponent("RectTransform")
    local x = rtPoint.anchoredPosition.x
    rtPoint.anchoredPosition = Vector2(x + (0 <= x and 14 or -14), 0)
  end
  
  cs_coroutine.start(wait)
end

function SoldierBasicPropsTipsCtrl:OnDisable()
  if GamepadUIManager.GetInputState() then
    GamepadUIManager.DisableGamepadUI("SoldierBasicPropsTipsCtrl")
  end
end

function SoldierBasicPropsTipsCtrl:OnDestroy()
  self:Clear()
end

function SoldierBasicPropsTipsCtrl:Clear()
  if self.tbPropsItemCtrl ~= nil then
    for _, ctrl in pairs(self.tbPropsItemCtrl) do
      self:UnbindCtrlByNode(ctrl)
    end
  end
  self.tbPropsItemCtrl = {}
end

function SoldierBasicPropsTipsCtrl:ShowBaseDetail()
  local ItemData = ConfigTable.GetData("SoldierEquipment", self._nItemID)
  if false then
  end
  NovaAPI.SetTMPText(self._mapNode.txtTitleName, ItemData.Name)
  NovaAPI.SetTMPText(self._mapNode.txtChessTag, ItemData.TypeDesc)
  if not self.tbPropsItemCtrl[self._nItemID] then
    self.tbPropsItemCtrl[self._nItemID] = self:BindCtrlByNode(self._mapNode.tc_item_small, "Game.UI.Soldier.Template.SoldierItemGridCtrl")
    self.tbPropsItemCtrl[self._nItemID]:SetEquipItem(self._nItemID, 0, nil)
  end
end

function SoldierBasicPropsTipsCtrl:ShowCompoundList()
  for i, CompoundId in ipairs(self.tbCompoundList) do
    if i <= 4 then
      local CompoundCfg = ConfigTable.GetData("SoldierEquipment", CompoundId)
      if CompoundCfg == nil then
        self._mapNode.goEffectItem[i].gameObject:SetActive(false)
      else
        self._mapNode.goEffectItem[i].gameObject:SetActive(true)
        local Detail = self._mapNode.goEffectItem[i].transform:Find("partner_Props")
        local item = Detail:Find("PropsItem/AnimRoot")
        local txtPropsName = Detail:Find("txtPropsName"):GetComponent("TMP_Text")
        local txtEffectDesc = Detail:Find("txtEffectDesc"):GetComponent("TMP_Text")
        NovaAPI.SetTMPText(txtPropsName, CompoundCfg.Name)
        NovaAPI.SetTMPText(txtEffectDesc, CompoundCfg.ShortDesc)
        if not self.tbPropsItemCtrl[CompoundId] then
          self.tbPropsItemCtrl[CompoundId] = self:BindCtrlByNode(item, "Game.UI.Soldier.Template.SoldierItemGridCtrl")
          self.tbPropsItemCtrl[CompoundId]:SetEquipItem(CompoundId, 0, nil)
        end
      end
    end
  end
end

function SoldierBasicPropsTipsCtrl:OnBtnClick_ShowEffectItem(btn, nIndex)
  if self.tbCompoundList == nil or #self.tbCompoundList == 0 then
    return
  end
  printLog("道具ID:" .. self.tbCompoundList[nIndex])
  if self.tbCompoundList[nIndex] ~= nil then
    local nItemID = self.tbCompoundList[nIndex]
    EventManager.Hit(EventId.OpenPanel, PanelId.SoldierEquipmentTips_L2, btn.gameObject.transform, nItemID, 2)
  else
  end
end

function SoldierBasicPropsTipsCtrl:OnBtnClick_Close()
  EventManager.Hit(EventId.ClosePanel, PanelId.SoldierBasicPropsTipsPanel)
end

return SoldierBasicPropsTipsCtrl
