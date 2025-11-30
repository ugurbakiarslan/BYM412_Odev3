# BYM412 Robotik - Ödev 3: ROS 2 Docker Projesi

Bu proje, Docker konteynerizasyonu kullanılarak oluşturulmuş, üç düğümlü (node) bir ROS 2 Humble uygulamasını içerir. Proje; sensör verisi üretimi, veri işleme ve komut sunucusu işlevlerini yerine getiren düğümlerden oluşur.

## Proje İçeriği

* **sensor_publisher**: `/sensor_value` üzerinden veri yayınlar.
* **data_processor**: Veriyi işleyip `/processed_value` üzerinden sunar.
* **command_server**: `/compute_command` servisine gelen isteklere yanıt verir.

---

## Kurulum ve Test Adımları

Projenin çalıştırılması ve doğrulanması için aşağıdaki adımlar takip edilmelidir. İşlemler iki ayrı terminal üzerinden yürütülür.

### Terminal 1: Kurulum ve Başlatma

Bu terminalde imaj oluşturulur ve konteyner ayağa kaldırılır.

1.  **Kimlik Doğrulama:**
    Öğrenci kimlik doğrulaması için script çalıştırılır ve numara girilir:
    ```bash
    ./ssf.sh
    ```

2.  **Mevcut İmajların Kontrolü:**
    Sistemdeki Docker imajları listelenir:
    ```bash
    sudo docker images
    ```

3.  **Docker İmajının Oluşturulması (Build):**
    Proje dosyaları kullanılarak imaj derlenir:
    ```bash
    sudo docker build -t myrosapp .
    ```

4.  **Konteynerin Başlatılması (Run):**
    Oluşturulan imaj interaktif modda başlatılır:
    ```bash
    sudo docker run --rm -it myrosapp
    ```

*(Not: Bu terminal açık kalmalıdır. Sistem çalışmaya devam edecektir.)*

---

### Terminal 2: Test ve Doğrulama

Bu terminalde çalışan sisteme bağlanılarak veri akışı ve servisler test edilir.

1.  **Konteyner ID'sinin Bulunması:**
    Çalışan konteynerin ID'si tespit edilir ve kopyalanır:
    ```bash
    sudo docker ps
    ```

2.  **Konteynere Bağlanma (Exec):**
    Kopyalanan ID kullanılarak konteynerin içine girilir:
    ```bash
    sudo docker exec -it <CONTAINER_ID> bash
    ```

3.  **Ortam Kurulumu:**
    ROS 2 paketlerinin tanınması için kaynak dosyası yüklenir:
    ```bash
    source /ws/install/setup.bash
    ```

4.  **İletişim Kanallarının Listelenmesi:**
    Aktif topic'lerin (`/sensor_value`, `/processed_value`) varlığı kontrol edilir:
    ```bash
    ros2 topic list
    ```

5.  **Veri Akışının İzlenmesi:**
    İşlenmiş verinin yayını canlı olarak kontrol edilir:
    ```bash
    ros2 topic echo /processed_value
    ```

6.  **Servis Çağrısı Testleri:**
    Sunucuya farklı input değerleri gönderilerek yanıtlar test edilir:

    *Test 1 (Yüksek Değer):*
    ```bash
    ros2 service call /compute_command command_server_pkg/srv/ComputeCommand "input: 12.5"
    ```

    *Test 2 (Düşük Değer):*
    ```bash
    ros2 service call /compute_command command_server_pkg/srv/ComputeCommand "input: 5.0"
    ```

---

##Gereksinimler
* Docker
* ROS 2 Humble (Docker imajı içerisinde mevcuttur)

**Hazırlayan:** UĞUR BAKİ ARSLAN
**Okul No:** 220609015
