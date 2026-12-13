fx_version 'cerulean'
name 'kora_queue'
version '1.0.0'
game 'common'
lua54 'yes'
dependency 'kora_lib'
shared_script '@kora_lib/init.lua'

server_script "server/sv_queue_config.lua"
server_script "connectqueue.lua"

server_script "shared/sh_queue.lua"
client_script "shared/sh_queue.lua"

files { 'locales/*.lua' }

server_script 'server/kora_versioncheck.lua'
