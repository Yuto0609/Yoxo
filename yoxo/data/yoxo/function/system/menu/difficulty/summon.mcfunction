#CLOSE
  summon interaction 25.5 -16.85 130.5 {Tags:["this","menu_interaction","menu_close","menu_entity","menu_difficulty"],height:0.5,width:0.5}
  summon item_display 25.5 -16.75 130.5 {Tags:["menu_item","menu_close","menu_entity","menu_difficulty"],item:{id:"barrier"},transformation:[0.5f,0f,0f,0f,0f,0.5f,0f,0.15f,0f,0f,0.5f,0f,0f,0f,0f,1f]}
  summon text_display 25.5 -16.25 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_difficulty"],alignment:"center",billboard:"fixed",background:-1459617792,text:{"text":"CLOSE"},transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  summon text_display 25.5 -16.0 130.5 {Tags:["menu_text","menu_close","menu_entity","menu_difficulty"],alignment:"center",background:-1459617792,text:{"text":"閉じる"},billboard:"fixed",transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  scoreboard players set @n[tag=this] MenuIndex -1
  tag @n[tag=this] remove this

#EASY
  summon interaction 24.5 -16.85 130.5 {Tags:["this","menu_interaction","menu_easy","menu_entity","menu_difficulty"],height:0.5,width:0.5}
  summon item_display 24.5 -16.75 130.5 {Tags:["menu_item","menu_easy","menu_entity","menu_difficulty"],item:{id:"grass_block"},transformation:[0.5f,0f,0f,0f,0f,0.5f,0f,0.15f,0f,0f,0.5f,0f,0f,0f,0f,1f]}
  summon text_display 24.5 -16.25 130.5 {Tags:["menu_text","menu_easy","menu_entity","menu_difficulty"],alignment:"center",billboard:"fixed",background:-1459617792,text:{"text":"EASY","color": "#00ffff"},transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  summon text_display 24.5 -16.0 130.5 {Tags:["menu_text","menu_easy","menu_entity","menu_difficulty"],alignment:"center",background:-1459617792,text:{"text":"簡単","color": "#00ffff"},billboard:"fixed",transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  scoreboard players set @n[tag=this] MenuIndex 1
  tag @n[tag=this] remove this

#NORMAL
  summon interaction 23.5 -16.85 130.5 {Tags:["this","menu_interaction","menu_normal","menu_entity","menu_difficulty"],height:0.5,width:0.5}
  summon item_display 23.5 -16.75 130.5 {Tags:["menu_item","menu_normal","menu_entity","menu_difficulty"],item:{id:"iron_block"},transformation:[0.5f,0f,0f,0f,0f,0.5f,0f,0.15f,0f,0f,0.5f,0f,0f,0f,0f,1f]}
  summon text_display 23.5 -16.25 130.5 {Tags:["menu_text","menu_normal","menu_entity","menu_difficulty"],alignment:"center",billboard:"fixed",background:-1459617792,text:{"text":"NORMAL","color": "#00ff00"},transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  summon text_display 23.5 -16.0 130.5 {Tags:["menu_text","menu_normal","menu_entity","menu_difficulty"],alignment:"center",background:-1459617792,text:{"text":"普通","color": "#00ff00"},billboard:"fixed",transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  scoreboard players set @n[tag=this] MenuIndex 2
  tag @n[tag=this] remove this

#HARD
  summon interaction 22.5 -16.85 130.5 {Tags:["this","menu_interaction","menu_hard","menu_entity","menu_difficulty"],height:0.5,width:0.5}
  summon item_display 22.5 -16.75 130.5 {Tags:["menu_item","menu_hard","menu_entity","menu_difficulty"],item:{id:"diamond_block"},transformation:[0.5f,0f,0f,0f,0f,0.5f,0f,0.15f,0f,0f,0.5f,0f,0f,0f,0f,1f]}
  summon text_display 22.5 -16.25 130.5 {Tags:["menu_text","menu_hard","menu_entity","menu_difficulty"],alignment:"center",billboard:"fixed",background:-1459617792,text:{"text":"HARD","color": "#ff0000"},transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  summon text_display 22.5 -16.0 130.5 {Tags:["menu_text","menu_hard","menu_entity","menu_difficulty"],alignment:"center",background:-1459617792,text:{"text":"難しい","color": "#ff0000"},billboard:"fixed",transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  scoreboard players set @n[tag=this] MenuIndex 3
  tag @n[tag=this] remove this

#LUNATIC
  summon interaction 24.5 -15.85 130.5 {Tags:["this","menu_interaction","menu_lunatic","menu_entity","menu_difficulty"],height:0.5,width:0.5}
  summon item_display 24.5 -15.75 130.5 {Tags:["menu_item","menu_lunatic","menu_entity","menu_difficulty"],item:{id:"netherite_block",components:{enchantments:{unbreaking:1}}},transformation:[0.5f,0f,0f,0f,0f,0.5f,0f,0.15f,0f,0f,0.5f,0f,0f,0f,0f,1f]}
  summon text_display 24.5 -15.25 130.5 {Tags:["menu_text","menu_lunatic","menu_entity","menu_difficulty"],alignment:"center",billboard:"fixed",background:-1459617792,text:{"text":"LUNATIC","color": "#ff00ff"},transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  summon text_display 24.5 -15.0 130.5 {Tags:["menu_text","menu_lunatic","menu_entity","menu_difficulty"],alignment:"center",background:-1459617792,text:{"text":"超難しい","color": "#ff00ff"},billboard:"fixed",transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  scoreboard players set @n[tag=this] MenuIndex 4
  tag @n[tag=this] remove this

  #demo
  summon interaction 23.5 -15.85 130.5 {Tags:["this","menu_interaction","menu_demo","menu_entity","menu_difficulty"],height:0.5,width:0.5}
  summon item_display 23.5 -15.75 130.5 {Tags:["menu_item","menu_demo","menu_entity","menu_difficulty"],item:{id:"glass"},transformation:[0.5f,0f,0f,0f,0f,0.5f,0f,0.15f,0f,0f,0.5f,0f,0f,0f,0f,1f]}
  summon text_display 23.5 -15.25 130.5 {Tags:["menu_text","menu_demo","menu_entity","menu_difficulty"],alignment:"center",billboard:"fixed",background:-1459617792,text:{"text":"DEMO","color": "#f0c539"},transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  summon text_display 23.5 -15.0 130.5 {Tags:["menu_text","menu_demo","menu_entity","menu_difficulty"],alignment:"center",background:-1459617792,text:{"text":"体験版","color": "#f0c539"},billboard:"fixed",transformation:[-1f,0f,-0.001f,0f,0f,1f,0f,0f,0.001f,0f,-1f,0f,0f,0f,0f,1f]}
  scoreboard players set @n[tag=this] MenuIndex 5
  tag @n[tag=this] remove this