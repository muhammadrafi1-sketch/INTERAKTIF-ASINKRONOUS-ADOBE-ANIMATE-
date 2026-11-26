/* =====================================================================
   PRAKTIKUM MULTIMEDIA INTERAKTIF - MODUL 3
   Media Interaktif ASINKRONOUS - "Persib Bandung: Champions Edition"
   Frame 1 - Layer: actions
   ---------------------------------------------------------------------
   Timeline tree C1 - C10 :
     C1  = Musik 1 ON          C2  = Musik 2 ON       C3  = Musik OFF
     C4  = Video 1 ON          C5  = Video 2 ON       C6  = Video OFF
     C7  = Teks ON             C8  = Teks OFF
     C9  = Gambar ON           C10 = Gambar OFF
   ===================================================================== */

import flash.media.Sound;
import flash.media.SoundChannel;
import flash.net.URLLoader;
import flash.net.URLRequest;
import flash.events.Event;
import flash.events.IOErrorEvent;
import flash.events.MouseEvent;
import flash.text.TextFieldAutoSize;
import flash.text.TextFormat;

stop();                       // berhenti di frame 1

/* ---------------- KONDISI AWAL (semua media disembunyikan) ---------- */
video1.stop();                // menghentikan video 1
video1.autoPlay = false;      // tidak autoplay, kontrol lewat tombol
video1.volume = 0;            // suara video dimatikan (musik yang terdengar)
video1.skin = "";             // tanpa tombol bawaan
video1.setSize(253, 450);     // video 1 portrait (selebrasi)
video1.scaleX = 1;
video1.scaleY = 1;
video1.x = 313.5;             // di tengah area media 800 x 450
video1.y = 100;
video1.alpha = 0;             // transparan
video1.visible = false;       // benar-benar disembunyikan (termasuk stage video)

video2.stop();                // menghentikan video 2
video2.autoPlay = false;
video2.volume = 0;
video2.skin = "";
video2.setSize(800, 450);     // video 2 landscape (pertandingan)
video2.scaleX = 1;
video2.scaleY = 1;
video2.x = 40;
video2.y = 100;
video2.alpha = 0;             // transparan
video2.visible = false;       // benar-benar disembunyikan (termasuk stage video)

poster.alpha = 0;             // menyembunyikan gambar poster

description.alpha = 0;        // menyembunyikan teks
description.autoSize = TextFieldAutoSize.NONE;
description.x = 40;           // kunci posisi & ukuran kotak teks
description.y = 574;
description.width = 800;
description.height = 90;
description.multiline = true;
description.wordWrap = true;
description.text = "";        // kosongkan placeholder, teks asli dari .txt

/* format teks deskripsi (dipakai saat teks .txt selesai dimuat) */
var formatTeks:TextFormat = new TextFormat();
formatTeks.font = "Arial";
formatTeks.size = 14;
formatTeks.color = 0xDCE7F5;
formatTeks.leading = 3;
description.defaultTextFormat = formatTeks;

/* ---------------- AUDIO / MUSIK ------------------------------------ */
var snd1:Sound = new musik1();                 // linkage dari musik1.mp3
var snd2:Sound = new musik2();                 // linkage dari musik2.mp3
var ch1:SoundChannel;
var ch2:SoundChannel;
var musikAktif:int = 0;                        // 0=tidak ada, 1=musik 1, 2=musik 2

function hentikanMusik():void {
    if (ch1 != null) { ch1.stop(); ch1 = null; }
    if (ch2 != null) { ch2.stop(); ch2 = null; }
    musikAktif = 0;
}

/* ---------------- MEMUAT TEKS DARI FILE .TXT ----------------------- */
var loadTeks:URLLoader = new URLLoader();
loadTeks.addEventListener(Event.COMPLETE, teksSelesai);
loadTeks.addEventListener(IOErrorEvent.IO_ERROR, teksGagal);
loadTeks.load(new URLRequest("deskripsi.txt"));

function teksSelesai(e:Event):void {
    description.text = e.target.data;
    description.setTextFormat(formatTeks);
}

function teksGagal(e:IOErrorEvent):void {
    description.text = "Deskripsi tidak dapat dimuat. Pastikan file deskripsi.txt berada di folder yang sama dengan SWF.";
}

/* ==================== C1 : MENYALAKAN MUSIK 1 ====================== */
btnC1.addEventListener(MouseEvent.CLICK, musik1Putar);
function musik1Putar(e:MouseEvent):void {
    hentikanMusik();
    ch1 = snd1.play(0);                        // musik 1 : mulai dari awal
    musikAktif = 1;
}

/* ==================== C2 : MENYALAKAN MUSIK 2 ====================== */
btnC2.addEventListener(MouseEvent.CLICK, musik2Putar);
function musik2Putar(e:MouseEvent):void {
    hentikanMusik();
    ch2 = snd2.play(0);                        // musik 2 : mulai dari awal
    musikAktif = 2;
}

/* ==================== C3 : MEMATIKAN MUSIK ========================= */
btnC3.addEventListener(MouseEvent.CLICK, musikMati);
function musikMati(e:MouseEvent):void {
    hentikanMusik();
}

/* ==================== C4 : MENJALANKAN VIDEO 1 ===================== */
btnC4.addEventListener(MouseEvent.CLICK, video1Putar);
function video1Putar(e:MouseEvent):void {
    video2.stop();
    video2.seek(0);
    video2.alpha = 0;
    video2.visible = false;                    // pastikan video 2 benar-benar hilang
    poster.alpha = 0;                          // poster ditutup agar video terlihat
    video1.visible = true;                     // tampilkan video 1
    video1.alpha = 1;
    video1.seek(0);                            // video 1 : mulai dari awal
    video1.play();
}

/* ==================== C5 : MENJALANKAN VIDEO 2 ===================== */
btnC5.addEventListener(MouseEvent.CLICK, video2Putar);
function video2Putar(e:MouseEvent):void {
    video1.stop();
    video1.seek(0);
    video1.alpha = 0;
    video1.visible = false;                    // pastikan video 1 benar-benar hilang
    poster.alpha = 0;                          // poster ditutup agar video terlihat
    video2.visible = true;                     // tampilkan video 2
    video2.alpha = 1;
    video2.seek(0);                            // video 2 : mulai dari awal
    video2.play();
}

/* ==================== C6 : MENGHENTIKAN VIDEO ====================== */
btnC6.addEventListener(MouseEvent.CLICK, videoMati);
function videoMati(e:MouseEvent):void {
    video1.stop();
    video1.seek(0);
    video1.alpha = 0;
    video1.visible = false;
    video2.stop();
    video2.seek(0);
    video2.alpha = 0;
    video2.visible = false;
}

/* ==================== C7 : MENAMPILKAN TEKS ======================== */
btnC7.addEventListener(MouseEvent.CLICK, teksTampil);
function teksTampil(e:MouseEvent):void {
    description.alpha = 1;
}

/* ==================== C8 : MENYEMBUNYIKAN TEKS ===================== */
btnC8.addEventListener(MouseEvent.CLICK, teksSembunyi);
function teksSembunyi(e:MouseEvent):void {
    description.alpha = 0;
}

/* ==================== C9 : MENAMPILKAN GAMBAR ====================== */
btnC9.addEventListener(MouseEvent.CLICK, gambarTampil);
function gambarTampil(e:MouseEvent):void {
    poster.alpha = 1;
}

/* ==================== C10 : MENYEMBUNYIKAN GAMBAR ================== */
btnC10.addEventListener(MouseEvent.CLICK, gambarSembunyi);
function gambarSembunyi(e:MouseEvent):void {
    poster.alpha = 0;
}
