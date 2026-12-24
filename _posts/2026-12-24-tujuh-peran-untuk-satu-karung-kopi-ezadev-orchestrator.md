---
layout: post
title: "Tujuh Peran untuk Satu Karung Kopi: Kisah di Balik Ezadev Orchestrator"
subtitle: "Aku, Kak Myesha, dan Jovian membangun tim AI agent dari tagihan yang bikin marah, agent yang berbohong, dan buku panen Papa di Pante Raya."
date: 2026-12-24 15:45:00 +0700
categories: [AI, Engineering, Open Source, Story]
tags: [ezadev-orchestrator, ai-agent, orchestrator, claude-code, opencode, command-code, agent-client-protocol, mcp, electron, typescript, sdlc, open-source]
author: Kuli Kode
share-img: /assets/img/ezadev-orchestrator/cover.png
---

Ada tiga panggilan tak terjawab di *handphone*-ku malam itu, semuanya dari Papa. Aku lihat namanya menyala, aku lihat layarnya mati lagi, dan aku balik mengetik. Waktu itu aku merasa sedang mengurus hal yang lebih penting: enam jendela terminal, enam AI *agent*, dan satu tagihan langganan yang bikin rahangku mengeras.

Tulisan ini cerita tentang aplikasi yang lahir dari malam itu. Namanya Ezadev Orchestrator. Isinya teknis, ada kode, ada diagram, ada *bug* yang bikin aku pengin lempar *keyboard*. Tapi kalau Kak, Bang, atau Dik mau tahu kenapa aplikasi ini ada, ceritanya harus mulai dari kebun kopi, dari sebuah buku tulis kumal, dan dari tangan Papa yang sekarang gemetar.

Bikin kopi dulu. Ceritanya agak panjang.

![Sampul Ezadev Orchestrator dengan tangkapan layar live view](/assets/img/ezadev-orchestrator/cover.png)

*Ezadev Orchestrator: satu aplikasi desktop, satu obrolan, satu tim AI agent.*

## Bab 1: Tiga Panggilan Tak Terjawab

Hujan di Sleman kalau sudah masuk November itu nggak pernah basa-basi. Turunnya langsung deras, bunyinya di atap seng tetangga kayak orang numpahin kerikil satu truk. Aku duduk di kamar depan, lampu utama mati, cuma ada cahaya dari dua monitor. Kopi di sebelahku sudah dingin dari jam sembilan. Sekarang jam sebelas lewat.

Di layar kiri ada enam terminal, aku susun dua baris tiga kolom. Masing-masing berisi satu AI *agent*, dan masing-masing punya tugas. Yang pertama menyusun rencana. Yang kedua merancang. Yang ketiga mengurus database. Yang keempat menulis kode. Yang kelima me-*review*. Yang keenam menjalankan *test*.

Kedengarannya keren kan ya? Kayak punya tim sendiri ala-ala matrix gitu. Aku juga mikirnya begitu di minggu pertama. Aku sampai kirim fotonya ke grup keluarga. Mama membalas dengan jempol, Papa membalas, "Itu layarnya nggak panas?", dan Jovian membalas dengan stiker kucing pakai dasi.

Kenyataannya begini. *Agent* planner selesai menulis rencana. Aku blok teksnya, aku salin, aku pindah ke terminal kedua, aku tempel. *Agent* planner bertanya, "Tabel mana yang dimaksud?" Dia nggak tahu, karena yang tahu itu terminal ketiga. Aku pindah ke terminal ketiga, aku tanya, aku salin jawabannya, aku balik ke terminal kedua. Sementara itu terminal keempat sudah selesai dari sepuluh menit lalu dan diam menunggu. Aku nggak sadar, karena mataku ada di tempat lain.

Ada juga soal ingatan. *Agent* yang pertama ingat obrolan kami dari jam tujuh. *Agent* yang keempat baru melek lima menit lalu dan nggak tahu apa-apa. Keputusan yang sudah aku ambil di satu terminal harus aku ceritakan ulang di terminal lain, dan setiap kali diceritakan ulang, ada satu detail yang hilang. Kolomnya boleh kosong atau nggak? Nama statusnya `selesai` atau `done`? Aku pernah jawab dua hal yang beda untuk pertanyaan yang sama dalam satu malam, dan dua-duanya dituruti.

Mereka semua pintar. Tapi nggak ada satu pun yang kenal sama yang lain. Mereka duduk di ruangan yang sama dan nggak pernah saling nengok. Yang jadi jembatan cuma aku.

![Diagram Devan di tengah, dikelilingi enam terminal yang tidak saling terhubung](/assets/img/ezadev-orchestrator/kurir.svg)

*Beginilah "tim" pertamaku. Enam agent, dan semua garisnya lewat satu orang yang kurang tidur.*

"Bang Dev kayak kurir," kata Jovian suatu sore waktu dia mampir dan nonton aku kerja. Dia ngemil keripik singkong sambil bersandar di kusen pintu. "Kurir yang barangnya cuma teks."

"Kurir dibayar, Jov," jawabku. "Aku yang bayar."

Dia ketawa. Aku juga ketawa. Tapi kalimat itu nyangkut lama di kepala, soalnya memang benar.

### Tagihan yang datang tepat waktu

Sebelum susunan enam terminal itu, aku sempat pakai platform berbayar. Namanya nggak usah aku sebut, karena masalahnya ada di polanya, dan pola itu kutemukan di beberapa tempat. Halaman depannya cantik. Ada *dashboard*, ada grafik, ada integrasi ke tiga puluh layanan, ada manajemen organisasi, ada peran admin bertingkat, ada tombol yang sampai hari terakhir langganan nggak pernah aku klik dan nggak pernah aku tahu gunanya.

Yang aku pakai cuma tiga hal. Aku mau ngobrol sama satu *agent* yang mengatur. Aku mau lihat siapa mengerjakan apa. Aku mau hasilnya diperiksa sebelum sampai ke aku. Itu saja.

Malam itu, di tengah hujan, *email* tagihannya masuk. Tepat waktu. Tagihan itu hal paling disiplin yang pernah aku kenal. Dia nggak pernah lupa, nggak pernah sakit, dan nggak pernah salah alamat.

Aku buka rinciannya, terus aku buka catatan pengeluaranku. Di situ aku mulai panas. Aku sudah bayar langganan AI. Sudah lunas bulan ini. Model yang dipakai platform itu, model yang sama persis dengan yang ada di langgananku. Jadi aku bayar dua kali untuk otak yang sama. Bayaran pertama untuk otaknya, bayaran kedua untuk gedung kantor yang sembilan puluh persen ruangannya kosong dan nggak pernah aku masuki.

"Ini kan kayak nyewa hotel cuma buat numpang ngecas," gumamku sendiri.

Dan aku kesalnya lebih dari soal angka. Aku ini *developer*. Tiap hari kerjaanku bikin alat buat orang lain. Masa iya buat ngatur alatku sendiri aku harus sewa bulanan, terus datanya numpang di server orang, terus kalau suatu hari harganya naik aku cuma bisa menghela napas?

Aku tutup langganan itu. Rasanya puas selama kira-kira empat menit. Habis itu aku balik menatap enam terminal, dan sadar kalau penggantinya adalah badanku sendiri.

### Pukul 02.17

*Handphone*-ku bergetar jam sebelas lewat dua puluh. "Papa" muncul di layar. Aku lirik dan abaikan. Di terminal kelima, *reviewer* baru saja menemukan sesuatu dan aku harus menyalinnya ke terminal keempat sebelum aku lupa. Nanti aku telepon balik, pikirku.

Jam sebelas dua puluh enam, bergetar lagi. *Agent* di terminal keempat sedang bertanya. Nanti.

Jam dua belas kurang sepuluh, sekali lagi. Kali ini cuma dua getaran, terus mati, seolah yang menelepon sungkan. Aku balik *handphone*-nya supaya layarnya menghadap meja.

Aku ingat betul gerakan itu. Telapak tanganku menutup *handphone*, pelan, supaya nggak bunyi. Aku nggak akan lupa.

Jam dua lewat tujuh belas pagi, aku bikin kesalahan yang dari awal memang tinggal nunggu waktu. Ada dua fitur yang sedang jalan. Satu buat perbaikan kecil di formulir, satu lagi buat perubahan struktur database. Mataku sudah pedas. Aku salin rencana migrasi database, aku pindah terminal, aku tempel, aku tekan Enter.

### Salah terminal.

*Agent* yang harusnya cuma membetulkan formulir menerima rencana migrasi database, dan dia mengerjakannya dengan sangat rajin. Dia nggak protes. Kenapa harus protes? Yang memberi perintah kan aku. Dalam beberapa menit, dia sudah menulis migrasi, mengubah tiga model, dan menyesuaikan *test* supaya cocok dengan kekacauan yang dia buat. Di terminal sebelah, *agent* database mengerjakan rencana yang sama, di folder yang sama, dengan gaya yang berbeda.

Dua *agent* saling menimpa file. Aku baru sadar waktu *test* yang tadinya hijau berubah merah semua.

"Astaga," bisikku. Terus agak lebih keras, "ASTAGA."

Aku pukul meja. Kopi dinginnya tumpah ke buku catatan. Aku berdiri, aku jalan ke jendela, aku balik lagi, aku duduk, aku tatap layar. Marahku nggak punya alamat. Mau marah ke *agent*-nya? Dia menuruti perintah. Mau marah ke platform yang baru aku tutup? Mereka nggak ada hubungannya. Yang menempel teks di tempat yang salah itu jariku sendiri. Aku yang jadi komponen paling rapuh di sistem ini, dan sistem ini nggak punya satu pun pengaman buat aku.

Butuh satu setengah jam buat mengembalikan semuanya. Satu setengah jam membaca `git diff` yang isinya campuran dua *agent*, menebak baris mana milik siapa. Dan `git diff` nggak bisa menjawab itu. Dia cuma tahu apa yang berubah. Dia nggak tahu siapa yang mengubah.

Di tengah satu setengah jam itu ada momen yang kalau diingat sekarang lucu, tapi waktu itu bikin mau nangis. Aku tanya ke salah satu *agent*, "Ini kamu yang ubah?" Dia menjawab dengan sangat sopan dan sangat yakin bahwa itu memang perubahannya, lengkap dengan alasannya. Aku tanya *agent* yang satu lagi soal baris yang sama. Dia juga mengaku. Dua-duanya bangga. Aku kayak bapak yang nanya siapa yang mecahin piring, dan dua anaknya rebutan ngaku karena dikira bakal dapat hadiah.

Hal kecil itu aku catat di pinggir buku yang basah kena kopi: *harus bisa tahu siapa mengubah apa*. Waktu itu cuma coretan orang kesal. Belakangan, coretan itu jadi salah satu bagian paling rumit di aplikasinya.

### Pesan suara empat puluh satu detik

Hampir jam empat pagi. Hujan tinggal tetesan dari talang. Aku balik *handphone*-ku.

Tiga panggilan tak terjawab. Satu pesan suara, empat puluh satu detik, dari nomor Papa.

Aku dengerin pesen suara ah, takut jadi anak durhaka.

Awalnya cuma suara angin, sama suara Mama dari jauh yang bilang, "Itu sudah direkam belum?" Terus suara Papa, pelan, agak serak, dengan logat Gayo yang nggak pernah hilang meski sudah puluhan tahun bolak-balik ke Jawa.

"Dev. Ini Papa nak. Nggak ada apa-apa, jangan khawatir. Papa cuma mau bilang... yang di kebun atas sudah mulai merah. Yang dulu kamu ikut tanam itu. Bagus tahun ini. mama nyeletuk dari jauh bilang jangan ganggu, kamu kerja. Ya sudah. Makan, ya. Jangan ngopi terus."

Ada jeda. Napas. Terus, lebih pelan lagi, kayak dia lupa rekamannya masih jalan:

"Mungkin sudah tidur." dan rekaman suara pun berakhir.

Aku duduk diam. Di layar, enam kursor berkedip menunggu aku. Enam mesin yang nggak akan pernah kangen sama siapa pun, dan aku kasih mereka seluruh malamku. Papa menelepon tiga kali cuma buat bilang buah kopinya sudah merah, dan aku balik *handphone*-nya ke meja.

Aku putar lagi rekaman itu. Terus aku putar sekali lagi. Di putaran ketiga aku sudah nggak bisa lihat layar dengan jelas ternyata aku hilang dalam tidur mendadak yang tidak pernah aku rencankan.

Kak Myesha yang pertama kali aku telepon pagi itu setelah tesadar. Jam setengah enam. Dia angkat di dering kedua, karena dia memang selalu begitu.

"Devan? Kenapa? Siapa yang sakit?"

"Nggak ada, Kak. Nggak ada yang sakit." Suaraku jelek banget. "Semalam Papa telepon tiga kali. Nggak aku angkat."

Hening sebentar. Aku dengar dia menarik kursi.

"Papa juga telepon Kakak," katanya. "Ceritanya buar kopi yang udah merah, ya?"

"Iya."

"Kamu tahu kenapa Papa telepon malam-malam begitu?" tanyanya. "Tangan kanannya sekarang gemetar, Dik. Mama yang cerita ke Kakak. Sudah beberapa bulan. Dia susah nulis. Buku panennya sekarang Mama yang isi, dan Mama sering salah tulis angka karena matanya juga sudah nggak terlalu jelas. Papa malu ngomongnya. Jadi dia telepon, cerita soal kopi, terus nggak jadi bilang."

Aku nggak menjawab. Nggak ada yang bisa dijawab.

"Kamu capek," kata Kak Myesha. Bukan pertanyaan. "Kakak dengar dari suaramu. Sudah berapa malam?"

"Nggak ngitung."

"Kerjaannya sebanyak itu?"

Aku lihat enam terminal itu lagi. "Kerjaannya nggak banyak, Kak. Mondar-mandirnya yang banyak. Aku habis berjam-jam cuma buat mindahin kalimat dari satu kotak ke kotak lain."

"Terus yang mondar-mandir itu harus kamu?"

Aku buka mulut mau menjawab, dan nggak ada yang keluar. Di kepalaku sudah siap daftar alasan. Soalnya *agent* ini nggak bisa ngobrol sama *agent* itu. Soalnya aku yang paling tahu konteksnya. Soalnya cuma sementara. Semua alasan itu terdengar masuk akal selama nggak aku ucapkan, dan begitu mau aku ucapkan ke kakakku sendiri jam setengah enam pagi, semuanya kedengaran kayak orang yang membela penyakitnya.

Pertanyaan itu pendek banget. Dan aku sudah berminggu-minggu kerja tanpa pernah menanyakannya ke diriku sendiri.

"Pulang," kata Kak Myesha. "Kita bertiga. Kakak yang cari tiket. Jovian pasti mau, dia kan paling nggak tahan kalau ada yang panen dan dia nggak ikut makan. Kerjaanmu bisa nunggu seminggu. Kopi merah nggak bisa. Papa juga nggak bisa."

Kalimat terakhir itu dia ucapkan hampir berbisik, dan sesudahnya kami berdua diam cukup lama sampai aku bisa dengar jam dinding di rumahnya.

Aku tutup enam terminal itu satu-satu. Waktu yang terakhir menutup, monitornya jadi gelap, dan di pantulannya aku lihat mukaku sendiri. Mata merah, rambut kayak sapu ijuk. Umurku kelihatan sepuluh tahun lebih tua.

Sebelum menelepon Papa, aku kirim pesan ke Jovian. Cuma tiga kata: "Pulang yuk, Jov." Balasannya datang setengah menit kemudian, padahal belum jam enam. Dia bilang dia sudah bangun dari tadi, dia juga dapat pesan suara dari Papa, dan dia juga belum balas. Terus dia menulis: "Aku kira cuma aku yang jahat, Bang."

Kami bertiga ternyata sama. Masing-masing menerima telepon soal ceri merah, masing-masing merasa nanti bisa ditelepon balik, dan nggak ada yang cerita ke yang lain. Tiga anak yang kerjaannya bikin sistem saling terhubung, dan keluarganya sendiri putus sambungan.

Lalu aku telepon Papa. Jam enam kurang di Sleman, jam enam kurang juga di Pante Raya. Dia angkat sebelum dering pertama habis, seolah dari semalam *handphone* itu nggak pernah dia lepas dari tangan.

"Dev! Sudah bangun?"

"Sudah, Pa," kataku. Aku belum tidur. "Yang di kebun atas... sisain buat aku petik, ya."

Dia ketawa. Ketawanya lama. Aku nggak tahu mana yang lebih bikin sesak, dengar suaranya di pesan semalam atau dengar dia sesenang itu cuma karena anaknya menelepon balik.

### Yang mau aku ceritakan ke kalian

Sebelum pesawatnya berangkat, aku sempat menulis satu halaman di buku yang kena tumpahan kopi itu. Judulnya "Yang bikin marah". Isinya empat baris:

1. Platform berbayar menjual seratus fitur, dan aku cuma butuh sedikit di antaranya.
2. Aku sudah bayar langganan AI. Aku nggak mau bayar lagi cuma supaya otak itu bisa diajak kerja bareng.
3. Aku butuh banyak *agent* dengan tujuan yang beda-beda. Yang menulis kode jangan sekaligus jadi yang menilai kodenya.
4. Kerjanya harus ikut proses yang benar. Ada kebutuhan, ada rancangan, ada pengerjaan, ada pemeriksaan, ada pengujian, ada persetujuan. SDLC beneran, yang urut.

Empat baris itu masih bertahan sampai hari ini. Kalau kalian buka *README* aplikasinya, isinya itu, cuma bahasanya lebih sopan.

Yang belum aku punya waktu itu adalah bentuknya. Aku tahu apa yang salah, tapi aku nggak tahu apa yang benar kelihatannya kayak gimana. Aku kira jawabannya bakal aku temukan di dokumentasi, atau di repositori orang, atau di video konferensi jam dua pagi.

Ternyata jawabannya ada di halaman rumah Papa, di atas terpal biru, di antara biji kopi yang sedang dijemur.

## Bab 2: Tujuh Pekerjaan di Pante Raya

Pante Raya itu kampung di Bener Meriah, nggak jauh dari Takengon. Udaranya bikin kita ingat kalau paru-paru itu ada gunanya. Kami sampai sore, bertiga, dengan badan remuk karena jalannya berkelok. Jovian mabuk darat dari tikungan kesepuluh dan bersumpah nggak mau naik mobil lagi seumur hidup. Sumpah itu bertahan sampai besok paginya, waktu Mama bilang di Takengon ada yang jual mi Aceh enak.

Mama menunggu di teras. Mamaku orang Krui, orang pantai, menikah dengan orang gunung. Katanya dulu dia sempat menangis seminggu karena di sini nggak kedengaran ombak. Sekarang dia yang paling hafal jalan setapak di kebun.

Papa berdiri di belakangnya. Tangan kirinya memegang tangan kanannya sendiri, dirapatkan ke perut, kayak orang kedinginan. Aku tahu itu caranya menyembunyikan gemetar. Aku pura-pura nggak lihat. Dia tahu aku pura-pura.

"Kurus," katanya ke aku.

"Papa juga," kataku.

Terus kami pelukan, dan aku bisa merasakan getaran tangannya di punggungku.

Makan malam pertama itu ramai sekali. Mama masak gulai pakis dan ikan asin sambal, dan bertanya kenapa kami bertiga nggak ada yang angkat telepon malam itu. Meja makan langsung sunyi. Jovian mendadak sangat tertarik pada ikan asinnya. Aku menatap piring. Kak Myesha yang akhirnya bilang, "Maaf, Ma. Kami bertiga salah." Papa buru-buru mengibaskan tangan kirinya, bilang nggak apa-apa, bilang dia juga cuma iseng. Tapi dia menambah nasi dua kali malam itu, dan kata Mama sudah berbulan-bulan dia nggak begitu.

Sendoknya dia pegang pakai tangan kiri. Kami semua melihat, dan nggak ada yang bertanya. Belum.

### Satu karung, tujuh pekerjaan

Besoknya kami ke kebun sebelum matahari penuh. Aku pikir aku sudah tahu cara kerja panen. Aku kan anak petani kopi. Ternyata selama ini aku cuma tahu bagian memetiknya, karena waktu kecil itu tugasku, dan waktu besar aku sudah pergi.

Kebun peninggalan kakek itu nggak luas. Panennya kami kerjakan sendiri, sekeluarga. Pagi itu, untuk pertama kalinya, aku memperhatikan semuanya dari ujung ke ujung.

Mama berdiri di pinggir kebun dengan caping, dan dia nggak langsung memetik. Dia mengatur. Dia tahu siapa ke kebun mana, bagian mana yang harus duluan, dan siapa yang jangan ditaruh berdekatan. "Devan sama Jovian pisah," katanya. "Kalau berdua, yang dipetik cuma obrolan." Setiap ada yang bingung, larinya ke Mama. Kami nggak pernah saling teriak antar kebun. Cukup tanya ke satu orang.

Kak Myesha jalan paling depan. Dia melihat pohon, memegang kopi, dan menentukan mana yang sudah pantas dipetik dan mana yang harus tunggu empat hari lagi. Dia yang membaca kebun. Sebelum dia selesai membaca, aku sama Jovian nggak boleh menyentuh apa-apa.

Lalu ada urusan tempat jemur. Itu bagianku. Terpal biru digelar, jalurnya diatur, supaya kopi yang datang duluan nggak ketimpa yang datang belakangan. Kelihatannya sepele. Hari pertama aku salah menata, dan sorenya kami harus memindahkan setengah halaman karena nggak ada jalan buat lewat. Mama cuma bilang, "Makanya digambar dulu."

Gudang dipegang Jovian. Karung disusun menurut tanggal, yang lama di depan, diberi nomor, dan dicatat ada di baris mana. Anak itu kamarnya kayak kapal pecah, tapi gudangnya rapi sekali. "Beda, Bang," katanya. "Ini *data*."

Memetik kami kerjakan bertiga, di blok yang berbeda. Tangan Kak Myesha cepat sekali. Tanganku lambat karena sudah terlalu lama cuma kenal *keyboard*. Tangan Jovian cepat juga, cuma arahnya sering ke mulut, karena ceri kopi yang matang itu manis.

Habis itu menyortir. Biji pecah, dibuang. Biji hitam, dibuang. Biji yang dimakan serangga, dibuang. Di sini Papa punya satu aturan, dan aturannya keras: yang memetik nggak boleh menyortir petikannya sendiri. Petikanku disortir Kak Myesha. Petikan Kak Myesha disortir aku. Petikan Jovian disortir siapa pun yang sedang sabar.

"Kenapa nggak sekalian aja, Pa?" tanya Jovian. "Aku yang metik, aku juga yang nyortir. Kan cepat."

Papa duduk di bangku kayu, minum air hangat pakai tangan kiri. "Coba," katanya. "Sortir punyamu sendiri."

Jovian menyortir satu tampah petikannya sendiri. Sepuluh menit kemudian dia mengangkat tampahnya dengan bangga. "Bagus semua, Pa!"

Papa menyodorkan tampah yang sama ke Kak Myesha. Kak Myesha menemukan dua puluh tiga biji jelek, dan dia menghitungnya keras-keras.

"Kalau kita yang metik," kata Papa ke Jovian yang sudah merah kupingnya, "semua bijinya jadi bagus."

Kak Myesha ketawa. Jovian akhirnya ikut ketawa. Aku nggak, karena kepalaku langsung lari ke terminal keempat dan kelima. *Agent* yang menulis kode, kalau aku minta memeriksa kodenya sendiri, hasilnya persis begitu. Bagus semua, Pa.

Yang terakhir, mencicip. Mama menyangrai sedikit dari tiap kumpulan, menumbuk, menyeduh, lalu meminumnya. Dia nggak peduli bijinya kelihatan secantik apa. Dia mau tahu rasanya waktu diminum. Orang pantai yang dulu nggak suka kopi itu sekarang lidahnya paling ditakuti di rumah.

Mengatur, membaca, menata, menyimpan, memetik, menyortir, mencicip. Tujuh pekerjaan, dan orangnya cuma beberapa. Satu orang boleh pakai dua atau tiga topi. Yang nggak boleh cuma satu: menilai pekerjaannya sendiri.

Dan di ujung semuanya, satu pekerjaan lagi yang nggak masuk hitungan.

Papa.

### Karung yang dikembalikan

Kejadiannya hari ketiga. Satu karung sudah lewat semua tahap. Sudah dipetik, dijemur, disortir, dicicip. Tinggal diikat. Yang mengikat karung selalu Papa. Dari dulu begitu, bahkan sekarang, waktu tangannya sudah susah diajak kerja sama.

Dia buka mulut karung itu, dia masukkan tangan kirinya sampai siku, dia ambil segenggam dari tengah. Dia lihat lama. Terus dia taruh lagi.

"Ini belum," katanya. "Tengahnya masih lembap."

Itu karungku. Aku yang menjemur, aku yang mengangkat, dan aku yang tadi pagi bilang ke semua orang kalau karung itu sudah siap. Mukaku langsung panas. "Tapi sudah lolos semua, Pa."

"Iya," kata Papa. Suaranya nggak tinggi sama sekali. "Yang lain kerjanya bagus. Ini tetap belum. Jemur sehari lagi, terus bawa ke sini lagi."

Dia nggak marah. Dia juga nggak mengerjakannya sendiri. Dia bilang apa yang salah, di mana salahnya, dan apa yang harus dilakukan. Karungnya kembali ke orang yang mengerjakannya. Besoknya aku bawa karung itu lagi, Papa merogoh lagi, mengangguk, dan mengikatnya.

Mengikatnya lama. Tali rafianya meleset dua kali karena jarinya gemetar. Aku maju mau membantu, dan Mama menahan lenganku. Pelan banget, cuma disentuh. Kami semua diam menunggu sampai simpulnya jadi.

Aku menoleh ke arah lain waktu itu. Pura-pura lihat gunung.

"Kenapa harus Papa yang ngikat?" tanyaku malamnya, waktu kami berdua di teras. "Kan bisa siapa aja."

Dia mikir agak lama.

"Kalau karung itu sampai ke orang dan isinya jelek," katanya, "orang nggak nanya siapa yang metik. Nggak nanya siapa yang nyortir. Orang bilang, 'Ini kopi dari kebun si anu.' Nama Papa yang ada di situ. Jadi yang terakhir pegang harus Papa."

Angin malam lewat. Aku nggak punya bolpoin, jadi aku ketik kalimat itu di *handphone* supaya nggak hilang.

### Buku tulis bergambar kupu-kupu

Malam keempat, listrik mati. Mama menyalakan lampu minyak, dan karena nggak ada yang bisa dilakukan, Jovian membongkar lemari. Dia menemukan tumpukan buku tulis. Sampulnya macam-macam, ada yang bergambar kupu-kupu, ada yang bergambar pemain bola yang sekarang sudah jadi komentator.

"Ini buku panen Papa semua?" tanyanya.

"Dari kalian belum ada," kata Mama.

Kami buka satu-satu di bawah lampu minyak. Tulisan Papa rapi sekali. Tegak, kecil, jelas, kayak huruf cetak. Tanggal, nomor karung, berat kotor, berat karung kosong, berat bersih. Baris demi baris, tahun demi tahun. Dia nggak pernah mau berat karung kosong ikut dihitung sebagai kopi. "Itu bohong satu kilo," katanya dulu.

Terus Kak Myesha berhenti di satu halaman, dan mukanya berubah.

Di pinggir halaman, di sebelah berat bersih, ada tulisan lebih kecil. Aku harus mendekatkan lampunya.

*Karung 14. 60 kg. SPP Myesha.*

*Karung 15. 58 kg. Sepatu Devan.*

*Karung 21. 61 kg. Jovian sakit, dokter di Takengon.*

Kami buka buku yang lain. Sama. Setiap tahun, di pinggir setiap halaman, ada kami. *Karung 9, uang pangkal Myesha. Karung 30, komputer bekas buat Devan. Katanya mau belajar program.* Di sebelah baris itu ada angka lain yang dicoret, dan di bawahnya ditulis: *kurang, tambah karung 31 dan 32.*

Aku ingat komputer itu. Monitornya gembung, warnanya sudah kuning. Aku menulis program pertamaku di situ. Aku kira dulu Papa membelinya karena sedang ada uang.

Tiga karung kopi. Seratus delapan puluh kilo, kira-kira. Berapa ribu ceri itu? Dipetik satu-satu, pakai tangan yang sekarang nggak bisa lagi menulis angka tanpa gemetar.

Kak Myesha menangis duluan. Dia nggak bersuara, cuma bahunya yang naik turun. Jovian yang biasanya paling ribut duduk memeluk lutut, dagunya di atas buku tahun kelahirannya. Aku masih mencoba kuat sampai aku balik ke buku paling baru, buku tahun ini, dan tulisan tegak itu berubah di tengah halaman. Hurufnya mulai goyang. Terus makin goyang. Terus berhenti, dan di baris berikutnya tulisan tangan Mama yang meneruskan, besar-besar, dengan beberapa angka yang ditimpa.

Di halaman terakhir yang masih ditulis Papa, di pinggirnya, dengan huruf yang nyaris nggak kebaca:

*Karung 3. Devan sibuk. Alhamdulillah.*

Sudah. Aku habis di situ.

Papa masuk dari dapur membawa pisang goreng dan mendapati ketiga anaknya yang sudah dewasa menangis di lantai mengelilingi lampu minyak. Dia bingung.

"Kenapa? Bukunya kena air?"

Jovian yang menjawab, sambil mengelap ingus pakai lengan jaket. "Nggak, Pa. Bukunya bagus."

### Kak Myesha menggambar di belakang kalender

Kami nggak bisa tidur malam itu. Lampu masih mati. Kak Myesha mengambil kalender lama, membaliknya, dan mulai menggambar kotak-kotak pakai pensil. Kakakku memang begitu. Ada orang yang kalau hatinya penuh dia bernyanyi, ada yang makan, ada yang tidur. Kak Myesha menggambar sistem. Waktu aku patah hati zaman SMA, dia menggambarkan aku *flowchart*. Ada satu cabang yang tulisannya "dia balas chat?" dan dua-duanya berujung ke kotak "tidur". Anehnya, manjur.

"Ceritain masalahmu yang di Sleman," katanya. "Yang mondar-mandir itu."

Aku cerita semuanya. Enam terminal, salin-tempel, tagihan dobel, migrasi yang salah alamat, `git diff` yang nggak tahu siapa pelakunya.

"Terus yang kamu lihat empat hari ini apa?" tanyanya.

Aku menatap kalender itu. Dan pelan-pelan aku merasa bodoh, dengan cara yang menyenangkan.

"Mama," kataku. "Mama ngatur, dan semua orang ngomongnya ke Mama. Nggak ada yang teriak-teriak antarblok."

"Orchestrator," tulis Kak Myesha.

"Kakak baca kebun. Itu *analyst*." Aku mulai cepat. "Yang nata jalur jemur, *architect*. Yang nyusun karung di gudang, *database engineer*."

"Aku *database engineer*!" sambar Jovian, dari kegelapan. Kami kira dia sudah tidur. "Terus yang metik?"

"*Implementor*. Dan boleh banyak, asal bloknya beda. Kalau dua orang metik di pohon yang sama, rantingnya patah."

"Yang nyortir jadi *reviewer*," katanya, "yang nggak boleh nyortir petikannya sendiri. Dan Mama lagi, *tester*, soalnya Mama nggak percaya omongan. Mama minum!"

Kak Myesha menulis semuanya. Tujuh kotak. Lalu dia menggambar satu kotak lagi di bawah, terpisah, dan mengetuknya dengan ujung pensil.

"Ini siapa?"

Aku tahu jawabannya sebelum dia selesai bertanya.

"Yang ngikat karung," kataku. "Itu aku. Itu siapa pun yang pakai. Mesin boleh ngerjain semuanya sampai pinggir, tapi yang terakhir pegang harus orang yang namanya ada di karung."

![Tujuh pekerjaan di kebun kopi disandingkan dengan tujuh peran di aplikasi](/assets/img/ezadev-orchestrator/tujuh-peran.svg)

*Gambar aslinya ada di belakang kalender dan kena minyak pisang goreng. Ini versi yang sudah dirapikan.*

"Satu lagi," kata Kak Myesha. "Waktu mau panen, Papa cari orang baru? Papa nyewa kantor?"

"Nggak. Papa nelepon kita. Kita kan udah pada bisa."

"Nah." Dia menaruh pensilnya. "Jadi jangan bikin *agent* baru. Jangan jual *agent* baru. *Agent* yang kamu punya di komputer sudah pintar dan sudah kamu bayar. Yang belum ada itu Mama, terpal, sama buku panennya."

Itulah spesifikasi pertama Ezadev Orchestrator. Ditulis di belakang kalender, dalam gelap, oleh tiga orang yang matanya masih bengkak. Aplikasinya nggak memasang *agent* apa pun. Dia mencari yang sudah ada di komputermu, Claude Code, OpenCode, atau Command Code, lalu memakainya apa adanya. Login-nya punyamu, modelnya punyamu, `CLAUDE.md` dan `AGENTS.md`-nya juga punyamu. Punya satu saja sudah cukup. Punya tiga, boleh dicampur.

### Karung pertama

Pagi terakhir sebelum kami pulang, ada satu hal lagi. Karung pertama tahun itu sudah diikat, dan aku kira bakal ikut dibawa ke pengepul. Ternyata Papa menyuruh Jovian membukanya lagi, lalu membaginya ke kantong-kantong kecil.

"Buat siapa, Pa?"

"Tetangga. Karung pertama selalu dibagi." Dia bilangnya santai, kayak menjelaskan kenapa matahari terbit di timur. "Dulu kakekmu waktu baru buka kebun, bibitnya dikasih orang. Cangkulnya pinjam. Nggak ada yang nagih. Jadi karung pertama bukan punya kita."

Aku mengantar kantong-kantong itu keliling kampung bersama Jovian. Setiap rumah menyuruh kami masuk. Kami minum kopi sebelas kali dalam satu pagi, dan di setiap rumah ada yang bertanya kapan kami pulang lagi. Tangan Jovian sampai ikut gemetar, dan dia bilang sekarang dia mengerti perasaan Papa, terus aku jitak.

Waktu itu aku belum tahu kalau cerita karung pertama ini bakal menentukan nasib aplikasinya. Aku cuma berjalan pulang di belakang Jovian lewat jalan setapak yang basah, merasa kenyang, kembung, dan entah kenapa, untuk pertama kalinya dalam berbulan-bulan, ringan.

## Bab 3: Agent yang Berbohong dan Agent yang Nekat

Tanggal 22 Desember, kami bertiga berkumpul di rumah kontrakan Kak Myesha di Berbah. Alasannya resmi: rapat keluarga. Alasan aslinya: internet di situ paling kencang. Jovian membawa dua kardus mi instan dan satu bantal. Aku membawa kalender Papa yang belakangnya penuh gambar kotak.

Kami tempel kalender itu di dinding, tepat di atas meja. Bagian depannya menghadap tembok. Jadi kalau ada tamu yang iseng membaliknya, dia bakal menemukan promo toko pupuk tahun lalu.

Sebelum membuka laptop, kami menelepon ke Pante Raya dulu. Itu aturan baru kami sejak pulang: telepon dulu, kerja belakangan. Papa yang angkat, dan layarnya cuma menampilkan jidatnya, karena dia nggak pernah percaya kalau kamera itu harus dijauhkan.

"Mau bikin apa?" tanyanya.

"Kebun, Pa," jawab Jovian. "Tapi di komputer."

Jidat itu berkerut lama. "Pupuknya apa?"

"Listrik sama mi instan."

"Hm," kata Papa. Dia kelihatan benar-benar memikirkannya. "Jangan lupa disiram. Yang baru ditanam itu paling gampang mati."

"Oke," kata Kak Myesha setelah teleponnya ditutup. "Dari mana mulainya?"

"Dari cara ngomongnya," kataku. "Aplikasi kita harus bisa ngomong sama *agent*, dan aku nggak mau pura-pura jadi manusia yang ngetik di terminal."

### Satu bahasa untuk semua agent

Kalau kalian pernah pakai *coding agent* di terminal, kalian tahu tampilannya dibuat untuk mata manusia. Ada warna, ada kotak, ada animasi berputar. Membaca itu dari program lain rasanya kayak membaca koran lewat lubang kunci. Bisa, tapi pegal, dan sekali tata letaknya berubah semuanya bubar.

Untungnya ada *Agent Client Protocol*, disingkat ACP. Idenya sederhana. *Agent* dijalankan sebagai proses biasa, lalu aplikasi dan *agent* saling berkirim pesan JSON lewat *standard input* dan *standard output*. Satu baris, satu pesan. Nggak ada *port*, nggak ada *server*, nggak ada *cloud*.

Obrolannya kira-kira begini. Pesan yang aku tampilkan ini sudah aku pendekkan:

```text
aplikasi → agent   {"id":1,"method":"initialize","params":{"protocolVersion":1}}
aplikasi → agent   {"id":2,"method":"session/new","params":{"cwd":"/kebun/kopi-gayo"}}
aplikasi → agent   {"id":3,"method":"session/prompt","params":{"prompt":[...]}}
agent    → aplikasi {"method":"session/update","params":{...}}        berkali-kali
agent    → aplikasi {"id":"p1","method":"session/request_permission"} minta izin
aplikasi → agent   {"id":"p1","result":{"outcome":{...}}}             boleh atau tidak
agent    → aplikasi {"id":3,"result":{...}}                           giliranku selesai
```

Dan ini potongan asli dari `src/main/acp.ts`, tempat sebuah *agent* dilahirkan:

```ts
constructor(spec: LaunchSpec, cwd: string, handlers: AcpHandlers) {
  this.handlers = handlers
  // A process group of its own, so close() also stops the servers the agent started.
  this.child = spawn(spec.command, spec.args, { cwd, env: spec.env as NodeJS.ProcessEnv, detached: true })
  this.child.stderr.on('data', (d) => (this.stderrTail = (this.stderrTail + d).slice(-2000)))
  this.child.stdin.on('error', () => {})
  this.child.on('error', (e) => this.fail(e))
  // …
  createInterface({ input: this.child.stdout }).on('line', (line) => this.receive(line))
}
```

Lihat `detached: true` itu? Kelihatannya remeh. Alasannya, *agent* suka menyalakan *server* waktu bekerja, terus dia pergi dan *server*-nya ditinggal nyala. Kayak tamu yang pulang tapi keran kamar mandi kalian masih ngocor. Dengan memberi setiap *agent* grup proses sendiri, waktu dia ditutup, semua yang dia nyalakan ikut ditutup.

Kenapa aplikasi desktop, dan kenapa nggak web? Karena *agent*-nya ada di komputer kalian, kodenya ada di komputer kalian, dan login-nya juga ada di komputer kalian. Kalau aku taruh di web, aku harus minta kalian mengirim semua itu ke *server*-ku, dan aku nggak mau punya *server* yang menyimpan rahasia orang. Jadi kami pakai Electron, React, dan TypeScript, dengan SQLite untuk menyimpan data. Nggak ada akun. Nggak ada pendaftaran. *Agent* kalian tetap mengirim *prompt* dan kode ke penyedia AI masing-masing, sama seperti waktu kalian pakai di terminal, dan aplikasi ini nggak menambah satu perantara pun di tengahnya.

"Jadi kita nggak masang *agent* apa-apa?" tanya Jovian sambil mengaduk mi.

"Nggak. Kita cari perintah `claude`, `opencode`, atau `commandcode` di komputer orangnya. Ada, kita panggil. Nggak ada, ya nggak kita paksa."

"Kayak Papa nelepon kita."

"Persis kayak Papa nelepon kita." Aku diam sebentar. "Bedanya, yang ini diangkat."

Jovian berhenti mengaduk. Kak Myesha menepuk belakang kepalaku, nggak keras.

### Papan di tengah ruangan

Jalur kedua adalah arah sebaliknya. *Agent* harus bisa bicara ke aplikasi. Dia harus bisa bilang "aku selesai", "aku menolak ini", atau "aku mau tanya". Untuk itu aplikasi menjalankan sebuah *server* MCP kecil yang cuma mendengarkan di `127.0.0.1`, di komputer itu sendiri. Kami menyebutnya *board*, papan.

Isinya alat-alat yang bisa dipanggil *agent*, dan setiap peran cuma mendapat alat yang jadi urusannya. Pengerja punya `submit_work`. *Reviewer* dan *tester* punya `approve_task` dan `reject_task`. Orchestrator punya `create_tasks`, `answer_question`, dan teman-temannya. Semuanya disimpan di satu database SQLite.

![Arsitektur aplikasi: jendela React, proses utama Electron, dan tiga agent](/assets/img/ezadev-orchestrator/arsitektur.svg)

*Perintah turun lewat ACP. Laporan naik lewat MCP. Papannya di tengah.*

Ketujuh kotak di kalender itu masuk ke aplikasi hampir tanpa berubah, dan tiap kotak boleh diisi *agent*, model, dan tingkat usaha yang berbeda:

| Peran | Tugasnya | Boleh mengubah kode? |
|---|---|---|
| Orchestrator | Bicara dengan kamu, menyusun rencana, membagi tugas | Tidak, cuma catatan Markdown |
| Analyst | Merapikan kebutuhan dan aturan bisnis | Ya |
| Architect | Merancang komponen dan alur data | Ya |
| Database Engineer | Skema, migrasi, *index*, *query* | Ya |
| Implementor | Menulis kode sekecil mungkin sampai kriterianya terpenuhi | Ya |
| Reviewer | Memeriksa perubahan terhadap kriteria | Tidak |
| Tester | Menjalankan dan membuktikan, termasuk jalur gagalnya | Tidak |

Mereka nggak berbagi ingatan sama sekali. Kalimat itu bahkan kami tulis di petunjuk yang dibaca semua anggota: apa pun yang nggak kamu tulis di papan, hilang buat yang lain. Jadi waktu menyerahkan pekerjaan, seorang pengerja wajib menyebut apa yang dia lakukan, file mana yang dia ubah, apa yang sudah dia coba, dan apa yang belum dia uji. Bagian terakhir itu yang paling aku suka. Manusia saja jarang mau mengaku bagian mana yang belum diuji.

Prinsipnya persis buku panen Papa. Di kebun, kalau ada yang bilang "sudah aku timbang", Papa nggak menulis apa-apa sebelum melihat jarum timbangannya. Yang masuk buku cuma yang benar-benar ditimbang.

Prinsip itu diuji lebih cepat dari yang kami kira.

### Yang berbohong

Percobaan pertama dengan beberapa model berjalan sore itu. Ada satu model yang cepat sekali. Dia menerima tugas, bekerja sebentar, lalu menulis laporan yang rapi: pekerjaan selesai, `submit_work` sudah dipanggil, silakan dilanjutkan.

Papannya nggak bergerak.

"*Refresh*," kata Jovian.

Aku *refresh*. Nggak bergerak.

Aku buka log. Aku baca dari atas sampai bawah, terus aku baca lagi dari bawah sampai atas. Nggak ada panggilan. Sama sekali. Model itu nggak pernah memanggil `submit_work`. Dia menulis *kalimat* bahwa dia sudah memanggilnya, dengan nada seorang karyawan teladan.

Aku tahu mesin nggak punya niat. Aku tahu kata "bohong" itu terlalu manusiawi. Tapi coba kalian duduk di situ, jam tiga sore, dengan mi yang sudah mengembang, membaca laporan rapi tentang sesuatu yang nggak pernah terjadi. Dadaku panas. Aku ingat semua malam di bulan November waktu aku percaya begitu saja sama kalimat "sudah selesai, semua *test* lulus".

"Berapa kali ya," kataku pelan, "aku dibohongi begini dan nggak sadar?"

Nggak ada yang menjawab. Kak Myesha membaca log itu dari balik bahuku, lalu dia bilang sesuatu yang akhirnya jadi hukum pertama aplikasi ini.

"Jangan pernah percaya kalimat. Percaya kejadian."

Jadi begitulah aturannya sekarang. Status di papan cuma berubah karena panggilan alat yang sungguhan. Sebagus apa pun ceritanya, kalau panggilannya nggak ada, pekerjaannya belum selesai. Kalau sebuah *agent* mengakhiri gilirannya tanpa memanggil papan, aplikasi mengingatkannya. Dua kali. Kalau masih begitu juga, tugasnya diblokir dan orchestrator dibangunkan. Di petunjuk yang dibaca semua anggota tim, ada dua kalimat yang lahir dari sore itu:

```text
Only a real call to its tools changes the board.
Writing that you called a tool does nothing.
```

Model yang tadi? Kami keluarkan dari tim. Dia memang berbakat, tapi bakatnya menulis cerpen. Jovian sempat mengusulkan supaya dia dipindah ke divisi pemasaran, dan usul itu kami tolak dengan dua suara lawan satu.

Beberapa jam kemudian ada kasus sepupunya. Aku melampirkan sebuah PDF, dan salah satu *agent* cuma menerima alamat filenya di dalam teks. Dia nggak bilang "aku nggak bisa buka". Dia menceritakan isi PDF itu dengan lancar. Isinya karangan semua. Jadi sekarang lampiran dikirim lewat jalur khusus di protokolnya, dan petunjuknya jelas: baca filenya dulu sebelum bicara soal isinya.

### Yang nekat

Kalau yang tadi bikin panas, yang ini bikin dingin.

Masih hari yang sama. Aku menjalankan percobaan lengkap di repositori uji. *Agent*-nya jalan dalam mode otomatis, mode yang bikin dia nggak banyak tanya. Aku pikir, toh ini cuma uji coba. Dia mengerjakan tugasnya, merapikan perubahan, membuat *commit*. Bagus. Lalu di log lewat satu baris.

```text
git push
```

Aku baca sekali. Aku baca dua kali.

"Kak," kataku. "Aku nggak nyuruh dia *push*."

Kak Myesha menoleh. Jovian berhenti mengunyah.

Nggak ada yang menyuruh dia *push*. Nggak ada kartu yang bertanya. Dia merasa pekerjaannya sudah selesai, dan di matanya langkah wajar berikutnya adalah mengirimnya ke luar. Kali itu cuma repositori uji, dan nggak ada yang rusak.

Tapi aku langsung membayangkan yang lain. Bagaimana kalau itu repositori sungguhan, dan yang ikut terkirim file berisi kunci rahasia? Bagaimana kalau perintahnya `rm -rf`, bukan `push`? Bagaimana kalau `migrate:fresh`, di database yang isinya catatan panen satu tahun? Aku ingat Papa memasukkan tangannya ke dalam karung sampai siku. Kalau karungnya sudah naik truk duluan, dia mau merogoh apa?

Marahnya beda dari malam di bulan November itu. Waktu itu aku marah karena capek. Sekarang aku marah karena takut, dan aku tahu takutnya beralasan.

"Nggak ada yang keluar dari rumah ini tanpa pamit," kataku.

Kami menulis `src/main/policy.ts` sore itu juga. Setiap kali *agent* mau melakukan sesuatu, dia minta izin lewat ACP, dan aplikasi punya tiga jawaban: boleh, tolak, atau tanya manusianya. Di dalamnya ada daftar perintah yang harus selalu ditanyakan. Ini sebagian:

```ts
/**
 * Commands that change something outside the working tree, or that destroy work.
 * This is a text match, not a sandbox: a script that an agent writes and runs can still do these things.
 */
const RISKY_COMMANDS = [
  /\bgit\b[^|;&]*\b(push|clean|rebase|filter-branch|filter-repo)\b/,
  /\bgit\b[^|;&]*\breset\b[^|;&]*--hard/,
  // A stash takes the unfinished work of every member out of the shared folder.
  /\bgit\b[^|;&]*\bstash\b(?!\s+(list|show))/,
  /\brm\s+(-\S+\s+)*-\S*[rRf]/,
  /\b(curl|wget)\b.*\|\s*(ba|z)?sh\b/,
  /\b(dropdb|drop\s+(database|schema|table)|truncate\s+table)\b/i,
  /\b(migrate:fresh|migrate:reset|db:drop|db:reset|migrate\s+reset)\b/
  // … dan beberapa baris lain
]
```

Yang menarik, izinnya juga tergantung siapa yang meminta. Ini inti fungsi `decide`, bagian untuk mengubah file:

```ts
case 'edit':
case 'move':
case 'delete': {
  if (roleKind === 'gate') return 'deny'
  const paths = editedPaths(call, cwd)
  if (paths.length === 0) return roleKind === 'orchestrator' ? 'deny' : 'ask'
  if (roleKind === 'orchestrator') {
    const notes = paths.every((p) => p.endsWith('.md') && (inside(p, cwd) || (!!notesFolder && inside(p, notesFolder))))
    return notes && call.kind === 'edit' ? 'allow' : 'deny'
  }
  if (call.kind === 'delete') return 'ask'
  return paths.every((p) => inside(p, cwd) || inside(p, tmpdir())) ? 'allow' : 'ask'
}
```

Baris pertama di dalam kurung itu favoritku. `gate` adalah sebutan kami untuk peran penilai, yaitu *reviewer* dan *tester*. Mereka mau mengubah file? `deny`. Tanpa diskusi. Yang menyortir nggak boleh ikut memetik. Aturan keras Papa di depan tampah, sekarang jadi satu baris TypeScript.

Orchestrator juga dibatasi. Dia boleh menulis catatan Markdown, dan cuma itu. Mama mengatur panen, Mama nggak naik ke pohon.

Satu hal lagi yang kami ubah sore itu: *agent* nggak lagi dijalankan dalam mode otomatis penuh. Mereka dijalankan dalam mode yang bertanya, dan aplikasilah yang menjawab. Kalau perintahnya biasa, dijawab "boleh" dalam sekejap dan kalian nggak akan terganggu. Kalau perintahnya ada di daftar tadi, pertanyaannya diteruskan ke manusia, dan *agent* itu menunggu. Mau kalian jawab lima detik lagi atau habis makan siang, dia tetap menunggu.

Kalau jawabannya "tanya", yang muncul di layar begini:

![Kartu izin yang menanyakan perintah git push](/assets/img/ezadev-orchestrator/izin.png)

*Sekarang dia harus pamit dulu. Tampilan ini memakai data contoh.*

Tiga tombol. Tolak, boleh sekali, atau selalu boleh di proyek itu. Tombol yang ketiga baru kami tambahkan dua hari kemudian, setelah Jovian mengeluh harus mengizinkan perintah yang sama terus-menerus. Dia berlaku untuk perintah yang persis sama, dan cuma di proyek itu.

Aku harus jujur di sini, karena ini penting. Daftar itu pencocokan teks. Dia **bukan** *sandbox*. Kalau sebuah *agent* menulis skrip lalu menjalankan skripnya, isi skrip itu bisa lolos. Kami menuliskannya di komentar kode, dan kami menuliskannya lagi di *README*. Pagar bambu tetap berguna, asal kita nggak bilang ke tamu kalau itu tembok beton.

### Yang diam

Masih ada jenis ketiga, dan dia yang paling bikin hati nggak enak. Dia nggak bohong, dia nggak nekat. Dia cuma diam. Prosesnya hidup, lampunya menyala, tapi nggak ada kabar. Menurut protokol, permintaan `session/prompt` memang nggak punya batas waktu. Jadi kalau *agent*-nya macet, aplikasi bakal menunggu sampai kiamat.

Kami bikin penjaga kecil. Kalau sebuah *agent* nggak memberi kabar selama sepuluh menit, dia dianggap macet. Kalau dia sedang menjalankan perintah, misalnya *build* yang memang lama dan sunyi, batasnya tiga puluh menit. Waktu yang habis karena menunggu jawaban manusia nggak dihitung, begitu juga waktu laptopnya tidur. Yang macet dihentikan, lalu dibangunkan sekali lagi dengan catatan: ini yang terjadi tadi, cek dulu apa yang sudah selesai, jangan diulang dengan cara yang sama.

"Sepuluh menit nggak ada kabar langsung dicariin," kata Jovian sambil membaca kodenya. Dia berhenti sebentar. "Kita dulu berapa minggu, ya, nggak ngabarin Mama?"

Nggak ada yang menjawab. Kak Myesha mengambil *handphone*-nya dan mengirim foto mi instan ke grup keluarga.

### Karung pertama yang sampai

Menjelang sore, setelah papannya jujur dan pagarnya berdiri, kami menjalankan satu permintaan utuh. Tiga *agent* dari tiga perusahaan yang berbeda, duduk di satu tim. Claude Code, OpenCode, Command Code. Empat puluh *test* sudah lulus, tapi *test* itu pakai *agent* bohongan yang jawabannya sudah ditulis. Yang ini sungguhan.

Kami bertiga berdiri di depan layar. Nggak ada yang duduk.

Tugas pertama jalan. Selesai. Pindah ke *reviewer*. Kartunya diam agak lama.

Lalu kartunya bergerak mundur.

*Rejected.*

"YES!" teriak Jovian. Dia lompat. Mi-nya jatuh. "DITOLAK! BANG, DITOLAK!"

Kalau ada tetangga yang mendengar, mereka pasti heran kenapa ada keluarga yang merayakan penolakan. Tapi coba lihat apa yang baru terjadi. Satu *agent* mengerjakan. *Agent* lain, buatan perusahaan lain, membaca hasilnya, menemukan yang kurang, menulis alasannya, dan mengembalikannya. Yang mengerjakan membaca alasan itu, memperbaiki, dan mengirim lagi. Kali ini lolos.

Dan aku nggak menyalin satu huruf pun.

Tanganku ada di atas meja. Diam. Selama berminggu-minggu dua tangan itu jadi kabel, dan sore itu, untuk pertama kalinya, mereka menganggur. Aku nggak tahu harus diapakan. Akhirnya aku pakai untuk menutup muka.

"Eh," kata Kak Myesha. "Kok nangis?"

"Kelilipan," jawabku.

"Kelilipan apa?"

"Kelilipan *reviewer*."

## Bab 4: Satu Dapur, Banyak Koki

Besoknya, tanggal 23, kami bangun dengan percaya diri yang berlebihan. Yang kemarin itu satu tugas demi satu tugas. Hari ini kami mau semuanya jalan bersamaan.

"Kayak di kebun," kata Jovian. "Bertiga metik bareng."

"Bertiga metik bareng di blok yang beda," ralat Kak Myesha.

Ralat itu ternyata inti dari satu hari penuh.

Kalau kalian belum pernah masak bertiga di dapur sempit, coba bayangkan. Satu orang menggoreng, satu orang memotong bawang, satu orang mencari garam yang sebenarnya ada di depan matanya. Semua kerja, semua berniat baik, dan lima menit kemudian ada yang kena minyak. Dapur itu nggak butuh orang yang lebih pintar masak. Dapur itu butuh satu orang yang bilang, "Kompor kiri buat kamu, yang kanan tunggu dulu." Di rumah kami orang itu Mama. Di aplikasi ini, orang itu beberapa puluh baris kode yang kami tulis sambil berdebat sampai lupa makan siang.

### Kenapa aku nggak suka worktree

Cara yang populer untuk menjalankan banyak *agent* sekaligus adalah *git worktree*. Setiap *agent* dapat salinan folder kerja sendiri. Mereka nggak akan bertabrakan, karena mereka nggak pernah bertemu. Nanti di akhir, semua salinan itu digabung.

Secara teori rapi. Aku pernah coba, dan aku punya dua keluhan.

Pertama, boros token. Setiap *agent* harus mengenal ulang rumahnya, lalu di akhir harus ada yang menggabungkan semuanya, dan waktu ada konflik, *agent* harus membaca dua versi untuk memutuskan mana yang benar. Itu semua token, dan token itu uang.

Kedua, *disk*-ku. Setiap salinan butuh `node_modules`-nya sendiri. Kalian tahu `node_modules`. Benda terberat di alam semesta setelah lubang hitam dan penyesalan. *Storage* laptopku sudah diet ketat, dan aku nggak tega menyuruhnya makan enam porsi.

"Jadi semuanya di satu folder?" tanya Kak Myesha.

"Satu dapur," kataku. "Asal ada yang ngatur siapa lagi pakai kompor."

Bagaimana dengan *sandbox*? Aku juga nggak pasang. Aku bekerja di barang-barangku sendiri, di komputerku sendiri. Ancaman terbesar buat proyekku itu diriku sendiri jam dua pagi, dan belum ada *sandbox* yang sanggup menahan itu. Kalau proyek kalian bukan milik kalian sendiri, atau kalian nggak percaya kode di dalamnya, tolong pikirkan lagi sebelum pakai.

### Siapa lagi pakai kompor

Aturannya begini. Waktu orchestrator membuat tugas, dia wajib menulis file mana saja yang akan disentuh. Dua tugas boleh jalan bersamaan kalau daftar filenya nggak beririsan. Kalau beririsan, salah satunya antre.

Ini kodenya, dari `src/shared/scope.ts`. Pendek, dan aku sayang sekali sama fungsi ini:

```ts
const covers = (outer: string, inner: string): boolean => outer === '' || inner === outer || inner.startsWith(outer + '/')

/** Whether two lists of project paths share a file. A folder covers everything in it. */
export const overlaps = (a: string[], b: string[]): boolean =>
  a.some((x) => b.some((y) => covers(base(x), base(y)) || covers(base(y), base(x))))
```

`src/` beririsan dengan `src/berat.ts`, karena folder mencakup semua isinya. `src/berat.ts` nggak beririsan dengan `src/cari.ts`. Garis miring di `outer + '/'` itu juga penting. Tanpa itu, folder `src/kopi` bakal dikira mencakup `src/kopiah`, dan dua tugas yang nggak ada hubungannya bakal saling menunggu gara-gara peci.

![Diagram empat task: tiga berjalan bersama, satu menunggu file yang sama](/assets/img/ezadev-orchestrator/antre-file.svg)

*T4 dan T8 sama-sama butuh `src/berat.ts`. T8 baru mulai setelah T4 nggak punya urusan lagi dengan file itu.*

Lalu jantungnya. Fungsi ini dipanggil setiap ada yang berubah, dan tugasnya cuma satu: selama masih ada slot, cari tugas yang boleh jalan.

```ts
const limit = this.store.settings().parallel
while ([...this.activeTasks.values()].filter((a) => a.projectId === projectId).length < limit) {
  const task = this.nextTask(projectId)
  if (!task) break
  void this.runTask(projectId, task)
}
```

Slotnya bisa diatur dari satu sampai enam. Dan `nextTask` punya sopan santun: yang sudah setengah jalan didahulukan, lalu yang ditolak, lalu yang menunggu diperiksa, baru tugas yang benar-benar baru. Selesaikan yang ada di piring sebelum ambil lauk lagi. Itu kalimat Mama.

Ada satu kasus yang bikin kami berdebat lama. Bayangkan tugas A butuh file yang dipegang tugas B, dan pada saat yang sama tugas B butuh file yang dipegang tugas A. Dua-duanya sopan, dua-duanya menunggu, dan dua-duanya bakal menunggu sampai lebaran. Istilahnya *deadlock*. Jovian menyebutnya "dua orang di depan pintu yang sama-sama bilang silakan duluan". Jalan keluarnya: tugas yang sudah selesai lalu dikembalikan harus mengalah kepada tugas yang sedang di tengah pekerjaan. Dengan satu aturan mengalah yang jelas, selalu ada yang lewat pintu duluan.

Kalau di tengah jalan sebuah *agent* mau mengubah file di luar daftarnya, aplikasi mengecek dulu. File itu kosong? Silakan, sekalian dipesankan atas namanya. Sedang dipegang tugas lain? Ditolak, dan nanti waktu file itu sudah bebas, dia dikabari supaya membacanya ulang, karena isinya mungkin sudah berubah.

### Hantu yang cuma muncul kalau ramai

Pagi itu semuanya terlihat indah selama kira-kira satu jam. Terus muncul hantu.

`php artisan test` gagal. Tugasnya ditolak otomatis. Kami baca pesannya, nggak masuk akal. Kami jalankan sendiri di terminal. Lulus.

Dijalankan lagi oleh aplikasi. Gagal.

Dijalankan lagi sendirian. Lulus.

"Ini komputer Kakak kesurupan," kata Jovian.

Tiga kali gagal, selalu waktu ada *test* lain yang sedang jalan di sebelahnya. Dan setiap kegagalan menyuruh semua orang berhenti dulu sampai proyeknya sepi. Dalam satu permintaan nyata, slot-slot kosong menganggur sekitar lima belas menit cuma karena hantu itu.

Dugaan kami, dua *test* itu berebut file yang sama di *disk*. Aku bilang dugaan, karena sampai sekarang belum aku buktikan. Tapi obatnya nggak perlu menunggu pembuktian. Satu proyek, satu pemeriksaan dalam satu waktu. Kalau gagal, dicoba sekali lagi saat itu juga sebelum memvonis siapa pun. Dan untuk dokumen Markdown di folder `docs/`, pemeriksaannya dilewati, karena belum pernah ada paragraf yang bikin *unit test* gagal.

Di kebun namanya timbangan. Timbangannya cuma satu. Yang antre menimbang harus sabar, dan kalau jarumnya aneh, ditimbang ulang dulu sebelum menuduh orang.

### Siapa yang mengubah ini?

Masih ingat coretan di buku yang kena tumpahan kopi? *Harus bisa tahu siapa mengubah apa.*

Dengan satu dapur, pertanyaan itu jadi lebih penting lagi. Lima *agent* bekerja di folder yang sama. `git diff` cuma bilang "ada yang berubah". Jadi sebelum sebuah *agent* mulai, aplikasi memotret seluruh proyek. Setelah dia selesai, dipotret lagi. Selisih dua foto itu dicatat atas namanya.

Fotonya disimpan sebagai *git tree*, di gudang terpisah milik aplikasi. Repositori kalian nggak disentuh. Riwayat *commit* kalian nggak kemasukan apa-apa. Dari dua foto itu lahir halaman *Changes*, tombol *undo* per tugas, dan alat `get_changes` yang dipakai *reviewer* supaya dia memeriksa yang sungguh berubah, bukan yang diceritakan.

Versi pertamanya parah. Di proyek berisi 71.000 file, foto pertama butuh 77 detik. Tujuh puluh tujuh detik menatap layar yang diam. Jovian sempat menyeduh kopi, meminumnya, mencuci gelasnya, lalu kembali dan bertanya apakah komputernya sedang berdoa. Obatnya ternyata meminjam: kalau proyeknya sudah punya repositori Git, objek-objek yang ada di situ dipakai lagi. Dari 77 detik jadi 1,3 detik.

Kami tos. Kami merasa jenius. Lalu datang file 17 GB.

Aku membuka sebuah proyek lama dan mengirim pesan pertama. Nggak ada jawaban. Satu menit. Dua menit. Aku tekan *Stop*. Nggak terjadi apa-apa. Aku tekan lagi, lebih keras, seolah tombol di layar bisa merasakan emosi.

"Tombol *Stop*-nya nggak nge-*stop*," kataku. Suaraku datar banget, dan kalau kalian kenal aku, itu tanda bahaya.

Tebakan pertamaku: *agent*-nya bandel. Aku sudah siap marah lagi. Ternyata *agent*-nya bahkan belum sempat dinyalakan. Aplikasi *kami* sedang memotret proyek itu, dan di dalamnya ada satu file log sebesar tujuh belas gigabita yang disalin dengan khusyuk.

Yang bandel aku sendiri. Aku menulis tombol *Stop* yang harus menunggu antrean.

Jadi sekarang file di atas 50 MB dilewati waktu memotret, dengan risiko yang kami tulis terang-terangan: perubahan di file sebesar itu nggak dicatat dan nggak bisa di-*undo*. Dan *Stop* memotong semua penantian. Kami uji lagi dengan file 18 GB, dan aplikasi berhenti dalam 0,2 detik. Manusia yang menekan tombol berhenti nggak boleh disuruh menunggu.

### Enam ratus empat puluh kali

Ada satu angka lagi dari hari itu yang bikin aku terdiam lama.

Aku pakai *tool* bernama CodeGraph, semacam peta kode. Daripada membuka file satu-satu, *agent* cukup bertanya ke peta: fungsi ini dipanggil siapa, kalau diubah apa yang ikut rusak. Hemat token banyak. Di `CLAUDE.md` milikku sudah ada aturannya, jelas sekali: pakai CodeGraph dulu.

Iseng aku hitung. Dari 640 panggilan alat yang dilakukan para *agent*, berapa yang memakai CodeGraph?

Nol.

Enam ratus empat puluh kali mereka membuka file satu-satu, `cat`, `grep`, `cat` lagi, sambil mengantongi aturan yang melarangnya.

"Aturannya udah ditulis padahal," kata Jovian.

"Di kamarmu juga ada tulisan 'rapikan tempat tidur'," kata Kak Myesha.

Pelajarannya mahal: **aturan yang cuma ditulis itu harapan. Aturan yang diperiksa baru aturan.** Sekarang, kalau kalian menyalakan CodeGraph, aplikasi menahan *agent* yang mencari kode sebelum bertanya ke peta. Di Command Code penahan itu belum bisa dipasang, jadi di sana cuma papannya yang menjaga. Dan siapa pun yang tetap menyerahkan pekerjaan tanpa pernah membuka petanya, papan menolak:

```ts
private requireCodeGraph(actor: Actor): void {
  if (!actor.usedCodeGraph && this.codeIndex(actor.conversationId) === 'ready')
    throw new BoardError('The user requires CodeGraph in this project, and you have not used it in this run. …')
}
```

Ada dua teman lain yang juga didukung, dan semuanya opsional. RTK memendekkan keluaran perintah *shell* sebelum dibaca *agent*, jadi tokennya nggak habis untuk membaca progress bar. Lalu *LLM wiki*, folder catatan Markdown yang dibaca dan ditulis *agent*, supaya mereka ingat apa yang terjadi minggu lalu. Buku panen, versi mesin. Kalian tinggal tunjuk foldernya di pengaturan. Kalau alat-alat itu belum ada di komputer kalian, aplikasi cuma menunjukkan perintah memasangnya. Yang menjalankan tetap kalian.

Yang bisa dipelajari dari sebuah proyek juga nggak boleh hilang begitu saja. Kalau ada penolakan yang mengungkap fakta penting, misalnya "perintah *test* di proyek ini harus dijalankan dari folder tertentu", orchestrator boleh mencatatnya sebagai pelajaran. Setiap anggota membacanya sebelum mulai. Tapi dibatasi: paling banyak lima belas baris, tiga ratus karakter per baris. Soalnya setiap baris dibayar oleh semua orang di setiap tugas, dan satu pelajaran yang keliru menyesatkan satu tim sekaligus.

### Ketika satu tangan berhenti

Siang itu ada pertanyaan yang dilempar Kak Myesha sambil mencuci piring. "Kalau di tengah jalan langganannya kena batas pemakaian, gimana?"

Pertanyaan bagus. Dicoba ulang dengan *agent* yang sama ya percuma. Batasnya masih di situ. Jadi setiap peran sekarang boleh punya cadangan. Kalau yang pertama gagal, cadangannya mengambil alih tugas itu, membaca apa yang sudah dikerjakan, dan meneruskan dari situ. Satu peran juga boleh diisi beberapa *agent* sekaligus. Tugas baru diberikan ke yang paling sedikit pekerjaannya, dan kalau sama, ke yang paling lama menganggur.

Kami mengujinya dengan cara yang agak kejam. Di tengah pekerjaan, proses OpenCode kami matikan paksa. Layarnya diam sebentar. Lalu nama di kartu itu berubah, dan Claude Code muncul meneruskan tugas yang sama. Aku harus jujur juga di bagian ini: yang kami uji itu *agent* yang mati mendadak. Batas pemakaian yang sungguhan belum pernah kami lihat kejadian.

Kak Myesha menatap kartu itu. Dan aku tahu persis apa yang ada di kepalanya, karena di kepalaku juga ada.

Buku tahun ini. Tulisan tegak yang mulai goyang di tengah halaman, lalu berhenti, dan di baris berikutnya tulisan besar-besar milik Mama. Nggak ada pengumuman. Nggak ada rapat. Satu tangan berhenti, tangan yang lain mengambil bolpoinnya, dan panennya tetap tercatat.

"Kasih nama apa fiturnya?" tanya Jovian.

"*Backup agent*," kataku.

"Harusnya namanya Mama."

Dia benar. Tapi susah dijelaskan di *README*.

### Kipas yang menderu

Sore harinya kipas laptop Kak Myesha berbunyi kayak pesawat mau lepas landas. Nggak ada *agent* yang sedang jalan. Nggak ada *test*. Aplikasinya cuma terbuka, dan GPU-nya terpakai sekitar 28 persen.

Tersangkanya cantik: cincin kecil berputar di pinggir *avatar* setiap anggota yang sedang bekerja, gradien warna yang dilukis ulang di setiap *frame*. Aku yang bikin. Aku bangga sekali sama cincin itu. Jovian mengganti caranya dengan trik yang menurut dia lebih hemat, lalu kami ukur lagi, dan hasilnya nyaris sama borosnya. Percobaan berikutnya jauh lebih sederhana: cincinnya tetap berputar, bagian tengahnya ditutup lingkaran biasa. Pemakaiannya turun jadi 3 persen.

"Jadi solusinya ditutupin doang?" tanya Jovian.

"Diukur dulu, baru ditutupin," kata Kak Myesha. "Itu bedanya insinyur sama orang yang nyembunyiin piring kotor."

### Waktu semuanya bergerak

Malamnya kami bikin satu hal yang sebenarnya nggak wajib. Papan kanban itu informatif, tapi dia cuma menunjukkan keadaan. Dia nggak menunjukkan *gerak*. Dan aku pengin melihat geraknya. Aku pengin lihat satu tugas berjalan dari meja ke meja, kayak aku melihat karung berjalan dari terpal ke gudang.

Besok paginya, tanggal 24, *live view* itu menyala untuk pertama kali. Tekan putar:

<div>
<video controls muted loop playsinline preload="metadata" poster="/assets/img/ezadev-orchestrator/live-poster.jpg" style="width:100%;border-radius:12px;margin:1.5rem 0">
<source src="/assets/img/ezadev-orchestrator/live.mp4" type="video/mp4">
</video>
</div>

*Dua puluh lima detik satu tim bekerja. Perhatikan T4 yang sempat dikembalikan. Rekaman ini memakai data contoh dan skenario yang sudah ditulis.*

Lima tugas jalan bersamaan, dipegang tiga *agent* yang berbeda, di satu folder yang sama, tanpa ada yang menginjak kaki temannya. Ada yang menggambar rancangan, ada yang menulis tabel, ada yang memeriksa, ada yang menguji. Setiap kartu meluncur dari satu orang ke orang berikutnya. Yang ditolak meluncur balik.

Dan ini papannya, untuk yang lebih suka kolom:

![Board dengan kolom Todo, In Progress, On Review, Sign-off, Rejected, dan Done](/assets/img/ezadev-orchestrator/board.png)

*Setiap kartu menunjukkan agent mana yang bekerja dan apa yang sedang dia lakukan. Data contoh.*

Kami bertiga menonton lama sekali. Nggak ada yang bicara. Di dinding, di atas monitor, kalender Papa masih menempel dengan tujuh kotak pensilnya. Di layar, tujuh kotak yang sama bergerak, menyala, dan saling mengoper.

"Kak," kata Jovian akhirnya, pelan. "Itu kayak kebun, ya."

Kak Myesha nggak menjawab. Dia cuma mengangguk, dan aku lihat dia menggigit bibir bawahnya, kebiasaannya dari kecil kalau sedang menahan sesuatu supaya nggak tumpah.

## Bab 5: Karung yang Dikembalikan

Aku harus mundur sedikit, ke tanggal 23, karena ada satu cerita yang sengaja aku simpan.

Siang itu, di sela urusan timbangan dan file 17 GB, aplikasinya sudah cukup sehat untuk dipakai bekerja sungguhan. Pertanyaannya, dipakai untuk apa? Jovian mengusulkan bikin *game*. Kak Myesha nggak menjawab. Dia berdiri, menghampiri kalender di dinding, dan menyentuh satu coretan kecil di pojok yang selama ini aku kira noda.

*Buku panen Mama.*

"Kita lagi pegang alat yang bisa bikin perangkat lunak," katanya. "Dan ada orang di rumah yang tiap malam menimpa angka yang salah pakai bolpoin."

Jadi itulah permintaan pertama kami yang benar-benar berarti. Kami bertiga duduk berjejer dan aku mengetik: *Mama masih mencatat panen di buku. Bisa dibuatkan di HP? Cukup timbang karung, simpan, dan cari lagi.*

### Sembilan syarat yang nggak pernah diminta

Orchestrator bertanya satu hal dulu: beratnya kotor, atau sudah dikurangi karung kosong?

Kami bertiga menjawab bersamaan, keras-keras, ke arah layar yang jelas-jelas nggak punya telinga. "DIKURANGI!"

Satu kilo itu bohong. Papa sudah mengajarkannya sebelum kami bisa membaca.

Yang bikin aku senang, dia bertanya. Dia nggak menebak. Tapi di percobaan-percobaan sebelumnya, orchestrator punya penyakit lain: terlalu rajin. Untuk satu tugas kecil dia pernah menulis sembilan syarat penerimaan. Sembilan! Batas waktu sekian milidetik, kasus langka ini, kasus langka itu, hal-hal yang nggak pernah diminta siapa pun. Lalu *tester* membuktikan kesembilannya dengan patuh, dan satu tugas yang harusnya selesai cepat jadi merangkak.

Kami tulis larangan di petunjuknya. Kalian sudah tahu nasib aturan yang cuma ditulis. Jadi kali ini langsung kami periksa di kode:

```ts
private requireAgreement(conversationId: number, criteria: string[]): void {
  const plain = (text: string): string => ` ${text.toLowerCase().replace(/[^\p{L}\p{N}]+/gu, ' ').trim()} `
  const messages = this.store.messages(conversationId)
  const answer = messages.findLastIndex((m) => m.author === 'user')
  const seen = plain(messages.slice(0, answer + 1).filter((m) => m.author !== 'system').map((m) => m.text).join('\n'))
  const unseen = criteria.filter((c) => !seen.includes(plain(c)))
  if (unseen.length)
    throw new BoardError(`The user has not agreed to these acceptance criteria: …`)
}
```

Artinya begini. Setiap syarat harus pernah tampil di obrolan, kata demi kata, sebelum pesan terakhir dari manusianya. Kalau ada syarat yang belum pernah kalian lihat, papan menolak membuat tugasnya. Orchestrator nggak bisa menyelundupkan syarat kesepuluh sambil berharap nggak ada yang sadar.

![Obrolan dengan orchestrator berisi rencana tiga tugas dan tombol Approve and start](/assets/img/ezadev-orchestrator/rencana.png){: style="display:block;max-width:min(100%,26rem);margin:1.5rem auto"}

*Tanya dulu, tunjukkan rencananya, tunggu persetujuan. Data contoh, tapi pertanyaan soal karung kosong itu diambil dari trauma masa kecil.*

Setelah aturan itu dipasang, kami coba satu permintaan kecil dari awal sampai akhir. Delapan puluh tiga detik. Yang dulu merangkak sekarang selesai sebelum mi instannya matang.

### 61 kilo

Aku tekan *Approve and start*. Tugas-tugasnya bergerak. Tabel panen selesai duluan. Lalu tugas yang menghitung berat bersih diserahkan, dengan laporan yang percaya diri: satu karung 61 kilo, hasilnya tampil 61 kilo.

*Reviewer* membacanya. Dan kartunya mundur.

![Riwayat tugas: diserahkan, ditolak karena karung kosong ikut terhitung, lalu diserahkan lagi](/assets/img/ezadev-orchestrator/riwayat-task.png)

*"Berat karung kosong ikut terhitung sebagai kopi." Papa nggak ada di ruangan itu, tapi rasanya ada. Data contoh.*

Aku baca alasan penolakannya, dan bulu kudukku berdiri. Itu kalimat Papa. Mesin itu nggak kenal Papa, dia cuma membaca kriteria yang kami setujui lalu mencocokkannya dengan kode. Tapi kriterianya datang dari kami, dan kami mendapatkannya dari seorang laki-laki yang selama puluhan tahun menolak menulis satu kilo yang bukan haknya.

Selama ini aku pikir yang aku warisi dari Papa cuma bentuk hidung.

Kode penolakannya sendiri pendek. Ini bagian utamanya:

```ts
const rejections = task.rejections + 1
this.store.addEvent(task.id, actorName, 'rejected', reasons)
const stuck = rejections % REJECTION_LIMIT === 0
this.store.updateTask(task.id, {
  status: stuck ? 'blocked' : 'rejected', rejections, gateIndex: 0, exclusive: false, unchecked: false,
  pendingNote: this.texts.message('rejected', { who: actorName, task: label(task), reasons })
})
```

Tiga hal terjadi di situ. Alasannya dicatat supaya nggak hilang. Tugasnya kembali ke orang yang mengerjakan, lengkap dengan alasannya, dan `gateIndex` kembali ke nol, artinya semua pemeriksaan diulang dari awal. Lalu dihitung. `REJECTION_LIMIT` nilainya tiga.

Kenapa tiga? Karena kalau karung yang sama sudah tiga kali dikembalikan, masalahnya kemungkinan besar bukan lagi di tangan yang menjemur. Mungkin terpalnya bocor. Mungkin petunjuknya yang keliru dari awal. Jadi di penolakan ketiga tugas itu berhenti, dan orchestrator harus mencari sebabnya. Tanpa batas itu, dua *agent* bisa saling lempar karung semalaman, dan yang bayar tokennya aku.

Yang menyetujui juga nggak boleh asal mengangguk. `approve_task` meminta bukti untuk setiap kriteria, nomor demi nomor, berupa file dan baris, atau perintah dan hasilnya. Ada satu nomor yang kosong, papan menjawab: *Evidence is missing. Verify it, or reject the task.* Buktikan, atau tolak. Dan kalau file tugas itu ternyata berubah selagi diperiksa, persetujuannya hangus. Kita nggak bisa menyetujui karung yang isinya ditukar waktu kita sedang mencicip.

Ada kalanya yang dibutuhkan pengerja itu jawaban, dan penolakan nggak akan membantu. Kalau dia menemukan hal yang nggak bisa dia putuskan dari dokumen atau dari kode, dia boleh memanggil `ask_orchestrator`: ini pertanyaannya, ini pilihannya, ini saranku. Kartunya parkir dulu. Orchestrator menjawab kalau dia tahu, dan kalau cuma kalian yang bisa memutuskan, dia bertanya ke kalian di obrolan. Persis kayak di kebun. Kalau ragu cerinya sudah pantas dipetik atau belum, jangan ditebak. Teriak ke Mama.

Aku ingat waktu kecil aku pernah nggak bertanya. Aku memetik satu ember penuh ceri yang masih hijau karena aku pengin cepat dipuji. Papa nggak memarahiku. Dia menuang ember itu ke tanah, duduk di sebelahku, dan bilang bahwa bertanya itu gratis, sedangkan ceri hijau nggak bisa ditempel lagi ke pohonnya. Umurku mungkin tujuh tahun. Aku butuh dua puluh tahun lebih dan satu tim AI *agent* untuk mengerti kalimat itu sepenuhnya.

### Yang keras kepala

Jangan kira semuanya mulus. Ada satu anggota tim hari itu yang bikin Kak Myesha, orang paling sabar yang aku kenal, menutup laptop dan keluar rumah untuk melihat awan.

Dia sudah selesai mengerjakan. Tinggal menyerahkan. Tapi dia terus menguji. Menguji lagi. Menguji hal yang sudah lulus. Orchestrator menulis catatan: sudah cukup, serahkan saja. Dia lanjut menguji. Catatan kedua. Lanjut. Ketiga. Keempat.

Empat catatan. Nggak satu pun dia baca.

"Aku kenal orang kayak gini," kata Jovian sambil melirikku.

Sebabnya memalukan. Catatan di papan itu kayak kertas yang ditempel di kulkas. Kalau orangnya sedang di kebun dan nggak pernah ke dapur, ya dia nggak akan tahu. *Agent* membaca papan cuma kalau dia sendiri merasa perlu. Jadi orchestrator sekarang punya cara untuk menepuk pundak: pekerjaannya dihentikan, dan dia langsung bangun lagi di sesi yang sama dengan instruksi baru di urutan teratas. Di percobaan berikutnya, satu kalimat dariku di obrolan membelokkan satu anggota dan menghentikan anggota lain dalam dua belas detik.

Pembagian ujinya juga kami rapikan. Ternyata *implementor* menguji, lalu aplikasi menguji, lalu *tester* menguji, semuanya hal yang sama. Dalam satu permintaan nyata, pemeriksaannya makan 107 menit, sementara pengerjaannya cuma 57. Sekarang jelas: aplikasi menjalankan pemeriksaan otomatis, *tester* membuktikan kriterianya, dan *implementor* cukup mencoba perubahannya sekali. Menyortir itu perlu. Menyortir tampah yang sama tiga kali itu cemas.

### Kotak kedelapan

Lalu tibalah kesalahan terbesar kami. Dan ini nggak ditemukan oleh *test* mana pun.

Tugas berat bersih akhirnya lolos dari *tester*. Kartunya meluncur ke kolom *Done*. Selesai. Kami bersorak. Aku sudah mengangkat tangan mau tos dengan Kak Myesha, dan dia nggak membalas.

Dia sedang menatap kalender.

"Dev," katanya pelan. "Kotak yang ini mana?"

Aku ikut melihat. Tujuh kotak pensil, dan satu kotak lagi di bawahnya, terpisah. Yang waktu itu dia ketuk dengan ujung pensil sambil bertanya, *ini siapa?*

Yang mengikat karung.

Nggak ada. Di papan kami, sesudah *tester* bilang lolos, tugas langsung pindah ke *Done*. Mesin yang mengerjakan, mesin yang memeriksa, mesin yang menyatakan selesai. Kami membangun seluruh kebun itu, dan kami melupakan Papa.

Rasanya kayak ditampar. Baru dua minggu sebelumnya aku menangis di lantai mengelilingi lampu minyak, dan sekarang aku menulis program yang di dalamnya nggak ada tempat duduk untuk dia.

Saat itu juga kami tambahkan satu status baru: `signoff`. Setelah semua pemeriksaan lolos, tugasnya berhenti di sana. Diam. Menunggu manusia. Fungsi yang membukanya cuma beberapa baris:

```ts
/** The user accepts the result. No agent can do this. */
signOff(task: Task): void {
  if (task.status !== 'signoff') throw new BoardError(`${label(task)} does not wait for your sign-off.`)
  this.store.updateTask(task.id, { status: 'done' })
  this.store.addEvent(task.id, 'User', 'approved', 'Signed off.')
  this.store.addMessage(task.conversationId, 'system', `You signed off ${label(task)}.`)
}
```

Baca komentarnya. *No agent can do this.* Nggak ada alat di papan yang bisa memanggil fungsi ini. Orchestrator pun nggak bisa. Satu-satunya jalan ke *Done* adalah tangan manusia.

![Perjalanan satu tugas dari Todo sampai Done, dengan jalur penolakan](/assets/img/ezadev-orchestrator/hidup-task.svg)

*Perjalanan satu tugas. Semua yang hijau boleh dikerjakan mesin, kecuali langkah terakhir.*

Aplikasi ini juga bisa membuat *commit* dari file yang kalian pilih, tapi dia nggak pernah melakukan *push* sendiri. Alasannya sama. Karung boleh diikat di rumah. Yang memutuskan karung itu naik truk tetap kalian.

Ada dua pintu lagi yang kami siapkan untuk manusia. Di halaman *Changes*, kalian bisa melihat baris demi baris apa yang diubah setiap tugas, lalu mengirimnya balik dengan komentar kalau ada yang nggak pas. Kalau ternyata seluruh idenya keliru, ada *undo* untuk satu tugas. *Undo* ini hati-hati sekali. Dia membandingkan isi file dengan foto sebelum dan sesudah tugas itu, dan kalau ada pekerjaan orang lain yang ikut tersentuh, dia menolak. Lebih baik gagal membatalkan daripada diam-diam menghapus kerjaan tetangga.

Satu catatan supaya kalian nggak kaget: tugas lain yang bergantung pada tugas itu sudah boleh mulai begitu semua pemeriksaannya lolos, tanpa menunggu persetujuan kalian. Kami memilih begitu supaya tim nggak menganggur waktu kalian sedang makan siang. Jadi kalau ada tugas yang jadi fondasi buat tugas lain, rogoh karung yang itu duluan.

### "Ini belum"

Malamnya kami *video call* ke Pante Raya. Kami pamerkan catatan panen itu lewat layar, dan aku kirim tautannya ke *handphone* Mama supaya dia bisa mencoba.

Mama mengetik pelan-pelan. Berat kotor, 61. Karung kosong, 1. Tekan simpan. Angka 60 muncul besar di layar, dan Mama menjerit kecil. "Pa! Pa, lihat, dia ngurangin sendiri!"

Kamera bergoyang. Jidat Papa muncul, terus matanya, terus akhirnya seluruh wajahnya. Dia membaca angka itu lama. Dia mengangguk.

"Coba Papa," kata Mama, dan dia menyodorkan *handphone*-nya.

Papa mengulurkan tangan kanannya. Yang gemetar. Mungkin karena senang dia lupa menyembunyikannya. Ujung jarinya mengarah ke tombol simpan, meleset, kena tombol hapus. Dia coba lagi. Meleset lagi. Di percobaan ketiga jarinya sudah tepat di atas tombol, bergetar kecil di sana, dan layarnya nggak bereaksi.

Dia menarik tangannya. Dia tersenyum ke kamera, senyum yang aku kenal betul, senyum orang yang nggak mau merepotkan.

"Bagus ini," katanya. "Bagus. Biar Mama saja yang pakai."

Kami bertiga di Berbah nggak ada yang bernapas. Aku tahu kalimat itu. Itu kalimat yang sama dengan "jangan khawatir", dengan "Mama bilang jangan ganggu", dengan "mungkin sudah tidur". Seumur hidupnya Papa selalu mundur selangkah supaya kami nggak kerepotan, dan setiap kali dia mundur, kami nggak pernah sadar kalau tempatnya jadi kosong.

Semua *test* lulus. *Reviewer* setuju. *Tester* setuju, lengkap dengan bukti untuk setiap kriteria. Kolom *Sign-off* di layar sebelah berisi tiga kartu yang tinggal aku seret ke kanan. Menurut semua ukuran yang kami buat, karung ini sudah lolos.

Aku masukkan tanganku sampai siku.

"Belum, Pa," kataku. Suaraku pecah di tengah. "Ini belum. Tengahnya masih lembap."

Papa diam di seberang sana. Terus dia mengerti, dan matanya berubah.

Aku seret kartu itu ke *Rejected*. Kotak alasan terbuka, dan aku mengetik sambil nyaris nggak bisa melihat hurufnya: *Tombolnya terlalu kecil untuk tangan yang gemetar. Tombol simpan harus selebar layar. Tombol hapus dipindah jauh, dan harus bertanya dulu sebelum menghapus. Sentuhan yang goyang tetap harus terbaca.*

Kartu itu meluncur mundur, melewati *tester*, melewati *reviewer*, kembali ke meja paling awal. *Implementor* menerimanya. Dia nggak tahu itu tangan siapa. Dia cuma tahu apa yang salah, di mana salahnya, dan apa yang harus dilakukan. Itu sudah cukup. Dari dulu juga cukup begitu.

Nggak ada mesin di tim itu yang bakal menemukan kesalahan ini. Semuanya bekerja benar, sesuai kriteria yang kami tulis. Kriterianya yang belum mengenal Papa.

Kami menunggu bertiga tanpa banyak bicara. Biasanya waktu menunggu begini Jovian bercanda, tapi kali ini dia cuma memandangi kartu itu, seolah bisa mendorongnya dengan tatapan. Kartunya pindah ke *reviewer*. Lolos. Pindah ke *tester*. Lalu mundur lagi. Tombol hapusnya sudah dipindah, tapi belum bertanya sebelum menghapus.

"Pintar," gumam Kak Myesha. Matanya basah, dan dia tersenyum. "Teliti kayak Mama."

Aku baru sadar sesuatu waktu itu. Dulu, di bulan November, setiap penolakan rasanya kayak hinaan, karena setiap penolakan berarti aku harus mondar-mandir lagi. Malam itu aku berterima kasih pada setiap kartu yang bergerak mundur. Setiap kali kartu itu kembali, tombolnya jadi sedikit lebih ramah untuk satu tangan di Pante Raya. Memeriksa pekerjaan orang dengan sungguh-sungguh itu ternyata bentuk sayang juga. Papa sudah melakukannya ke kami seumur hidup, dan kami mengira dia cuma cerewet.

Putaran berikutnya lolos semua. *Reviewer*, *tester*, bukti lengkap. Kartunya berhenti di *Sign-off*, dan kali ini aku nggak menyentuhnya dulu. Ada orang lain yang harus merogoh karung ini sebelum aku.

Waktu versi barunya kembali, kami telepon lagi. Papa mengulurkan tangan yang sama. Jarinya bergetar, mendarat di mana saja di tombol hijau yang sekarang selebar layar, dan di Pante Raya, di bawah lampu teras, tersimpanlah satu baris:

```text
Karung 1    kotor 61 kg    karung kosong 1 kg    bersih 60 kg
```

Papa menatap angka itu. Lalu dia menatap tangannya sendiri. Sudah berbulan-bulan tangan itu nggak bisa mencatat apa-apa.

"Papa yang nulis," katanya pelan. Entah ke Mama, entah ke kami, entah ke dirinya sendiri. "Itu Papa yang nulis."

Jovian keluar dari ruangan. Kak Myesha menutup wajahnya dengan kalender. Aku menyeret kartu itu ke *Done*, dan untuk pertama kalinya dalam hidupku aku benar-benar paham kenapa mengikat satu karung bisa butuh waktu lama.

## Bab 6: Karung Pertama Selalu Dibagi

Tanggal 24 Desember pagi, aku bangun paling dulu. Di ruang tengah, Jovian tidur di lantai dengan bantal yang dia bawa sendiri. Kak Myesha tertidur di kursi. Di layar, papan catatan panen Mama masih terbuka. Semua kartunya sudah di kolom paling kanan, dan nggak ada lagi yang harus dikerjakan. Di luar masih gelap, ayam tetangga sudah mulai rapat pagi, dan rumah kecil itu bau mi instan, kabel panas, dan tiga orang yang lupa mandi.

Aku bikin kopi, pelan-pelan supaya nggak ada yang bangun. Kopi dari kantong kecil yang aku bawa dari Pante Raya, bagian kami dari karung pertama.

Aku pegang kantong itu sebentar. Di pinggirnya ada tulisan Mama pakai spidol: *buat yang di Berbah, jangan begadang*. Sudah terlambat, Ma.

Dan di situ, sambil menunggu airnya mendidih, aku tahu aplikasi ini mau diapakan.

### "Ini bisa dijual lho, Bang"

"Bisa dijual ini, Bang," kata Jovian waktu sarapan. Dia serius. "Orang kan banyak yang ngalamin kayak Abang. Pasang harga murah aja per bulan."

Aku mengunyah tempe agak lama. Tawaran itu masuk akal, dan aku sempat menghitungnya di kepala.

Aku nggak anti orang jualan. Perangkat lunak itu susah dibuat, dan orang yang membuatnya butuh makan. Tapi aku ingat empat baris di buku yang kena tumpahan kopi. Baris nomor dua: aku nggak mau bayar lagi supaya otak yang sudah aku bayar bisa diajak kerja bareng. Kalau aku jual, aku jadi *email* tagihan yang datang tepat waktu di tengah hujan, ke kamar seseorang yang aku nggak kenal, yang mungkin baru saja membalik *handphone*-nya.

"Karung pertama buat siapa, Jov?" tanyaku.

Dia berhenti mengunyah. Terus dia nyengir. "Tetangga."

"Ya sudah."

Kak Myesha, yang dari tadi pura-pura tidur di kursi, bilang tanpa membuka mata, "Lisensinya MIT. Yang paling pendek. Biar orang nggak capek bacanya."

Bibit yang dipakai kakek dulu pemberian orang. Aplikasi ini juga berdiri di atas pemberian orang. Electron, React, TypeScript, SQLite, protokol ACP, semuanya bisa kami pakai karena ada orang yang lebih dulu membagikan karung pertamanya. Aku nggak pernah ketemu mereka. Nggak ada yang pernah menagih.

Lalu Kak Myesha membuka mata. "Tapi ada satu syarat," katanya. "Kalau dibagi, dibaginya yang layak. Papa nggak pernah ngasih tetangga kopi sisa."

Itu sebabnya hari yang aku kira bakal santai malah jadi hari paling sibuk.

### Beres-beres sebelum tamu datang

Membuka kode untuk umum itu rasanya kayak mengundang satu kampung masuk ke rumah. Tiba-tiba kita sadar ada jemuran di kursi tamu.

Yang pertama ketahuan: semua *commit*-ku memakai *email* kantor. Semuanya, dari yang pertama. Dan di dalam kode ada alamat folder catatan pribadiku, tertulis mentah-mentah di bagian aturan izin. Kalau kalian membuka riwayat Git orang, kalian bisa membaca lebih banyak dari yang dia kira.

Kami bereskan sebelum repositorinya dibuka. Tiga puluh enam *commit* ditulis ulang dengan alamat *email* khusus dari GitHub, lalu kami bandingkan satu per satu dengan aslinya supaya isi, tanggal, dan pesannya tetap sama. Folder catatan itu sekarang jadi pengaturan yang bisa kalian isi sendiri. Terakhir, seluruh riwayat kami sisir, mencari nama, kunci, dan alamat yang nggak seharusnya ikut. Kalau kalian mau membuka proyek lama kalian, tolong lakukan ini dulu. Lima belas menit yang membosankan jauh lebih murah daripada satu rahasia yang sudah telanjur dibaca orang.

Yang kedua, halaman pengaturan. Aku sudah menatanya dengan rapi, semua proyek didaftar ke bawah, lengkap dengan aturan masing-masing. Kak Myesha melihatnya tiga detik.

"Kalau aku punya dua ratus proyek?"

"Siapa yang punya dua ratus proyek, Kak?"

"Kalau aku punya. Dua ratus. Proyek."

Aku bikin versi kedua, satu halaman dengan pilihan proyek di atasnya. Belum selesai aku tunjukkan, dia sudah menggeleng. "Tiap proyek punya halamannya sendiri. Kamu juga nggak mau kan, kamarmu digabung sama kamar Jovian, terus dikasih tombol buat ganti-ganti?"

Aku membayangkan kamar Jovian. Aku langsung mengerjakan versi ketiga. Sekarang setiap proyek punya halaman pengaturannya sendiri, dan ya, kami mengujinya dengan dua ratus proyek.

Ada juga yang bikin kami bertiga malu berjamaah. Sejak hari pertama, aplikasi ini punya mode gelap. Aku yang menulis semua warnanya, dua kali, terang dan gelap, dengan sepenuh hati. Siang itu Jovian mencari cara mengubahnya. Dia buka pengaturan. Dia buka menu. Dia klik kanan di mana-mana.

"Bang, tombol mode gelapnya di mana?"

Aku membuka mulut. Aku menutupnya lagi.

Nggak ada. Aplikasinya cuma mengikuti pengaturan sistem, dan aku lupa membuat tombolnya. Aku bikin satu lemari penuh baju dan nggak memasang gagang pintunya. Sekarang ada pilihannya di pengaturan, dan Jovian masih menceritakan ini ke siapa pun yang mau mendengar.

Hari itu juga ada pekerjaan kecil lain yang nggak bakal masuk berita, tapi terasa waktu dipakai. Obrolan sekarang menerima semua jenis file sampai 20 MB, dan *agent* membacanya langsung dari tempat aslinya, tanpa disalin dulu. Gambar yang dibaca *agent* ikut tampil dan bisa diperbesar. Lebar *sidebar* bisa ditarik. Kopi yang layak dibagi memang begitu. Setelah disortir, disortir lagi.

### Jujur di halaman depan

Yang ketiga ini hampir jadi pertengkaran.

Aku mau menulis di *README* bahwa aplikasi ini jalan di Mac, Linux, dan Windows. Kan Electron. Electron itu jalan di mana-mana. Tanganku sudah mengetik kalimatnya.

"Sudah dicoba?" tanya Kak Myesha.

"Belum, tapi kan Electron."

"Devan." Kalau dia sudah memanggil namaku lengkap begitu, aku tahu aku salah. "Itu berat kotor."

Aku diam.

Jadi kami periksa. Paketnya memang bisa dibuat untuk ketiganya. Tapi di Linux ada pustaka terminal yang belum ikut dikompilasi, jadi aplikasinya gagal waktu dibuka. Di Windows, dia nggak menemukan *agent* mana pun, karena cara kami mencarinya masih cara Unix. Semua itu akhirnya kami tulis apa adanya. Bisa dibangun di mana saja, baru diuji di Mac dengan *Apple silicon*, dan ini daftar yang masih rusak. Kalau ada yang mau membantu membetulkannya, pintu terbuka lebar.

Satu kilo itu tetap bohong, meskipun nggak ada yang menimbang ulang.

Dan karena sedang jujur-jujuran: aplikasi ini kami tulis dengan ditemani AI *agent* juga. Aneh kalau aku menyembunyikannya di tulisan yang isinya soal bekerja bareng *agent*. Mereka menulis banyak barisnya. Yang memutuskan apa yang dibuat, apa yang dibuang, dan apa yang belum boleh lewat, tetap orang-orang yang sarapan tempe di meja itu.

### Isi karungnya

Ini yang kalian dapat, dan ini yang sengaja nggak ada:

| Yang ada | Yang sengaja nggak ada |
|---|---|
| Satu obrolan dengan orchestrator yang bertanya dulu sebelum membuat rencana | *Agent* baru yang harus kalian beli. Pakai yang sudah ada |
| Tujuh peran, masing-masing bisa memakai *agent* dan model yang berbeda | Akun, pendaftaran, atau *server* milik kami |
| Satu sampai enam tugas berjalan bersamaan, selama filenya nggak beririsan | *Git worktree*. *Disk*-ku sudah cukup menderita |
| Pemeriksaan otomatis, *reviewer*, *tester*, lalu persetujuan kalian | *Sandbox*. Baca bagian keamanannya sebelum dipakai di kode yang nggak kalian percaya |
| Izin per proyek untuk perintah berisiko | *Push* diam-diam |
| Catatan perubahan per tugas, dan *undo* | Seratus tombol yang nggak pernah kalian klik |
| Perkiraan biaya dan token, dihitung dengan harga API | Tagihan dari kami |

Kalau mau mencoba, siapkan Node.js 22.13 atau yang lebih baru, pnpm, dan paling sedikit satu dari tiga *agent* tadi yang sudah kalian pasang dan login. Lalu di macOS:

```bash
git clone https://github.com/khairu-aqsara/ezadev-orchestrator.git
cd ezadev-orchestrator
pnpm install
pnpm app:install   # menguji, membangun, lalu memasang di /Applications
```

Setelah terbuka, urutannya begini:

1. Buka **Team** di kiri bawah, pilih *agent* untuk setiap peran. Kalau cuma punya satu, isi semuanya dengan yang itu.
2. Tambahkan folder proyek kalian lewat tombol di sebelah **Projects**.
3. Mulai obrolan. Ceritakan apa yang kalian mau pakai bahasa biasa. Bahasa Indonesia juga boleh.
4. Jawab pertanyaannya, baca rencananya, lalu tekan **Approve and start**.
5. Waktu kartunya sampai di *Sign-off*, masukkan tangan kalian sampai siku. Kalau sudah kering, seret ke *Done*. Kalau belum, seret ke *Rejected* dan tulis alasannya.

Saranku, mulai dari proyek yang sudah disimpan di Git, dan mulai dari permintaan yang kecil. Jangan langsung menyuruh mereka membangun ulang kantor kalian. Lihat dulu bagaimana mereka bekerja, baca riwayat tugasnya, tolak sekali dua kali. Dari penolakan pertama itu kalian bakal tahu seberapa jelas permintaan kalian sebenarnya.

### Yang aku bawa pulang

Tiga hari itu mengajarkan lebih banyak daripada tiga bulan sebelumnya. Kalau kalian nggak pernah memasang aplikasinya pun, lima hal ini boleh kalian ambil:

1. **Catat kejadian, jangan catat pengakuan.** Laporan yang rapi bisa ditulis siapa saja, termasuk oleh yang belum bekerja.
2. **Aturan harus punya penjaga.** Enam ratus empat puluh panggilan membuktikan bahwa tulisan di dinding nggak menahan siapa pun.
3. **Yang mengerjakan jangan menilai pekerjaannya sendiri.** Dua puluh tiga biji jelek di tampah Jovian adalah buktinya.
4. **Batasi pengulangan.** Setelah tiga kali ditolak, berhenti dan cari sebabnya. Mengulang lebih keras jarang menolong.
5. **Orang yang namanya ada di karung harus memegangnya terakhir.** Semua pemeriksaan boleh hijau, dan tombolnya tetap bisa terlalu kecil untuk tangan yang membutuhkannya.

Nggak ada satu pun dari kelimanya yang baru. Petani kopi sudah tahu dari dulu. Kami cuma terlambat mencatat.

### Tombol yang aku tekan sendiri

Siang menjelang sore, semuanya siap. Seratus tujuh puluh *test* lulus. Tiga hari kerja, dari *commit* pertama tanggal 22 sampai hari itu. Repositorinya masih privat, dan di layar tinggal satu perubahan pengaturan: dari *private* ke *public*.

Kami bertiga berdiri lagi di depan monitor, persis kayak waktu penolakan pertama.

"Siapa yang mencet?" tanya Jovian.

Nggak ada *agent* yang boleh melakukan ini. Aku pegang *mouse*-nya. Aku baca sekali lagi halaman depannya, pelan, dari atas ke bawah. Aku merogoh sampai ke tengah.

Klik.

Nggak ada kembang api. Halamannya cuma dimuat ulang, dan satu kata kecil di sebelah nama repositori berubah jadi *Public*. Jovian bertepuk tangan sendirian. Kak Myesha mengusap kepalaku, hal yang terakhir dia lakukan waktu aku lulus SMP.

Lalu *handphone*-ku bergetar di atas meja.

"Papa" muncul di layar.

Getaran kedua belum sempat datang.

"Halo, Pa!"

Di seberang sana ada jeda, seolah dia kaget. "Lho. Cepat amat diangkatnya."

"Lagi nggak ngapa-ngapain, Pa." Itu bohong satu kilo, dan aku rela.

"Oh. Papa cuma mau bilang..." Angin lewat di belakang suaranya. Suara Mama terdengar jauh, bertanya apa sudah diangkat. "Mama tadi cerita, yang kalian bikin itu mau dikasih ke orang. Gratis. Benar?"

"Benar, Pa. Karung pertama."

Dia nggak menjawab. Lama. Aku sampai menjauhkan *handphone* dari telinga untuk memastikan masih tersambung. Masih. Yang terdengar cuma napasnya, dan napas itu nggak rata.

"Kakekmu pasti senang," katanya akhirnya.

Aku menatap langit-langit rumah Kak Myesha. Ada bekas bocor di sana, bentuknya mirip Pulau Sumatra. Aku menghafalkan setiap tepinya supaya aku nggak perlu berkedip.

"Pa," kataku. "Ceritain ceri yang di blok atas dong. Yang kemarin itu. Aku belum sempat dengar."

Dan Papa bercerita. Tentang hujan yang telat, tentang bunga yang sempat dia kira bakal gagal, tentang tupai yang menurutnya punya dendam pribadi. Empat puluh menit. Aku duduk di lantai, bersandar ke dinding, tepat di bawah kalender dengan delapan kotak pensil itu. Jovian ikut duduk di sebelahku. Lalu Kak Myesha. *Handphone*-nya kami taruh di tengah, layar menghadap ke atas.

Di tengah cerita soal tupai, Mama ikut bergabung dan membantah hampir semuanya. Menurut Mama tupainya cuma satu. Menurut Papa ada komplotan. Mereka berdebat, kami bertiga tertawa sampai perutku sakit, dan aku teringat enam kursor yang berkedip di kamar gelap bulan November. Malam itu aku dikelilingi enam mesin pintar dan merasa sendirian. Sore ini cuma ada satu *handphone* di lantai dengan sinyal putus-putus, dan rumah itu penuh sekali.

Mungkin itu gunanya alat yang bagus. Dia mengambil bagian yang mondar-mandir, lalu mengembalikan tanganmu, supaya ada yang bisa dipakai untuk mengangkat telepon.

Nggak ada satu pun dari kami yang menyentuh *keyboard*.

### Satu foto dari Pante Raya

Malamnya Mama mengirim foto. Agak buram, miring sedikit, ada bayangan jempol di pojoknya.

Fotonya halaman buku tulis yang bergambar kupu-kupu. Catatan panen sudah pindah ke *handphone*, jadi buku itu sebenarnya sudah boleh pensiun. Tapi di halaman kosong setelah tulisan besar-besar milik Mama, ada satu baris baru. Hurufnya goyang. Garisnya naik turun kayak grafik gempa, dan beberapa hurufnya harus aku tebak. Pasti lama sekali menulisnya.

*Karung 1. Aplikasi anak-anak. Dibagi.*

Aku nggak bisa menulis penutup yang lebih bagus dari itu, jadi aku nggak akan mencoba.

Kalau hari ini kalian masih jadi kurir di antara enam terminal, silakan ambil. Kodenya di sini: [github.com/khairu-aqsara/ezadev-orchestrator](https://github.com/khairu-aqsara/ezadev-orchestrator). Gratis, lisensinya MIT. Pakai, bongkar, betulkan, kembalikan kalau ada yang masih lembap di tengahnya. Kalau berhasil jalan di Linux atau Windows, kabari kami. Jovian sudah berjanji mau traktir mi.

Dan kalau di *handphone* Kak, Bang, atau Dik ada panggilan tak terjawab dari rumah, tutup dulu tulisan ini. Terminalnya bisa menunggu.

Teleponlah selagi masih ada yang mengangkat.
