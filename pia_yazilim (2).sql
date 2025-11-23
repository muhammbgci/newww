-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1:3306
-- Üretim Zamanı: 23 Kas 2025, 17:05:19
-- Sunucu sürümü: 8.3.0
-- PHP Sürümü: 8.2.18

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `pia_yazilim`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `basvurular`
--

DROP TABLE IF EXISTS `basvurular`;
CREATE TABLE IF NOT EXISTS `basvurular` (
  `tc_kimlik` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci NOT NULL,
  `ad_soyad` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `egitim_durumu` enum('lisans','lisan_mezunu','yuksek_lisans','yüksek_lisans_mezunu','diger') CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `motivasyon_metni` text CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci,
  `ozgecmis_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `ogrenci_belgesi_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `ip_adresi` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `durum` enum('beklemede','incelendi','kabul','ret') CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci DEFAULT 'beklemede',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`tc_kimlik`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Tablo döküm verisi `basvurular`
--

INSERT INTO `basvurular` (`tc_kimlik`, `ad_soyad`, `email`, `egitim_durumu`, `motivasyon_metni`, `ozgecmis_path`, `ogrenci_belgesi_path`, `ip_adresi`, `durum`, `created_at`, `updated_at`) VALUES
('10000000000', 'Ayşe Yılmaz', 'ayse.yilmaz@mail.com', 'lisans', 'Yazılıma olan tutkum ve öğrenme isteğimle bu ekibe katılmak istiyorum.', '/path/to/ayse_cv.pdf', '/path/to/ayse_ogrenci.pdf', '192.168.1.101', 'beklemede', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000001', 'Burak Kaya', 'burak.kaya@mail.com', 'yuksek_lisans', 'Veri analitiği alanındaki bilgilerimle projelerinize katkı sağlayabilirim.', '/path/to/burak_cv.pdf', '/path/to/burak_ogrenci.pdf', '192.168.1.102', 'incelendi', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000002', 'Ceren Demir', 'ceren.demir@mail.com', 'lisans', 'Frontend geliştirme becerilerimi kullanarak kullanıcı dostu arayüzler tasarlayabilirim.', '/path/to/ceren_cv.pdf', '/path/to/ceren_ogrenci.pdf', '192.168.1.103', 'beklemede', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000003', 'Deniz Öztürk', 'deniz.ozturk@mail.com', 'diger', 'Proje yönetimi ve ekip çalışması tecrübem bulunmaktadır.', '/path/to/deniz_cv.pdf', '/path/to/deniz_ogrenci.pdf', '192.168.1.104', 'incelendi', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000004', 'Emre Şahin', 'emre.sahin@mail.com', 'lisans', 'Full-stack geliştirme konusunda kendimi sürekli geliştiriyorum.', '/path/to/emre_cv.pdf', '/path/to/emre_ogrenci.pdf', '192.168.1.105', 'beklemede', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000005', 'Fatma Yıldız', 'fatma.yildiz@mail.com', 'yuksek_lisans', 'Makine öğrenimi algoritmaları üzerine derinlemesine bilgi sahibiyim.', '/path/to/fatma_cv.pdf', '/path/to/fatma_ogrenci.pdf', '192.168.1.106', 'kabul', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000006', 'Gökhan Arslan', 'gokhan.arslan@mail.com', 'lisans', 'Mobil uygulama geliştirme (iOS/Android) deneyimim mevcuttur.', '/path/to/gokhan_cv.pdf', '/path/to/gokhan_ogrenci.pdf', '192.168.1.107', 'beklemede', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000007', 'Hande Güneş', 'hande.gunes@mail.com', 'lisans', 'Siber güvenlik alanına özel bir ilgim ve projelere destek verme isteğim var.', '/path/to/hande_cv.pdf', '/path/to/hande_ogrenci.pdf', '192.168.1.108', '', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000008', 'İlker Tekin', 'ilker.tekin@mail.com', 'yuksek_lisans', 'Büyük veri sistemleri ve bulut bilişim konularında uzmanlığım bulunuyor.', '/path/to/ilker_cv.pdf', '/path/to/ilker_ogrenci.pdf', '192.168.1.109', 'beklemede', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000009', 'Jale Kılıç', 'jale.kilic@mail.com', 'lisans', 'Oyun programlama ve Unity/Unreal Engine tecrübem ile ekibe katılmak istiyorum.', '/path/to/jale_cv.pdf', '/path/to/jale_ogrenci.pdf', '192.168.1.110', 'incelendi', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000010', 'Kemal Boz', 'kemal.boz@mail.com', 'diger', 'Finansal yazılımlar konusunda özel bir yetkinliğe sahibim.', '/path/to/kemal_cv.pdf', '/path/to/kemal_ogrenci.pdf', '192.168.1.111', 'beklemede', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000011', 'Leman Sönmez', 'leman.sonmez@mail.com', 'lisans', 'Açık kaynak projelerine aktif katkı sağlama isteğiyle başvuruyorum.', '/path/to/leman_cv.pdf', '/path/to/leman_ogrenci.pdf', '192.168.1.112', 'kabul', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000012', 'Mert Akın', 'mert.akin@mail.com', 'yuksek_lisans', 'Sistem mühendisliği ve DevOps pratiklerine hakimim.', '/path/to/mert_cv.pdf', '/path/to/mert_ogrenci.pdf', '192.168.1.113', '', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000013', 'Narin Çelik', 'narin.celik@mail.com', 'lisans', 'Veritabanı tasarımı ve SQL optimizasyonu alanında yetkinim.', '/path/to/narin_cv.pdf', '/path/to/narin_ogrenci.pdf', '192.168.1.114', 'beklemede', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000014', 'Okan Polat', 'okan.polat@mail.com', 'lisans', 'Python ile otomasyon ve scripting tecrübemle ekibinize destek olmak isterim.', '/path/to/okan_cv.pdf', '/path/to/okan_ogrenci.pdf', '192.168.1.115', 'incelendi', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000015', 'Pınar Can', 'pinar.can@mail.com', 'diger', 'İş zekası (BI) ve raporlama araçlarını etkin kullanıyorum.', '/path/to/pinar_cv.pdf', '/path/to/pinar_ogrenci.pdf', '192.168.1.116', 'beklemede', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000016', 'Ramazan Ece', 'ramazan.ece@mail.com', 'lisans', 'E-ticaret sistemleri geliştirme tecrübem bulunmaktadır.', '/path/to/ramazan_cv.pdf', '/path/to/ramazan_ogrenci.pdf', '192.168.1.117', 'kabul', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000017', 'Selin Aktaş', 'selin.aktas@mail.com', 'yuksek_lisans', 'NLP ve metin madenciliği alanlarında derin araştırmalar yaptım.', '/path/to/selin_cv.pdf', '/path/to/selin_ogrenci.pdf', '192.168.1.118', 'beklemede', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000018', 'Tuna Işık', 'tuna.isik@mail.com', 'lisans', 'JavaScript frameworkleri (React, Vue) ile modern uygulamalar geliştirebilirim.', '/path/to/tuna_cv.pdf', '/path/to/tuna_ogrenci.pdf', '192.168.1.119', '', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('10000000019', 'Umut Duman', 'umut.duman@mail.com', 'lisans', 'Test otomasyonu ve kalite güvencesi konularında deneyimliyim.', '/path/to/umut_cv.pdf', '/path/to/umut_ogrenci.pdf', '192.168.1.120', 'incelendi', '2025-11-18 14:15:00', '2025-11-18 14:15:00'),
('12345678901', 'Ahmet Yılmaz', 'ahmet.yilmaz@example.com', 'lisans', 'Yazılım alanında ilerlemek istiyorum.', '/uploads/ozgecmis/ahmet.pdf', '/uploads/belge/ahmet.pdf', '85.34.21.11', 'beklemede', '2024-01-12 07:24:11', '2025-11-23 16:34:13'),
('23456789012', 'Zeynep Demir', 'zeynep.demir@example.com', 'yuksek_lisans', 'Proje geliştirmeyi seviyorum.', '/uploads/ozgecmis/zeynep.pdf', '/uploads/belge/zeynep.pdf', '176.44.11.22', 'incelendi', '2024-02-03 11:55:44', '2025-11-23 16:34:13'),
('34567890123', 'Mehmet Kaya', 'mehmet.kaya@example.com', 'lisans', 'Takım çalışmasında başarılıyım.', '/uploads/ozgecmis/mehmet.pdf', '/uploads/belge/mehmet.pdf', '91.93.15.78', 'beklemede', '2024-03-18 06:18:22', '2025-11-23 16:34:13'),
('45678901234', 'Elif Koç', 'elif.koc@example.com', 'lisan_mezunu', 'Yeni teknolojileri öğrenmek istiyorum.', '/uploads/ozgecmis/elif.pdf', '/uploads/belge/elif.pdf', '88.41.66.91', 'ret', '2024-04-27 13:41:09', '2025-11-23 16:34:13'),
('56789012345', 'Mert Arslan', 'mert.arslan@example.com', '', 'Yazılım test alanına ilgiliyim.', '/uploads/ozgecmis/mert.pdf', '/uploads/belge/mert.pdf', '95.12.43.51', 'incelendi', '2024-05-06 08:22:49', '2025-11-23 16:34:13'),
('67890123456', 'Ayşe Kaplan', 'ayse.kaplan@example.com', 'lisans', 'Problem çözme becerilerimi geliştirmek istiyorum.', '/uploads/ozgecmis/ayse.pdf', '/uploads/belge/ayse.pdf', '176.22.91.33', 'beklemede', '2024-06-14 05:59:18', '2025-11-23 16:34:13'),
('78901234567', 'Deniz Acar', 'deniz.acar@example.com', 'lisan_mezunu', 'Bu alanda deneyim kazanmak istiyorum.', '/uploads/ozgecmis/deniz.pdf', '/uploads/belge/deniz.pdf', '78.165.41.22', 'incelendi', '2024-07-22 10:27:02', '2025-11-23 16:34:13'),
('89012345678', 'Fatma Şahin', 'fatma.sahin@example.com', 'yuksek_lisans', 'Analitik düşünme yeteneğimi geliştirmek istiyorum.', '/uploads/ozgecmis/fatma.pdf', '/uploads/belge/fatma.pdf', '92.44.12.55', 'beklemede', '2024-08-09 14:15:38', '2025-11-23 16:34:13'),
('90123456789', 'Kemal Çelik', 'kemal.celik@example.com', 'lisans', 'Büyük projelerde yer almak istiyorum.', '/uploads/ozgecmis/kemal.pdf', '/uploads/belge/kemal.pdf', '85.102.33.91', 'ret', '2024-09-01 09:05:06', '2025-11-23 16:34:13'),
('11223344556', 'Ece Balcı', 'ece.balci@example.com', '', 'Veri analizi konusunda kendimi geliştirmek istiyorum.', '/uploads/ozgecmis/ece.pdf', '/uploads/belge/ece.pdf', '188.12.77.55', 'beklemede', '2024-09-28 06:39:41', '2025-11-23 16:34:13'),
('22334455667', 'Can Koç', 'can.koc@example.com', 'lisans', 'Takım çalışmasına yatkınım.', '/uploads/ozgecmis/can.pdf', '/uploads/belge/can.pdf', '95.43.11.66', 'incelendi', '2024-10-04 12:48:12', '2025-11-23 16:34:13'),
('33445566778', 'Melisa Er', 'melisa.er@example.com', 'lisan_mezunu', 'Proje odaklı çalışmayı seviyorum.', '/uploads/ozgecmis/melisa.pdf', '/uploads/belge/melisa.pdf', '176.77.34.88', 'beklemede', '2024-10-29 04:18:57', '2025-11-23 16:34:13'),
('44556677889', 'Arda Yalçın', 'arda.yalcin@example.com', 'yuksek_lisans', 'Sektörde deneyim kazanmak istiyorum.', '/uploads/ozgecmis/arda.pdf', '/uploads/belge/arda.pdf', '88.120.41.99', 'ret', '2024-11-11 16:22:44', '2025-11-23 16:34:13'),
('55667788990', 'Hazal Kurt', 'hazal.kurt@example.com', 'lisans', 'Yazılım geliştirmeye ilgim var.', '/uploads/ozgecmis/hazal.pdf', '/uploads/belge/hazal.pdf', '213.74.52.11', 'beklemede', '2024-11-25 08:56:01', '2025-11-23 16:34:13'),
('66778899001', 'Onur Öz', 'onur.oz@example.com', 'lisan_mezunu', 'Kariyerimde ilerlemek istiyorum.', '/uploads/ozgecmis/onur.pdf', '/uploads/belge/onur.pdf', '37.100.88.44', 'incelendi', '2024-12-02 11:12:39', '2025-11-23 16:34:13'),
('77889900112', 'İrem Tepe', 'irem.tepe@example.com', 'lisans', 'Yaratıcılığımı kullanmak istiyorum.', '/uploads/ozgecmis/irem.pdf', '/uploads/belge/irem.pdf', '95.65.41.78', 'beklemede', '2024-12-19 04:55:27', '2025-11-23 16:34:13'),
('88990011223', 'Ceyhun Tatar', 'ceyhun.tatar@example.com', '', 'Proje yönetimi deneyimi kazanmak istiyorum.', '/uploads/ozgecmis/ceyhun.pdf', '/uploads/belge/ceyhun.pdf', '176.90.66.23', 'ret', '2025-01-03 09:44:18', '2025-11-23 16:34:13'),
('99001122334', 'Naz Gündoğdu', 'naz.gundogdu@example.com', 'lisans', 'Kendimi geliştirmeye açığım.', '/uploads/ozgecmis/naz.pdf', '/uploads/belge/naz.pdf', '85.92.11.45', 'incelendi', '2025-01-21 06:33:55', '2025-11-23 16:34:13'),
('10112223345', 'Umut Savaş', 'umut.savas@example.com', 'lisan_mezunu', 'Sürekli öğrenmeyi seviyorum.', '/uploads/ozgecmis/umut.pdf', '/uploads/belge/umut.pdf', '195.87.44.112', 'beklemede', '2025-01-28 15:17:02', '2025-11-23 16:34:13'),
('21223334456', 'Gizem Aksoy', 'gizem.aksoy@example.com', 'yuksek_lisans', 'Kariyerime yazılım alanında başlamak istiyorum.', '/uploads/ozgecmis/gizem.pdf', '/uploads/belge/gizem.pdf', '88.43.77.18', 'incelendi', '2025-02-10 10:28:31', '2025-11-23 16:34:13'),
('11111111174', 'Elif Er', 'elif.er63@example.com', 'yuksek_lisans', 'Motivasyon metni 64.', '/uploads/ozgecmis/file_64.pdf', '/uploads/belge/file_64.pdf', '212.200.188.144', 'ret', '2024-05-18 21:00:00', '2025-11-23 16:35:53'),
('11111111175', 'Zeynep Tatar', 'zeynep.tatar64@example.com', 'lisan_mezunu', 'Motivasyon metni 65.', '/uploads/ozgecmis/file_65.pdf', '/uploads/belge/file_65.pdf', '101.198.105.141', 'beklemede', '2025-01-05 21:00:00', '2025-11-23 16:35:53'),
('11111111176', 'Ece Özdemir', 'ece.özdemir65@example.com', '', 'Motivasyon metni 66.', '/uploads/ozgecmis/file_66.pdf', '/uploads/belge/file_66.pdf', '42.117.56.85', 'beklemede', '2025-01-04 21:00:00', '2025-11-23 16:35:53'),
('11111111177', 'Mert Savaş', 'mert.savaş66@example.com', 'lisan_mezunu', 'Motivasyon metni 67.', '/uploads/ozgecmis/file_67.pdf', '/uploads/belge/file_67.pdf', '136.247.21.67', 'ret', '2024-08-02 21:00:00', '2025-11-23 16:35:53'),
('11111111178', 'Ahmet Yılmaz', 'ahmet.yılmaz67@example.com', 'lisans', 'Motivasyon metni 68.', '/uploads/ozgecmis/file_68.pdf', '/uploads/belge/file_68.pdf', '175.204.135.44', 'beklemede', '2024-01-15 21:00:00', '2025-11-23 16:35:53'),
('11111111179', 'Umut Kurt', 'umut.kurt68@example.com', '', 'Motivasyon metni 69.', '/uploads/ozgecmis/file_69.pdf', '/uploads/belge/file_69.pdf', '165.175.168.206', 'beklemede', '2024-02-09 21:00:00', '2025-11-23 16:35:53'),
('11111111180', 'Mert Tatar', 'mert.tatar69@example.com', 'lisan_mezunu', 'Motivasyon metni 70.', '/uploads/ozgecmis/file_70.pdf', '/uploads/belge/file_70.pdf', '96.234.165.232', 'beklemede', '2024-06-08 21:00:00', '2025-11-23 16:35:53'),
('11111111181', 'Melisa Balcı', 'melisa.balcı70@example.com', 'lisans', 'Motivasyon metni 71.', '/uploads/ozgecmis/file_71.pdf', '/uploads/belge/file_71.pdf', '21.96.203.23', 'beklemede', '2024-02-14 21:00:00', '2025-11-23 16:35:53'),
('11111111182', 'Deniz Öz', 'deniz.öz71@example.com', 'lisan_mezunu', 'Motivasyon metni 72.', '/uploads/ozgecmis/file_72.pdf', '/uploads/belge/file_72.pdf', '146.157.43.15', 'beklemede', '2025-02-20 21:00:00', '2025-11-23 16:35:53'),
('11111111183', 'Melisa Balcı', 'melisa.balcı72@example.com', 'lisans', 'Motivasyon metni 73.', '/uploads/ozgecmis/file_73.pdf', '/uploads/belge/file_73.pdf', '87.222.157.201', 'beklemede', '2024-04-18 21:00:00', '2025-11-23 16:35:53'),
('11111111184', 'Ayşe Er', 'ayşe.er73@example.com', 'yuksek_lisans', 'Motivasyon metni 74.', '/uploads/ozgecmis/file_74.pdf', '/uploads/belge/file_74.pdf', '98.129.80.198', 'beklemede', '2024-12-09 21:00:00', '2025-11-23 16:35:53'),
('11111111185', 'Derya Arslan', 'derya.arslan74@example.com', '', 'Motivasyon metni 75.', '/uploads/ozgecmis/file_75.pdf', '/uploads/belge/file_75.pdf', '133.125.105.184', 'incelendi', '2024-11-23 21:00:00', '2025-11-23 16:35:53'),
('11111111186', 'Deniz Acar', 'deniz.acar75@example.com', 'yuksek_lisans', 'Motivasyon metni 76.', '/uploads/ozgecmis/file_76.pdf', '/uploads/belge/file_76.pdf', '161.240.131.46', 'beklemede', '2024-05-07 21:00:00', '2025-11-23 16:35:53'),
('11111111187', 'Ece Balcı', 'ece.balcı76@example.com', 'yuksek_lisans', 'Motivasyon metni 77.', '/uploads/ozgecmis/file_77.pdf', '/uploads/belge/file_77.pdf', '52.188.176.160', 'beklemede', '2024-09-19 21:00:00', '2025-11-23 16:35:53'),
('11111111188', 'Arda Demir', 'arda.demir77@example.com', 'lisans', 'Motivasyon metni 78.', '/uploads/ozgecmis/file_78.pdf', '/uploads/belge/file_78.pdf', '135.217.133.64', 'beklemede', '2024-03-07 21:00:00', '2025-11-23 16:35:53'),
('11111111189', 'Onur Aksoy', 'onur.aksoy78@example.com', 'yuksek_lisans', 'Motivasyon metni 79.', '/uploads/ozgecmis/file_79.pdf', '/uploads/belge/file_79.pdf', '207.27.210.28', 'beklemede', '2024-04-22 21:00:00', '2025-11-23 16:35:53'),
('11111111190', 'Can Acar', 'can.acar79@example.com', 'yuksek_lisans', 'Motivasyon metni 80.', '/uploads/ozgecmis/file_80.pdf', '/uploads/belge/file_80.pdf', '197.74.122.103', 'incelendi', '2024-06-03 21:00:00', '2025-11-23 16:35:53'),
('11111111191', 'Hazal Gündoğdu', 'hazal.gündoğdu80@example.com', 'lisan_mezunu', 'Motivasyon metni 81.', '/uploads/ozgecmis/file_81.pdf', '/uploads/belge/file_81.pdf', '124.50.205.34', 'incelendi', '2025-01-17 21:00:00', '2025-11-23 16:35:53'),
('11111111192', 'Zeynep Acar', 'zeynep.acar81@example.com', 'lisan_mezunu', 'Motivasyon metni 82.', '/uploads/ozgecmis/file_82.pdf', '/uploads/belge/file_82.pdf', '136.189.227.49', 'beklemede', '2024-08-10 21:00:00', '2025-11-23 16:35:53'),
('11111111193', 'Elif Kaya', 'elif.kaya82@example.com', '', 'Motivasyon metni 83.', '/uploads/ozgecmis/file_83.pdf', '/uploads/belge/file_83.pdf', '21.101.78.87', 'beklemede', '2025-02-08 21:00:00', '2025-11-23 16:35:53'),
('11111111194', 'Fatma Tatar', 'fatma.tatar83@example.com', 'lisan_mezunu', 'Motivasyon metni 84.', '/uploads/ozgecmis/file_84.pdf', '/uploads/belge/file_84.pdf', '18.135.90.38', 'incelendi', '2024-11-24 21:00:00', '2025-11-23 16:35:53'),
('11111111195', 'Elif Arslan', 'elif.arslan84@example.com', 'lisans', 'Motivasyon metni 85.', '/uploads/ozgecmis/file_85.pdf', '/uploads/belge/file_85.pdf', '90.50.108.158', 'beklemede', '2024-08-11 21:00:00', '2025-11-23 16:35:53'),
('11111111196', 'Deniz Çelik', 'deniz.çelik85@example.com', 'lisan_mezunu', 'Motivasyon metni 86.', '/uploads/ozgecmis/file_86.pdf', '/uploads/belge/file_86.pdf', '164.17.112.206', 'incelendi', '2024-12-21 21:00:00', '2025-11-23 16:35:53'),
('11111111197', 'Ayşe Kaplan', 'ayşe.kaplan86@example.com', '', 'Motivasyon metni 87.', '/uploads/ozgecmis/file_87.pdf', '/uploads/belge/file_87.pdf', '236.141.228.183', 'incelendi', '2024-01-22 21:00:00', '2025-11-23 16:35:53'),
('11111111198', 'Can Er', 'can.er87@example.com', 'lisan_mezunu', 'Motivasyon metni 88.', '/uploads/ozgecmis/file_88.pdf', '/uploads/belge/file_88.pdf', '123.183.220.164', 'ret', '2024-07-01 21:00:00', '2025-11-23 16:35:53'),
('11111111199', 'Melisa Ergin', 'melisa.ergin88@example.com', 'lisans', 'Motivasyon metni 89.', '/uploads/ozgecmis/file_89.pdf', '/uploads/belge/file_89.pdf', '22.31.14.33', 'ret', '2024-09-16 21:00:00', '2025-11-23 16:35:53'),
('11111111200', 'Umut Demir', 'umut.demir89@example.com', '', 'Motivasyon metni 90.', '/uploads/ozgecmis/file_90.pdf', '/uploads/belge/file_90.pdf', '191.51.151.163', 'ret', '2024-08-27 21:00:00', '2025-11-23 16:35:53'),
('11111111201', 'Elif Özdemir', 'elif.özdemir90@example.com', '', 'Motivasyon metni 91.', '/uploads/ozgecmis/file_91.pdf', '/uploads/belge/file_91.pdf', '247.153.159.249', 'incelendi', '2024-06-24 21:00:00', '2025-11-23 16:35:53'),
('11111111202', 'Ayşe Tatar', 'ayşe.tatar91@example.com', 'lisan_mezunu', 'Motivasyon metni 92.', '/uploads/ozgecmis/file_92.pdf', '/uploads/belge/file_92.pdf', '142.86.44.116', 'incelendi', '2024-06-22 21:00:00', '2025-11-23 16:35:53'),
('11111111203', 'Gizem Tatar', 'gizem.tatar92@example.com', 'lisans', 'Motivasyon metni 93.', '/uploads/ozgecmis/file_93.pdf', '/uploads/belge/file_93.pdf', '141.209.120.32', 'ret', '2024-09-10 21:00:00', '2025-11-23 16:35:53'),
('11111111204', 'Melisa Acar', 'melisa.acar93@example.com', '', 'Motivasyon metni 94.', '/uploads/ozgecmis/file_94.pdf', '/uploads/belge/file_94.pdf', '137.177.50.47', 'ret', '2024-05-09 21:00:00', '2025-11-23 16:35:53'),
('11111111205', 'Arda Tepe', 'arda.tepe94@example.com', 'lisan_mezunu', 'Motivasyon metni 95.', '/uploads/ozgecmis/file_95.pdf', '/uploads/belge/file_95.pdf', '24.44.166.226', 'beklemede', '2025-01-24 21:00:00', '2025-11-23 16:35:53'),
('11111111206', 'Onur Öz', 'onur.öz95@example.com', 'yuksek_lisans', 'Motivasyon metni 96.', '/uploads/ozgecmis/file_96.pdf', '/uploads/belge/file_96.pdf', '81.129.175.213', 'ret', '2024-06-13 21:00:00', '2025-11-23 16:35:53'),
('11111111207', 'Naz Ergin', 'naz.ergin96@example.com', 'yuksek_lisans', 'Motivasyon metni 97.', '/uploads/ozgecmis/file_97.pdf', '/uploads/belge/file_97.pdf', '241.97.11.168', 'beklemede', '2024-01-03 21:00:00', '2025-11-23 16:35:53'),
('11111111208', 'Ceyhun Kaya', 'ceyhun.kaya97@example.com', '', 'Motivasyon metni 98.', '/uploads/ozgecmis/file_98.pdf', '/uploads/belge/file_98.pdf', '136.26.43.188', 'ret', '2024-09-16 21:00:00', '2025-11-23 16:35:53'),
('11111111209', 'Umut Koç', 'umut.koç98@example.com', 'yuksek_lisans', 'Motivasyon metni 99.', '/uploads/ozgecmis/file_99.pdf', '/uploads/belge/file_99.pdf', '242.158.238.62', 'beklemede', '2024-03-31 21:00:00', '2025-11-23 16:35:53'),
('11111111210', 'Can Balcı', 'can.balcı99@example.com', 'lisans', 'Motivasyon metni 100.', '/uploads/ozgecmis/file_100.pdf', '/uploads/belge/file_100.pdf', '166.41.183.93', 'incelendi', '2024-11-23 21:00:00', '2025-11-23 16:35:53'),
('11111111211', 'Fatma Çelik', 'fatma.çelik100@example.com', 'lisan_mezunu', 'Motivasyon metni 101.', '/uploads/ozgecmis/file_101.pdf', '/uploads/belge/file_101.pdf', '144.247.115.148', 'beklemede', '2025-02-15 21:00:00', '2025-11-23 16:35:53'),
('11111111212', 'Deniz Çelik', 'deniz.çelik101@example.com', 'lisan_mezunu', 'Motivasyon metni 102.', '/uploads/ozgecmis/file_102.pdf', '/uploads/belge/file_102.pdf', '97.75.120.149', 'ret', '2024-09-10 21:00:00', '2025-11-23 16:35:53'),
('11111111213', 'Ceyhun Er', 'ceyhun.er102@example.com', '', 'Motivasyon metni 103.', '/uploads/ozgecmis/file_103.pdf', '/uploads/belge/file_103.pdf', '57.89.167.72', 'beklemede', '2024-12-26 21:00:00', '2025-11-23 16:35:53'),
('11111111214', 'Arda Er', 'arda.er103@example.com', 'yuksek_lisans', 'Motivasyon metni 104.', '/uploads/ozgecmis/file_104.pdf', '/uploads/belge/file_104.pdf', '68.228.96.127', 'ret', '2024-11-18 21:00:00', '2025-11-23 16:35:53'),
('11111111215', 'Kemal Kurt', 'kemal.kurt104@example.com', 'lisan_mezunu', 'Motivasyon metni 105.', '/uploads/ozgecmis/file_105.pdf', '/uploads/belge/file_105.pdf', '194.144.32.144', 'incelendi', '2024-08-25 21:00:00', '2025-11-23 16:35:53'),
('11111111216', 'Zeynep Er', 'zeynep.er105@example.com', 'lisans', 'Motivasyon metni 106.', '/uploads/ozgecmis/file_106.pdf', '/uploads/belge/file_106.pdf', '18.171.222.153', 'incelendi', '2024-05-12 21:00:00', '2025-11-23 16:35:53'),
('11111111217', 'Umut Tepe', 'umut.tepe106@example.com', 'lisans', 'Motivasyon metni 107.', '/uploads/ozgecmis/file_107.pdf', '/uploads/belge/file_107.pdf', '32.99.23.13', 'incelendi', '2024-04-25 21:00:00', '2025-11-23 16:35:53'),
('11111111218', 'Fatma Balcı', 'fatma.balcı107@example.com', '', 'Motivasyon metni 108.', '/uploads/ozgecmis/file_108.pdf', '/uploads/belge/file_108.pdf', '119.233.92.73', 'beklemede', '2024-11-28 21:00:00', '2025-11-23 16:35:53'),
('11111111219', 'Kemal Arslan', 'kemal.arslan108@example.com', 'yuksek_lisans', 'Motivasyon metni 109.', '/uploads/ozgecmis/file_109.pdf', '/uploads/belge/file_109.pdf', '122.205.30.96', 'ret', '2024-02-23 21:00:00', '2025-11-23 16:35:53'),
('11111111220', 'Hazal Arslan', 'hazal.arslan109@example.com', '', 'Motivasyon metni 110.', '/uploads/ozgecmis/file_110.pdf', '/uploads/belge/file_110.pdf', '54.216.164.18', 'ret', '2024-08-10 21:00:00', '2025-11-23 16:35:53'),
('11111111221', 'Kemal Özdemir', 'kemal.özdemir110@example.com', 'lisans', 'Motivasyon metni 111.', '/uploads/ozgecmis/file_111.pdf', '/uploads/belge/file_111.pdf', '245.39.116.93', 'beklemede', '2024-05-21 21:00:00', '2025-11-23 16:35:53'),
('11111111222', 'Elif Aksoy', 'elif.aksoy111@example.com', 'lisan_mezunu', 'Motivasyon metni 112.', '/uploads/ozgecmis/file_112.pdf', '/uploads/belge/file_112.pdf', '210.29.29.210', 'beklemede', '2024-11-30 21:00:00', '2025-11-23 16:35:53'),
('11111111223', 'Hazal Kurt', 'hazal.kurt112@example.com', 'lisan_mezunu', 'Motivasyon metni 113.', '/uploads/ozgecmis/file_113.pdf', '/uploads/belge/file_113.pdf', '106.11.191.59', 'beklemede', '2024-04-19 21:00:00', '2025-11-23 16:35:53'),
('11111111224', 'Fatma Özdemir', 'fatma.özdemir113@example.com', 'lisan_mezunu', 'Motivasyon metni 114.', '/uploads/ozgecmis/file_114.pdf', '/uploads/belge/file_114.pdf', '23.132.139.13', 'incelendi', '2025-01-03 21:00:00', '2025-11-23 16:35:53'),
('11111111225', 'Arda Demir', 'arda.demir114@example.com', 'lisans', 'Motivasyon metni 115.', '/uploads/ozgecmis/file_115.pdf', '/uploads/belge/file_115.pdf', '184.181.204.29', 'incelendi', '2024-04-09 21:00:00', '2025-11-23 16:35:53'),
('11111111226', 'Mehmet Balcı', 'mehmet.balcı115@example.com', 'yuksek_lisans', 'Motivasyon metni 116.', '/uploads/ozgecmis/file_116.pdf', '/uploads/belge/file_116.pdf', '119.82.116.203', 'beklemede', '2024-07-11 21:00:00', '2025-11-23 16:35:53'),
('11111111227', 'Deniz Koç', 'deniz.koç116@example.com', 'lisan_mezunu', 'Motivasyon metni 117.', '/uploads/ozgecmis/file_117.pdf', '/uploads/belge/file_117.pdf', '133.84.10.69', 'beklemede', '2024-03-28 21:00:00', '2025-11-23 16:35:53'),
('11111111228', 'Mert Özdemir', 'mert.özdemir117@example.com', 'yuksek_lisans', 'Motivasyon metni 118.', '/uploads/ozgecmis/file_118.pdf', '/uploads/belge/file_118.pdf', '136.185.115.66', 'beklemede', '2024-03-22 21:00:00', '2025-11-23 16:35:53'),
('11111111229', 'Onur Ergin', 'onur.ergin118@example.com', 'lisans', 'Motivasyon metni 119.', '/uploads/ozgecmis/file_119.pdf', '/uploads/belge/file_119.pdf', '188.18.120.197', 'incelendi', '2024-06-01 21:00:00', '2025-11-23 16:35:53'),
('11111111230', 'Umut Gündoğdu', 'umut.gündoğdu119@example.com', 'lisans', 'Motivasyon metni 120.', '/uploads/ozgecmis/file_120.pdf', '/uploads/belge/file_120.pdf', '81.110.249.73', 'beklemede', '2024-05-08 21:00:00', '2025-11-23 16:35:53'),
('11111111231', 'Ahmet Acar', 'ahmet.acar120@example.com', '', 'Motivasyon metni 121.', '/uploads/ozgecmis/file_121.pdf', '/uploads/belge/file_121.pdf', '93.161.152.119', 'beklemede', '2024-08-08 21:00:00', '2025-11-23 16:35:53'),
('11111111232', 'Naz Tepe', 'naz.tepe121@example.com', '', 'Motivasyon metni 122.', '/uploads/ozgecmis/file_122.pdf', '/uploads/belge/file_122.pdf', '171.96.207.64', 'beklemede', '2024-10-11 21:00:00', '2025-11-23 16:35:53'),
('11111111233', 'Kemal Gündoğdu', 'kemal.gündoğdu122@example.com', 'yuksek_lisans', 'Motivasyon metni 123.', '/uploads/ozgecmis/file_123.pdf', '/uploads/belge/file_123.pdf', '27.190.56.49', 'incelendi', '2025-01-07 21:00:00', '2025-11-23 16:35:53'),
('11111111234', 'Mert Aksoy', 'mert.aksoy123@example.com', '', 'Motivasyon metni 124.', '/uploads/ozgecmis/file_124.pdf', '/uploads/belge/file_124.pdf', '151.166.123.63', 'ret', '2024-10-30 21:00:00', '2025-11-23 16:35:53'),
('11111111235', 'Kemal Şahin', 'kemal.şahin124@example.com', '', 'Motivasyon metni 125.', '/uploads/ozgecmis/file_125.pdf', '/uploads/belge/file_125.pdf', '153.92.179.117', 'incelendi', '2024-02-19 21:00:00', '2025-11-23 16:35:53'),
('11111111236', 'Fatma Demir', 'fatma.demir125@example.com', 'lisan_mezunu', 'Motivasyon metni 126.', '/uploads/ozgecmis/file_126.pdf', '/uploads/belge/file_126.pdf', '129.207.35.198', 'ret', '2025-02-19 21:00:00', '2025-11-23 16:35:53');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `eski_basvurular`
--

DROP TABLE IF EXISTS `eski_basvurular`;
CREATE TABLE IF NOT EXISTS `eski_basvurular` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tc_kimlik` varchar(11) COLLATE utf8mb4_turkish_ci NOT NULL,
  `ad_soyad` varchar(200) COLLATE utf8mb4_turkish_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_turkish_ci NOT NULL,
  `egitim_durumu` enum('lisans','lisan_mezunu','yuksek_lisans','yuksek_lisans_mezunu','diger') COLLATE utf8mb4_turkish_ci NOT NULL,
  `motivasyon_metni` text CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci,
  `ozgecmis_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `ogrenci_belgesi_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci DEFAULT NULL,
  `ip_adresi` varchar(45) COLLATE utf8mb4_turkish_ci NOT NULL,
  `durum` enum('kabul','ret','iptal') COLLATE utf8mb4_turkish_ci NOT NULL,
  `basvuru_tarihi` timestamp NOT NULL,
  `arsiv_tarihi` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `projeler`
--

DROP TABLE IF EXISTS `projeler`;
CREATE TABLE IF NOT EXISTS `projeler` (
  `id` int NOT NULL AUTO_INCREMENT,
  `basvuru_tc` varchar(11) COLLATE utf8mb4_turkish_ci NOT NULL,
  `proje_adi` varchar(255) COLLATE utf8mb4_turkish_ci NOT NULL,
  `aciklama` text CHARACTER SET utf8mb4 COLLATE utf8mb4_turkish_ci,
  `link` varchar(500) COLLATE utf8mb4_turkish_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `basvuru_tc` (`basvuru_tc`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `questions`
--

DROP TABLE IF EXISTS `questions`;
CREATE TABLE IF NOT EXISTS `questions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question_text` text COLLATE utf8mb4_turkish_ci NOT NULL,
  `option_a` varchar(255) COLLATE utf8mb4_turkish_ci NOT NULL,
  `option_b` varchar(255) COLLATE utf8mb4_turkish_ci NOT NULL,
  `option_c` varchar(255) COLLATE utf8mb4_turkish_ci NOT NULL,
  `option_d` varchar(255) COLLATE utf8mb4_turkish_ci NOT NULL,
  `correct_answer` varchar(5) COLLATE utf8mb4_turkish_ci NOT NULL,
  `level` varchar(50) COLLATE utf8mb4_turkish_ci NOT NULL,
  `topic` varchar(100) COLLATE utf8mb4_turkish_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=180 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;

--
-- Tablo döküm verisi `questions`
--

INSERT INTO `questions` (`id`, `question_text`, `option_a`, `option_b`, `option_c`, `option_d`, `correct_answer`, `level`, `topic`) VALUES
(1, 'The developer pushed the latest changes to the ___ so the team can review them.', 'repository', 'bandwidth', 'firewall', 'server', 'A', 'B1', 'Vocabulary (IT)'),
(2, 'When your program crashes, you should try to ___ the error to find the cause.', 'deploy', 'debug', 'encrypt', 'compile', 'B', 'B1', 'Vocabulary (IT)'),
(3, 'The app will be available after we ___ it to the production environment.', 'commit', 'debug', 'deploy', 'merge', 'C', 'B1', 'Vocabulary (IT)'),
(4, 'A ___ controls access to a network and blocks suspicious traffic.', 'algorithm', 'patch', 'bug', 'firewall', 'D', 'B1', 'Vocabulary (IT)'),
(5, 'The front-end team works on the ___ that users interact with in the browser.', 'interface', 'repository', 'latency', 'backend', 'A', 'B1', 'Vocabulary (IT)'),
(6, 'We need to update the software because the new ___ fixes security issues.', 'branch', 'patch', 'merge', 'commit', 'B', 'B1', 'Vocabulary (IT)'),
(7, 'The website is slow because of high ___ between the client and server.', 'encryption', 'framework', 'latency', 'compile', 'C', 'B1', 'Vocabulary (IT)'),
(8, 'Please create a new ___ before you start working so your changes are separate.', 'database', 'firewall', 'bandwidth', 'branch', 'D', 'B1', 'Vocabulary (IT)'),
(9, 'An ___ lets different programs communicate with each other.', 'API', 'bug', 'server', 'commit', 'A', 'B1', 'Vocabulary (IT)'),
(10, 'We store user information in a ___ so it can be queried later.', 'algorithm', 'database', 'framework', 'patch', 'B', 'B1', 'Vocabulary (IT)'),
(11, 'When you change code, don’t forget to write a clear ___ message.', 'deploy', 'latency', 'commit', 'firewall', 'C', 'B1', 'Vocabulary (IT)'),
(12, 'The new feature uses a JavaScript ___ that simplifies UI work.', 'bandwidth', 'repository', 'encryption', 'framework', 'D', 'B1', 'Vocabulary (IT)'),
(13, 'You should never share your ___ key publicly.', 'encryption', 'branch', 'debug', 'merge', 'A', 'B1', 'Vocabulary (IT)'),
(14, 'The team found a ___ in the login process that allows unauthorized access.', 'framework', 'bug', 'API', 'commit', 'B', 'B1', 'Vocabulary (IT)'),
(15, 'The internet connection failed because we reached our monthly ___.', 'repository', 'API', 'bandwidth', 'server', 'C', 'B1', 'Vocabulary (IT)'),
(16, 'A good ___ improves performance by using efficient steps to solve a problem.', 'patch', 'firewall', 'commit', 'algorithm', 'D', 'B1', 'Vocabulary (IT)'),
(17, 'After review, the maintainer will ___ your branch into the main code.', 'merge', 'encrypt', 'debug', 'compile', 'A', 'B1', 'Vocabulary (IT)'),
(18, 'To run the program you must first ___ the source code.', 'merge', 'compile', 'commit', 'patch', 'B', 'B1', 'Vocabulary (IT)'),
(19, 'The test environment mirrors production but uses a different ___.', 'algorithm', 'encryption', 'server', 'bug', 'C', 'B1', 'Vocabulary (IT)'),
(20, 'The repository shows the full ___ history of the project.', 'firewall', 'bandwidth', 'latency', 'commit', 'D', 'B1', 'Vocabulary (IT)'),
(21, 'I ___ to the office every day.', 'go', 'went', 'have gone', 'going', 'A', 'B1', 'Grammar'),
(22, 'She ___ a new feature right now; don’t disturb her.', 'works', 'is working', 'worked', 'has worked', 'B', 'B1', 'Grammar'),
(23, 'They ___ the bug yesterday.', 'will fix', 'fix', 'fixed', 'have fixed', 'C', 'B1', 'Grammar'),
(24, 'We ___ the code before we released the update last week.', 'test', 'have tested', 'will test', 'tested', 'D', 'B1', 'Grammar'),
(25, 'If it ___ tomorrow, we will postpone the deployment.', 'rains', 'rained', 'will rain', 'raining', 'A', 'B1', 'Grammar'),
(26, '___ you ever used a VPN?', 'Did', 'Have', 'Has', 'Do', 'B', 'B1', 'Grammar'),
(27, 'The software ___ by a small company in 2019.', 'will develop', 'developed', 'was developed', 'has developed', 'C', 'B1', 'Grammar'),
(28, 'She asked ___ the developer when he would finish.', 'what', 'which', 'who', 'when', 'A', 'B1', 'Grammar'),
(29, 'I’m looking forward ___ your presentation next week.', 'seeing', 'see', 'saw', 'to see', 'D', 'B1', 'Grammar'),
(30, 'There aren’t ___ errors in the report.', 'much', 'many', 'a lot', 'some', 'B', 'B1', 'Grammar'),
(31, 'He ___ his laptop since Monday.', 'lost', 'has lost', 'has had', 'had', 'C', 'B1', 'Grammar'),
(32, 'She can’t come to the meeting because she ___ another call.', 'had', 'will have', 'has', 'has got', 'C', 'B1', 'Grammar'),
(33, 'I would rather you ___ the settings yourself.', 'changed', 'will change', 'have changed', 'change', 'A', 'B1', 'Grammar'),
(34, 'They suggested that he ___ the configuration file.', 'edits', 'edit', 'edited', 'will edit', 'B', 'B1', 'Grammar'),
(35, 'By the time we arrived, the server ___ down for two hours.', 'will be', 'was', 'had been', 'has been', 'C', 'B1', 'Grammar'),
(36, 'Maria works as a QA tester. She writes test cases and runs them every day. If she finds a problem, she reports it to the developers. | Question: What is Maria’s job?', 'Project manager', 'Designer', 'Developer', 'QA tester', 'D', 'B1', 'Reading'),
(37, 'The company will close at 6 PM today because of maintenance. Customers can still use the web service, but support will be limited. | Question: What is true?', 'The company closes early due to maintenance.', 'Customers cannot use the service.', 'The web service will be offline.', 'Nothing changes.', 'A', 'B1', 'Reading'),
(38, 'Our new laptop is faster and lighter than the old model. Battery life is better too. | Question: Compared to the old model, the new laptop is:', 'heavier', 'faster and lighter', 'the same', 'slower', 'B', 'B1', 'Reading'),
(39, 'A backup runs every night. If the backup fails, an email is sent to the admin. | Question: What happens when a backup fails?', 'The system shuts down.', 'The backup runs again automatically.', 'The admin receives an email.', 'Nothing happens.', 'C', 'B1', 'Reading'),
(40, 'Tom cant join the meeting because he is on holiday this week. | Question: Why isn\'t Tom in the meeting?', 'He is late.', 'He is sick.', 'He is in a training.', 'He is on holiday.', 'D', 'B1', 'Reading'),
(41, 'The app requires a password of at least eight characters, including a number. | Question: Which is required for the password?', 'At least eight characters and a number', 'Exactly eight letters', 'No numbers', 'Only letters', 'A', 'B1', 'Reading'),
(42, 'We use cloud storage to save files securely and to share them with colleagues. | Question: Why do they use cloud storage?', 'To print files', 'To save and share files securely', 'To delete files', 'To change files', 'B', 'B1', 'Reading'),
(43, 'Please update the manual; it contains outdated information about the setup process. | Question: What should be done?', 'Print the manual.', 'Delete the manual.', 'Update the manual.', 'Ignore the manual.', 'C', 'B1', 'Reading'),
(44, 'The presentation is short; it lasts only ten minutes. | Question: How long is the presentation?', 'One hour', 'Thirty minutes', 'Two hours', 'Ten minutes', 'D', 'B1', 'Reading'),
(45, 'The server was down yesterday, but the engineers fixed it quickly. | Question: What happened yesterday?', 'Server was down and then fixed.', 'Server was replaced.', 'Server was fine.', 'Engineers caused a problem.', 'A', 'B1', 'Reading'),
(46, 'We recommend updating your password every three months to stay safe. | Question: How often do they recommend changing passwords?', 'Every month', 'Every three months', 'Never', 'Every week', 'B', 'B1', 'Reading'),
(47, 'Lisa reads the release notes before each update to learn about changes. | Question: Why does Lisa read the release notes?', 'To restart the system.', 'To find bugs', 'To learn about changes', 'To write code', 'C', 'B1+', 'Reading'),
(48, 'The shortcut saves time: press Ctrl + S to save your work. | Question: What does Ctrl + S do?', 'Close the program', 'Print the page', 'Open a file', 'Save work', 'D', 'B1+', 'Reading'),
(49, 'The new feature is optional; users can enable or disable it in settings. | Question: What can users do with the new feature?', 'Enable or disable it', 'Delete it', 'Must use it', 'Cannot find it', 'A', 'B1+', 'Reading'),
(50, 'Our team meets every Monday to discuss the week\'s tasks and priorities. | Question: When does the team meet?', 'Every day', 'Monday', 'Monthly', 'On demand', 'B', 'B1+', 'Reading'),
(51, 'The system uses ___ to handle more users by adding extra machines.', 'refactor', 'encryption', 'scaling', 'rollback', 'C', 'B1+', 'Vocabulary (IT)'),
(52, 'A ___ is a small, independent service that performs one task in a larger application.', 'patch', 'checksum', 'monolith', 'microservice', 'D', 'B1+', 'Vocabulary (IT)'),
(53, 'We put the application into a ___ so it runs the same on any server.', 'container', 'CDN', 'branch', 'commit', 'A', 'B1+', 'Vocabulary (IT)'),
(54, 'To test a quick problem in production we applied a temporary ___ while we write a full fix.', 'payload', 'hotfix', 'merge', 'algorithm', 'B', 'B1+', 'Vocabulary (IT)'),
(55, 'The login requires two-step ___: a password and a code from your phone.', 'branch', 'throughput', 'authentication', 'virtualization', 'C', 'B1+', 'Vocabulary (IT)'),
(56, 'The service offers software over the internet; this model is called ___.', 'API', 'JSON', 'firewall', 'SaaS', 'D', 'B1+', 'Vocabulary (IT)'),
(57, 'The request\'s data is contained in the HTTP ___.', 'payload', 'session', 'checksum', 'endpoint', 'A', 'B1+', 'Vocabulary (IT)'),
(58, 'A ___ distributes static files from servers closer to users.', 'repository', 'CDN', 'container', 'webhook', 'B', 'B1+', 'Vocabulary (IT)'),
(59, 'We must check the file\'s ___ to ensure it was not corrupted during transfer.', 'merge', 'latency', 'checksum', 'bandwidth', 'C', 'B1+', 'Vocabulary (IT)'),
(60, 'The developer used an automated pipeline called ___ to run tests and deploy code.', 'IDE', 'XML', 'SaaS', 'CI/CD', 'D', 'B1+', 'Vocabulary (IT)'),
(61, 'The API uses ___ format to send data, which stands for JavaScript Object Notation.', 'JSON', 'CSV', 'YAML', 'XML', 'A', 'B1+', 'Vocabulary (IT)'),
(62, 'They improved performance by moving static images to a separate ___.', 'server', 'CDN', 'session', 'branch', 'B', 'B1+', 'Vocabulary (IT)'),
(63, 'We use ___ to give users permission to access only certain pages.', 'rollback', 'encryption', 'authorization', 'debugging', 'C', 'B1+', 'Vocabulary (IT)'),
(64, 'The developer decided to ___ the code to make it easier to read without changing behaviour.', 'deploy', 'encrypt', 'compile', 'refactor', 'D', 'B1+', 'Vocabulary (IT)'),
(65, 'The app listens for events from other services using a ___.', 'webhook', 'patch', 'algorithm', 'interface', 'A', 'B1+', 'Vocabulary (IT)'),
(66, 'For security, tokens expire after a short ___ to limit risk.', 'repository', 'session', 'payload', 'API', 'B', 'B1+', 'Vocabulary (IT)'),
(67, 'To restore the previous working version, we performed a ___.', 'checksum', 'branch', 'rollback', 'compile', 'C', 'B1+', 'Vocabulary (IT)'),
(68, 'The network\'s maximum data rate is called ___.', 'commit', 'microservice', 'latency', 'throughput', 'D', 'B1+', 'Vocabulary (IT)'),
(69, '___ lets multiple virtual machines run on one physical server.', 'Virtualization', 'Debugging', 'Refactoring', 'Hotfix', 'A', 'B1+', 'Vocabulary (IT)'),
(70, 'The login system uses ___ like OAuth to let users sign in with external accounts.', 'frameworks', 'protocols', 'connectors', 'middleware', 'B', 'B1+', 'Vocabulary (IT)'),
(71, 'I ___ for three hours; the tests still haven’t finished.', 'run', 'ran', 'have been waiting', 'waited', 'C', 'B1+', 'Grammar'),
(72, 'If we had tested more, we ___ that bug earlier.', 'will find', 'find', 'would find', 'would have found', 'D', 'B1+', 'Grammar'),
(73, 'He said that he ___ the report by Friday.', 'had finished', 'has finished', 'finished', 'will finish', 'A', 'B1+', 'Grammar'),
(74, 'The documentation ___ updated before the release.', 'is', 'was', 'will be', 'has been', 'B', 'B1+', 'Grammar'),
(75, 'You ___ to save your work frequently to avoid losing changes.', 'could', 'must', 'should', 'might', 'C', 'B1+', 'Grammar'),
(76, 'She prefers ___ code reviews in the morning.', 'do', 'did', 'to do', 'doing', 'D', 'B1+', 'Grammar'),
(77, 'By next month, they ___ the migration to the new server.', 'will have completed', 'have completed', 'completed', 'complete', 'A', 'B1+', 'Grammar'),
(78, 'I’m sorry I ___ your email yesterday — I didn\'t see it.', 'will not reply to', 'didn’t reply to', 'haven’t replied to', 'don\'t reply to', 'B', 'B1+', 'Grammar'),
(79, 'This is the developer ___ fixed the memory leak.', 'whose', 'that', 'who', 'what', 'C', 'B1+', 'Grammar'),
(80, 'They asked me ___ the database schema before deployment.', 'reviewing', 'reviewed', 'review', 'to review', 'D', 'B1+', 'Grammar'),
(81, 'If the server restarts, the service ___ automatically.', 'will restart', 'would restart', 'restarted', 'restarts', 'D', 'B1+', 'Grammar'),
(82, 'It’s time ___ the password; it hasn’t changed for a year.', 'change', 'to change', 'changing', 'changed', 'B', 'B1+', 'Grammar'),
(83, 'I wish the app ___ faster.', 'was', 'is', 'were', 'will be', 'C', 'B1+', 'Grammar'),
(84, 'The instructions are clear, ___ everyone can follow them.', 'but', 'because', 'although', 'so', 'D', 'B1+', 'Grammar'),
(85, 'The service offers software over the internet; this model is called ___.', 'API', 'JSON', 'firewall', 'SaaS', 'D', 'B1+', 'Vocabulary (IT)'),
(86, 'The request\'s data is contained in the HTTP ___.', 'payload', 'session', 'checksum', 'endpoint', 'A', 'B1+', 'Vocabulary (IT)'),
(87, 'A ___ distributes static files from servers closer to users.', 'repository', 'CDN', 'container', 'webhook', 'B', 'B1+', 'Vocabulary (IT)'),
(88, 'We must check the file\'s ___ to ensure it was not corrupted during transfer.', 'merge', 'latency', 'checksum', 'bandwidth', 'C', 'B1+', 'Vocabulary (IT)'),
(89, 'The developer used an automated pipeline called ___ to run tests and deploy code.', 'IDE', 'XML', 'SaaS', 'CI/CD', 'D', 'B1+', 'Vocabulary (IT)'),
(90, 'The API uses ___ format to send data, which stands for JavaScript Object Notation.', 'JSON', 'CSV', 'YAML', 'XML', 'A', 'B1+', 'Vocabulary (IT)'),
(91, 'They improved performance by moving static images to a separate ___.', 'server', 'CDN', 'session', 'branch', 'B', 'B1+', 'Vocabulary (IT)'),
(92, 'We use ___ to give users permission to access only certain pages.', 'rollback', 'encryption', 'authorization', 'debugging', 'C', 'B1+', 'Vocabulary (IT)'),
(93, 'The developer decided to ___ the code to make it easier to read without changing behaviour.', 'deploy', 'encrypt', 'compile', 'refactor', 'D', 'B1+', 'Vocabulary (IT)'),
(94, 'The app listens for events from other services using a ___.', 'webhook', 'patch', 'algorithm', 'interface', 'A', 'B1+', 'Vocabulary (IT)'),
(95, 'For security, tokens expire after a short ___ to limit risk.', 'repository', 'session', 'payload', 'API', 'B', 'B1+', 'Vocabulary (IT)'),
(96, 'To restore the previous working version, we performed a ___.', 'checksum', 'branch', 'rollback', 'compile', 'C', 'B1+', 'Vocabulary (IT)'),
(97, 'The network\'s maximum data rate is called ___.', 'commit', 'microservice', 'latency', 'throughput', 'D', 'B1+', 'Vocabulary (IT)'),
(98, '___ lets multiple virtual machines run on one physical server.', 'Virtualization', 'Debugging', 'Refactoring', 'Hotfix', 'A', 'B1+', 'Vocabulary (IT)'),
(99, 'The login system uses ___ like OAuth to let users sign in with external accounts.', 'frameworks', 'protocols', 'connectors', 'middleware', 'B', 'B1+', 'Vocabulary (IT)'),
(100, 'I ___ for three hours; the tests still haven’t finished.', 'run', 'ran', 'have been waiting', 'waited', 'C', 'B1+', 'Grammar'),
(101, 'If we had tested more, we ___ that bug earlier.', 'will find', 'find', 'would find', 'would have found', 'D', 'B1+', 'Grammar'),
(102, 'He said that he ___ the report by Friday.', 'had finished', 'has finished', 'finished', 'will finish', 'A', 'B1+', 'Grammar'),
(103, 'The documentation ___ updated before the release.', 'is', 'was', 'will be', 'has been', 'B', 'B1+', 'Grammar'),
(104, 'You ___ to save your work frequently to avoid losing changes.', 'could', 'must', 'should', 'might', 'C', 'B1+', 'Grammar'),
(105, 'She prefers ___ code reviews in the morning.', 'do', 'did', 'to do', 'doing', 'D', 'B1+', 'Grammar'),
(106, 'By next month, they ___ the migration to the new server.', 'will have completed', 'have completed', 'completed', 'complete', 'A', 'B1+', 'Grammar'),
(107, 'I’m sorry I ___ your email yesterday — I didn\'t see it.', 'will not reply to', 'didn’t reply to', 'haven’t replied to', 'don\'t reply to', 'B', 'B1+', 'Grammar'),
(108, 'This is the developer ___ fixed the memory leak.', 'whose', 'that', 'who', 'what', 'C', 'B1+', 'Grammar'),
(109, 'They asked me ___ the database schema before deployment.', 'reviewing', 'reviewed', 'review', 'to review', 'D', 'B1+', 'Grammar'),
(110, 'If the server restarts, the service ___ automatically.', 'will restart', 'would restart', 'restarted', 'restarts', 'D', 'B1+', 'Grammar'),
(111, 'It’s time ___ the password; it hasn’t changed for a year.', 'change', 'to change', 'changing', 'changed', 'B', 'B1+', 'Grammar'),
(112, 'I wish the app ___ faster.', 'was', 'is', 'were', 'will be', 'C', 'B1+', 'Grammar'),
(113, 'The instructions are clear, ___ everyone can follow them.', 'but', 'because', 'although', 'so', 'D', 'B1+', 'Grammar'),
(114, 'He ___ the update if you tell him to.', 'can deploy', 'may deploy', 'must deploy', 'should deploy', 'A', 'B1+', 'Grammar'),
(115, 'Our backup plan keeps two copies of important files: one on the local server and one in the cloud. This way, if the local server fails, we can still restore from the cloud copy. | Question: Why do they keep two copies?', 'Because the cloud is faster.', 'To ensure they can restore files if the local server fails.', 'To save money.', 'To share files with clients.', 'B', 'B1+', 'Reading'),
(116, 'The team will run a load test tomorrow to see how many users the new API can serve. They expect to find bottlenecks and improve throughput. | Question: What is the purpose of the load test?', 'To delete unused code.', 'To reduce the number of users.', 'To find bottlenecks and improve performance.', 'To change the API format.', 'C', 'B1+', 'Reading'),
(117, 'After the outage, the manager posted a timeline showing when each service went down and when it came back. The timeline helped customers understand what happened. | Question: How did the timeline help?', 'It replaced the support team.', 'It deleted old logs.', 'It sold new services.', 'It explained the sequence of events to customers.', 'D', 'B1+', 'Reading'),
(118, 'Users reported that the page loads slowly from certain countries. We decided to use a CDN to serve content from closer locations. | Question: Why did they choose a CDN?', 'To serve content from servers closer to users.', 'To encrypt user data.', 'To reduce software size.', 'To increase security only.', 'A', 'B1+', 'Reading'),
(119, 'The documentation includes step-by-step screenshots and a troubleshooting section with common error messages and solutions. | Question: What does the troubleshooting section contain?', 'Marketing plans', 'Common errors and solutions', 'Server hardware descriptions', 'Employee salaries', 'B', 'B1+', 'Reading'),
(120, 'The developer left notes in the code explaining why a temporary solution was used and when it should be removed. | Question: What did the notes explain?', 'The company policy', 'The developer\'s salary', 'Why a temporary solution was used and when to remove it', 'How to install the OS', 'C', 'B1+', 'Reading'),
(121, 'Customer feedback showed they wanted a dark mode. The design team made mockups, and stakeholders approved them this week. | Question: What happened after mockups were made?', 'The app crashed.', 'Customers stopped using the product.', 'The team canceled the project.', 'Stakeholders approved the design.', 'D', 'B1+', 'Reading'),
(122, 'We received an email with a CSV file attached. The system imports the file and creates new user accounts automatically. | Question: What does the system do with the CSV file?', 'Imports it to create user accounts', 'Sends it back', 'Deletes it', 'Prints it', 'A', 'B1+', 'Reading'),
(123, 'The support article explains that password resets can take up to 15 minutes and asks users to check their spam folder for reset emails. | Question: What should users do if they don’t see the reset email?', 'Wait one day', 'Check their spam folder', 'Reinstall the app', 'Change browser', 'B', 'B1+', 'Reading'),
(124, 'During the sprint review, the team demonstrated completed features and discussed unfinished tasks that will move to the next sprint. | Question: What was discussed at the sprint review?', 'Company profits', 'Only completed features', 'Both completed and unfinished tasks', 'The hiring plan', 'C', 'B1+', 'Reading'),
(125, 'An update automatically installs at midnight. If you prefer, you can postpone it for 24 hours in settings. | Question: What option do users have?', 'Install immediately', 'Delete the app', 'Cancel the update permanently', 'Postpone the update for 24 hours', 'D', 'B1+', 'Reading'),
(126, 'The website warns users when their password is weak and suggests a stronger one with numbers and symbols. | Question: How does the website help users choose a better password?', 'It suggests a stronger password with numbers and symbols', 'It hides the password', 'It disables passwords', 'It forces a random password', 'A', 'B1+', 'Reading'),
(127, 'We will deprecate the old API next month. Developers should move to the new version, which is faster and supports more features. | Question: What should developers do?', 'Continue using the old API', 'Move to the new API version', 'Remove authentication', 'Ignore the change', 'B', 'B1+', 'Reading'),
(128, 'If you enable notifications, the app will send you alerts about errors and important updates. | Question: What happens when notifications are enabled?', 'The app increases price', 'The app deletes data', 'The app sends alerts', 'The app stops working', 'C', 'B1+', 'Reading'),
(129, 'The report compares two database options: one is cheaper but slower; the other costs more but improves query speed. | Question: What is the trade-off?', 'Both are expensive', 'One is cloud-only', 'Both are identical', 'Cheaper vs. faster performance', 'D', 'B1+', 'Reading'),
(130, 'A service mesh primarily helps with ___ between microservices, such as retries, routing, and observability.', 'orchestration', 'compilation', 'authentication', 'refactoring', 'A', 'B2', 'Vocabulary (IT)'),
(131, 'The engineers chose a ___ deployment to gradually roll the new version out to a subset of users.', 'snapshot', 'canary', 'brute-force', 'monolithic', 'B', 'B2', 'Vocabulary (IT)'),
(132, 'To guarantee transactional integrity, this database adheres to the ___ properties.', 'SOAP', 'CRUD', 'ACID', 'REST', 'C', 'B2', 'Vocabulary (IT)'),
(133, 'When two processes access the same resource simultaneously, you must handle ___.', 'serialization', 'hashing', 'caching', 'concurrency', 'D', 'B2', 'Vocabulary (IT)'),
(134, 'The architect recommended using ___ storage for immutable logs that require tamper resistance.', 'append-only', 'transactional', 'ephemeral', 'in-memory', 'A', 'B2', 'Vocabulary (IT)'),
(135, 'The API is idempotent, meaning repeated identical requests will ___.', 'change state every time', 'produce the same result as one request', 'always fail', 'bypass authentication', 'B', 'B2', 'Vocabulary (IT)'),
(136, 'They implemented rate limiting to prevent ___ that could overwhelm the backend.', 'telemetry', 'throughput', 'spikes', 'checksum', 'C', 'B2', 'Vocabulary (IT)'),
(137, 'The team added instrumentation and tracing to improve ___.', 'encryption', 'rollback', 'virtualization', 'observability', 'D', 'B2', 'Vocabulary (IT)'),
(138, 'A reverse proxy often sits in front of web servers and performs tasks like load balancing and ___.', 'TLS termination', 'schema migration', 'minification', 'OAuth', 'A', 'B2', 'Vocabulary (IT)'),
(139, 'The developer used a cryptographic ___ to ensure message uniqueness and prevent replay attacks.', 'salt', 'nonce', 'checksum', 'stub', 'B', 'B2', 'Vocabulary (IT)'),
(140, 'For secure password storage, you should apply hashing plus a unique ___.', 'nonce', 'payload', 'salt', 'merge', 'C', 'B2', 'Vocabulary (IT)'),
(141, 'They opted for eventual consistency to improve availability in a ___ system.', 'single-threaded', 'local', 'monolithic', 'distributed', 'D', 'B2', 'Vocabulary (IT)'),
(142, 'Semantic versioning uses MAJOR.MINOR.PATCH to indicate API ___.', 'stability and compatibility', 'encryption strength', 'deployment schedule', 'throughput', 'A', 'B2', 'Vocabulary (IT)'),
(143, 'A blue–green deployment reduces downtime by switching traffic between two ___.', 'databases', 'identical environments', 'commit histories', 'caches', 'B', 'B2', 'Vocabulary (IT)'),
(144, 'The team checks the container image registry to verify the image\'s ___.', 'middleware', 'latency', 'digest', 'payload', 'C', 'B2', 'Vocabulary (IT)'),
(145, 'Backpressure is a technique used to ___.', 'duplicate messages', 'encrypt data', 'increase user sessions', 'slow down producers when consumers are overloaded', 'D', 'B2', 'Vocabulary (IT)'),
(146, 'The function is asynchronous; it returns a ___ that resolves later.', 'promise', 'checksum', 'container', 'semaphore', 'A', 'B2', 'Vocabulary (IT)'),
(147, 'TLS certificates must be renewed before they ___.', 'merge', 'expire', 'scale', 'compile', 'B', 'B2', 'Vocabulary (IT)'),
(148, 'They used a schema migration tool to apply incremental changes ___ the database.', 'by', 'from', 'to', 'for', 'C', 'B2', 'Vocabulary (IT)'),
(149, 'A hedged request strategy reduces tail latency by ___.', 'batching writes', 'resizing disks', 'encrypting responses', 'sending parallel requests and using the fastest reply', 'D', 'B2', 'Vocabulary (IT)'),
(150, 'Had we known about the compatibility issue earlier, we ___ the old client before release.', 'would have fixed', 'will fix', 'had fixed', 'fix', 'A', 'B2', 'Grammar'),
(151, 'He insisted that the config file ___ immediately; otherwise the servers would fail.', 'updates', 'be updated', 'updated', 'will update', 'B', 'B2', 'Grammar'),
(152, 'By the time you read this, we ___ the migration to the new cluster.', 'complete', 'had completed', 'will have completed', 'have completed', 'C', 'B2', 'Grammar'),
(153, 'I regret ___ the commit without running tests first.', 'to push', 'pushed', 'push', 'pushing', 'D', 'B2', 'Grammar'),
(154, 'If the client had not retried, the request ___ lost due to a transient error.', 'would have been', 'was', 'will be', 'would be', 'A', 'B2', 'Grammar'),
(155, 'Rarely ___ such a critical bug in production, and the team acted fast.', 'we see', 'did we see', 'we had seen', 'see we', 'B', 'B2', 'Grammar'),
(156, 'They reported that the feature ___ by the end of the quarter.', 'were ready', 'will be ready', 'would be ready', 'is ready', 'C', 'B2', 'Grammar'),
(157, 'She would rather we ___ the API contract before changing it.', 'have discussed', 'will discuss', 'discuss', 'discussed', 'D', 'B2', 'Grammar'),
(158, 'The documentation, along with the tests, ___ updated before deployment.', 'needs', 'were needing', 'needing', 'need', 'D', 'B2', 'Grammar'),
(159, 'You should have told me you were leaving the server running; I ___ it down earlier.', 'would shut', 'would have shut', 'will shut', 'had shut', 'B', 'B2', 'Grammar'),
(160, 'They turned the logs into a dashboard so that anomalies ___ detected quickly.', 'will be', 'are being', 'can be', 'could be', 'C', 'B2', 'Grammar'),
(161, 'The manager demanded ___ a post-mortem published within 24 hours.', 'that', 'to', 'for', 'the team to have', 'B', 'B2', 'Grammar'),
(162, 'I wish the load balancer ___ more intelligent routing policies.', 'had', 'will have', 'would have', 'has', 'C', 'B2', 'Grammar'),
(163, 'If only he ___ the config warnings, we might have avoided the outage.', 'heeds', 'had heeded', 'would heed', 'heeded', 'B', 'B2', 'Grammar'),
(164, 'The function must be idempotent so that retrying it ___ unexpected side effects.', 'won\'t cause', 'wouldn\'t cause', 'doesn\'t cause', 'didn\'t cause', 'C', 'B2', 'Grammar'),
(165, 'During the incident, the team observed that response times increased gradually over several hours. Monitoring showed a slow memory leak in a background job. The team restarted the service and deployed a fix the following day. | Question: What was the main cause of the increased response times?', 'Incorrect permissions', 'A sudden spike in traffic', 'A network outage', 'A memory leak in a background job', 'D', 'B2', 'Reading'),
(166, 'The product team prioritized accessibility improvements after user testing revealed that keyboard navigation was unreliable. Designers proposed ARIA attributes and clearer focus styles to address the issue in the next sprint. | Question: What solution did the designers propose?', 'Adding ARIA attributes and clearer focus styles', 'Removing keyboard navigation', 'Slowing down the UI', 'Increasing image sizes', 'A', 'B2', 'Reading'),
(167, 'Our SLA guarantees 99.9% uptime. Last month the service fell below that threshold for eight hours. The engineering manager apologized and offered credits to affected customers. | Question: Why did the manager offer credits?', 'To advertise the product', 'Because uptime fell below the SLA', 'To punish engineers', 'To increase prices', 'B', 'B2', 'Reading'),
(168, 'The team debated whether to prioritize refactoring or shipping a new feature. They chose a compromise: ship a minimal version now and schedule refactoring after measuring performance. | Question: What strategy did the team choose?', 'Only refactor', 'Ship nothing', 'Ship minimal now and refactor later', 'Delay project indefinitely', 'C', 'B2', 'Reading'),
(169, 'A continuous integration pipeline runs unit tests, linting, and static analysis. If any step fails, the pipeline blocks the merge and notifies the author with logs. | Question: What happens when a CI step fails?', 'The code is merged anyway', 'The server is deleted', 'Tests are ignored', 'The merge is blocked and the author is notified', 'D', 'B2', 'Reading'),
(170, 'Customers in Region A reported intermittent timeouts; Region B had no issues. Investigation revealed an overloaded edge node in Region A that required scaling. | Question: What was the specific problem in Region A?', 'Overloaded edge node', 'Missing authentication', 'Client-side bug', 'Database corruption', 'A', 'B2', 'Reading'),
(171, 'We documented the rollback plan in case the migration introduced critical errors. The plan included how to restore the previous database snapshot and DNS switch instructions. | Question: Which of these is part of the rollback plan?', 'How to write tests', 'How to restore the previous database snapshot', 'How to build a new feature', 'How to hire engineers', 'B', 'B2', 'Reading'),
(172, 'The security audit highlighted outdated dependencies with known vulnerabilities. The engineers scheduled updates and added dependency scanning to the CI pipeline. | Question: What measure did they add to the CI pipeline?', 'More UI tests', 'Increased logging verbosity', 'Dependency scanning', 'Faster builds', 'C', 'B2', 'Reading'),
(173, 'When a request fails due to rate limiting, the API returns a Retry-After header indicating when the client can attempt again. | Question: What does the Retry-After header indicate?', 'The user\'s password', 'The server’s IP', 'The request ID', 'When the client may retry', 'D', 'B2', 'Reading'),
(174, 'The new monitoring dashboard aggregates metrics, traces, and logs to give a single view of system health. Teams use it during incident response to find root causes faster. | Question: Why do teams use the monitoring dashboard in incidents?', 'To find root causes faster by aggregating data', 'To ignore issues', 'To delete logs', 'To replace the team', 'A', 'B2', 'Reading'),
(175, 'The support team noticed that many users misunderstand error messages. They rewrote messages to be action-oriented and included links to relevant help articles. | Question: How did they improve error messages?', 'Made them longer', 'Rewrote them with help links', 'Removed them entirely', 'Switched to binary codes', 'B', 'B2', 'Reading'),
(176, 'A developer pushed a migration without running it locally; it failed in production and blocked deployments. The post-mortem recommended running migrations in an isolated environment before pushing. | Question: What recommendation came from the post-mortem?', 'Disable CI', 'Stop using migrations', 'Run migrations in an isolated environment first', 'Always push directly to production', 'C', 'B2', 'Reading'),
(177, 'The infrastructure team uses immutable infrastructure principles: rather than changing servers in place, they build new images and replace old ones to ensure consistency. | Question: What does immutable infrastructure imply?', 'Never updating software', 'Storing data only in RAM', 'Changing servers in place', 'Replacing servers with new images', 'D', 'B2', 'Reading'),
(178, 'Developers agreed to use feature flags to release unfinished features safely. Flags allow enabling features per-user or per-region and to disable them instantly if issues arise. | Question: What advantage do feature flags provide?', 'They allow enabling/disabling features per-user or per-region', 'They force all users to receive features simultaneously', 'They remove testing', 'They slow updates', 'A', 'B2', 'Reading'),
(179, 'After adopting distributed tracing, the latency for a particular request was traced to an external API call. The team added caching and reduced external calls, which lowered end-to-end latency. | Question: What action helped lower end-to-end latency?', 'Removing the cache', 'Adding caching and reducing external calls', 'Increasing external calls', 'Disabling tracing', 'B', 'B2', 'Reading');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `user_sessions`
--

DROP TABLE IF EXISTS `user_sessions`;
CREATE TABLE IF NOT EXISTS `user_sessions` (
  `id` int NOT NULL,
  `tc_kimlik` varchar(11) COLLATE utf8mb4_turkish_ci NOT NULL,
  `ad_soyad` varchar(150) COLLATE utf8mb4_turkish_ci NOT NULL,
  `start_time` datetime NOT NULL,
  `finish_time` datetime NOT NULL,
  `score` int NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_turkish_ci NOT NULL,
  `selected_questions_json` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tc_kimlik` (`tc_kimlik`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_turkish_ci;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
