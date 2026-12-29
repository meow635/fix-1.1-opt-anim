# Ждём, пока BCAP создаст свои объекты и флаг bac_created
execute unless score bac_created bac_created matches 1.. run return 0

# Один раз включаем штатный Cooperative Mode BCAP: достижения делятся между всеми игроками в сети,
# а награды/сообщения переключаются в режим «первому получившему»
execute unless score coop bac_settings matches 1..2 run function blazeandcave:config/coop_on

scoreboard players set #init bacap_hud 1
