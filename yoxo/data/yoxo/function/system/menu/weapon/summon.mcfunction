#CLOSE
  summon interaction 25.5 -16.85 130.5 {Tags:["this","menu_interaction","menu_close","menu_entity","menu_weapon"],height:0.5,width:0.5}
  summon item_display 25.5 -16.75 130.5 {Tags:["menu_item","menu_close","menu_entity","menu_weapon"],item:{id:"barrier"},transformation:[0.5f,0f,0f,0f,0f,0.5f,0f,0.15f,0f,0f,0.5f,0f,0f,0f,0f,1f]}
  summon text_display 25.5 -16.25 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",billboard:"fixed",background:-1459617792,text:{"text":"CLOSE"},transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  summon text_display 25.5 -16.0 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",background:-1459617792,text:{"text":"閉じる"},billboard:"fixed",transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  scoreboard players set @n[tag=this] MenuIndex -1
  tag @n[tag=this] remove this

#弓
  summon interaction 24.5 -16.85 130.5 {Tags:["this","menu_interaction","menu_close","menu_entity","menu_weapon"],height:0.5,width:0.5}
  summon item_display 24.5 -16.75 130.5 {Tags:["menu_item","menu_close","menu_entity","menu_weapon"],item:{id:"bow"},transformation:[0.5f,0f,0f,0f,0f,0.5f,0f,0.15f,0f,0f,0.5f,0f,0f,0f,0f,1f]}
  summon text_display 24.5 -16.25 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",billboard:"fixed",background:-1459617792,text:{"text":"弓"},transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  #summon text_display 24.5 -16.0 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",background:-1459617792,text:{"text":"閉じる"},billboard:"fixed",transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  scoreboard players set @n[tag=this] MenuIndex 0
  tag @n[tag=this] remove this

#クロスボウ
  summon interaction 23.5 -16.85 130.5 {Tags:["this","menu_interaction","menu_close","menu_entity","menu_weapon"],height:0.5,width:0.5}
  summon item_display 23.5 -16.75 130.5 {Tags:["menu_item","menu_close","menu_entity","menu_weapon"],item:{id:"crossbow"},transformation:[0.5f,0f,0f,0f,0f,0.5f,0f,0.15f,0f,0f,0.5f,0f,0f,0f,0f,1f]}
  summon text_display 23.5 -16.25 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",billboard:"fixed",background:-1459617792,text:{"text":"ボウ"},transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  summon text_display 23.5 -16.0 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",background:-1459617792,text:{"text":"クロス"},billboard:"fixed",transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  scoreboard players set @n[tag=this] MenuIndex 1
  tag @n[tag=this] remove this

#レーザーガン
  summon interaction 22.5 -16.85 130.5 {Tags:["this","menu_interaction","menu_close","menu_entity","menu_weapon"],height:0.5,width:0.5}
  summon item_display 22.5 -16.75 130.5 {Tags:["menu_item","menu_close","menu_entity","menu_weapon"],item:{id:"diamond_horse_armor"},transformation:[0.5f,0f,0f,0f,0f,0.5f,0f,0.15f,0f,0f,0.5f,0f,0f,0f,0f,1f]}
  summon text_display 22.5 -16.25 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",billboard:"fixed",background:-1459617792,text:{"text":"ガン"},transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  summon text_display 22.5 -16.0 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",background:-1459617792,text:{"text":"レーザー"},billboard:"fixed",transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  scoreboard players set @n[tag=this] MenuIndex 2
  tag @n[tag=this] remove this

#ウシランチャー
  summon interaction 21.5 -16.85 130.5 {Tags:["this","menu_interaction","menu_close","menu_entity","menu_weapon"],height:0.5,width:0.5}
  summon item_display 21.5 -16.75 130.5 {Tags:["menu_item","menu_close","menu_entity","menu_weapon"],item:{id:"wheat"},transformation:[0.5f,0f,0f,0f,0f,0.5f,0f,0.15f,0f,0f,0.5f,0f,0f,0f,0f,1f]}
  summon text_display 21.5 -16.25 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",billboard:"fixed",background:-1459617792,text:{"text":"ランチャー"},transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  summon text_display 21.5 -16.0 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",background:-1459617792,text:{"text":"ウシ"},billboard:"fixed",transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  scoreboard players set @n[tag=this] MenuIndex 3
  tag @n[tag=this] remove this



#ブレイズライフル
  summon interaction 24.5 -15.35 130.5 {Tags:["this","menu_interaction","menu_close","menu_entity","menu_weapon"],height:0.5,width:0.5}
  summon item_display 24.5 -15.25 130.5 {Tags:["menu_item","menu_close","menu_entity","menu_weapon"],item:{id:"blaze_rod"},transformation:[0.5f,0f,0f,0f,0f,0.5f,0f,0.15f,0f,0f,0.5f,0f,0f,0f,0f,1f]}
  summon text_display 24.5 -14.75 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",billboard:"fixed",background:-1459617792,text:{"text":"ライフル"},transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  summon text_display 24.5 -14.5 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",background:-1459617792,text:{"text":"ブレイズ"},billboard:"fixed",transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  scoreboard players set @n[tag=this] MenuIndex 4
  tag @n[tag=this] remove this

#ヒツジシューター
  summon interaction 23.5 -15.35 130.5 {Tags:["this","menu_interaction","menu_close","menu_entity","menu_weapon"],height:0.5,width:0.5}
  summon item_display 23.5 -15.25 130.5 {Tags:["menu_item","menu_close","menu_entity","menu_weapon"],item:{id:"shears"},transformation:[0.5f,0f,0f,0f,0f,0.5f,0f,0.15f,0f,0f,0.5f,0f,0f,0f,0f,1f]}
  summon text_display 23.5 -14.75 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",billboard:"fixed",background:-1459617792,text:{"text":"シューター"},transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  summon text_display 23.5 -14.5 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",background:-1459617792,text:{"text":"ヒツジ"},billboard:"fixed",transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  scoreboard players set @n[tag=this] MenuIndex 5
  tag @n[tag=this] remove this

#カボチャボム
  summon interaction 22.5 -15.35 130.5 {Tags:["this","menu_interaction","menu_close","menu_entity","menu_weapon"],height:0.5,width:0.5}
  summon item_display 22.5 -15.25 130.5 {Tags:["menu_item","menu_close","menu_entity","menu_weapon"],item:{id:"pumpkin"},transformation:[0.5f,0f,0f,0f,0f,0.5f,0f,0.15f,0f,0f,0.5f,0f,0f,0f,0f,1f]}
  summon text_display 22.5 -14.75 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",billboard:"fixed",background:-1459617792,text:{"text":"ボム"},transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  summon text_display 22.5 -14.5 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",background:-1459617792,text:{"text":"カボチャ"},billboard:"fixed",transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  scoreboard players set @n[tag=this] MenuIndex 6
  tag @n[tag=this] remove this

#フライディスク
  summon interaction 21.5 -15.35 130.5 {Tags:["this","menu_interaction","menu_close","menu_entity","menu_weapon"],height:0.5,width:0.5}
  summon item_display 21.5 -15.25 130.5 {Tags:["menu_item","menu_close","menu_entity","menu_weapon"],item:{id:"music_disc_cat"},transformation:[0.5f,0f,0f,0f,0f,0.5f,0f,0.15f,0f,0f,0.5f,0f,0f,0f,0f,1f]}
  summon text_display 21.5 -14.75 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",billboard:"fixed",background:-1459617792,text:{"text":"ディスク"},transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  summon text_display 21.5 -14.5 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_weapon"],alignment:"center",background:-1459617792,text:{"text":"フライ"},billboard:"fixed",transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  scoreboard players set @n[tag=this] MenuIndex 7
  tag @n[tag=this] remove this
