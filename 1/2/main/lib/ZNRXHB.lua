-- ID de ton icône (ex : "1234567890"). Vide = la lettre Z.
local ICON_ID = "127834571883834"

------------------------------------------------------------------------------
-- LISTE DES MUSIQUES : colle ci-dessous, EN ENTIER, ton tout premier script
-- (entre la ligne "local function ANCIEN_SCRIPT()" et la ligne "end").
------------------------------------------------------------------------------
local function ANCIEN_SCRIPT()



end
------------------------------------------------------------------------------

--[[ ZNRXHB A1 ]]

local ZNRXHB = {}
ZNRXHB.__index = ZNRXHB
ZNRXHB.Name = "ZNRXHB"
ZNRXHB.Version = "A1"

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInput = game:GetService("UserInputService")
local VirtualInput = game:GetService("VirtualInputManager")
local TK = Enum.KeyCode

---------------------------------------------------------------- Langues
local ORDRE = {
    "search", "all", "fav", "playlist", "shuffle", "loop", "categories", "ready", "playing", "paused",
    "loading", "error", "nosong", "choose", "songs", "playlistPlay", "clear", "emptyFav", "emptyList", "emptySearch",
    "favAdd", "favDel", "listAdd", "listDel", "listCleared", "dlFail", "stopped", "loopOn", "loopOff", "epic",
    "beautiful", "games", "movies", "classical", "electronic", "sad", "memes", "seasonal", "new", "best",
    "noCatalog",
}

local LANGUES = {
    en = "Search a song or artist|All songs|Favorites|Playlist|Shuffle|Random loop|Categories|Ready|Playing|Paused|Loading|Error|No song playing|Pick a song from the list|Songs|Play all|Clear|No favorites yet. Press the star on a song.|Your playlist is empty. Press + on a song.|No song found. Try another word.|Added to favorites|Removed from favorites|Added to playlist|Removed from playlist|Playlist cleared|Download failed|Playback stopped|Random loop on|Random loop off|Epic|Beautiful|Video games|Movies and TV|Classical|Electronic|Sad|Memes|Seasonal|New|Best|Song list missing: paste your first script at the top.",
    fr = "Chercher un titre ou un artiste|Toutes les musiques|Favoris|Playlist|Aléatoire|Boucle aléatoire|Catégories|Prêt|En lecture|En pause|Chargement|Erreur|Aucune musique en cours|Choisis une musique dans la liste|Musiques|Tout lire|Vider|Aucun favori. Appuie sur l’étoile d’une musique.|Ta playlist est vide. Appuie sur + sur une musique.|Aucune musique trouvée. Essaie un autre mot.|Ajoutée aux favoris|Retirée des favoris|Ajoutée à la playlist|Retirée de la playlist|Playlist vidée|Téléchargement impossible|Lecture arrêtée|Boucle aléatoire activée|Boucle aléatoire désactivée|Épique|Beau|Jeux vidéo|Films et séries|Classique|Électro|Triste|Mèmes|Saisonnier|Nouveautés|Les meilleures|Liste absente : colle ton premier script tout en haut.",
    es = "Buscar canción o artista|Todas las canciones|Favoritos|Lista|Aleatorio|Bucle aleatorio|Categorías|Listo|Reproduciendo|En pausa|Cargando|Error|Nada en reproducción|Elige una canción de la lista|Canciones|Reproducir todo|Vaciar|Sin favoritos. Pulsa la estrella de una canción.|Tu lista está vacía. Pulsa + en una canción.|No se encontró nada. Prueba otra palabra.|Añadida a favoritos|Quitada de favoritos|Añadida a la lista|Quitada de la lista|Lista vaciada|Error de descarga|Reproducción detenida|Bucle aleatorio activado|Bucle aleatorio desactivado|Épica|Bonita|Videojuegos|Cine y series|Clásica|Electrónica|Triste|Memes|De temporada|Novedades|Las mejores|Falta la lista: pega tu primer script arriba del todo.",
    pt = "Buscar música ou artista|Todas as músicas|Favoritos|Playlist|Aleatório|Repetição aleatória|Categorias|Pronto|Tocando|Pausado|Carregando|Erro|Nenhuma música tocando|Escolha uma música na lista|Músicas|Tocar tudo|Limpar|Sem favoritos. Toque na estrela de uma música.|Sua playlist está vazia. Toque em + em uma música.|Nada encontrado. Tente outra palavra.|Adicionada aos favoritos|Removida dos favoritos|Adicionada à playlist|Removida da playlist|Playlist limpa|Falha no download|Reprodução parada|Repetição aleatória ativada|Repetição aleatória desativada|Épica|Bonita|Videogames|Filmes e séries|Clássica|Eletrônica|Triste|Memes|Sazonal|Novidades|Melhores|Lista ausente: cole seu primeiro script no topo.",
    de = "Titel oder Künstler suchen|Alle Titel|Favoriten|Playlist|Zufall|Zufallsschleife|Kategorien|Bereit|Spielt|Pausiert|Lädt|Fehler|Kein Titel läuft|Wähle einen Titel aus der Liste|Titel|Alle spielen|Leeren|Noch keine Favoriten. Drücke den Stern bei einem Titel.|Deine Playlist ist leer. Drücke + bei einem Titel.|Nichts gefunden. Versuche ein anderes Wort.|Zu Favoriten hinzugefügt|Aus Favoriten entfernt|Zur Playlist hinzugefügt|Aus Playlist entfernt|Playlist geleert|Download fehlgeschlagen|Wiedergabe gestoppt|Zufallsschleife an|Zufallsschleife aus|Episch|Schön|Videospiele|Filme und Serien|Klassik|Elektro|Traurig|Memes|Saisonal|Neu|Beste|Liste fehlt: Füge dein erstes Skript ganz oben ein.",
    it = "Cerca brano o artista|Tutti i brani|Preferiti|Playlist|Casuale|Ciclo casuale|Categorie|Pronto|In riproduzione|In pausa|Caricamento|Errore|Nessun brano in corso|Scegli un brano dalla lista|Brani|Riproduci tutto|Svuota|Nessun preferito. Premi la stella di un brano.|La playlist è vuota. Premi + su un brano.|Nessun risultato. Prova un’altra parola.|Aggiunto ai preferiti|Rimosso dai preferiti|Aggiunto alla playlist|Rimosso dalla playlist|Playlist svuotata|Download non riuscito|Riproduzione fermata|Ciclo casuale attivo|Ciclo casuale disattivato|Epici|Belli|Videogiochi|Film e serie|Classica|Elettronica|Tristi|Meme|Stagionali|Novità|Migliori|Elenco mancante: incolla il primo script in cima.",
    ru = "Поиск песни или артиста|Все песни|Избранное|Плейлист|Случайная|Случайный повтор|Категории|Готово|Играет|Пауза|Загрузка|Ошибка|Ничего не играет|Выберите песню из списка|Песни|Играть всё|Очистить|Пока пусто. Нажмите звезду у песни.|Плейлист пуст. Нажмите + у песни.|Ничего не найдено. Попробуйте другое слово.|Добавлено в избранное|Убрано из избранного|Добавлено в плейлист|Убрано из плейлиста|Плейлист очищен|Ошибка загрузки|Воспроизведение остановлено|Случайный повтор включён|Случайный повтор выключен|Эпичные|Красивые|Видеоигры|Кино и сериалы|Классика|Электроника|Грустные|Мемы|Сезонные|Новинки|Лучшие|Нет списка: вставьте первый скрипт в самом верху.",
    ja = "曲名やアーティストを検索|すべての曲|お気に入り|プレイリスト|ランダム|ランダムループ|カテゴリー|準備完了|再生中|一時停止|読み込み中|エラー|再生中の曲はありません|リストから曲を選んでください|曲|すべて再生|クリア|お気に入りはまだありません。曲の星を押してください。|プレイリストは空です。曲の＋を押してください。|見つかりません。別の言葉を試してください。|お気に入りに追加しました|お気に入りから削除しました|プレイリストに追加しました|プレイリストから削除しました|プレイリストを空にしました|ダウンロードに失敗しました|再生を停止しました|ランダムループON|ランダムループOFF|壮大|美しい|ゲーム|映画・ドラマ|クラシック|エレクトロ|切ない|ミーム|季節|新着|ベスト|曲リストがありません。最初のスクリプトを一番上に貼り付けてください。",
    ko = "곡 또는 아티스트 검색|모든 곡|즐겨찾기|재생목록|랜덤|랜덤 반복|카테고리|준비됨|재생 중|일시정지|불러오는 중|오류|재생 중인 곡 없음|목록에서 곡을 선택하세요|곡|전체 재생|비우기|즐겨찾기가 없습니다. 곡의 별을 누르세요.|재생목록이 비었습니다. 곡의 +를 누르세요.|검색 결과가 없습니다. 다른 단어를 입력하세요.|즐겨찾기에 추가됨|즐겨찾기에서 삭제됨|재생목록에 추가됨|재생목록에서 삭제됨|재생목록을 비웠습니다|다운로드 실패|재생 중지됨|랜덤 반복 켜짐|랜덤 반복 꺼짐|웅장한|아름다운|게임|영화/드라마|클래식|일렉트로닉|슬픈|밈|시즌|신규|베스트|곡 목록이 없습니다. 첫 번째 스크립트를 맨 위에 붙여넣으세요.",
    ["zh-cn"] = "搜索歌曲或歌手|全部歌曲|收藏|播放列表|随机播放|随机循环|分类|就绪|播放中|已暂停|加载中|错误|当前没有播放|请从列表中选择歌曲|歌曲|全部播放|清空|还没有收藏。请点击歌曲的星标。|播放列表为空。请点击歌曲的 +。|未找到歌曲。请换个词试试。|已加入收藏|已取消收藏|已加入播放列表|已移出播放列表|播放列表已清空|下载失败|已停止播放|随机循环已开启|随机循环已关闭|史诗|优美|游戏|影视|古典|电子|伤感|梗曲|节日|最新|精选|缺少歌曲列表：请把第一个脚本粘贴到最上方。",
    ["zh-tw"] = "搜尋歌曲或歌手|全部歌曲|收藏|播放清單|隨機播放|隨機循環|分類|就緒|播放中|已暫停|載入中|錯誤|目前沒有播放|請從清單中選擇歌曲|歌曲|全部播放|清空|尚無收藏。請點歌曲的星號。|播放清單是空的。請點歌曲的 +。|找不到歌曲。請換個詞試試。|已加入收藏|已取消收藏|已加入播放清單|已移出播放清單|播放清單已清空|下載失敗|已停止播放|隨機循環已開啟|隨機循環已關閉|史詩|優美|遊戲|影視|古典|電子|感傷|迷因|節慶|最新|精選|缺少歌曲清單：請將第一個腳本貼到最上方。",
    id = "Cari lagu atau artis|Semua lagu|Favorit|Daftar putar|Acak|Putar acak terus|Kategori|Siap|Memutar|Dijeda|Memuat|Galat|Tidak ada lagu diputar|Pilih lagu dari daftar|Lagu|Putar semua|Kosongkan|Belum ada favorit. Tekan bintang pada lagu.|Daftar putar kosong. Tekan + pada lagu.|Lagu tidak ditemukan. Coba kata lain.|Ditambahkan ke favorit|Dihapus dari favorit|Ditambahkan ke daftar|Dihapus dari daftar|Daftar dikosongkan|Unduhan gagal|Pemutaran dihentikan|Putar acak aktif|Putar acak nonaktif|Epik|Indah|Gim video|Film dan TV|Klasik|Elektronik|Sedih|Meme|Musiman|Baru|Terbaik|Daftar lagu kosong: tempel skrip pertamamu di paling atas.",
    th = "ค้นหาเพลงหรือศิลปิน|เพลงทั้งหมด|รายการโปรด|เพลย์ลิสต์|สุ่ม|สุ่มวนซ้ำ|หมวดหมู่|พร้อม|กำลังเล่น|หยุดชั่วคราว|กำลังโหลด|ข้อผิดพลาด|ไม่มีเพลงที่กำลังเล่น|เลือกเพลงจากรายการ|เพลง|เล่นทั้งหมด|ล้าง|ยังไม่มีรายการโปรด กดดาวที่เพลง|เพลย์ลิสต์ว่าง กด + ที่เพลง|ไม่พบเพลง ลองคำอื่น|เพิ่มในรายการโปรดแล้ว|ลบจากรายการโปรดแล้ว|เพิ่มในเพลย์ลิสต์แล้ว|ลบจากเพลย์ลิสต์แล้ว|ล้างเพลย์ลิสต์แล้ว|ดาวน์โหลดไม่สำเร็จ|หยุดเล่นแล้ว|เปิดสุ่มวนซ้ำ|ปิดสุ่มวนซ้ำ|ยิ่งใหญ่|ไพเราะ|วิดีโอเกม|หนังและซีรีส์|คลาสสิก|อิเล็กทรอนิกส์|เศร้า|มีม|เทศกาล|ใหม่|ยอดเยี่ยม|ไม่มีรายการเพลง: วางสคริปต์แรกของคุณไว้บนสุด",
    vi = "Tìm bài hát hoặc nghệ sĩ|Tất cả bài hát|Yêu thích|Danh sách phát|Ngẫu nhiên|Lặp ngẫu nhiên|Thể loại|Sẵn sàng|Đang phát|Tạm dừng|Đang tải|Lỗi|Chưa phát bài nào|Chọn một bài trong danh sách|Bài hát|Phát tất cả|Xóa hết|Chưa có bài yêu thích. Nhấn ngôi sao.|Danh sách trống. Nhấn + ở một bài.|Không tìm thấy. Thử từ khác.|Đã thêm vào yêu thích|Đã bỏ yêu thích|Đã thêm vào danh sách|Đã xóa khỏi danh sách|Đã xóa danh sách|Tải xuống thất bại|Đã dừng phát|Bật lặp ngẫu nhiên|Tắt lặp ngẫu nhiên|Hùng tráng|Hay|Trò chơi|Phim ảnh|Cổ điển|Điện tử|Buồn|Meme|Theo mùa|Mới|Hay nhất|Thiếu danh sách: dán script đầu tiên lên đầu.",
    tr = "Şarkı veya sanatçı ara|Tüm şarkılar|Favoriler|Çalma listesi|Karışık|Rastgele döngü|Kategoriler|Hazır|Çalıyor|Duraklatıldı|Yükleniyor|Hata|Çalan şarkı yok|Listeden bir şarkı seç|Şarkılar|Tümünü çal|Temizle|Henüz favori yok. Bir şarkıdaki yıldıza bas.|Çalma listen boş. Bir şarkıda + tuşuna bas.|Şarkı bulunamadı. Başka bir kelime dene.|Favorilere eklendi|Favorilerden çıkarıldı|Listeye eklendi|Listeden çıkarıldı|Liste temizlendi|İndirme başarısız|Çalma durduruldu|Rastgele döngü açık|Rastgele döngü kapalı|Epik|Güzel|Video oyunları|Film ve dizi|Klasik|Elektronik|Hüzünlü|Mizah|Mevsimlik|Yeni|En iyiler|Liste yok: ilk betiğini en üste yapıştır.",
    pl = "Szukaj utworu lub artysty|Wszystkie utwory|Ulubione|Playlista|Losowo|Pętla losowa|Kategorie|Gotowe|Odtwarzanie|Pauza|Wczytywanie|Błąd|Nic nie gra|Wybierz utwór z listy|Utwory|Odtwórz całość|Wyczyść|Brak ulubionych. Naciśnij gwiazdkę przy utworze.|Playlista jest pusta. Naciśnij + przy utworze.|Nic nie znaleziono. Spróbuj innego słowa.|Dodano do ulubionych|Usunięto z ulubionych|Dodano do playlisty|Usunięto z playlisty|Playlista wyczyszczona|Pobieranie nieudane|Odtwarzanie zatrzymane|Pętla losowa włączona|Pętla losowa wyłączona|Epickie|Piękne|Gry wideo|Filmy i seriale|Klasyka|Elektroniczne|Smutne|Memy|Sezonowe|Nowości|Najlepsze|Brak listy: wklej pierwszy skrypt na samej górze.",
    ar = "ابحث عن أغنية أو فنان|كل الأغاني|المفضلة|قائمة التشغيل|عشوائي|تكرار عشوائي|الفئات|جاهز|قيد التشغيل|متوقف مؤقتًا|جارٍ التحميل|خطأ|لا توجد أغنية قيد التشغيل|اختر أغنية من القائمة|الأغاني|تشغيل الكل|مسح|لا توجد مفضلات بعد. اضغط على نجمة أغنية.|قائمتك فارغة. اضغط + على أغنية.|لم يتم العثور على شيء. جرّب كلمة أخرى.|أضيفت إلى المفضلة|أزيلت من المفضلة|أضيفت إلى القائمة|أزيلت من القائمة|تم مسح القائمة|فشل التنزيل|تم إيقاف التشغيل|التكرار العشوائي مفعّل|التكرار العشوائي متوقف|ملحمية|جميلة|ألعاب الفيديو|أفلام ومسلسلات|كلاسيكية|إلكترونية|حزينة|ميمز|موسمية|جديد|الأفضل|قائمة الأغاني مفقودة: الصق السكربت الأول في الأعلى.",
}

local TXT = {}
do
    local locale = "en"
    pcall(function()
        locale = string.lower(Players.LocalPlayer.LocaleId)
    end)
    local code = string.sub(locale, 1, 2)
    if code == "zh" then
        code = (locale:find("tw") or locale:find("hk") or locale:find("hant")) and "zh-tw" or "zh-cn"
    end
    local function decouper(s)
        local t = {}
        for mot in string.gmatch(s, "[^|]+") do
            t[#t + 1] = mot
        end
        return t
    end
    local choisi, anglais = decouper(LANGUES[code] or LANGUES.en), decouper(LANGUES.en)
    for i, cle in ipairs(ORDRE) do
        TXT[cle] = choisi[i] or anglais[i]
    end
end

do
    local cles = { "listen", "learn", "press", "nextKeys", "good", "errors", "skip", "restart", "done" }
    local t = {
        en = "Listen|Learn|Press|Next|Good!|Mistakes|Skip|Restart|Song finished",
        fr = "Écoute|Apprentissage|Appuie sur|Ensuite|Bien !|Erreurs|Passer|Recommencer|Morceau terminé",
        es = "Escuchar|Aprender|Pulsa|Después|¡Bien!|Errores|Saltar|Reiniciar|Canción terminada",
        pt = "Ouvir|Aprender|Aperte|Depois|Boa!|Erros|Pular|Recomeçar|Música concluída",
        de = "Anhören|Lernen|Drücke|Danach|Gut!|Fehler|Überspringen|Neu starten|Titel beendet",
        it = "Ascolta|Impara|Premi|Poi|Bene!|Errori|Salta|Ricomincia|Brano finito",
        ru = "Слушать|Учиться|Нажмите|Далее|Верно!|Ошибки|Пропустить|Заново|Песня пройдена",
        ja = "鑑賞|練習|押すキー|次|いいね！|ミス|スキップ|最初から|曲が終わりました",
        ko = "듣기|배우기|누르세요|다음|좋아요!|실수|건너뛰기|다시 시작|곡 완료",
        ["zh-cn"] = "聆听|学习|请按|接下来|很好！|错误|跳过|重新开始|歌曲完成",
        ["zh-tw"] = "聆聽|學習|請按|接下來|很好！|錯誤|略過|重新開始|歌曲完成",
        id = "Dengar|Belajar|Tekan|Berikutnya|Bagus!|Salah|Lewati|Ulangi|Lagu selesai",
        th = "ฟัง|ฝึกเล่น|กด|ถัดไป|ดีมาก!|ผิด|ข้าม|เริ่มใหม่|จบเพลงแล้ว",
        vi = "Nghe|Học|Nhấn|Tiếp theo|Tốt!|Lỗi|Bỏ qua|Chơi lại|Hết bài",
        tr = "Dinle|Öğren|Bas|Sırada|Güzel!|Hatalar|Atla|Yeniden başla|Şarkı bitti",
        pl = "Słuchaj|Nauka|Naciśnij|Następnie|Dobrze!|Błędy|Pomiń|Od nowa|Utwór ukończony",
        ar = "استماع|تعلّم|اضغط|التالي|أحسنت!|الأخطاء|تخطي|إعادة|انتهت الأغنية",
    }
    local locale = "en"
    pcall(function() locale = string.lower(Players.LocalPlayer.LocaleId) end)
    local code = string.sub(locale, 1, 2)
    if code == "zh" then
        code = (locale:find("tw") or locale:find("hk") or locale:find("hant")) and "zh-tw" or "zh-cn"
    end
    local i = 0
    for mot in string.gmatch(t[code] or t.en, "[^|]+") do
        i = i + 1
        TXT[cles[i]] = mot
    end
end

do
    local cles = { "settings", "muteAll", "muteOthers", "showStats" }
    local t = {
        en = "Settings|Mute all sounds (for me)|Mute other pianos|Show FPS and ping",
        fr = "Paramètres|Couper tous les sons (pour moi)|Couper les autres pianos|Afficher FPS et ping",
        es = "Ajustes|Silenciar todo (para mí)|Silenciar otros pianos|Mostrar FPS y ping",
        pt = "Ajustes|Silenciar tudo (para mim)|Silenciar outros pianos|Mostrar FPS e ping",
        de = "Einstellungen|Alle Töne stumm (für mich)|Andere Klaviere stumm|FPS und Ping anzeigen",
        it = "Impostazioni|Disattiva tutti i suoni (per me)|Silenzia gli altri piani|Mostra FPS e ping",
        ru = "Настройки|Выключить все звуки (у меня)|Заглушить чужие пианино|Показывать FPS и пинг",
        ja = "設定|すべての音を消す（自分のみ）|他のピアノを消す|FPSとPingを表示",
        ko = "설정|모든 소리 끄기 (나만)|다른 피아노 끄기|FPS와 핑 표시",
        ["zh-cn"] = "设置|关闭所有声音（仅自己）|屏蔽其他钢琴|显示 FPS 和延迟",
        ["zh-tw"] = "設定|關閉所有聲音（僅自己）|靜音其他鋼琴|顯示 FPS 和延遲",
        id = "Pengaturan|Matikan semua suara (untukku)|Bisukan piano lain|Tampilkan FPS dan ping",
        th = "ตั้งค่า|ปิดเสียงทั้งหมด (เฉพาะฉัน)|ปิดเสียงเปียโนคนอื่น|แสดง FPS และปิง",
        vi = "Cài đặt|Tắt mọi âm thanh (phía tôi)|Tắt đàn của người khác|Hiện FPS và ping",
        tr = "Ayarlar|Tüm sesleri kapat (bende)|Diğer piyanoları kapat|FPS ve ping göster",
        pl = "Ustawienia|Wycisz wszystko (u mnie)|Wycisz inne pianina|Pokaż FPS i ping",
        ar = "الإعدادات|كتم كل الأصوات (لي فقط)|كتم البيانو الآخر|إظهار FPS والبينغ",
    }
    local locale = "en"
    pcall(function() locale = string.lower(Players.LocalPlayer.LocaleId) end)
    local code = string.sub(locale, 1, 2)
    if code == "zh" then
        code = (locale:find("tw") or locale:find("hk") or locale:find("hant")) and "zh-tw" or "zh-cn"
    end
    local i = 0
    for mot in string.gmatch(t[code] or t.en, "[^|]+") do
        i = i + 1
        TXT[cles[i]] = mot
    end
end

---------------------------------------------------------------- Style
local C = {
    fond = Color3.fromRGB(26, 25, 23),
    panneau = Color3.fromRGB(34, 32, 29),
    survol = Color3.fromRGB(44, 41, 37),
    trait = Color3.fromRGB(56, 52, 46),
    ivoire = Color3.fromRGB(237, 232, 220),
    gris = Color3.fromRGB(154, 147, 133),
    laiton = Color3.fromRGB(205, 164, 88),
    rouge = Color3.fromRGB(212, 101, 87),
    ebene = Color3.fromRGB(16, 15, 14),
    vert = Color3.fromRGB(111, 184, 116),
    suivant = Color3.fromRGB(122, 104, 72),
}
local F_TITRE, F_FORT, F_TEXTE = Enum.Font.GothamBold, Enum.Font.GothamMedium, Enum.Font.Gotham
local H_LIGNE, LOT = 46, 40

local function creer(classe, parent, props)
    local o = Instance.new(classe)
    for k, v in pairs(props or {}) do
        o[k] = v
    end
    o.Parent = parent
    return o
end

local function coin(o, r)
    creer("UICorner", o, { CornerRadius = UDim.new(0, r or 6) })
end

local function cadre(parent, x, y, w, h, couleur, props)
    local p = { Position = UDim2.new(0, x, 0, y), Size = UDim2.new(0, w, 0, h), BorderSizePixel = 0 }
    if couleur then
        p.BackgroundColor3 = couleur
    else
        p.BackgroundTransparency = 1
    end
    for k, v in pairs(props or {}) do
        p[k] = v
    end
    return creer("Frame", parent, p)
end

local function texte(parent, x, y, w, h, contenu, taille, couleur, police, props)
    local p = {
        Position = UDim2.new(0, x, 0, y), Size = UDim2.new(0, w, 0, h), BackgroundTransparency = 1,
        Text = contenu, TextSize = taille, TextColor3 = couleur or C.ivoire, Font = police or F_TEXTE,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
    }
    for k, v in pairs(props or {}) do
        p[k] = v
    end
    return creer("TextLabel", parent, p)
end

local function bouton(parent, x, y, w, h, contenu, taille, fond, clic)
    local b = creer("TextButton", parent, {
        Position = UDim2.new(0, x, 0, y), Size = UDim2.new(0, w, 0, h), BorderSizePixel = 0,
        Text = contenu, TextSize = taille, TextColor3 = C.ivoire, Font = F_FORT, AutoButtonColor = false,
        BackgroundColor3 = fond or C.survol, BackgroundTransparency = fond and 0 or 1,
    })
    coin(b)
    if not fond then
        b.MouseEnter:Connect(function() b.BackgroundTransparency = 0 end)
        b.MouseLeave:Connect(function() b.BackgroundTransparency = 1 end)
    end
    if clic then
        b.MouseButton1Click:Connect(clic)
    end
    return b
end

local function icone(parent, x, y, taille)
    local carre = cadre(parent, x, y, taille, taille, C.laiton)
    coin(carre, 8)
    local id = tostring(ICON_ID):match("%d+")
    if id then
        carre.BackgroundTransparency = 1
        coin(creer("ImageLabel", carre, {
            Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Crop,
            Image = "rbxthumb://type=Asset&id=" .. id .. "&w=420&h=420",
        }), 8)
    else
        texte(carre, 0, 0, taille, taille, "Z", taille * 0.6, C.ebene, F_TITRE,
            { TextXAlignment = Enum.TextXAlignment.Center })
    end
    return carre
end

---------------------------------------------------------------- Fichiers
local function telecharger(url)
    local ok, res = pcall(function() return game:HttpGet(url, true) end)
    if ok and type(res) == "string" then
        return res
    end
    ok, res = pcall(function() return game:HttpGet(url) end)
    if ok and type(res) == "string" then
        return res
    end
    return nil
end

local function lire(chemin)
    if type(readfile) ~= "function" then
        return nil
    end
    local ok, res = pcall(readfile, chemin)
    if ok and type(res) == "string" then
        return res
    end
    return nil
end

---------------------------------------------------------------- Catalogue
-- Entrées retirées : contenu lié au nazisme
local EXCLUS = { HH = true, ERIKA = true }
local MOTS_CLES_CORRIGES = { THICK_OF_IT = { "ksi", "popular" } }

local NOMS_CAT = {
    best = TXT.best, peak = "Peak", epic = TXT.epic, beautiful = TXT.beautiful,
    ["video games"] = TXT.games, ["movies/tv"] = TXT.movies, ["anime/jpop"] = "Anime / J-pop",
    ["pop/hiphop"] = "Pop / Hip-hop", classical = TXT.classical, electronic = TXT.electronic,
    sad = TXT.sad, memes = TXT.memes, rock = "Rock", undertale = "Undertale", deltarune = "Deltarune",
    minecraft = "Minecraft", nintendo = "Nintendo", ["geometry dash"] = "Geometry Dash",
    ["phonk/funk"] = "Phonk / Funk", ["creepy/weirdcore"] = "Creepy / Weirdcore",
    seasonal = TXT.seasonal, new = TXT.new, omori = "Omori", ddlc = "DDLC",
}
local ORDRE_CAT = {
    "best", "peak", "epic", "beautiful", "video games", "movies/tv", "memes", "classical", "pop/hiphop",
    "anime/jpop", "sad", "seasonal", "electronic", "phonk/funk", "rock", "creepy/weirdcore", "undertale",
    "deltarune", "minecraft", "nintendo", "geometry dash", "omori", "ddlc", "new",
}

local function chargerCatalogue()
    local ok, ancien = pcall(ANCIEN_SCRIPT)
    if ok and type(ancien) == "table" then
        return ancien.Katalog
    end
    return nil
end

local function preparer(brut)
    local liste, parId, compte = {}, {}, {}
    for _, r in ipairs(brut or {}) do
        if not EXCLUS[r.f] and not parId[r.f] then
            local s = { id = r.f, nom = r.n, tempo = r.b or 120, mots = MOTS_CLES_CORRIGES[r.f] or r.a or {}, cats = {}, estCat = {} }
            for _, cat in ipairs(r.c or {}) do
                if not s.estCat[cat] then
                    s.estCat[cat] = true
                    s.cats[#s.cats + 1] = cat
                    compte[cat] = (compte[cat] or 0) + 1
                end
            end
            s.recherche = string.lower(s.nom .. " " .. table.concat(s.mots, " ") .. " " .. table.concat(s.cats, " "))
            liste[#liste + 1] = s
            parId[s.id] = s
        end
    end
    table.sort(liste, function(a, b) return string.lower(a.nom) < string.lower(b.nom) end)
    local cats = {}
    for _, cle in ipairs(ORDRE_CAT) do
        if compte[cle] then
            cats[#cats + 1] = { cle = cle, nom = NOMS_CAT[cle], n = compte[cle] }
        end
    end
    return liste, parId, cats
end

---------------------------------------------------------------- Partitions
local function lirePartition(src)
    if type(src) ~= "string" then
        return nil
    end
    src = src:gsub("%-%-%[%[.-%]%]", "")
    local pas, temps, notes = {}, 0, 0
    for ligne in (src .. "\n"):gmatch("([^\n]*)\n") do
        local i = 1
        while true do
            local debut, ouvre, nom = ligne:find("([%a_][%w_]*)%s*%(", i)
            if not debut then
                break
            end
            if ligne:sub(i, debut - 1):find("%-%-") then
                break -- le reste de la ligne est un commentaire
            end
            -- chercher la parenthèse fermante, en ignorant les guillemets
            local profondeur, guillemet, j = 0, nil, ouvre
            while j <= #ligne do
                local ch = ligne:sub(j, j)
                if guillemet then
                    if ch == "\\" then
                        j = j + 1
                    elseif ch == guillemet then
                        guillemet = nil
                    end
                elseif ch == '"' or ch == "'" then
                    guillemet = ch
                elseif ch == "(" then
                    profondeur = profondeur + 1
                elseif ch == ")" then
                    profondeur = profondeur - 1
                    if profondeur == 0 then
                        break
                    end
                end
                j = j + 1
            end
            if j > #ligne then
                break
            end
            local args = ligne:sub(ouvre + 1, j - 1)
            if nom == "keypress" then
                local q = args:match("^%s*([\"'])")
                if q then
                    local touches, k = {}, args:find(q, 1, true) + 1
                    while k <= #args do
                        local ch = args:sub(k, k)
                        if ch == "\\" then
                            k = k + 1
                            ch = args:sub(k, k)
                        elseif ch == q then
                            break
                        end
                        touches[#touches + 1] = ch
                        k = k + 1
                    end
                    local duree = tonumber(args:sub(k + 1):match("^%s*,%s*([%d%.]+)") or "")
                    if #touches > 0 then
                        pas[#pas + 1] = { t = "k", touches = table.concat(touches), duree = duree, s = temps }
                        notes = notes + 1
                    end
                end
            elseif nom == "rest" then
                local n = tonumber(args:match("^%s*([%d%.]+)") or "")
                if n and n > 0 then
                    pas[#pas + 1] = { t = "r", duree = n, s = temps }
                    temps = temps + n
                end
            elseif nom == "pedalDown" then
                pas[#pas + 1] = { t = "pd", s = temps }
            elseif nom == "pedalUp" then
                pas[#pas + 1] = { t = "pu", s = temps }
            end
            i = j + 1
        end
    end
    if notes == 0 then
        return nil
    end
    return { pas = pas, total = temps }
end
ZNRXHB.PartiturLesen = lirePartition

---------------------------------------------------------------- Clavier virtuel
local BLANCHES = "1234567890qwertyuiopasdfghjklzxcvbnm"
local NOIRES = "!@$%^*(QWETYIOPSDGHJLZCVB"

local TOUCHES = {}
do
    local chiffres = { "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Zero" }
    local hauts = "!@#$%^&*()"
    for i = 1, 10 do
        local bas = tostring(i % 10)
        TOUCHES[bas] = { TK[chiffres[i]], false }
        TOUCHES[hauts:sub(i, i)] = { TK[chiffres[i]], true }
    end
    for i = 0, 25 do
        local maj = string.char(65 + i)
        TOUCHES[string.lower(maj)] = { TK[maj], false }
        TOUCHES[maj] = { TK[maj], true }
    end
    local autres = {
        { "-", "_", "Minus" }, { "=", "+", "Equals" }, { "`", "~", "Backquote" }, { "[", "{", "LeftBracket" },
        { "]", "}", "RightBracket" }, { "\\", "|", "BackSlash" }, { ";", ":", "Semicolon" }, { "'", '"', "Quote" },
        { ",", "<", "Comma" }, { ".", ">", "Period" }, { "/", "?", "Slash" },
    }
    for _, a in ipairs(autres) do
        TOUCHES[a[1]] = { TK[a[3]], false }
        TOUCHES[a[2]] = { TK[a[3]], true }
    end
end

local function envoyer(appui, code)
    pcall(function()
        VirtualInput:SendKeyEvent(appui, code, false, game)
    end)
end

local function separer(chaine)
    local t, i = {}, 1
    while i <= #chaine do
        local prefixe = string.lower(chaine:sub(i, i + 4))
        if prefixe == "ctrl+" or prefixe == "caps+" then
            local ch = chaine:sub(i + 5, i + 5)
            if ch ~= "" then
                t[#t + 1] = { c = ch, ctrl = prefixe == "ctrl+" }
            end
            i = i + 6
        else
            t[#t + 1] = { c = chaine:sub(i, i), ctrl = false }
            i = i + 1
        end
    end
    return t
end

function ZNRXHB:_allumer(car, actif)
    local t = self.piano and self.piano[car]
    if t then
        t.cadre.BackgroundColor3 = actif and C.laiton or t.couleur
    end
end

function ZNRXHB:_relacher(code)
    local e = self.enfoncees[code]
    if not e then
        return
    end
    self.enfoncees[code] = nil
    envoyer(false, code)
    if e.car then
        self:_allumer(e.car, false)
    end
end

function ZNRXHB:_toutRelacher()
    local codes = {}
    for code in pairs(self.enfoncees) do
        codes[#codes + 1] = code
    end
    for _, code in ipairs(codes) do
        self:_relacher(code)
    end
end

function ZNRXHB:_jouerNote(etape, essai)
    -- pas de touches envoyées pendant que le joueur écrit (recherche, chat)
    if UserInput:GetFocusedTextBox() then
        return
    end
    for _, n in ipairs(separer(etape.touches)) do
        local def = TOUCHES[n.c]
        if def then
            local code, maj = def[1], def[2]
            self:_relacher(code) -- permet de rejouer une note encore tenue
            if n.ctrl then envoyer(true, TK.LeftControl) end
            if maj then envoyer(true, TK.LeftShift) end
            envoyer(true, code)
            -- Maj et Ctrl relâchés tout de suite pour ne pas altérer les notes suivantes
            if maj then envoyer(false, TK.LeftShift) end
            if n.ctrl then envoyer(false, TK.LeftControl) end

            local jeton = {}
            self.enfoncees[code] = { jeton = jeton, car = n.c }
            self:_allumer(n.c, true)
            local duree = 0.03
            if etape.duree then
                duree = math.max(0.03, etape.duree * 60 / self.tempo * (0.55 + math.random() * 0.3))
            end
            task.delay(duree, function()
                local e = self.enfoncees[code]
                if e and e.jeton == jeton and self.essai == essai then
                    self:_relacher(code)
                end
            end)
        end
    end
end

---------------------------------------------------------------- Apprentissage
-- KeyCode = position physique de la touche : fonctionne aussi en AZERTY
local INVERSE = {}
for car, def in pairs(TOUCHES) do
    INVERSE[def[1]] = INVERSE[def[1]] or {}
    INVERSE[def[1]][def[2]] = car
end

local function nomTouche(car)
    local def = TOUCHES[car]
    local ok, nom = pcall(function() return UserInput:GetStringForKeyCode(def[1]) end)
    if not ok or type(nom) ~= "string" or nom == "" then
        nom = car
    end
    return (def[2] and "⇧ " or "") .. string.upper(nom)
end

local function regrouper(pas)
    local groupes, g, vus = {}, nil, {}
    for _, e in ipairs(pas) do
        if e.t == "k" then
            for _, n in ipairs(separer(e.touches)) do
                if TOUCHES[n.c] then
                    if not g or g.s ~= e.s then
                        g, vus = { s = e.s, notes = {} }, {}
                        groupes[#groupes + 1] = g
                    end
                    if not vus[n.c] then
                        vus[n.c] = true
                        g.notes[#g.notes + 1] = { c = n.c, ctrl = n.ctrl }
                    end
                end
            end
        end
    end
    return groupes
end

function ZNRXHB:_peindre(car, couleur)
    local t = self.piano[car]
    if t then
        t.cadre.BackgroundColor3 = couleur or t.couleur
        t.nom.Text = couleur and nomTouche(car) or ""
    end
end

function ZNRXHB:_nettoyerPiano()
    for car in pairs(self.piano) do
        self:_peindre(car, nil)
    end
end

-- couleur d'une touche selon l'exercice en cours
function ZNRXHB:_couleurExercice(car)
    local g = self.groupes and self.groupes[self.iGroupe]
    if g then
        for _, n in ipairs(g.notes) do
            if n.c == car then
                return n.quand and C.vert or C.laiton
            end
        end
        local apres = self.groupes[self.iGroupe + 1]
        if apres then
            for _, n in ipairs(apres.notes) do
                if n.c == car then
                    return C.suivant
                end
            end
        end
    end
    return nil
end

function ZNRXHB:_rafraichirExercice()
    for car in pairs(self.piano) do
        self:_peindre(car, self:_couleurExercice(car))
    end
    for _, enfant in ipairs(self.cases:GetChildren()) do
        enfant:Destroy()
    end
    self.scoreBien.Text = TXT.good .. "  " .. self.bien
    self.scoreErreur.Text = TXT.errors .. "  " .. self.erreurs

    local g = self.groupes[self.iGroupe]
    if not g then
        local total = self.bien + self.erreurs
        self.consigne.Text = TXT.done
        self.ensuite.Text = total > 0 and (math.floor(self.bien / total * 100 + 0.5) .. " %") or ""
        return
    end
    self.consigne.Text = TXT.press
    local nb = #g.notes
    local largeur = math.min(92, math.floor((470 - (nb - 1) * 8) / nb))
    local x = (470 - (nb * largeur + (nb - 1) * 8)) / 2
    for _, n in ipairs(g.notes) do
        local case = cadre(self.cases, x, 0, largeur, 74, n.quand and C.vert or C.survol)
        coin(case, 8)
        creer("UIStroke", case, { Color = n.quand and C.vert or C.laiton, Thickness = 2 })
        texte(case, 0, 0, largeur, 74, (n.ctrl and "Ctrl " or "") .. nomTouche(n.c), nb > 6 and 16 or 24,
            n.quand and C.ebene or C.ivoire, F_TITRE, { TextXAlignment = Enum.TextXAlignment.Center })
        x = x + largeur + 8
    end
    local morceaux = {}
    for i = self.iGroupe + 1, math.min(#self.groupes, self.iGroupe + 5) do
        local noms = {}
        for _, n in ipairs(self.groupes[i].notes) do
            noms[#noms + 1] = nomTouche(n.c)
        end
        morceaux[#morceaux + 1] = table.concat(noms, " + ")
    end
    self.ensuite.Text = #morceaux > 0 and (TXT.nextKeys .. " :  " .. table.concat(morceaux, "     ")) or ""
end

function ZNRXHB:_allerGroupe(i)
    for _, g in ipairs(self.groupes) do
        for _, n in ipairs(g.notes) do
            n.quand = nil
        end
    end
    self.iGroupe = i
    local g = self.groupes[i]
    self.position = g and g.s or self.data.total
    self:_progression()
    self:_rafraichirExercice()
end

function ZNRXHB:_apprendre()
    self.groupes = regrouper(self.data.pas)
    self.bien, self.erreurs = 0, 0
    self.panneau.Visible = true
    self.titreExercice.Text = self.courant.nom
    self.retour.Text = ""
    self:_allerGroupe(1)
end

function ZNRXHB:_appui(car)
    if self.mode ~= "learn" or not self.enLecture then
        return
    end
    local g = self.groupes and self.groupes[self.iGroupe]
    if not g then
        return
    end
    local trouve
    for _, n in ipairs(g.notes) do
        if n.c == car then
            trouve = n
        end
    end
    local essai = self.essai
    if not trouve then
        self.erreurs = self.erreurs + 1
        self.scoreErreur.Text = TXT.errors .. "  " .. self.erreurs
        self.retour.Text = ""
        self:_peindre(car, C.rouge)
        task.delay(0.25, function()
            if not self.mort and self.essai == essai then
                self:_peindre(car, self:_couleurExercice(car))
            end
        end)
        return
    end
    trouve.quand = os.clock()

    -- accord : les touches doivent être tenues ensemble ou enchaînées rapidement
    local complet = true
    for _, n in ipairs(g.notes) do
        if n.quand and os.clock() - n.quand > 0.8
            and not UserInput:IsKeyDown(TOUCHES[n.c][1]) then
            n.quand = nil
        end
        if not n.quand then
            complet = false
        end
    end
    if not complet then
        self:_rafraichirExercice()
        return
    end

    self.bien = self.bien + 1
    self.retour.Text = TXT.good
    local joues = g.notes
    self:_allerGroupe(self.iGroupe + 1)
    for _, n in ipairs(joues) do
        self:_peindre(n.c, C.vert)
    end
    task.delay(0.18, function()
        if not self.mort and self.essai == essai then
            for _, n in ipairs(joues) do
                self:_peindre(n.c, self:_couleurExercice(n.c))
            end
        end
    end)
end

function ZNRXHB:ModeSetzen(mode)
    if self.mode == mode or (mode == "learn" and not UserInput.KeyboardEnabled) then
        return
    end
    local relancer = (self.enLecture or self.charge) and self.courant
    local file, boucle = self.file, self.boucleAlea
    self:_interrompre()
    self.mode, self.position = mode, 0
    self:_modeAffiche()
    self:_etat()
    self:_progression()
    if relancer then
        self.file, self.boucleAlea = file, boucle
        self:Abspielen(relancer, true)
    end
end

function ZNRXHB:_modeAffiche()
    for mode, b in pairs(self.boutonsMode) do
        local actif = mode == self.mode
        b.BackgroundColor3 = actif and C.laiton or C.survol
        b.TextColor3 = actif and C.ebene or C.ivoire
    end
end

---------------------------------------------------------------- Lecture
function ZNRXHB:_tempoDe(s)
    return self.tempos[s.id] or s.tempo
end

function ZNRXHB:_interrompre()
    self.essai = self.essai + 1
    self.enLecture, self.enPause, self.charge = false, false, false
    self:_toutRelacher()
    if self.groupes then
        self.groupes = nil
        self.panneau.Visible = false
        self:_nettoyerPiano()
    end
end

function ZNRXHB:_boucle(depart)
    local essai, data = self.essai, self.data
    local temps = data.pas[depart] and data.pas[depart].s or 0
    local reserve, dernier = 0, os.clock()
    for i = depart, #data.pas do
        while self.enPause and self.essai == essai do
            RunService.Heartbeat:Wait()
            dernier = os.clock()
        end
        if self.essai ~= essai then
            return
        end
        local e = data.pas[i]
        if e.t == "k" then
            self:_jouerNote(e, essai)
        elseif e.t == "pd" then
            envoyer(true, TK.Space)
            self.enfoncees[TK.Space] = { jeton = {} }
        elseif e.t == "pu" then
            self:_relacher(TK.Space)
        else
            while reserve < e.duree do
                RunService.Heartbeat:Wait()
                if self.essai ~= essai then
                    return
                end
                local maintenant = os.clock()
                if not self.enPause then
                    reserve = reserve + (maintenant - dernier) * self.tempo / 60
                    self.position = temps + math.min(reserve, e.duree)
                    self:_progression()
                end
                dernier = maintenant
            end
            -- le surplus est conservé : le morceau ne ralentit plus
            reserve = math.min(reserve - e.duree, 0.25)
            temps = temps + e.duree
        end
    end
    if self.essai == essai then
        self:_fin(essai)
    end
end

function ZNRXHB:_fin(essai)
    self.enLecture, self.position = false, 0
    self:_toutRelacher()
    self:_etat()
    self:_progression()
    task.delay(0.65, function()
        if self.mort or self.essai ~= essai then
            return
        end
        if self.boucleAlea then
            self:ZufallAbspielen(true)
        elseif self.file then
            self.indexFile = self.indexFile % #self.file + 1
            self:Abspielen(self.file[self.indexFile], true)
        end
    end)
end

function ZNRXHB:Abspielen(s, automatique)
    if type(s) == "string" then
        s = self.parId[s]
    end
    if self.mort or not s then
        return
    end
    if not automatique then
        self.file = nil -- un choix manuel quitte la playlist en cours
    end
    self:_interrompre()
    local essai = self.essai
    self.courant, self.tempo, self.position = s, self:_tempoDe(s), 0
    self.data, self.erreur, self.charge = nil, false, true
    self:_etat()
    self:_progression()

    task.spawn(function()
        local data = self.cache[s.id]
        if not data and self.base ~= "" then
            data = lirePartition(telecharger(self.base .. s.id))
        end
        if self.essai ~= essai then
            return
        end
        self.charge = false
        if not data then
            self.erreur = true
            self:_etat()
            self:Hinweis(TXT.dlFail .. " : " .. s.nom, C.rouge)
            return
        end
        self.cache[s.id] = data
        self.data, self.enLecture = data, true
        self:_etat()
        self:_progression()
        if self.mode == "learn" then
            self:_apprendre()
        else
            self:_boucle(1)
        end
    end)
end

function ZNRXHB:Stopp()
    self:_interrompre()
    self.boucleAlea, self.file, self.position, self.erreur = false, nil, 0, false
    self:_etat()
    self:_progression()
    self:_navigation()
    self:Hinweis(TXT.stopped)
end

function ZNRXHB:PauseUmschalten()
    if self.enLecture and self.mode == "auto" then
        self.enPause = not self.enPause
        if self.enPause then
            self:_toutRelacher()
        end
        self:_etat()
    end
end

function ZNRXHB:ZufallAbspielen(automatique)
    local l = self:_selection()
    if #l == 0 then
        l = self.liste
    end
    if #l == 0 then
        return
    end
    local i = math.random(#l)
    if #l > 1 and l[i] == self.courant then
        i = i % #l + 1
    end
    self:Abspielen(l[i], automatique)
end

function ZNRXHB:ZufallSchleifeUmschalten()
    self.boucleAlea = not self.boucleAlea
    self.file = nil
    self:Hinweis(self.boucleAlea and TXT.loopOn or TXT.loopOff, C.laiton)
    self:_navigation()
    if self.boucleAlea and not self.enLecture and not self.charge then
        self:ZufallAbspielen(true)
    end
end

function ZNRXHB:_allerA(fraction)
    local d = self.data
    if not (self.enLecture and d and d.total > 0) then
        return
    end
    local cible = math.clamp(fraction, 0, 1) * d.total
    if self.mode == "learn" then
        for i, g in ipairs(self.groupes) do
            if g.s >= cible then
                self:_allerGroupe(i)
                break
            end
        end
        return
    end
    local index = #d.pas
    for i, e in ipairs(d.pas) do
        if e.s >= cible then
            index = i
            break
        end
    end
    local pause = self.enPause
    self:_interrompre()
    self.enLecture, self.enPause, self.position = true, pause, d.pas[index].s
    self:_etat()
    self:_progression()
    task.spawn(function()
        self:_boucle(index)
    end)
end

---------------------------------------------------------------- Favoris et playlist
function ZNRXHB:FavoritUmschalten(s)
    local ajout = not self.favoris[s.id]
    self.favoris[s.id] = ajout or nil
    if type(writefile) == "function" then
        local ids = {}
        for id in pairs(self.favoris) do
            ids[#ids + 1] = id
        end
        pcall(writefile, self.fichierFav, table.concat(ids, "\n"))
    end
    self:Hinweis(ajout and TXT.favAdd or TXT.favDel, C.laiton)
    self:ListeZeichnen(true)
    self:_navigation()
end

function ZNRXHB:ListeUmschalten(s)
    local i = table.find(self.playlist, s.id)
    if i then
        table.remove(self.playlist, i)
        local j = self.file and table.find(self.file, s)
        if j then
            table.remove(self.file, j)
            if j <= self.indexFile then self.indexFile = self.indexFile - 1 end
            if #self.file == 0 then self.file = nil end
        end
    else
        self.playlist[#self.playlist + 1] = s.id
    end
    self:Hinweis(i and TXT.listDel or TXT.listAdd, C.laiton)
    self:ListeZeichnen(true)
    self:_navigation()
end

function ZNRXHB:ListeAbspielen(melanger)
    local file = {}
    for _, id in ipairs(self.playlist) do
        file[#file + 1] = self.parId[id]
    end
    if #file == 0 then
        return
    end
    if melanger then
        for i = #file, 2, -1 do
            local j = math.random(i)
            file[i], file[j] = file[j], file[i]
        end
    end
    self.boucleAlea, self.file, self.indexFile = false, file, 1
    self:_navigation()
    self:Abspielen(file[1], true)
end

---------------------------------------------------------------- Liste affichée
function ZNRXHB:_selection()
    local q = string.lower(self.filtre)
    local source = self.liste
    if self.vue == "playlist" then
        source = {}
        for _, id in ipairs(self.playlist) do
            source[#source + 1] = self.parId[id]
        end
    end
    local res = {}
    for _, s in ipairs(source) do
        local garde = self.vue == "all" or self.vue == "playlist"
            or (self.vue == "fav" and self.favoris[s.id])
            or (self.vue == "cat" and s.estCat[self.cat])
        if garde and (q == "" or s.recherche:find(q, 1, true)) then
            res[#res + 1] = s
        end
    end
    return res
end

function ZNRXHB:_marquer(ligne)
    local actif = self.courant == ligne.son
    ligne.titre.TextColor3 = actif and C.laiton or C.ivoire
    ligne.repere.Visible = actif
end

function ZNRXHB:_ligne(s, i)
    local l = bouton(self.zone, 0, (i - 1) * H_LIGNE, 486, H_LIGNE - 2, "", 1, nil, function()
        self:Abspielen(s)
    end)
    local repere = cadre(l, 0, 10, 3, H_LIGNE - 22, C.laiton)
    local titre = texte(l, 14, 6, 310, 17, s.nom, 14, C.ivoire, F_FORT)
    local infos = {}
    for k = 1, math.min(2, #s.cats) do
        infos[k] = NOMS_CAT[s.cats[k]] or s.cats[k]
    end
    texte(l, 14, 24, 310, 14, table.concat(infos, ", "), 11, C.gris)
    texte(l, 330, 0, 70, H_LIGNE - 2, s.tempo .. " BPM", 11, C.gris, F_TEXTE, { TextXAlignment = Enum.TextXAlignment.Right })
    local fav = bouton(l, 412, 7, 30, 30, self.favoris[s.id] and "★" or "☆", 18, nil, function()
        self:FavoritUmschalten(s)
    end)
    fav.TextColor3 = self.favoris[s.id] and C.laiton or C.gris
    local dedans = table.find(self.playlist, s.id) ~= nil
    local plus = bouton(l, 448, 7, 30, 30, dedans and "✓" or "+", 18, nil, function()
        self:ListeUmschalten(s)
    end)
    plus.TextColor3 = dedans and C.laiton or C.gris
    local ligne = { son = s, titre = titre, repere = repere }
    self.lignes[#self.lignes + 1] = ligne
    self:_marquer(ligne)
end

function ZNRXHB:_charger()
    local debut = #self.lignes + 1
    for i = debut, math.min(#self.resultats, debut + LOT - 1) do
        self:_ligne(self.resultats[i], i)
    end
end

function ZNRXHB:ListeZeichnen(garderPosition)
    if self.mort then
        return
    end
    local position = self.zone.CanvasPosition
    local dejaChargees = #self.lignes
    for _, enfant in ipairs(self.zone:GetChildren()) do
        enfant:Destroy()
    end
    self.lignes = {}
    self.resultats = self:_selection()
    local n = #self.resultats

    local titre = TXT.all
    if self.vue == "fav" then
        titre = TXT.fav
    elseif self.vue == "playlist" then
        titre = TXT.playlist
    elseif self.vue == "cat" then
        titre = NOMS_CAT[self.cat]
    end
    self.titreVue.Text = titre
    self.compteur.Text = TXT.songs .. " : " .. n
    self.outils.Visible = self.vue == "playlist" and #self.playlist > 0
    self.compteur.Visible = not self.outils.Visible
    self.zone.CanvasSize = UDim2.new(0, 0, 0, n * H_LIGNE)

    if n == 0 then
        local msg = TXT.emptySearch
        if #self.liste == 0 then
            msg = TXT.noCatalog
        elseif self.vue == "fav" and self.filtre == "" then
            msg = TXT.emptyFav
        elseif self.vue == "playlist" and self.filtre == "" then
            msg = TXT.emptyList
        end
        texte(self.zone, 30, 40, 426, 60, msg, 13, C.gris, F_TEXTE,
            { TextXAlignment = Enum.TextXAlignment.Center, TextWrapped = true })
    end

    self:_charger()
    if garderPosition then
        while #self.lignes < math.min(n, dejaChargees) do
            self:_charger()
        end
        self.zone.CanvasPosition = position
    else
        self.zone.CanvasPosition = Vector2.new(0, 0)
    end
end

function ZNRXHB:AnsichtSetzen(vue, cat)
    self.vue, self.cat = vue, cat
    self:ListeZeichnen()
    self:_navigation()
end

---------------------------------------------------------------- Affichage
function ZNRXHB:_navigation()
    for cle, item in pairs(self.nav) do
        local actif = cle == self.vue or (self.vue == "cat" and cle == "cat:" .. self.cat)
            or (cle == "loop" and self.boucleAlea)
        item.fond.BackgroundTransparency = actif and 0 or 1
        item.nom.TextColor3 = actif and C.laiton or C.ivoire
    end
    self.nav.all.n.Text = tostring(#self.liste)
    local n = 0
    for _ in pairs(self.favoris) do
        n = n + 1
    end
    self.nav.fav.n.Text = tostring(n)
    self.nav.playlist.n.Text = tostring(#self.playlist)
end

function ZNRXHB:_etat()
    if self.mort then
        return
    end
    local etat, couleur = TXT.ready, C.gris
    if self.charge then
        etat = TXT.loading
    elseif self.enPause then
        etat = TXT.paused
    elseif self.enLecture then
        etat, couleur = self.mode == "learn" and TXT.learn or TXT.playing, C.laiton
    elseif self.erreur then
        etat, couleur = TXT.error, C.rouge
    end
    local s = self.courant
    self.nomLecture.Text = s and s.nom or TXT.nosong
    self.etatLecture.Text = s and etat or TXT.choose
    self.etatLecture.TextColor3 = couleur
    self.boutonJouer.Text = (self.enLecture or self.charge) and "■" or "▶"
    self.boutonPause.Text = self.enPause and "▶" or "II"
    self.boutonPause.TextColor3 = (self.enLecture and self.mode == "auto") and C.ivoire or C.gris
    self.champTempo.Text = s and tostring(self:_tempoDe(s)) or "-"
    for _, ligne in ipairs(self.lignes) do
        self:_marquer(ligne)
    end
end

function ZNRXHB:_progression()
    if self.mort then
        return
    end
    local total = self.data and self.data.total or 0
    local pos = self.position or 0
    local function format(temps)
        local sec = math.floor(temps * 60 / self.tempo)
        return string.format("%d:%02d", math.floor(sec / 60), sec % 60)
    end
    self.remplissage.Size = UDim2.new(total > 0 and math.clamp(pos / total, 0, 1) or 0, 0, 1, 0)
    local t1, t2 = format(pos), format(total)
    if self.tempsA.Text ~= t1 then self.tempsA.Text = t1 end
    if self.tempsB.Text ~= t2 then self.tempsB.Text = t2 end
end

function ZNRXHB:TempoSetzen(valeur)
    local s = self.courant
    valeur = tonumber(valeur)
    if s and valeur then
        valeur = math.clamp(math.floor(valeur + 0.5), 20, 400)
        self.tempos[s.id] = valeur
        self.tempo = valeur
    end
    self.champTempo.Text = s and tostring(self:_tempoDe(s)) or "-"
    self:_progression()
end

function ZNRXHB:Hinweis(message, couleur)
    if self.mort then
        return
    end
    self.numAvis = (self.numAvis or 0) + 1
    local num = self.numAvis
    self.avis.Visible = true
    self.avisTexte.Text = message
    self.avisTrait.BackgroundColor3 = couleur or C.gris
    task.delay(2.4, function()
        if not self.mort and self.numAvis == num then
            self.avis.Visible = false
        end
    end)
end

---------------------------------------------------------------- Sons (uniquement chez toi)
local DISTANCE_MON_PIANO = 14 -- en studs : au-delà, c'est le piano de quelqu'un d'autre

function ZNRXHB:_estUnAutre(son)
    local porteur = son.Parent
    if not porteur then
        return false
    end
    for _, joueur in ipairs(Players:GetPlayers()) do
        if joueur ~= Players.LocalPlayer and joueur.Character and son:IsDescendantOf(joueur.Character) then
            return true
        end
    end
    local position
    if porteur:IsA("BasePart") then
        position = porteur.Position
    elseif porteur:IsA("Attachment") then
        position = porteur.WorldPosition
    end
    local perso = Players.LocalPlayer.Character
    local racine = perso and perso:FindFirstChild("HumanoidRootPart")
    return position ~= nil and racine ~= nil and (position - racine.Position).Magnitude > DISTANCE_MON_PIANO
end

function ZNRXHB:_reglerSon(son)
    local couper = self.options.muteAll or (self.options.muteOthers and self:_estUnAutre(son))
    local ancien = self.groupesSon[son]
    if couper then
        if not ancien then
            self.groupesSon[son] = { groupe = son.SoundGroup }
        end
        son.SoundGroup = self.silence
    elseif ancien then
        son.SoundGroup = ancien.groupe
        self.groupesSon[son] = nil
    end
end

function ZNRXHB:_suivreSon(son)
    if not son:IsA("Sound") then
        return
    end
    if not self.sonsSuivis[son] then
        self.sonsSuivis[son] = son.Played:Connect(function()
            self:_reglerSon(son)
        end)
    end
    self:_reglerSon(son)
end

function ZNRXHB:_appliquerSons()
    local actif = self.options.muteAll or self.options.muteOthers
    if actif and not self.silence then
        self.silence = creer("SoundGroup", game:GetService("SoundService"), { Name = "ZNRXHB_Silence", Volume = 0 })
        for _, objet in ipairs(game:GetDescendants()) do
            pcall(self._suivreSon, self, objet)
        end
        self.ajoutSons = game.DescendantAdded:Connect(function(objet)
            pcall(self._suivreSon, self, objet)
        end)
    elseif actif then
        for son in pairs(self.sonsSuivis) do
            pcall(self._reglerSon, self, son)
        end
    elseif self.silence then
        self.ajoutSons:Disconnect()
        for son, connexion in pairs(self.sonsSuivis) do
            connexion:Disconnect()
            pcall(self._reglerSon, self, son)
        end
        self.sonsSuivis = {}
        self.silence:Destroy()
        self.silence = nil
    end
end

function ZNRXHB:_panneauParametres()
    local p = cadre(self.fenetre, 456, 52, 320, 132, C.panneau, { Visible = false, Active = true, ZIndex = 8 })
    coin(p, 8)
    creer("UIStroke", p, { Color = C.trait })
    self.parametres = p
    local function option(i, cle, nom)
        local y = 8 + (i - 1) * 40
        local b = bouton(p, 8, y, 304, 36, "", 1, nil, nil)
        texte(b, 8, 0, 240, 36, nom, 12, C.ivoire, F_FORT, { TextWrapped = true })
        local case = cadre(b, 268, 8, 20, 20, C.fond)
        coin(case, 4)
        creer("UIStroke", case, { Color = C.laiton })
        local marque = texte(case, 0, 0, 20, 20, "", 14, C.ebene, F_TITRE,
            { TextXAlignment = Enum.TextXAlignment.Center })
        local function peindre()
            case.BackgroundColor3 = self.options[cle] and C.laiton or C.fond
            marque.Text = self.options[cle] and "✓" or ""
        end
        peindre()
        self:_brancher(b.MouseButton1Click, function()
            self.options[cle] = not self.options[cle]
            peindre()
            if cle == "showStats" then
                self.fps.Visible, self.ping.Visible = self.options[cle], self.options[cle]
            else
                self:_appliquerSons()
            end
        end)
    end
    option(1, "muteAll", TXT.muteAll)
    option(2, "muteOthers", TXT.muteOthers)
    option(3, "showStats", TXT.showStats)
end

---------------------------------------------------------------- Interface
function ZNRXHB:_brancher(signal, fonction)
    self.connexions[#self.connexions + 1] = signal:Connect(fonction)
end

local function estPointeur(input)
    return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
end

local function estMouvement(input)
    return input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch
end

function ZNRXHB:_deplacable(cible, poignee)
    local depart, origine
    self:_brancher(poignee.InputBegan, function(input)
        if estPointeur(input) then
            depart, origine = input.Position, cible.Position
        end
    end)
    self:_brancher(UserInput.InputChanged, function(input)
        if depart and estMouvement(input) then
            local d = input.Position - depart
            cible.Position = UDim2.new(origine.X.Scale, origine.X.Offset + d.X, origine.Y.Scale, origine.Y.Offset + d.Y)
        end
    end)
    self:_brancher(UserInput.InputEnded, function(input)
        if estPointeur(input) then
            depart = nil
        end
    end)
end

function ZNRXHB:_construire()
    local parent
    if type(gethui) == "function" then
        local ok, r = pcall(gethui)
        if ok then parent = r end
    end
    if not parent then
        local ok, r = pcall(function() return game:GetService("CoreGui") end)
        if ok then parent = r end
    end
    parent = parent or Players.LocalPlayer:WaitForChild("PlayerGui")

    self.ecran = creer("ScreenGui", parent, {
        Name = "ZNRXHB_UI", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 9999,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })
    local fen = cadre(self.ecran, 0, 0, 960, 560, C.fond, {
        AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), ClipsDescendants = true,
    })
    coin(fen, 10)
    creer("UIStroke", fen, { Color = C.trait, Thickness = 1 })
    self.fenetre = fen

    local echelle = creer("UIScale", fen)
    local camera = workspace.CurrentCamera
    local function ajuster()
        local v = camera.ViewportSize
        echelle.Scale = math.clamp(math.min(v.X / 1000, v.Y / 600), 0.4, 1)
    end
    if camera then
        ajuster()
        self:_brancher(camera:GetPropertyChangedSignal("ViewportSize"), ajuster)
    end

    -- Barre du haut
    local haut = cadre(fen, 0, 0, 960, 48)
    haut.Active = true
    icone(haut, 14, 10, 28)
    texte(haut, 52, 0, 90, 48, "ZNRXHB", 16, C.ivoire, F_TITRE)
    texte(haut, 140, 1, 40, 48, ZNRXHB.Version, 11, C.gris)
    self.boutonsMode = {
        auto = bouton(haut, 196, 10, 124, 28, TXT.listen, 12, C.survol, function() self:ModeSetzen("auto") end),
        learn = bouton(haut, 324, 10, 124, 28, TXT.learn, 12, C.survol, function() self:ModeSetzen("learn") end),
    }
    self:_modeAffiche()
    -- apprentissage réservé aux appareils avec clavier ; sinon, lecture automatique seule
    local function verifierClavier()
        local clavierPresent = UserInput.KeyboardEnabled == true
        for _, b in pairs(self.boutonsMode) do
            b.Visible = clavierPresent
        end
        if not clavierPresent and self.mode == "learn" then
            self:ModeSetzen("auto")
        end
    end
    verifierClavier()
    self:_brancher(UserInput:GetPropertyChangedSignal("KeyboardEnabled"), verifierClavier)
    local droite = { TextXAlignment = Enum.TextXAlignment.Right }
    local fps = texte(haut, 650, 0, 90, 48, "- FPS", 12, C.gris, F_FORT, droite)
    local ping = texte(haut, 752, 0, 84, 48, "- ms", 12, C.gris, F_FORT, droite)
    bouton(haut, 870, 9, 30, 30, "−", 18, nil, function() self:Minimieren() end)
    bouton(haut, 912, 9, 30, 30, "×", 20, nil, function() self:Zerstoeren() end)
    self.fps, self.ping = fps, ping
    bouton(haut, 456, 10, 140, 28, TXT.settings, 12, C.survol, function()
        self.parametres.Visible = not self.parametres.Visible
    end)
    cadre(fen, 0, 48, 960, 1, C.trait)
    self:_deplacable(fen, haut)

    local images, depuis = 0, os.clock()
    self:_brancher(RunService.RenderStepped, function()
        images = images + 1
        local ecoule = os.clock() - depuis
        if ecoule < 0.5 then
            return
        end
        local i = math.floor(images / ecoule + 0.5)
        fps.Text = i .. " FPS"
        fps.TextColor3 = i < 30 and C.rouge or C.gris
        local ok, ms = pcall(function()
            return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
        end)
        if not ok then
            ok, ms = pcall(function() return Players.LocalPlayer:GetNetworkPing() * 1000 end)
        end
        if ok and ms then
            ping.Text = math.floor(ms + 0.5) .. " ms"
            ping.TextColor3 = ms > 180 and C.rouge or C.gris
        end
        images, depuis = 0, os.clock()
    end)

    -- Colonne de gauche
    local cote = cadre(fen, 0, 49, 180, 439, C.panneau)
    local menu = creer("ScrollingFrame", cote, {
        Position = UDim2.new(0, 8, 0, 8), Size = UDim2.new(1, -12, 1, -16), BackgroundTransparency = 1,
        BorderSizePixel = 0, ScrollBarThickness = 2, ScrollBarImageColor3 = C.trait,
    })
    local y = 0
    local function entree(cle, nom, clic)
        local b = bouton(menu, 0, y, 162, 28, "", 1, C.survol, clic)
        b.BackgroundTransparency = 1
        self.nav[cle] = {
            fond = b,
            nom = texte(b, 9, 0, 112, 28, nom, 12, C.ivoire, F_FORT),
            n = texte(b, 118, 0, 36, 28, "", 11, C.gris, F_TEXTE, { TextXAlignment = Enum.TextXAlignment.Right }),
        }
        y = y + 30
    end
    entree("all", TXT.all, function() self:AnsichtSetzen("all") end)
    entree("fav", TXT.fav, function() self:AnsichtSetzen("fav") end)
    entree("playlist", TXT.playlist, function() self:AnsichtSetzen("playlist") end)
    entree("random", TXT.shuffle, function() self:ZufallAbspielen() end)
    entree("loop", TXT.loop, function() self:ZufallSchleifeUmschalten() end)
    y = y + 8
    texte(menu, 9, y, 150, 22, TXT.categories, 11, C.gris)
    y = y + 24
    for _, c in ipairs(self.categories) do
        entree("cat:" .. c.cle, c.nom, function() self:AnsichtSetzen("cat", c.cle) end)
        self.nav["cat:" .. c.cle].n.Text = tostring(c.n)
    end
    menu.CanvasSize = UDim2.new(0, 0, 0, y)

    -- Recherche et liste
    local champ = creer("TextBox", fen, {
        Position = UDim2.new(0, 192, 0, 58), Size = UDim2.new(0, 486, 0, 32), BackgroundColor3 = C.panneau,
        BorderSizePixel = 0, Text = "", PlaceholderText = TXT.search, PlaceholderColor3 = C.gris,
        TextColor3 = C.ivoire, TextSize = 13, Font = F_TEXTE, ClearTextOnFocus = false,
    })
    coin(champ)
    local numRecherche = 0
    self:_brancher(champ:GetPropertyChangedSignal("Text"), function()
        numRecherche = numRecherche + 1
        local num = numRecherche
        task.delay(0.15, function()
            if not self.mort and num == numRecherche then
                self.filtre = champ.Text
                self:ListeZeichnen()
            end
        end)
    end)
    self.titreVue = texte(fen, 206, 96, 200, 28, "", 15, C.ivoire, F_TITRE)
    self.compteur = texte(fen, 528, 96, 150, 28, "", 11, C.gris, F_TEXTE, droite)
    self.outils = cadre(fen, 422, 97, 256, 26)
    bouton(self.outils, 0, 0, 100, 26, TXT.playlistPlay, 11, C.survol, function() self:ListeAbspielen(false) end)
    bouton(self.outils, 106, 0, 80, 26, TXT.shuffle, 11, C.survol, function() self:ListeAbspielen(true) end)
    bouton(self.outils, 192, 0, 64, 26, TXT.clear, 11, C.survol, function()
        self.playlist, self.file = {}, nil
        self:Hinweis(TXT.listCleared)
        self:ListeZeichnen()
        self:_navigation()
    end)
    self.zone = creer("ScrollingFrame", fen, {
        Position = UDim2.new(0, 192, 0, 128), Size = UDim2.new(0, 494, 0, 356), BackgroundTransparency = 1,
        BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = C.trait,
    })
    self:_brancher(self.zone:GetPropertyChangedSignal("CanvasPosition"), function()
        if self.zone.CanvasPosition.Y + 356 >= #self.lignes * H_LIGNE - 150 then
            self:_charger()
        end
    end)

    -- Lecteur, sur le côté droit
    local lecteur = cadre(fen, 690, 49, 270, 439, C.panneau)
    local centre = { TextXAlignment = Enum.TextXAlignment.Center }
    local function rond(parent, x, y, d, couleur)
        local r = cadre(parent, x, y, d, d, couleur)
        coin(r, d)
        return r
    end
    local disque = rond(lecteur, 55, 16, 160, C.ebene)
    for _, d in ipairs({ 140, 118, 96 }) do
        local sillon = rond(disque, (160 - d) / 2, (160 - d) / 2, d, C.ebene)
        sillon.BackgroundTransparency = 1
        creer("UIStroke", sillon, { Color = C.trait, Transparency = 0.3 })
    end
    local etiquette = rond(disque, 48, 48, 64, C.laiton)
    local id = tostring(ICON_ID):match("%d+")
    if id then
        coin(creer("ImageLabel", etiquette, {
            Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Crop,
            Image = "rbxthumb://type=Asset&id=" .. id .. "&w=420&h=420",
        }), 64)
    end
    rond(etiquette, 27, 27, 10, C.panneau)
    cadre(disque, 79, 6, 2, 38, C.gris) -- reflet, pour voir le disque tourner
    self:_brancher(RunService.RenderStepped, function(dt)
        if self.enLecture and not self.enPause then
            disque.Rotation = (disque.Rotation + (dt or 0.016) * 90) % 360
        end
    end)

    self.nomLecture = texte(lecteur, 16, 188, 238, 40, "", 15, C.ivoire, F_TITRE,
        { TextXAlignment = Enum.TextXAlignment.Center, TextWrapped = true })
    self.etatLecture = texte(lecteur, 16, 230, 238, 18, "", 11, C.gris, F_TEXTE, centre)

    local prise = bouton(lecteur, 20, 256, 230, 24, "", 1, C.fond)
    prise.BackgroundTransparency = 1
    local rail = cadre(prise, 0, 10, 230, 4, C.trait)
    self.remplissage = cadre(rail, 0, 0, 0, 4, C.laiton)
    self.tempsA = texte(lecteur, 20, 280, 60, 16, "0:00", 11, C.gris)
    self.tempsB = texte(lecteur, 190, 280, 60, 16, "0:00", 11, C.gris, F_TEXTE,
        { TextXAlignment = Enum.TextXAlignment.Right })
    local glisse, fraction = false, 0
    local function viser(x)
        fraction = (x - prise.AbsolutePosition.X) / math.max(prise.AbsoluteSize.X, 1)
    end
    self:_brancher(prise.InputBegan, function(input)
        if estPointeur(input) then
            glisse = true
            viser(input.Position.X)
        end
    end)
    self:_brancher(UserInput.InputChanged, function(input)
        if glisse and estMouvement(input) then
            viser(input.Position.X)
        end
    end)
    self:_brancher(UserInput.InputEnded, function(input)
        if glisse and estPointeur(input) then
            glisse = false
            self:_allerA(fraction)
        end
    end)

    self.boutonPause = bouton(lecteur, 62, 318, 40, 40, "II", 13, C.survol, function() self:PauseUmschalten() end)
    self.boutonJouer = bouton(lecteur, 109, 312, 52, 52, "▶", 19, C.laiton, function()
        if self.enLecture or self.charge then
            self:Stopp()
        elseif self.courant then
            self:Abspielen(self.courant)
        else
            self:ZufallAbspielen()
        end
    end)
    self.boutonJouer.TextColor3 = C.ebene
    coin(self.boutonJouer, 26)
    bouton(lecteur, 168, 318, 40, 40, "»", 20, C.survol, function() self:ZufallAbspielen() end)

    bouton(lecteur, 70, 388, 30, 30, "−", 16, C.survol, function()
        self:TempoSetzen(self.courant and self:_tempoDe(self.courant) - 5)
    end)
    self.champTempo = creer("TextBox", lecteur, {
        Position = UDim2.new(0, 106, 0, 388), Size = UDim2.new(0, 56, 0, 30), BackgroundTransparency = 1,
        Text = "-", TextColor3 = C.ivoire, TextSize = 17, Font = F_TITRE, ClearTextOnFocus = false,
    })
    self:_brancher(self.champTempo.FocusLost, function()
        self:TempoSetzen(self.champTempo.Text)
    end)
    bouton(lecteur, 168, 388, 30, 30, "+", 16, C.survol, function()
        self:TempoSetzen(self.courant and self:_tempoDe(self.courant) + 5)
    end)
    texte(lecteur, 206, 388, 40, 30, "BPM", 10, C.gris)

    -- Clavier : les touches jouées s'allument
    local clavier = cadre(fen, 0, 488, 960, 72, C.ebene)
    local largeur = 928 / #BLANCHES
    self.piano = {}
    for i = 1, #BLANCHES do
        local t = cadre(clavier, 16 + (i - 1) * largeur, 6, largeur - 2, 60, C.ivoire)
        coin(t, 3)
        local car = BLANCHES:sub(i, i)
        self.piano[car] = { cadre = t, couleur = C.ivoire, nom = self:_nomSurTouche(t, 2, C.ebene) }
    end
    local rang, noire = 0, 1
    for i = 1, #BLANCHES - 1 do
        rang = (i - 1) % 7 + 1
        if rang ~= 3 and rang ~= 7 then
            local t = cadre(clavier, 16 + i * largeur - 8, 6, 14, 37, C.ebene, { ZIndex = 2 })
            coin(t, 3)
            local car = NOIRES:sub(noire, noire)
            self.piano[car] = { cadre = t, couleur = C.ebene, nom = self:_nomSurTouche(t, 3, C.ivoire) }
            noire = noire + 1
        end
    end

    self:_panneauExercice()
    self:_panneauParametres()

    -- Message temporaire
    self.avis = cadre(fen, 390, 444, 288, 34, C.survol, { Visible = false, ZIndex = 5 })
    coin(self.avis)
    self.avisTrait = cadre(self.avis, 8, 9, 3, 16, C.laiton)
    self.avisTexte = texte(self.avis, 20, 0, 260, 34, "", 12, C.ivoire, F_FORT)

    -- Bouton pour rouvrir
    self.mini = bouton(self.ecran, 12, 0, 56, 56, "", 1, C.panneau, function()
        if not self.miniDeplace then
            self:Anzeigen()
        end
    end)
    self.mini.Position = UDim2.new(0, 12, 0.5, -28)
    self.mini.Visible = false
    creer("UIStroke", self.mini, { Color = C.trait, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
    icone(self.mini, 0, 0, 56)
    local origine
    self:_brancher(self.mini.InputBegan, function(input)
        if estPointeur(input) then
            origine, self.miniDeplace = input.Position, false
        end
    end)
    self:_brancher(UserInput.InputChanged, function(input)
        if origine and estMouvement(input) and (input.Position - origine).Magnitude > 8 then
            self.miniDeplace = true
        end
    end)
    self:_brancher(UserInput.InputEnded, function(input)
        if estPointeur(input) then
            origine = nil
        end
    end)
    self:_deplacable(self.mini, self.mini)
end

function ZNRXHB:_nomSurTouche(t, z, couleurTexte)
    return texte(t, 0, 0, 1, 1, "", 9, couleurTexte, F_TITRE, {
        Size = UDim2.new(1, 0, 1, -3), TextXAlignment = Enum.TextXAlignment.Center,
        TextYAlignment = Enum.TextYAlignment.Bottom, TextTruncate = Enum.TextTruncate.None, ZIndex = z,
    })
end

function ZNRXHB:_panneauExercice()
    local centre = { TextXAlignment = Enum.TextXAlignment.Center }
    local p = cadre(self.fenetre, 180, 49, 510, 439, C.fond, { Visible = false, Active = true, ZIndex = 4 })
    self.panneau = p
    self.titreExercice = texte(p, 20, 14, 250, 24, "", 16, C.ivoire, F_TITRE)
    self.scoreBien = texte(p, 270, 14, 100, 24, "", 13, C.vert, F_FORT, { TextXAlignment = Enum.TextXAlignment.Right })
    self.scoreErreur = texte(p, 380, 14, 110, 24, "", 13, C.rouge, F_FORT, { TextXAlignment = Enum.TextXAlignment.Right })
    self.consigne = texte(p, 20, 80, 470, 24, "", 15, C.gris, F_FORT, centre)
    self.cases = cadre(p, 20, 120, 470, 74)
    self.retour = texte(p, 20, 210, 470, 30, "", 20, C.vert, F_TITRE, centre)
    self.ensuite = texte(p, 20, 250, 470, 48, "", 13, C.gris, F_TEXTE, { TextXAlignment = Enum.TextXAlignment.Center, TextWrapped = true })
    bouton(p, 120, 320, 130, 32, TXT.skip, 12, C.survol, function()
        if self.groupes and self.groupes[self.iGroupe] then
            self:_allerGroupe(self.iGroupe + 1)
        end
    end)
    bouton(p, 260, 320, 130, 32, TXT.restart, 12, C.survol, function()
        if self.groupes then
            self.bien, self.erreurs, self.retour.Text = 0, 0, ""
            self:_allerGroupe(1)
        end
    end)

    self:_brancher(UserInput.InputBegan, function(input)
        if input.UserInputType ~= Enum.UserInputType.Keyboard or UserInput:GetFocusedTextBox() then
            return
        end
        local cars = INVERSE[input.KeyCode]
        if cars then
            local maj = UserInput:IsKeyDown(TK.LeftShift) or UserInput:IsKeyDown(TK.RightShift)
            self:_appui(cars[maj and true or false])
        end
    end)
end

---------------------------------------------------------------- API
function ZNRXHB:Neu(reglages)
    reglages = reglages or {}
    local env = (type(getgenv) == "function" and getgenv()) or _G
    if env.ZNRXHB_App then
        pcall(function() env.ZNRXHB_App:Zerstoeren() end)
    end

    local app = setmetatable({
        base = tostring(reglages.BasisUrl or ""),
        fichierFav = reglages.FavoritenDatei or "ZNRXHB_fav.txt",
        favoris = {}, playlist = {}, tempos = {}, cache = {}, enfoncees = {}, connexions = {},
        nav = {}, lignes = {}, resultats = {}, sonsSuivis = {}, groupesSon = {},
        options = { muteAll = false, muteOthers = false, showStats = true },
        vue = "all", mode = "auto", filtre = "", essai = 0, tempo = 120, position = 0,
    }, ZNRXHB)
    if app.base ~= "" and app.base:sub(-1) ~= "/" then
        app.base = app.base .. "/"
    end

    ZNRXHB.Katalog = reglages.Katalog or ZNRXHB.Katalog or chargerCatalogue()
    app.liste, app.parId, app.categories = preparer(ZNRXHB.Katalog)

    for id in string.gmatch(lire(app.fichierFav) or "", "[^\r\n]+") do
        if app.parId[id] then
            app.favoris[id] = true
        end
    end

    app:_construire()
    app:ListeZeichnen()
    app:_navigation()
    app:_etat()
    app:_progression()
    env.ZNRXHB_App = app
    return app
end

function ZNRXHB:Minimieren()
    self.fenetre.Visible, self.mini.Visible = false, true
end

function ZNRXHB:Anzeigen()
    self.fenetre.Visible, self.mini.Visible = true, false
end

function ZNRXHB:Zerstoeren()
    if self.mort then
        return
    end
    self:_interrompre()
    self.options.muteAll, self.options.muteOthers = false, false
    self:_appliquerSons()
    self.mort = true
    for _, c in ipairs(self.connexions) do
        c:Disconnect()
    end
    self.connexions = {}
    self.ecran:Destroy()
    local env = (type(getgenv) == "function" and getgenv()) or _G
    if env.ZNRXHB_App == self then
        env.ZNRXHB_App = nil
    end
end

return ZNRXHB
