#クールタイムのチェック
  execute if score @s CoolTime matches 1.. run return 0

#弾丸の発射
  execute anchored eyes run summon cow ^ ^ ^1 {Tags:["this","bullet","bullet_cow"],NoAI:1b,Invulnerable:1b}
  rotate @n[type=cow,tag=this,distance=..16] ~ ~
  schedule function yoxo:system/weapon/3/schedule 1t
  tag @n[type=cow,tag=this,distance=..16] remove this

#演出
  playsound entity.firework_rocket.launch master @s[x=0]
  playsound entity.cow.hurt master @s[x=0]

#クールタイムの設定
  scoreboard players set @s CoolTime 30