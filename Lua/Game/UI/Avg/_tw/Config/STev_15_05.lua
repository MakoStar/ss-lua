return {
  {
    cmd = "SetIntro",
    param = {
      "ep_mainline_001",
      "第五話",
      "罪證顯現",
      "你與小禾串聯起現場蒐集到的幾條關鍵線索，很快還原出了青葉與兇手的行動軌跡。然而，兇手的身分依然無法鎖定。就在這時，你一個無心的舉動，讓一枚關鍵的腳印成功顯現了出來…",
      0
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "0",
      "Linear",
      false,
      false,
      0.0,
      false,
      "default"
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      0.95,
      nil,
      0.0,
      nil,
      "none",
      "Linear",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.05,
      nil,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.05,
      nil,
      1.0,
      nil,
      "none",
      "InOutQuint",
      3.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "rule_39",
      "InOutQuart",
      false,
      false,
      3.0,
      false,
      "default"
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_167",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_168",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_529",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {1.5}
  },
  {
    cmd = "SetBGM",
    param = {
      0,
      "music_avg_volume100_0s",
      0,
      "m174",
      "none",
      0.0,
      false
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg3_100",
      "a",
      "003",
      "none",
      nil,
      nil,
      -0.4,
      1.8,
      nil,
      1.0,
      0.0,
      0.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_100",
      "a",
      nil,
      "none",
      nil,
      nil,
      -0.05,
      1.1,
      nil,
      0.0,
      1.0,
      "manbu2",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      0.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.5,
      true
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_100",
      "a",
      "029",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_077",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "時間不多了，蒐集線索就先告一段落吧。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      -50.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_100",
      "a",
      nil,
      "none",
      nil,
      0.3,
      -0.1,
      1.2,
      nil,
      1.0,
      0.0,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      true,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_166",
      "b",
      "003",
      "none",
      nil,
      0.8,
      -0.1,
      1.2,
      nil,
      1.0,
      0.0,
      0.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      0.0,
      false,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "003",
      "close",
      nil,
      0.5,
      -0.05,
      1.1,
      nil,
      0.0,
      1.0,
      "daintou",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutBack",
      0,
      0.0,
      false,
      0.8,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_236",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      1,
      "",
      false,
      "",
      "嗯，應該也差不多了，畢竟我們已經找到了不少線索。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "018",
      "avg_emoji_star",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "而且，其中有一條線索出現了好幾次——",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetChoiceBegin",
    param = {
      "STev_15_15_01",
      0,
      {
        0,
        0,
        0,
        0
      },
      {
        "",
        "",
        "",
        ""
      },
      1,
      0,
      "a",
      "002",
      "",
      "",
      {
        "",
        "",
        "",
        ""
      },
      "",
      {
        "是那些銀色的亮粉吧",
        "你是說夏洛克嗎？",
        "答案是「會飛的留影器」",
        ""
      },
      {
        "",
        "",
        "",
        ""
      }
    }
  },
  {
    cmd = "SetChoiceJumpTo",
    param = {
      "STev_15_15_01",
      "1"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "022",
      "avg_emoji_flower",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou2",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      1,
      "",
      false,
      "",
      "<size=80>沒錯沒錯！就是這個！</size>",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.05,
      nil,
      nil,
      0.95,
      1.0,
      "stop",
      "OutQuint",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "004",
      "none",
      nil,
      0.5,
      -0.3,
      1.55,
      nil,
      nil,
      nil,
      "stop",
      "none",
      "OutQuint",
      0,
      10.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_074",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      1,
      "",
      false,
      "",
      "不愧是名偵探的助手！==W==魔<r=BOSS></r>王真的很可靠呢～",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutSine",
      0,
      12.0,
      false,
      0.3,
      true,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "002",
      "avg_emoji_love",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutBack",
      0,
      -3.0,
      false,
      0.6,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetChoiceRollover",
    param = {
      "STev_15_15_01"
    }
  },
  {
    cmd = "SetChoiceJumpTo",
    param = {
      "STev_15_15_01",
      "2"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "003",
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "daintou",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      1,
      "",
      false,
      "",
      "嗯嗯～==W==可愛的夏洛克的確到處都是呢——==W==<size=80>才怪咧！</size>",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "mood_1",
      "31",
      "OutCubic",
      1.0,
      false,
      "fade",
      0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_029",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "022",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Tiao",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_070",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Xiao",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "mood_2",
      "32",
      "OutQuint",
      1.0,
      false,
      "fade",
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "017",
      "none",
      nil,
      nil,
      -0.3,
      1.55,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutExpo",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalkShake",
    param = {
      6,
      "none",
      0.0,
      false
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.05,
      nil,
      nil,
      0.95,
      1.0,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "024",
      "avg_emoji_resentful",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "daintou",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.7,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      1,
      "",
      false,
      "",
      "真是的，我還以為魔<r=BOSS></r>王會跟我更有默契的說。==W==我想說的是那些銀色的亮粉啦。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "015",
      "avg_emoji_sigh",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetChoiceRollover",
    param = {
      "STev_15_15_01"
    }
  },
  {
    cmd = "SetChoiceJumpTo",
    param = {
      "STev_15_15_01",
      "3"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "008",
      "avg_emoji_speechless",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      1,
      "",
      false,
      "",
      "那些留影器的確是隨處可見…==W==但那是為了要把我們的一舉一動都拍清楚吧。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1.0}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "013",
      "avg_emoji_sweaty",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "015",
      "none",
      nil,
      nil,
      -0.3,
      1.55,
      nil,
      nil,
      nil,
      "manbu2",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.05,
      nil,
      nil,
      0.95,
      1.0,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.5,
      true
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      1,
      "",
      false,
      "",
      "我想說的是那些銀色的亮粉。",
      ""
    }
  },
  {
    cmd = "SetChoiceRollover",
    param = {
      "STev_15_15_01"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetChoiceEnd",
    param = {
      "STev_15_15_01"
    }
  },
  {
    cmd = "SetFrontObj",
    param = {
      0,
      1,
      "qstory_event_15_006",
      0.35,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_074",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "007",
      "none",
      nil,
      0.7,
      nil,
      nil,
      nil,
      nil,
      nil,
      "still",
      "none",
      "OutQuint",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "更準確的說法，是沾著亮粉的腳印——==W==因為其中包含了青葉留下的腳印，只要我們循著線索追查下去，就能還原她的行動路線。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFrontObj",
    param = {
      1,
      1,
      "qstory_event_15_006",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "SetFilm",
    param = {
      0,
      "OutCubic",
      1.5,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      50.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.5,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "015",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.5,
      false,
      nil
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.5,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      1000.0,
      2.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      1000.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.5,
      false,
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_109",
      "a",
      "002",
      "none",
      nil,
      0.7,
      0.5,
      2.0,
      nil,
      nil,
      0.0,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      nil,
      0.5,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.5,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_reminiscence_loop",
      0,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      0.85,
      0.2,
      2.5,
      nil,
      1.0,
      0.0,
      "manbu_loop",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_094",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "029",
      "avg_emoji_speechless",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "從各個地方留下的痕跡來看，青葉醒來後，先離開了這間休息室。==W==接下來就跟我們一樣，朝著舞台的方向走了過去…==W==",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetChar",
    param = {
      1,
      0,
      "none",
      "avg1_109",
      "a",
      "002",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_fantasystage_auditorium_nobody",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      1100.0,
      2.0,
      nil,
      nil,
      nil,
      0.3,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {1.0}
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_109",
      "a",
      "002",
      "none",
      nil,
      0.35,
      0.3,
      2.5,
      nil,
      1.0,
      0.0,
      0.0,
      false,
      1.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_608",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      0.2,
      0.5,
      2.0,
      nil,
      0.0,
      1.0,
      "manbu2",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      0.7,
      false,
      0.0
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      0.05,
      0.6,
      1.7,
      nil,
      1.0,
      0.0,
      "manbu2",
      "none",
      "OutQuart",
      0,
      nil,
      true,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_072",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFrontObj",
    param = {
      0,
      0,
      "qstory_event_15_006",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "嗯，她直接走向了舞台的西北角呢。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFrontObj",
    param = {
      1,
      0,
      "qstory_event_15_006",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "SetFilm",
    param = {
      1,
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_reminiscence_loop",
      1,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.5,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.5,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.35,
      nil,
      nil,
      0.95,
      1.0,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      0.73,
      -0.48,
      1.8,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.5,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "009",
      "avg_emoji_speechless",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "難道是因為她看見了什麼東西嗎…？",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "007",
      "avg_emoji_attention",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "就是我們剛才調查過的——",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetChoiceBegin",
    param = {
      "STev_15_15_02",
      0,
      {
        0,
        0,
        0,
        0
      },
      {
        "",
        "",
        "",
        ""
      },
      1,
      0,
      "a",
      "002",
      "",
      "",
      {
        "",
        "",
        "",
        ""
      },
      "",
      {
        "爵士鼓",
        "夏洛克玩偶",
        "",
        ""
      },
      {
        "",
        "",
        "",
        ""
      }
    }
  },
  {
    cmd = "SetChoiceJumpTo",
    param = {
      "STev_15_15_02",
      "1"
    }
  },
  {
    cmd = "SetStage",
    param = {
      2,
      0,
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      3,
      "flavio_fantasystage",
      "0",
      "OutCubic",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      3,
      nil,
      nil,
      1700.0,
      200.0,
      2.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "SetBg",
    param = {
      3,
      "circle_light",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      3,
      nil,
      nil,
      nil,
      0.0,
      1.7,
      nil,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      1
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "020",
      "avg_emoji_idea",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "她是個偶像，想在節目開始之前確認一下樂器的狀況是很正常的。",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "021",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      1,
      "",
      false,
      "",
      "話是這麼說沒錯啦…==W==可是舞台上也有其他樂器，她為什麼偏偏要去看爵士鼓呢？",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "005",
      "avg_emoji_question",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      3.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "024",
      "avg_emoji_speechless",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "爵士鼓…是不是有什麼特別的地方…",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetStage",
    param = {
      2,
      1,
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetFrontObj",
    param = {
      0,
      1,
      "qstory_event_15_010",
      0.275,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "023",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "029",
      "avg_emoji_exclamation",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "難道是那個夏洛克玩偶嗎？",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "022",
      "avg_emoji_star",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "daintou",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "對，就是它了！==W==在樂器旁邊擺隻玩偶其實並不奇怪，但這隻夏洛克玩偶是會叫的耶…==W==我猜，青葉應該是被它的叫聲引過去的吧？",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "015",
      "avg_emoji_speechless",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "002",
      "avg_emoji_symbol",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "OutQuart",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetChoiceRollover",
    param = {
      "STev_15_15_02"
    }
  },
  {
    cmd = "SetChoiceJumpTo",
    param = {
      "STev_15_15_02",
      "2"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFrontObj",
    param = {
      0,
      1,
      "qstory_event_15_010",
      0.275,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "023",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "003",
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      1,
      "",
      false,
      "",
      "我覺得你的推理沒錯，那我們把時間往回推一點吧——你不覺得在青葉醒來的時候，那個玩偶很可能就已經在叫了嗎？",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "002",
      "avg_emoji_attention",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "當時青葉才剛清醒，還搞不清楚狀況，所以聽到奇怪的聲音之後，她就走出休息室查看情況了，非常合理。",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetChoiceRollover",
    param = {
      "STev_15_15_02"
    }
  },
  {
    cmd = "SetChoiceEnd",
    param = {
      "STev_15_15_02"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "003",
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "stop",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      1,
      "",
      false,
      "",
      "真不愧是我的助手。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_077",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      0.0,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "那隻玩偶是兇手設下的陷阱。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFilm",
    param = {
      0,
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_fantasystage",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      20.0,
      nil,
      1.1,
      nil,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      2.0,
      false,
      0
    }
  },
  {
    cmd = "SetFrontObj",
    param = {
      1,
      1,
      "qstory_event_15_010",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_reminiscence_loop",
      0,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "009",
      "avg_emoji_attention",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "舞台上的空間相當開闊。==W==如果兇手打算從遠處發動攻擊，的確比在休息室裡動手方便多了。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_133",
      "b",
      "002",
      "none",
      nil,
      0.87,
      -0.43,
      1.6,
      nil,
      1.0,
      0.0,
      0.0,
      false,
      0.7
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "b",
      nil,
      "none",
      nil,
      0.83,
      nil,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_moster_roared",
      0,
      0,
      7.0,
      nil,
      0.8,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Xiao",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_387",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_160",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "所以，埋伏在觀眾席的兇手先按了一下玩偶，把青葉引出了休息室，==W==然後又把那隻正在咕咕嘎嘎叫的玩偶朝爵士鼓丟了過去——",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.2}
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_moster_roared",
      0,
      0,
      7.0,
      nil,
      0.8,
      0.5,
      true,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Tiao",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_099",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Xiao",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_dust_light",
      0,
      0,
      -12.0,
      -2.0,
      0.5,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_096",
      0.0,
      false
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      300.0,
      nil,
      1.2,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "b",
      nil,
      "none",
      nil,
      0.9,
      -0.554,
      1.8,
      nil,
      nil,
      0.0,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_074",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_109",
      "a",
      "004",
      "none",
      nil,
      0.05,
      0.065,
      0.85,
      nil,
      nil,
      0.0,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "close",
      nil,
      0.15,
      0.08,
      0.8,
      nil,
      nil,
      1.0,
      "manbu2",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_608",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "avg_emoji_question",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "003",
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "青葉循著聲音走到爵士鼓旁邊，發現了那隻玩偶，正當她要伸手去撿的時候…",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      100.0,
      nil,
      1.1,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      -10.0,
      nil,
      1.09,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "b",
      nil,
      "none",
      nil,
      0.83,
      -0.73,
      2.05,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "b",
      nil,
      "none",
      nil,
      0.75,
      -0.7,
      2.0,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      0.5
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "circle_light",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      4.0,
      nil,
      0.0,
      nil,
      nil,
      "none",
      "OutCubic",
      0.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      1
    }
  },
  {
    cmd = "Wait",
    param = {1.3}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_592",
      0.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_line_cen_lp_w",
      0,
      0,
      -7.0,
      nil,
      0.7,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      -150.0,
      nil,
      1.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutQuint",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      -600.0,
      nil,
      2.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutQuint",
      1.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      900.0,
      -50.0,
      1.8,
      nil,
      nil,
      nil,
      "none",
      "OutQuint",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      0.0
    }
  },
  {
    cmd = "Wait",
    param = {0.2}
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_wind_magic",
      0,
      1,
      -7.0,
      nil,
      nil,
      0.0,
      false,
      false,
      90.0
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "0",
      "OutQuint",
      false,
      false,
      0.5,
      false,
      "default"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "埋伏在觀眾席東南角的兇手，趁機發動了魔法！==W==這樣就能說明我們在觀眾席發現的魔力反應了。",
      ""
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_328",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      true,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      true,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      0.0,
      0.0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      1
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "BG_Black",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "0",
      "Linear",
      false,
      false,
      0.0,
      false,
      "default"
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_reminiscence_loop",
      1,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_line_cen_lp_w",
      1,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "Wait",
    param = {1.0}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      0.0,
      1.05,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false
    }
  },
  {
    cmd = "SetFilm",
    param = {
      1,
      "Linear",
      0.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.95,
      1.0,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "007",
      "close",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "avg_emoji_attention",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "zuochupeng",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetFrontObj",
    param = {
      0,
      1,
      "qstory_event_15_019",
      0.3,
      nil,
      1.0,
      false
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_077",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "003",
      "close",
      "diantou",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      1,
      "",
      false,
      "",
      "而且，在發現殘留魔力的地方，沒有任何沾著亮粉的腳印。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "029",
      "avg_emoji_idea",
      "diantou",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "這又剛好印證了我們之前的猜測——兇手是在「殺害」了青葉之後，才返回休息室的。",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFrontObj",
    param = {
      1,
      1,
      "qstory_event_15_019",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "021",
      "avg_emoji_speechless",
      nil,
      0.5,
      -0.2,
      1.4,
      nil,
      nil,
      nil,
      "manbu2",
      "none",
      "OutCubic",
      0,
      7.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_608",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      1,
      "",
      false,
      "",
      "不過嘛…==W==光是這樣，還有一些地方說不通。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {cmd = "SetGoOn"},
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "close",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "006",
      "close",
      nil,
      0.85,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      3.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg3_1343",
      "a",
      "002",
      "none",
      2,
      0.0,
      -2.13,
      2.0,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_1343",
      "a",
      nil,
      "none",
      nil,
      nil,
      -1.93,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg4_107",
      "a",
      "002",
      "none",
      3,
      0.0,
      2.31,
      2.0,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg4_107",
      "a",
      nil,
      "none",
      nil,
      nil,
      2.11,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      -100.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "story_event_15_002",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      50.0,
      nil,
      1.05,
      0.3,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      20.0,
      false,
      0
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "avg_emoji_question",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      1,
      "",
      false,
      "",
      "如果兇手施展魔法時在青葉的背後，她應該會面朝下倒在地上才對吧？==W==但我們看到的「屍體」是仰躺的耶。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.7,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetFrontObj",
    param = {
      0,
      1,
      "qstory_event_15_006",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "024",
      "avg_emoji_vexation",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "而且，青葉的腳印也帶有轉身的痕跡，這裡有點怪怪的耶。嗯…",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFrontObj",
    param = {
      1,
      1,
      "qstory_event_15_006",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_1343",
      "a",
      nil,
      "none",
      nil,
      nil,
      -2.13,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg4_107",
      "a",
      nil,
      "none",
      nil,
      nil,
      2.31,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      -100.0,
      nil,
      1.1,
      nil,
      nil,
      0.95,
      0.3,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      0.5,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      1,
      "020",
      "avg_emoji_think",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      14,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "的確很奇怪。難道青葉當時已經發現兇手了嗎？==W==這是最合理的解釋，可是她怎麼會發現呢？是兇手故意暴露行蹤的？還是說——",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1.0}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      0,
      1,
      "009",
      "avg_emoji_question",
      "diantou",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "022",
      "avg_emoji_idea",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "啊！我知道了！是那個「鏡子」！",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "012",
      "avg_emoji_question",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "鏡子？",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "018",
      "close",
      nil,
      0.7,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {
    cmd = "SetFrontObj",
    param = {
      0,
      1,
      "qstory_event_15_008",
      0.3,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      1,
      "",
      false,
      "",
      "魔<r=BOSS></r>王，你不是說了嗎？那個很像手機螢幕的神器啦。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "003",
      "avg_emoji_star",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "青葉一定是在「鏡子」裡看見了兇手的身影。但是等她轉過身來時已經太遲了，對方的魔法迎面擊中了她。",
      ""
    }
  },
  {
    cmd = "SetFrontObj",
    param = {
      1,
      1,
      "qstory_event_15_008",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "002",
      "none",
      nil,
      0.5,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "025",
      "avg_emoji_shock",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "…原來如此。==W==推理得真精彩，小禾！",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      0,
      0,
      "013",
      "avg_emoji_happy",
      "daintou",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "GetEvidence",
    param = {"Ee1524", false}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "004",
      "avg_emoji_music",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "哼哼，如此一來，青葉和兇手的行動路線就通通被我們推理出來了！",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "009",
      "avg_emoji_speechless",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "不過先別急著高興…==W==除了那一點殘留的魔力，現場就找不到兇手留下的任何痕跡了。",
      ""
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "007",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      0,
      0,
      "021",
      "avg_emoji_sigh",
      "diantou",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "013",
      "avg_emoji_awkward",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "唔…沒錯，只知道行動路線，還是沒辦法確定誰是兇手。==W==要是兇手有留下幾個腳印就好了…",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "024",
      "avg_emoji_resentful",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "tiao2",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetBGM",
    param = {
      1,
      "music_avg_volume100_0s",
      0,
      "",
      "2000ms",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      -100.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_148",
      0.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "AvgStageEffect_fade_right",
      "OutCubic",
      true,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "SetCameraAperture",
    param = {true}
  },
  {
    cmd = "Wait",
    param = {0.001}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      100.0,
      nil,
      1.1,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "tower_common_xmas",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_109",
      "a",
      "002",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.1,
      nil,
      nil,
      nil,
      0.3,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "AvgStageEffect_fade_left",
      "OutCubic",
      false,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "SetBGM",
    param = {
      0,
      "music_avg_volume100_0s",
      0,
      "m99",
      "none",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "005",
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_109",
      "",
      1,
      "",
      false,
      "",
      "哎呀呀，我們的小偵探似乎碰上難題了呢。==W==不過說真的，她急得唔唔叫的樣子，還真是又可憐又可愛耶～",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "007",
      "avg_emoji_love",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      -3.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "002",
      "none",
      nil,
      nil,
      -0.12,
      1.15,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_109",
      "",
      1,
      "",
      false,
      "",
      "螢幕前的各位，如果有什麼方法，也歡迎在直播聊天室留言，==W==一起幫幫——",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "009",
      "avg_emoji_music",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "010",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_109",
      "",
      0,
      "",
      false,
      "",
      "幫——",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetBGM",
    param = {
      2,
      "music_avg_volume100_0s",
      0,
      "",
      "4000ms",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      nil,
      -0.18,
      1.25,
      nil,
      nil,
      nil,
      "none",
      "none",
      "InOutCubic",
      0,
      nil,
      false,
      5.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.05,
      nil,
      nil,
      0.8,
      1.0,
      "none",
      "InOutCubic",
      5.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      3.0,
      nil,
      1.0,
      nil,
      nil,
      "none",
      "InOutCubic",
      5.0,
      false,
      1
    }
  },
  {
    cmd = "Wait",
    param = {1.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "JingTouYaoHuang",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_noise",
      0,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_525",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.5====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#00><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#00><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#08><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#00><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#10><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#00><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#18><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#00><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#20><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#00><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#28><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#00><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#30><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#00><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#38><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#08><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#40><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#10><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#48><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#18><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#50><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#20><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#58><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#28><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#60><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#30><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#00><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#68><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#38><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#08><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#70><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#40><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#10><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#78><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#48><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#18><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#80><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#50><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#20><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#88><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#58><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#28><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#90><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#60><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#30><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#00><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#98><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#68><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#38><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#08><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#A0><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#70><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#40><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#10><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#A8><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#78><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#48><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#18><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#B0><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#80><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#50><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#20><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#B8><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#88><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#58><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#28><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#C0><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#90><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#60><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#30><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#00><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#C8><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#98><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#68><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#38><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#08><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#D0><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#A0><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#70><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#40><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#10><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#D8><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#A8><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#78><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#48><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#18><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#E0><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#B0><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#80><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#50><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#20><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#E8><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#B8><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#88><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#58><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#28><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#F0><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#C0><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#90><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#60><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#30><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#F8><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#C8><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#98><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#68><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#38><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#D0><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#A0><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#70><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#40><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#D8><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#A8><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#78><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#48><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#E0><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#B0><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#80><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#50><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#E8><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#B8><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#88><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#58><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#F0><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#C0><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#90><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#60><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#F8><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#C8><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#98><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#68><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#D0><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#A0><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#70><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#D8><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#A8><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#78><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#E0><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#B0><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#80><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#E8><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#B8><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#88><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#F0><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#C0><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#90><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#F8><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#C8><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#98><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#F0><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#D0><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#A0><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#F8><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#D8><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#A8><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#E0><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#B0><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#E8><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#B8><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#F0><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#C0><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#F8><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#C8><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#FF><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#D0><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#FF><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#D8><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#FF><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#E0><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#FF><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#E8><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#FF><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#F0><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      1,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.03====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#FF><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#F8><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "SetTalk",
    param = {
      8,
      "0",
      "",
      0,
      "",
      false,
      "",
      "_NOT_IN_LOG_==A0.5====Off==<margin-left=9em><align=left><size=100>幫——</size>                                             <size=20>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=8em><align=right><size=30>幫——</size>                                  幫——</align></margin>==RT==<alpha=#FF><margin-left=5em><align=left><size=80>幫——</size>                                      <size=40>幫——</size> </align></margin>==RT==<alpha=#FF><margin-right=3em><align=right><size=70>幫——</size></align></margin>==RT==<alpha=#FF><margin-left=7em><align=left><size=30>幫——</size></align></margin>==RT==<alpha=#FF><margin-right=4em><align=right><size=30>幫——</size>                                          <size=120>幫——</size></align></margin>",
      ""
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      -400.0,
      2.0,
      nil,
      nil,
      nil,
      "zhenjing",
      "Linear",
      0.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "27",
      "OutCubic",
      false,
      false,
      0.7,
      false,
      "default"
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_282",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_525_stop",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {1.5}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.1,
      nil,
      nil,
      1.0,
      0.0,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      0.0,
      1.1,
      nil,
      nil,
      nil,
      "stop",
      "OutCubic",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "006",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_387",
      0.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_noise",
      1,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "SetBGM",
    param = {
      3,
      "music_avg_volume100_0s",
      0,
      "",
      "none",
      0.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "27",
      "OutCubic",
      false,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "005",
      "avg_emoji_question",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_109",
      "",
      0,
      "",
      false,
      "",
      "咦？抱歉抱歉。==W==攝影棚這邊的訊號傳輸好像出了點問題～",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "007",
      "avg_emoji_music",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      -3.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      100.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutQuart",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "none",
      nil,
      0.65,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg3_240",
      "a",
      "005",
      "none",
      2,
      0.2,
      nil,
      nil,
      nil,
      nil,
      0.0,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_240",
      "a",
      nil,
      "none",
      nil,
      0.3,
      nil,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_240",
      "a",
      nil,
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg3_240",
      "",
      0,
      "",
      false,
      "",
      "那麼，我們就先把畫面切回現場吧。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_148",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      100.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBGM",
    param = {
      1,
      "music_avg_volume100_0s",
      0,
      "",
      "2000ms",
      0.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "AvgStageEffect_fade_left",
      "OutCubic",
      true,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "SetCameraAperture",
    param = {false}
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      -100.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg3_1311",
      "c",
      "009",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "AvgStageEffect_fade_right",
      "OutCubic",
      false,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "SetBGM",
    param = {
      0,
      "music_avg_volume100_0s",
      0,
      "m42",
      "none",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_1311",
      "c",
      "029",
      "avg_emoji_attention",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "現在最有可能留下兇手痕跡的地方，就是我們腳下這張短毛地毯了。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg3_1311",
      "c",
      nil,
      "none",
      nil,
      nil,
      -0.4,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "InBack",
      0,
      nil,
      false,
      0.75,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_061",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.4}
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "28_down",
      "OutQuint",
      true,
      false,
      0.7,
      true,
      "default"
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      1100.0,
      2.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "28_up",
      "OutCubic",
      false,
      false,
      0.7,
      false,
      "default"
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      1150.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutBack",
      0.7,
      false,
      0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_110",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      7,
      0,
      "010",
      "avg_emoji_sigh",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      1,
      "",
      false,
      "",
      "現在也沒有其他的線索，只能再仔細找一遍了——",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_powder_lp",
      0,
      0,
      nil,
      nil,
      2.0,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.5,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "025",
      "avg_emoji_shock",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      14,
      "avg3_100",
      "",
      1,
      "",
      false,
      "",
      "糟糕，飄起來的亮粉跑進鼻子裡了…好癢…",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetBGM",
    param = {
      4,
      "music_avg_volume35_3s",
      0,
      "",
      "none",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_251",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "loopHeng",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "016",
      "close",
      "lengzhan2",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "哈——哈——",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetCharHead",
    param = {
      0,
      0,
      nil,
      nil,
      nil,
      "avg1_166",
      "b",
      "023",
      "avg_emoji_question",
      4,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      true,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "魔、魔<r=BOSS></r>王？",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_070",
      0.0,
      false
    }
  },
  {
    cmd = "SetBGM",
    param = {
      1,
      "music_avg_volume100_0s",
      0,
      "",
      "none",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Zhong",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "010",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetCharHead",
    param = {
      1,
      0,
      nil,
      nil,
      nil,
      "avg1_166",
      "a",
      "002",
      "none",
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_powder_lp",
      1,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_powder_blow",
      0,
      0,
      nil,
      nil,
      2.0,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "SetTalkShake",
    param = {
      0,
      "Zhong",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "007",
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "哈啾！！！！",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetCharHead",
    param = {
      0,
      1,
      nil,
      nil,
      nil,
      "avg1_166",
      "b",
      "010",
      "avg_emoji_flurry",
      3,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      true,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "哇啊？！好大聲的噴嚏，嚇了我一大跳。==W==你沒事吧…？",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "011",
      "avg_emoji_question",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_112",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "021",
      "close",
      "niunie",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      1,
      "",
      false,
      "",
      "嗯，沒事。只是亮粉飄進鼻子裡了。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "020",
      "avg_emoji_think",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      14,
      "avg3_100",
      "",
      1,
      "",
      false,
      "",
      "不過我這噴嚏一打下去，更多亮粉都被吹起來了…",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetCharHead",
    param = {
      1,
      1,
      nil,
      nil,
      nil,
      "avg1_166",
      "a",
      "002",
      "none",
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.2,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.95,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_bling",
      0,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_605",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "012",
      "avg_emoji_attention",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      14,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "嗯？地毯表面的亮粉都被我的噴嚏吹走了，剩下的是——",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetCharHead",
    param = {
      0,
      0,
      nil,
      nil,
      nil,
      "avg1_166",
      "b",
      "022",
      "avg_emoji_symbol",
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      true,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "close",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetBGM",
    param = {
      0,
      "music_avg_volume100_0s",
      0,
      "m74",
      "none",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "這是…腳印！！==W==地毯上出現了亮晶晶的腳印！",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_112",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "huanxin",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "009",
      "avg_emoji_speechless",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      1,
      "",
      false,
      "",
      "短毛地毯即使被踩到，絨毛也會很快恢復原狀，所以不會留下腳印…",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "004",
      "avg_emoji_exclamation",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "但撒在上面的亮粉就不一樣了。被踩到的時候，亮粉會陷進絨毛深處，留下痕跡。",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "012",
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "daintou",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "也就是說，我們只要把表面的亮粉吹走，腳印就會浮現出來！",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "013",
      "avg_emoji_star",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "沒錯。",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetCharHead",
    param = {
      1,
      0,
      nil,
      nil,
      nil,
      "avg1_166",
      "a",
      "002",
      "none",
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      true,
      nil
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_bling",
      1,
      0,
      nil,
      nil,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      1050.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      100.0,
      1.1,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_166",
      "b",
      "002",
      "none",
      nil,
      nil,
      -0.07,
      nil,
      nil,
      nil,
      0.0,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_074",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "018",
      "avg_emoji_idea",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "嘿嘿，我想到了一個辦法～==W==只要我們多搧幾下風，說不定就能找到兇手留下來的腳印了！",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "004",
      "avg_emoji_music",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      5.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "013",
      "avg_emoji_happy",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "好主意，先用手搧搧看吧。",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "none",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      50.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      -1000.0,
      1.8,
      nil,
      nil,
      nil,
      1.0,
      "stop",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.001,
      "none",
      "OutCubic",
      2.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      -50.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      20.0,
      false,
      0
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_372",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "021",
      "avg_emoji_speechless",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "…不行。完全沒效果，風力太弱了。",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "none",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_047",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "那我用外套搧搧看！看我的～",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_pollen_2",
      0,
      0,
      nil,
      -5.0,
      nil,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_235",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_372",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      7,
      0,
      "025",
      "avg_emoji_shock",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "停停停——這樣風力又太大，連陷在裡面的亮粉都被吹起來了。==W==咳咳咳…==W==那裡剛才明明還有一個腳印的說。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_146",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      0,
      0,
      "016",
      "none",
      "lengzhan2",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.7}
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_059",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "唔…那還是魔<r=BOSS></r>王來搧吧，力道不能太大，也不能太小喔。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      1000.0,
      450.0,
      1.7,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.001,
      "none",
      "OutCubic",
      2.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      950.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      20.0,
      false,
      0
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_077",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "003",
      "close",
      "diantou",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "嗯，小禾在旁邊幫我盯著地上的腳印就好。==W==要開始囉——我搧…",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      0,
      0,
      "026",
      "avg_emoji_exclamation",
      "jushou0",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_372",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_055",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "太弱太弱，再用點力…==W==啊，等一下！這次又太用力了！",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_070",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_372",
      0.0,
      false
    }
  },
  {
    cmd = "SetFx",
    param = {
      0,
      "fx_avg_pollen_2",
      0,
      0,
      13.0,
      -3.0,
      0.8,
      0.0,
      false,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Xiao",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetTalkShake",
    param = {
      6,
      "Xiao",
      0.0,
      false
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "OutCubic",
      1.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      100.0,
      1.1,
      nil,
      nil,
      0.95,
      0.3,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "021",
      "none",
      nil,
      0.5,
      -0.1,
      nil,
      nil,
      nil,
      0.0,
      "none",
      "none",
      "Linear",
      0,
      0.0,
      false,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_074",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      7,
      0,
      "010",
      "avg_emoji_sigh",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "可惡…腳印又被毀了…",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "022",
      "avg_emoji_idea",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "jushou0",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_236",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.08,
      nil,
      nil,
      0.95,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "002",
      "none",
      nil,
      nil,
      -0.17,
      1.3,
      nil,
      nil,
      nil,
      "daintou",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "看來一定得跟剛才那個噴嚏一樣，力道剛剛好才行。==W==也就是說——魔<r=BOSS></r>王，再打一次噴嚏吧！",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "004",
      "avg_emoji_music",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      5.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "011",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "021",
      "avg_emoji_vexation",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "抱歉，大概是鼻子已經習慣了，我現在連一個噴嚏都打不出來了…",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "009",
      "avg_emoji_love",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      0.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "咦？真麻煩～==W==那就交給我吧——",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.9,
      1.0,
      "none",
      "OutCubic",
      0.7,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "004",
      "avg_emoji_happy",
      nil,
      0.4,
      -0.6,
      2.0,
      nil,
      0.1,
      nil,
      "daintou",
      "none",
      "OutCubic",
      0,
      7.0,
      false,
      1.0,
      false,
      0.1
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_074",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      -100.0,
      nil,
      nil,
      nil,
      1.0,
      0.01,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "002",
      "none",
      nil,
      0.45,
      -1.35,
      2.5,
      nil,
      0.7,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      5.0,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_020",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "002",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "lengzhanLP",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "loopHeng",
      "Linear",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "我搔～",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_146",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalkShake",
    param = {
      7,
      "Xiao",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "010",
      "close",
      "lengzhanLP",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "小、小禾，住手，==W==嗚、唔～～啊～～～～",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_112",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "007",
      "none",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "009",
      "avg_emoji_music",
      nil,
      0.65,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      -5.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "我搔，我搔，我搔搔搔～～～<size=60>♪</size>",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_070",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      5.0,
      nil,
      1.0,
      nil,
      1.0,
      "none",
      "OutCubic",
      1.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Zhong",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetTalkShake",
    param = {
      7,
      "Xiao",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "007",
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "<size=50>哈啾！哈啾！</size>==W==<size=45>哈啾！</size>==W==哈啾！哈啾！哈啾！",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1.0}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_070",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Xiao",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetTalkShake",
    param = {
      7,
      "Xiao",
      0.0,
      false
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {1.0}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_070",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Zhong",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "0",
      "OutQuint",
      false,
      false,
      0.3,
      false,
      "default"
    }
  },
  {
    cmd = "SetTalkShake",
    param = {
      7,
      "Zhong",
      0.0,
      false
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "0",
      "OutQuart",
      false,
      false,
      1.0,
      false,
      "default"
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      nil,
      0.0,
      "none",
      "OutCubic",
      1.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      0.3,
      "stop",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "022",
      "avg_emoji_happy",
      nil,
      0.5,
      -0.14,
      1.2,
      nil,
      0.0,
      nil,
      "daintou",
      "none",
      "OutQuart",
      0,
      0.0,
      false,
      1.0,
      false,
      0.001
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_020_stop",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "哦哦，第三次噴嚏的力道剛剛好！！==W==好——記住這個感覺！接下來就用這個力道搧風吧！",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "004",
      "avg_emoji_star",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_148",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      -100.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "AvgStageEffect_fade_right",
      "OutCubic",
      true,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "Wait",
    param = {0.01}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      100.0,
      nil,
      1.05,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_fantasystage_auditorium_nobody",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "AvgStageEffect_fade_left",
      "OutCubic",
      false,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Zhong",
      "Linear",
      1.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_070",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetCharHead",
    param = {
      0,
      0,
      nil,
      nil,
      nil,
      "avg1_168",
      "a",
      "006",
      "avg_emoji_sweaty",
      4,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_168",
      "",
      0,
      "",
      false,
      "",
      "休息室裡的噴嚏聲一聲接著一聲耶…",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetCharHead",
    param = {
      0,
      2,
      nil,
      nil,
      nil,
      "avg1_125",
      "d",
      "003",
      "none",
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      nil,
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_125",
      "",
      0,
      "",
      false,
      "",
      " 魔<r=BOSS></r>王和小禾好像玩得很開心欸。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      "010",
      "avg_emoji_symbol",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "jushou0",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_168",
      "",
      0,
      "",
      false,
      "",
      "咦？==SEX1==們在玩遊戲嗎？！",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetCharHead",
    param = {
      0,
      1,
      nil,
      nil,
      nil,
      "avg1_133",
      "f",
      "028",
      "avg_emoji_shy",
      2,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_133",
      "",
      0,
      "",
      false,
      "",
      "真是的，==SEX1==們兩個到底在幹嘛啊。==W==明明已經沒剩多少時間了…",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      "029",
      "avg_emoji_sigh",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_148",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      100.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "AvgStageEffect_fade_left",
      "OutCubic",
      true,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "Wait",
    param = {0.01}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      -100.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.1,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_166",
      "b",
      "005",
      "none",
      nil,
      nil,
      -0.05,
      1.1,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "AvgStageEffect_fade_right",
      "OutCubic",
      false,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "022",
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "daintou",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetBGM",
    param = {
      1,
      "music_avg_volume100_0s",
      0,
      "",
      "4000ms",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      1,
      "",
      false,
      "",
      "魔<r=BOSS></r>王，快過來！我找到可疑的腳印了！！",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.15,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.075,
      nil,
      nil,
      0.95,
      0.3,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "024",
      "none",
      nil,
      0.65,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "GetEvidence",
    param = {"Ee1516", false}
  },
  {
    cmd = "SetFrontObj",
    param = {
      0,
      1,
      "qstory_event_15_021",
      0.33,
      nil,
      0.3,
      true
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "avg_emoji_speechless",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "門口發現的這幾個腳印都朝著休息室外面…==W==但只有這一個，方向是反過來的。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "close",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "009",
      "avg_emoji_idea",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "應該是兇手留下的腳印。==W==只可惜看不清鞋底的紋路，沒法確定是哪雙鞋留下的…",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_100",
      0.0,
      false
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      0,
      0,
      "012",
      "none",
      "niunie",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "003",
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "daintou",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "不過形狀和大小都很清楚，只要跟大家的鞋子對比一下，應該就能縮小嫌疑人的範圍了！",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetFrontObj",
    param = {
      1,
      1,
      "qstory_event_15_021",
      nil,
      nil,
      1.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      0.5,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "017",
      "avg_emoji_star",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "對呀，快把大家叫過來吧。",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_076",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.08,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.5,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "rule_39",
      "InOutCubic",
      true,
      false,
      1.5,
      true,
      "default"
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_166",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {1.0}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.1,
      nil,
      0.97,
      0.7,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      0.97,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.05,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.5,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_168",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_529",
      0.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "rule_39",
      "InOutCubic",
      false,
      false,
      1.5,
      true,
      "default"
    }
  },
  {
    cmd = "SetBGM",
    param = {
      0,
      "music_avg_volume100_0s",
      0,
      "m184",
      "none",
      0.0,
      false
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_133",
      "f",
      "016",
      "none",
      nil,
      0.15,
      -0.5,
      1.8,
      nil,
      nil,
      0.0,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "none",
      nil,
      0.3,
      -0.4,
      1.6,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_062",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "avg_emoji_question",
      1,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_133",
      "",
      0,
      "",
      false,
      "",
      "小禾，有找到什麼關鍵線索嗎？",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.01,
      "none",
      "Linear",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_168",
      "a",
      "004",
      "none",
      3,
      0.78,
      -0.25,
      1.3,
      nil,
      1.0,
      0.0,
      0.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      nil,
      "none",
      nil,
      0.68,
      -0.15,
      1.1,
      nil,
      0.0,
      1.0,
      "manbu2",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "none",
      1,
      nil,
      nil,
      nil,
      nil,
      0.2,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_608",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      "010",
      "avg_emoji_symbol",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_168",
      "",
      0,
      "",
      false,
      "",
      "咦？這間休息室…怎麼會變得亮晶晶的？",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      50.0,
      1.15,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      -25.0,
      1.05,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      "002",
      "none",
      nil,
      0.1,
      -0.6,
      2.0,
      nil,
      0.7,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      nil,
      "none",
      nil,
      0.73,
      -0.17,
      1.15,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_166",
      "b",
      "013",
      "none",
      3,
      0.65,
      -0.15,
      1.1,
      nil,
      nil,
      0.0,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      0.58,
      -0.15,
      1.1,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutQuint",
      0,
      15.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      "010",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "stop",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "jushou0",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "啊、啊哈哈哈～==W==錯覺，錯覺啦，嗯。==W==是愛歌的錯覺～",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "006",
      "none",
      nil,
      0.6,
      -0.2,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      13.0,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      "008",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_077",
      0.0,
      false
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      "008",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "004",
      "avg_emoji_music",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.7,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "004",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "015",
      "avg_emoji_think",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      14,
      "avg3_100",
      "",
      1,
      "",
      false,
      "",
      "小禾正在偷偷確認愛歌鞋子的尺寸…==W==不過看她的表情，尺寸似乎對不上。應該可以排除愛歌的嫌疑了。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {1}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "007",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "024",
      "avg_emoji_sigh",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      0.0,
      1.05,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      0.0,
      0.0,
      1.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      nil,
      "none",
      nil,
      0.65,
      -0.1,
      1.0,
      nil,
      1.0,
      0.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      0.55,
      -0.1,
      0.95,
      nil,
      1.0,
      0.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "none",
      nil,
      0.35,
      -0.15,
      1.2,
      nil,
      0.0,
      nil,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      0.0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_125",
      "d",
      "002",
      "none",
      nil,
      0.9,
      -0.6,
      2.0,
      nil,
      nil,
      0.0,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      nil,
      "none",
      nil,
      0.7,
      -0.12,
      1.15,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "012",
      "avg_emoji_attention",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      14,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "然後是夏花和蒼蘭…",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      50.0,
      nil,
      nil,
      0.3,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetStage",
    param = {
      4,
      0,
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      5,
      "mood_1",
      "0",
      "OutCubic",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      5,
      "none",
      "avg1_1994",
      "f",
      "002",
      "none",
      nil,
      0.3,
      1.15,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      5,
      "none",
      "avg1_1212",
      "d",
      "002",
      "none",
      nil,
      0.65,
      1.15,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_074",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      0,
      "025",
      "avg_emoji_shock",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      14,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "糟糕，她們兩個的鞋子幾乎一樣大！",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetStage",
    param = {
      4,
      1,
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      1.0,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.95,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      "009",
      "avg_emoji_attention",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_133",
      "",
      0,
      "",
      false,
      "",
      "總感覺魔<r=BOSS></r>王好像在看我…",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      "014",
      "avg_emoji_question",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_125",
      "",
      0,
      "",
      false,
      "",
      "您有什麼想問的嗎？",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_1994",
      "a",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      true,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_1212",
      "a",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      true,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      6,
      0,
      "013",
      "avg_emoji_flurry",
      "niunie",
      "z",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      13,
      "avg3_100",
      "",
      1,
      "",
      false,
      "",
      "沒、沒有，沒什麼…",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      5,
      1,
      "010",
      "avg_emoji_sigh",
      "JuGong",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "SetTalk",
    param = {
      14,
      "avg3_100",
      "",
      0,
      "",
      false,
      "",
      "好險好險。差點就被發現了…",
      ""
    }
  },
  {
    cmd = "SetMainRoleTalk",
    param = {
      8,
      0,
      nil,
      "close",
      "none",
      "y",
      0.0,
      false,
      "avg3_100"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_202",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_387",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_188",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      "004",
      "none",
      nil,
      nil,
      -0.15,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      "017",
      "none",
      nil,
      nil,
      -0.12,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      100.0,
      -100.0,
      1.05,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      -50.0,
      50.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "none",
      nil,
      0.6,
      -0.2,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      nil,
      "none",
      nil,
      0.8,
      -0.2,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetCharHead",
    param = {
      0,
      3,
      -100.0,
      100.0,
      nil,
      "avg1_109",
      "a",
      "007",
      "none",
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "close",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_277",
      0.0,
      false
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_109",
      "",
      0,
      "",
      false,
      "",
      "叮咚噹咚～==W==各位請注意～蒐集證據的時間只剩最後三分鐘囉！==W==請把握時間，請把握時間！",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      nil,
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_109",
      "a",
      "005",
      "avg_emoji_flower",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "diantou",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {cmd = "SetGoOn"},
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetCharHead",
    param = {
      1,
      3,
      nil,
      nil,
      nil,
      "avg1_109",
      "a",
      "002",
      "none",
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_387",
      0.0,
      false
    }
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_188_stop",
      0.0,
      false
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      0.0,
      0.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      0.0,
      0.0,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "none",
      nil,
      0.35,
      -0.15,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      nil,
      "none",
      nil,
      0.7,
      -0.12,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.3}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      "003",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      "006",
      "avg_emoji_vexation",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_125",
      "",
      0,
      "",
      false,
      "",
      "時間快到了。我們得先找個地方躲起來才行…",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.15,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      0.95,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      "004",
      "none",
      nil,
      0.1,
      -0.6,
      2.0,
      nil,
      0.5,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      "014",
      "none",
      nil,
      0.95,
      -0.6,
      1.95,
      nil,
      0.5,
      nil,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "Wait",
    param = {0.2}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      "008",
      "none",
      4,
      0.6,
      0.05,
      0.8,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "016",
      "none",
      3,
      0.47,
      0.0,
      1.0,
      nil,
      0.0,
      nil,
      "none",
      "none",
      "Linear",
      0,
      0.0,
      false,
      0.0,
      false,
      0.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      nil,
      "none",
      nil,
      0.63,
      0.02,
      0.9,
      nil,
      0.5,
      1.0,
      "none",
      "none",
      "OutQuart",
      0,
      nil,
      false,
      1.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "avg_emoji_exclamation",
      nil,
      0.45,
      -0.07,
      1.1,
      nil,
      0.0,
      1.0,
      "Tiao",
      "none",
      "OutQuart",
      0,
      0.0,
      false,
      1.0,
      false,
      0.0
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      1,
      "",
      false,
      "",
      "等一下！",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.7,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "circle_light",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      3.0,
      nil,
      nil,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "008",
      "avg_emoji_speechless",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "怎、怎麼辦。如果不立刻找出兇手，又會有人…",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "0",
      "OutCubic",
      false,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "SetMajorChoice",
    param = {
      1,
      "",
      0,
      "",
      "進行一場測試",
      "",
      "Ee1532",
      0,
      "",
      2,
      "",
      "隱藏調查結果",
      "",
      "Ee1533",
      0,
      "",
      0,
      "",
      "",
      "",
      "",
      0,
      "b",
      "021",
      "none",
      "",
      "",
      "",
      0,
      "",
      "",
      "",
      "",
      0,
      "avg1_166",
      1
    }
  },
  {
    cmd = "SetMajorChoiceJumpTo",
    param = {1, 1}
  },
  {
    cmd = "Clear",
    param = {
      true,
      0.0,
      false,
      true
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "0",
      "Linear",
      false,
      false,
      0.0,
      false,
      "default"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "Wait",
    param = {0.001}
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "circle_light",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      3.0,
      nil,
      1.0,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      1
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.1,
      nil,
      nil,
      0.7,
      nil,
      "none",
      "OutCubic",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_166",
      "b",
      "021",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      nil,
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "0",
      "Linear",
      false,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      nil,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      1.0,
      nil,
      "none",
      "OutCubic",
      1.0,
      false,
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "003",
      "avg_emoji_happy",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "daintou",
      "none",
      "Linear",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      1,
      "",
      false,
      "",
      "哼，就算光憑腳印的大小分辨不出兇手，也難不倒名偵探小禾！",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "SetAudio",
    param = {
      0,
      "se_070",
      0.0,
      false
    }
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "Xiao",
      "OutCubic",
      1.0,
      false
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "mood_2",
      "30",
      "OutCubic",
      1.0,
      false,
      "fade",
      0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "017",
      "none",
      nil,
      nil,
      -0.1,
      1.2,
      nil,
      nil,
      nil,
      "none",
      "none",
      "OutQuint",
      0,
      nil,
      false,
      1.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "而且這個腳印透露出的資訊，不只有大小而已呢。",
      ""
    }
  },
  {
    cmd = "SetMajorChoiceRollover",
    param = {1}
  },
  {
    cmd = "SetMajorChoiceJumpTo",
    param = {1, 2}
  },
  {
    cmd = "Clear",
    param = {
      true,
      0.0,
      false,
      true
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "0",
      "Linear",
      false,
      false,
      0.0,
      false,
      "default"
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "Wait",
    param = {0.001}
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "circle_light",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      1
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      3.0,
      nil,
      1.0,
      nil,
      nil,
      "none",
      "Linear",
      0.0,
      false,
      1
    }
  },
  {
    cmd = "SetBg",
    param = {
      0,
      "flavio_backstage",
      "0",
      "Linear",
      0.0,
      false,
      "default",
      0
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.1,
      nil,
      nil,
      0.7,
      0.001,
      "none",
      "Linear",
      0.0,
      false,
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_166",
      "b",
      "021",
      "none",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      0.0,
      false,
      nil
    }
  },
  {
    cmd = "SetTrans",
    param = {
      1,
      0,
      "0",
      "Linear",
      false,
      false,
      1.0,
      true,
      "default"
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "008",
      "avg_emoji_vexation",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      1,
      "",
      false,
      "",
      "如果沒有十足的把握，還是先別急著打草驚蛇吧。",
      ""
    }
  },
  {
    cmd = "Wait",
    param = {0.5}
  },
  {
    cmd = "CtrlStage",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.1,
      nil,
      nil,
      nil,
      "none",
      "OutCubic",
      1.5,
      false
    }
  },
  {
    cmd = "CtrlBg",
    param = {
      0,
      nil,
      nil,
      nil,
      nil,
      1.075,
      nil,
      nil,
      nil,
      1.0,
      "none",
      "OutCubic",
      1.5,
      false,
      0
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_133",
      "f",
      "004",
      "none",
      nil,
      0.15,
      -0.575,
      1.95,
      nil,
      0.5,
      0.0,
      0.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_133",
      "f",
      nil,
      "none",
      nil,
      0.1,
      -0.6,
      2.0,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.5,
      false,
      nil
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_125",
      "d",
      "002",
      "none",
      nil,
      0.9,
      -0.575,
      1.9,
      nil,
      0.5,
      0.0,
      0.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_125",
      "d",
      nil,
      "none",
      nil,
      0.95,
      -0.6,
      1.95,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.5,
      false,
      nil
    }
  },
  {
    cmd = "SetChar",
    param = {
      0,
      0,
      "none",
      "avg1_168",
      "a",
      "004",
      "none",
      5,
      0.62,
      0.01,
      0.925,
      nil,
      0.5,
      0.0,
      0.0,
      false,
      1.0
    }
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_168",
      "a",
      nil,
      "none",
      nil,
      0.63,
      0.02,
      0.9,
      nil,
      nil,
      1.0,
      "none",
      "none",
      "OutCubic",
      0,
      nil,
      false,
      1.5,
      false,
      nil
    }
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "CtrlChar",
    param = {
      "avg1_166",
      "b",
      "007",
      "avg_emoji_sigh",
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      nil,
      "none",
      "none",
      "Linear",
      0,
      nil,
      false,
      0.5,
      false,
      nil
    }
  },
  {
    cmd = "SetTalk",
    param = {
      12,
      "avg1_166",
      "",
      0,
      "",
      false,
      "",
      "還是再觀察一個回合吧。",
      ""
    }
  },
  {
    cmd = "SetMajorChoiceRollover",
    param = {1}
  },
  {
    cmd = "SetMajorChoiceEnd",
    param = {1}
  },
  {
    cmd = "Wait",
    param = {0.7}
  },
  {
    cmd = "SetBGM",
    param = {
      1,
      "music_avg_volume100_0s",
      1,
      "",
      "4000ms",
      2.0,
      false
    }
  },
  {
    cmd = "SetTrans",
    param = {
      0,
      0,
      "0",
      "Linear",
      false,
      false,
      2.0,
      true,
      "default"
    }
  },
  {
    cmd = "Wait",
    param = {2.0}
  },
  {cmd = "End"}
}
