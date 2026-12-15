data modify storage mcpy: getEntity.UUIDS set value []
$execute as $(selector) run data modify storage mcpy: getEntity.UUIDS append from entity @s UUID