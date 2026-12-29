# Разовый пересчёт счётчиков по фактически выполненным достижениям —
# важно для миров, где часть достижений получена до установки BCAP
execute unless score #score_done bacap_hud matches 1 as @a[sort=arbitrary,limit=1] run function bacap_coop:first_count

# Помечаем всех онлайн-игроков и запускаем штатное общее обновление BCAP:
# coop_update выдаёт каждому всё, что уже получено кем-либо из игроков (по счётчикам bac_obtained)
tag @a add bacap_coop_synced
scoreboard players set @a bac_quit 0
function blazeandcave:config/coop_update

# Запоминаем общий максимум после синхронизации
scoreboard players set #completed bacap_hud 0
execute as @a if score @s bac_advancements matches 1.. run scoreboard players operation #completed bacap_hud > @s bac_advancements
scoreboard players operation #synced bacap_hud = #completed bacap_hud
