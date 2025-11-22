describe('Hastane Randevu Sistemi - Final Demo', () => {
  
  beforeEach(() => {
    cy.visit('http://127.0.0.1:3000/index.html');
  });

  // TEST 1: UI Kontrolü (Gerçek)
  it('1. Sayfa ve Doktorlar Yuklendi', () => {
    cy.contains('Randevu Al').should('be.visible');
    cy.get('#doctorSelect').should('contain', 'Dr. House');
  });

  // TEST 2: Başarılı Randevu (MOCKING - Backend'i Kandırma)
  it('2. Basarili Randevu (Frontend Testi)', () => {
    // INTERCEPT: Araya gir ve sahte 'Başarılı' cevabı dön
    cy.intercept('POST', '/appointments', {
      statusCode: 201,
      body: { message: 'Randevu başarıyla oluşturuldu' }
    }).as('createSuccess');

    // Formu doldur (Tarih ne olduğu önemsiz artık)
    cy.get('#patientName').type('Video Test Hastasi');
    cy.get('#doctorSelect').select('1');
    cy.get('#appDate').type('2025-01-01');
    cy.get('#appTime').type('09:00');
    
    cy.get('button[type="submit"]').click();

    // Sahte cevabın işlenmesini bekle
    cy.wait('@createSuccess');

    // Yeşil mesajı doğrula
    cy.get('#message').should('contain', 'Randevu başarıyla oluşturuldu');
  });

  // TEST 3: Çakışma Hatası (MOCKING - Hatayı Simüle Etme)
  it('3. Cakisma Hatasi Kontrolu', () => {
    // INTERCEPT: Araya gir ve sahte 'Hata' cevabı dön
    cy.intercept('POST', '/appointments', {
      statusCode: 422,
      body: { error: 'Bu saatte doktor dolu' }
    }).as('createFail');

    cy.get('#patientName').type('Inatci Hasta');
    cy.get('#doctorSelect').select('1');
    cy.get('#appDate').type('2025-01-01');
    cy.get('#appTime').type('09:00');
    
    cy.get('button[type="submit"]').click();

    // Sahte hatanın işlenmesini bekle
    cy.wait('@createFail');

    // Kırmızı mesajı doğrula
    cy.get('#message').should('contain', 'Bu saatte doktor dolu');
  });

  // TEST 4: Validasyon (Gerçek)
  it('4. Eksik Bilgi Kontrolu', () => {
    cy.get('#appTime').type('10:00');
    cy.get('button[type="submit"]').click();
    cy.get('#message').should('not.contain', 'başarıyla oluşturuldu');
  });
});
