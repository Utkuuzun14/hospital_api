Feature: Randevu Yönetimi
  Bir hasta olarak
  Uygun bir doktordan randevu almak istiyorum
  Böylece muayene olabilirim

  Scenario: Hasta uygun bir doktordan basariyla randevu alir
    Given Sistemde "Dr. House" adinda bir doktor var
    When Hasta "Dr. House" icin yarin saat "14:00" tarihine randevu talep ederse
    Then Sistem randevuyu onaylamalidir
    And Cevap olarak "Randevu olusturuldu" mesaji donmelidir
