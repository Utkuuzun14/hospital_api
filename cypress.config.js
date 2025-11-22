const { defineConfig } = require("cypress");

module.exports = defineConfig({
  e2e: {
    // Testlerin durdugu yer
    specPattern: "cypress/e2e/**/*.cy.{js,jsx,ts,tsx}",
    
    // Video kaydini aktif et (YouTube/LinkedIn icin)
    video: true,
    
    // Videolari sıkıştırma kalitesi (32 orta kalitedir, upload icin iyidir)
    videoCompression: 32,
    
    // Ana sunucu adresi (Bunu yazarsak testlerde sadece "/" diyebiliriz)
    baseUrl: "http://127.0.0.1:3000",
    
    setupNodeEvents(on, config) {
      // Event listener'lar buraya gelir
    },
  },
});
