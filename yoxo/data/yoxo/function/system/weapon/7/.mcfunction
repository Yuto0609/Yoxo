#クールタイムのチェック
  execute if score @s CoolTime matches 1.. run return 0

#弾丸の発射
  execute anchored eyes run summon item_display ^ ^ ^1 {Tags:["this","bullet","bullet_disc"],item:{id:"music_disc_cat"},transformation:[1f,0f,0f,0f,0f,-0f,-1f,0f,0f,1.5f,-0f,0f,0f,0f,0f,1f],teleport_duration:1}
  rotate @n[type=item_display,tag=this,distance=..16] ~ ~
  schedule function yoxo:system/weapon/7/schedule 1t
  tag @n[type=item_display,tag=this,distance=..16] remove this

#演出
  playsound block.respawn_anchor.deplete master @a[x=0] ~ ~ ~ 1 2
  playsound block.respawn_anchor.deplete master @a[x=0] ~ ~ ~ 1 2

#クールタイムの設定
  scoreboard players set @s CoolTime 40