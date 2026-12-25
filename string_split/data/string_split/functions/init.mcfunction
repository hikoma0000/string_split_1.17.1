# スコアボードの設定
    scoreboard objectives add string_split dummy

# ブロックの設置＆読み込みが必要なので設定します。
# 本当は非常に遠い場所もしくは別ディメンションに設置するべきですが、
# 今回は、わかりやすさのために 0 250 0 に設置します。（ぜひ現場に言って確認してください）
    forceload add 0 0

# 解釈用の看板
    setblock 0 249 2 barrier
    setblock 0 250 2 oak_sign

# 作業用のコウモリを召喚
# string_split.cand    候補の文字列（確定済み + 候補1文字）を入れる用  
# string_split.target  分割したい対象の文字列を入れる用
# string_split.fake    フェイクログを入れる用
# string_split.real    本物のログを入れる用
# string_split.sorter  /tag listで並べ替える用

# ここで注意しておきたいのが、string_split.sorterはtagで並び替えをするので、
# tagに何か識別用のものを入れると壊れてしまいます。ですのでnameで指定しています
# もちろん、UUIDで指定したほうが軽いのですが、コマンドにしたときのわかりやすさ重視で今回はこのようにしました。
    kill @e[type=bat,tag=string_split]
    kill @e[type=bat,name=string_split.sorter]
    summon bat 0 251 0 {Tags:["string_split","string_split.cand"],NoAI:1b,Silent:1b,PersistenceRequired:1b,Invulnerable:1b}
    summon bat 1 251 0 {Tags:["string_split","string_split.target"],NoAI:1b,Silent:1b,PersistenceRequired:1b,Invulnerable:1b}
    summon bat 2 251 0 {Tags:["string_split","string_split.fake"],NoAI:1b,Silent:1b,PersistenceRequired:1b,Invulnerable:1b}
    summon bat 3 251 0 {Tags:["string_split","string_split.real"],NoAI:1b,Silent:1b,PersistenceRequired:1b,Invulnerable:1b}
    summon bat 4 251 0 {CustomName:'"string_split.sorter"',NoAI:1b,Silent:1b,PersistenceRequired:1b,Invulnerable:1b}



# 今回対応する63文字の文字リストを作ります。
# /tag list のソート順（UTF-16の文字コード順：0-9 → A-Z → _ → a-z）に並べておくことで、
# 先頭から順番に試して「対象を越した1つ前の文字」を特定できるようになります。
    data modify storage string_split:_ chars set value ["0","1","2","3","4","5","6","7","8","9","A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z","_","a","b","c","d","e","f","g","h","i","j","k","l","m","n","o","p","q","r","s","t","u","v","w","x","y","z"]



# コマンドブロック
# 時刻ズレ対策開始
    setblock 0 250 0 command_block[facing=east]{Command:"help list"}

# コマンドブロックで、候補（cand）と対象（target）をenchant flattenする 
# （看板解釈からの名前代入は、事前にやっておいてからコマンドブロックを起動する）
    setblock 1 250 0 chain_command_block[facing=east]{auto:1b,Command:"enchant @e[type=bat,tag=string_split.cand,limit=1] minecraft:aqua_affinity"}
    setblock 2 250 0 chain_command_block[facing=east]{auto:1b,Command:"enchant @e[type=bat,tag=string_split.target,limit=1] minecraft:aqua_affinity"}

# 今平坦化した2つの LastOutput を取り出して、sorter のタグに入れる
    setblock 3 250 0 chain_command_block[facing=east]{auto:1b,Command:"function string_split:core/sort"}

# tag listで並び替え
    setblock 4 250 0 chain_command_block[facing=east]{auto:1b,Command:"tag @e[type=bat,name=string_split.sorter,limit=1] list"}

# 本物とフェイクの見た目をそろえる
    setblock 5 250 0 chain_command_block[facing=east]{auto:1b,Command:"enchant @e[type=bat,tag=string_split.fake,limit=1] minecraft:aqua_affinity"}
    setblock 6 250 0 chain_command_block[facing=east]{auto:1b,Command:"function string_split:core/flat"}

# 見た目を揃えたので、enchant flattenして中身のJSONも一致させる
    setblock 7 250 0 chain_command_block[facing=east]{auto:1b,Command:"enchant @e[type=bat,tag=string_split.real,limit=1] minecraft:aqua_affinity"}
    setblock 8 250 0 chain_command_block[facing=east]{auto:1b,Command:"enchant @e[type=bat,tag=string_split.fake,limit=1] minecraft:aqua_affinity"}

# 時刻ズレ対策終了
    setblock 9 250 0 chain_command_block[facing=east]{auto:1b,Command:"help list"}

# 一致判定
    setblock 10 250 0 chain_command_block[facing=east]{auto:1b,Command:"function string_split:core/judge"}
