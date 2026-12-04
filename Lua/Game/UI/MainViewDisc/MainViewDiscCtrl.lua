local MainViewDiscCtrl = class("MainViewDiscCtrl", BaseCtrl)
MainViewDiscCtrl._mapNodeConfig = {
  TopBarPanel = {
    sCtrlName = "Game.UI.TopBarEx.TopBarCtrl"
  },
  tbBtnTab = {
    nCount = 4,
    sNodeName = "btn_",
    sComponentName = "UIButton",
    callback = "OnBtn_Tab"
  },
  tbImgTabOn = {
    nCount = 4,
    sNodeName = "imgTabOn_",
    sComponentName = "Transform"
  },
  tbImgTabOff = {
    nCount = 4,
    sNodeName = "imgTabOff_",
    sComponentName = "Transform"
  },
  tbTxtTabOn = {
    nCount = 4,
    sNodeName = "txtTabOn_",
    sComponentName = "TMP_Text"
  },
  tbTxtTabOff = {
    nCount = 4,
    sNodeName = "txtTabOff_",
    sComponentName = "TMP_Text"
  },
  txtUseMusic = {
    sComponentName = "TMP_Text",
    sLanguageId = "BoardBGM_ApplyToAll"
  },
  txt_Title = {sComponentName = "TMP_Text"},
  txtSave = {
    sComponentName = "TMP_Text",
    sLanguageId = "Potential_Preselection_Edit_Save"
  },
  txtTips = {
    sComponentName = "TMP_Text",
    sLanguageId = "BoardBGM_List_Tips"
  },
  txtEmpty = {
    sComponentName = "TMP_Text",
    sLanguageId = "BoardBGM_List_Empty"
  }
}
MainViewDiscCtrl._mapEventConfig = {}
MainViewDiscCtrl._mapRedDotConfig = {}

function MainViewDiscCtrl:Awake()
  local tbLanguageId = {
    "BoardBGM_Tab_My",
    "BoardBGM_Tab_Disc",
    "BoardBGM_Tab_Avg",
    "BoardBGM_Tab_Sys"
  }
  for i, v in ipairs(tbLanguageId) do
    NovaAPI.SetTMPText(self._mapNode.tbTxtTabOn[i], ConfigTable.GetUIText(v))
    NovaAPI.SetTMPText(self._mapNode.tbTxtTabOff[i], ConfigTable.GetUIText(v))
  end
  self.nCurIdx = 1
  self:SwitchTab()
  self:SwitchList()
end

function MainViewDiscCtrl:OnEnable()
end

function MainViewDiscCtrl:OnDisable()
end

function MainViewDiscCtrl:OnDestroy()
end

function MainViewDiscCtrl:SwitchTab()
  for i = 1, 4 do
    local v3On = i == self.nCurIdx and Vector3.one or Vector3.zero
    local v3Off = i == self.nCurIdx and Vector3.zero or Vector3.one
    self._mapNode.tbImgTabOn[i].localScale = v3On
    self._mapNode.tbImgTabOff[i].localScale = v3Off
    self._mapNode.tbTxtTabOn[i].transform.localScale = v3On
    self._mapNode.tbTxtTabOff[i].transform.localScale = v3Off
  end
end

function MainViewDiscCtrl:SwitchList()
  local tbLanguageId = {
    "BoardBGM_List_My",
    "BoardBGM_List_Disc",
    "BoardBGM_List_Avg",
    "BoardBGM_List_Sys"
  }
  NovaAPI.SetTMPText(self._mapNode.txt_Title, ConfigTable.GetUIText(tbLanguageId[self.nCurIdx]))
end

function MainViewDiscCtrl:OnBtn_Tab(goBtn, nIndex)
  if self.nCurIdx == nIndex then
    return
  end
  self.nCurIdx = nIndex
  self:SwitchTab()
  self:SwitchList()
end

return MainViewDiscCtrl
