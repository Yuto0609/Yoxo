#クールタイムのチェック
  execute if score @s CoolTime matches 1.. run return 0

#弾丸の発射
  execute anchored eyes run summon marker ^ ^ ^1 {Tags:["this","bullet","bullet_blaze"],data:{}}
  rotate @n[type=marker,tag=this,distance=..16] ~ ~
  schedule function yoxo:system/weapon/4/schedule 1t
  tag @n[type=marker,tag=this,distance=..16] remove this

#演出
  playsound entity.blaze.hurt master @a[x=0] ~ ~ ~ 1 2

#クールタイムの設定
  scoreboard players set @s CoolTime 3