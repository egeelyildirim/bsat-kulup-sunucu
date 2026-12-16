# BSAT Kulüp Sunucusu (ISE209 Dönem Ödevi)

- **Ad Soyad:** Ege Yıldırım
- **Web Sunucu Portu:** 8049

## Yapılan Adımlar

1. **Adım 1 (Makine Bilgileri):** Sunucunun bellek, disk, işlemci çekirdeği ve ağ arayüzü bilgileri alınıp `kanitlar/1-makine.txt` dosyasına kaydedildi.
2. **Adım 2 (Grup ve Klasör İzinleri):** `kulup` grubu oluşturularak kullanıcı gruba eklendi ve `/srv/kulup` dizininin sahipliği ile `775` izinleri ayarlanıp `kanitlar/2-klasor.txt` içine yazıldı.
3. **Adım 3 (Nginx Yapılandırması):** Nginx kuruldu, varsayılan site yapılandırmasında yalnızca `8049` portu ve `/srv/kulup` kök dizini güncellendi; servis durumu `kanitlar/3-nginx.txt`, ayar kopyası `kanitlar/3-nginx-ayar.txt` dosyasına kaydedildi.
4. **Adım 4 (Duyuru Betiği ve Cron):** `duyurular.txt` kaynağından `/srv/kulup/index.html` üreten `duyuru.sh` betiği yazıldı ve 5 dakikada bir çalışacak cron görevi eklenip çıktılar `kanitlar/4-cron.txt` dosyasına kaydedildi.
5. **Adım 5 (Ağ ve HTTP Doğrulama):** `http://localhost:8049` adresine istekler atılarak port dinlemesi ve `200 OK` yanıtı `kanitlar/5-ag.txt` dosyasında doğrulandı.
6. **Adım 6 (Servis ve Erişim Günlükleri):** Nginx systemd servis günlükleri ve erişim günlüğünün son 5 satırı `kanitlar/6-gunluk.txt` dosyasına kaydedildi.
7. **Adım 7 (Tarihli Yedekleme):** `/srv/kulup` dizini `~/yedek` altına tarihli `.tar.gz` arşivi olarak yedeklendi ve içerik listesi `kanitlar/7-yedek.txt` dosyasına yazıldı.
8. **Adım 8 (Belgelendirme):** Tüm adımların özetini ve kullanılan yapılandırma bilgilerini içeren bu `README.md` dosyası hazırlandı.

## Yapay Zekâ Kullanımı

Bu ödevde komutların planlanması, WSL Ubuntu ortamının hazırlanması, betik ve yapılandırma kontrollerinin otomatikleştirilmesi süreçlerinde yapay zekâ asistanından destek alınmıştır; tüm çıktılar sistem üzerinde bizzat çalıştırılarak doğrulanmıştır.
