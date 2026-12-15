#クールタイムのチェック
  execute if score @s CoolTime matches 1.. run return 0

#弾丸の発射
  execute anchored eyes run summon sheep ^ ^ ^1 {Tags:["this","bullet","bullet_sheep"],NoAI:1b,Invulnerable:1b}
  rotate @n[type=sheep,tag=this,distance=..16] ~ ~
  schedule function yoxo:system/weapon/5/schedule 1t
  tag @n[type=sheep,tag=this,distance=..16] remove this

#演出
  playsound entity.firework_rocket.launch master @s[x=0]
  playsound entity.sheep.hurt master @s[x=0] ~ ~ ~ 1 2

#クールタイムの設定
  scoreboard players set @s CoolTime 10