#右クリ時に発動
  #tellraw @s {"nbt": "SelectedItem","entity": "@s"}
  scoreboard players set @s UseItem 1
  effect clear @s luck
  advancement revoke @s only yoxo:use_item
  item replace entity @s player.crafting.0 from entity @s weapon.mainhand