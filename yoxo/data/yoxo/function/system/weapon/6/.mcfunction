#クールタイムのチェック
  execute if score @s CoolTime matches 1.. run return 0

#弾丸の発射
  execute anchored eyes run summon marker ^ ^ ^1 {Tags:["this","bullet","bullet_pumpkin"],data:{MarkerMotion:{speed:{amount:1.5},gravity:49,bounce:{count:0},stopwith:{hit:0b,block:0b}}}}
  rotate @n[type=marker,tag=this,distance=..16] ~ ~
  schedule function yoxo:system/weapon/6/schedule 1t
  tag @n[type=marker,tag=this,distance=..16] remove this

#演出
  playsound block.dispenser.launch master @a[x=0]

#クールタイムの設定
  scoreboard players set @s CoolTime 20