<!DOCTYPE html>
<html lang="tr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Yargı Cep Pro - Konya Selçuklu Tepekent | 📱 1 Saatte Tamir</title>
    <meta name="description" content="Konya'nın en hızlı telefon tamiri ve sıfır telefon satış merkezi. iPhone Samsung Xiaomi ROG Pixel. 0 faiz 12 taksit!">
    <style>
        :root {
            --primary-gradient: linear-gradient(135deg, #ff6b6b 0%, #feca57 50%, #48dbfb 100%);
            --secondary-gradient: linear-gradient(135deg, #a8edea 0%, #fed6e3 100%);
            --accent-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --success-gradient: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
            --warning-gradient: linear-gradient(135deg, #fa709a 0%, #fee140 100%);
            --danger-gradient: linear-gradient(135deg, #ff416c 0%, #ff4b2b 100%);
            --glass-bg: rgba(255, 255, 255, 0.92);
            --glass-border: rgba(255, 255, 255, 0.3);
            --shadow-lg: 0 25px 60px rgba(0,0,0,0.15);
            --neon-glow: 0 0 20px rgba(255,107,107,0.6);
        }

        [data-theme="dark"] {
            --glass-bg: rgba(26, 26, 46, 0.95);
            --glass-border: rgba(255, 255, 255, 0.1);
            --primary-gradient: linear-gradient(135deg, #ff8787 0%, #ffd166 50%, #7ad7f0 100%);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
            background: linear-gradient(-45deg, #ee7752, #e73c7e, #23a6d5, #23d5ab);
            background-size: 400% 400%;
            animation: gradientShift 15s ease infinite;
            overflow-x: hidden;
            line-height: 1.6;
        }

        @keyframes gradientShift {
            0%, 100% { background-position: 0% 50%; }
            25% { background-position: 100% 50%; }
            50% { background-position: 100% 100%; }
            75% { background-position: 0% 100%; }
        }

        /* LOADING - HIZLI */
        .loading {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: var(--primary-gradient);
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 99999;
            transition: opacity 0.3s ease;
        }

        .loading.hidden { opacity: 0; pointer-events: none; }

        /* HEADER */
        .header {
            position: fixed;
            top: 0;
            width: 100%;
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            z-index: 10000;
            backdrop-filter: blur(25px);
            background: var(--glass-bg);
            border-bottom: 1px solid var(--glass-border);
            box-shadow: var(--shadow-lg);
        }

        .logo {
            font-size: 1.8rem;
            font-weight: 900;
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            animation: logoPulse 3s ease-in-out infinite;
        }

        /* ARAMA */
        .search-container {
            position: relative;
            display: flex;
            align-items: center;
        }

        .search-input {
            padding: 12px 50px 12px 25px;
            border: 2px solid var(--glass-border);
            border-radius: 30px;
            background: rgba(255,255,255,0.8);
            backdrop-filter: blur(15px);
            font-size: 1rem;
            width: 280px;
            transition: all 0.4s ease;
            box-shadow: var(--shadow-lg);
        }

        .search-input:focus {
            outline: none;
            border-color: #ff6b6b;
            width: 350px;
            box-shadow: var(--neon-glow);
        }

        /* BUTONLAR */
        .theme-toggle, .lang-toggle, .hamburger {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            border: none;
            background: var(--secondary-gradient);
            color: white;
            cursor: pointer;
            font-size: 1.1rem;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            box-shadow: 0 8px 25px rgba(168, 237, 234, 0.4);
            margin-left: 10px;
        }

        /* MEGA MENU */
        .mega-menu {
            position: fixed;
            top: 0;
            left: -450px;
            width: 450px;
            height: 100vh;
            background: var(--glass-bg);
            backdrop-filter: blur(40px);
            border-right: 1px solid var(--glass-border);
            transition: all 0.7s cubic-bezier(0.25, 0.46, 0.45, 0.94);
            z-index: 10001;
            overflow-y: auto;
            box-shadow: var(--shadow-lg);
        }

        .mega-menu.active { left: 0; box-shadow: 20px 0 60px rgba(0,0,0,0.3); }

        .menu-header {
            padding: 35px 35px 25px;
            background: var(--accent-gradient);
            color: white;
            position: sticky;
            top: 0;
            z-index: 10;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .menu-profile h3 { font-size: 1.4rem; margin-bottom: 5px; }
        .menu-close { 
            background: rgba(255,255,255,0.2); 
            border: none; 
            width: 45px; 
            height: 45px; 
            border-radius: 50%; 
            color: white; 
            cursor: pointer; 
        }

        .menu-category {
            margin: 30px 0;
            padding: 0 35px;
        }

        .category-title {
            font-size: 1.3rem;
            font-weight: 800;
            color: #1a1a2e;
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 3px solid rgba(255,107,107,0.4);
            position: relative;
        }

        .category-title::after {
            content: '';
            position: absolute;
            bottom: -3px;
            left: 0;
            width: 0;
            height: 3px;
            background: var(--primary-gradient);
            transition: width 0.4s ease;
        }

        .menu-category:hover .category-title::after { width: 100%; }

        .menu-item {
            display: flex;
            align-items: center;
            padding: 18px 25px;
            margin: 8px 0;
            border-radius: 20px;
            color: #1a1a2e;
            text-decoration: none;
            font-weight: 700;
            font-size: 1rem;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            border: 2px solid transparent;
            position: relative;
            overflow: hidden;
            cursor: pointer;
        }

        .menu-item:hover {
            background: var(--secondary-gradient);
            border-color: #ff6b6b;
            transform: translateX(15px) scale(1.02);
            box-shadow: 0 15px 40px rgba(255,107,107,0.3);
        }

        .menu-item i { 
            width: 35px; 
            margin-right: 20px; 
            font-size: 1.4rem;
        }

        .submenu {
            max-height: 0;
            overflow: hidden;
            transition: all 0.5s cubic-bezier(0.25, 0.46, 0.45, 0.94);
            background: rgba(255,255,255,0.5);
            border-radius: 15px;
            margin: 10px 20px;
            padding: 0 10px;
        }

        .submenu.active {
            max-height: 500px;
            padding: 20px 10px;
        }

        .submenu-item {
            display: flex;
            align-items: center;
            padding: 12px 20px;
            margin: 5px 0;
            border-radius: 15px;
            background: rgba(255,255,255,0.7);
            color: #555;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9rem;
            transition: all 0.3s ease;
            border-left: 4px solid transparent;
            cursor: pointer;
        }

        .submenu-item:hover {
            background: var(--primary-gradient);
            color: white;
            border-left-color: #fff;
            transform: translateX(10px);
            box-shadow: 0 5px 20px rgba(255,107,107,0.3);
        }

        @keyframes logoPulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.08); }
        }

        @keyframes float { 0%, 100% { transform: translateY(0px); } 50% { transform: translateY(-12px); } }
        @keyframes pulse { 0% { transform: scale(1); } 50% { transform: scale(1.05); } 100% { transform: scale(1); } }
        @keyframes neonPulse {
            0%, 100% { box-shadow: var(--neon-glow); }
            50% { box-shadow: 0 0 40px rgba(255,107,107,0.9), 0 0 60px rgba(255,107,107,0.6); }
        }

        /* HERO */
        .hero {
            height: 90vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 0 40px;
        }

        .hero h1 {
            font-size: 4rem;
            font-weight: 900;
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin: 25px 0;
            animation: neonPulse 3s ease-in-out infinite;
        }

        .btn {
            padding: 18px 40px;
            border: none;
            border-radius: 50px;
            font-weight: 800;
            font-size: 1.2rem;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.4s ease;
            box-shadow: 0 15px 40px rgba(0,0,0,0.2);
        }

        .btn:hover { transform: translateY(-5px) scale(1.05); box-shadow: 0 25px 60px rgba(0,0,0,0.3); }

        /* ÜRÜN KARTLARI */
        .product-card {
            background: var(--glass-bg);
            backdrop-filter: blur(25px);
            border-radius: 30px;
            overflow: hidden;
            border: 1px solid var(--glass-border);
            transition: all 0.6s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            cursor: pointer;
            position: relative;
            height: 380px;
        }

        .product-card:hover {
            transform: translateY(-25px) rotateX(8deg) scale(1.02);
            box-shadow: 0 35px 80px rgba(0,0,0,0.25);
            animation: neonPulse 1s infinite;
        }

        .section {
            padding: 100px 60px;
            max-width: 1800px;
            margin: 0 auto;
        }

        .section-title {
            text-align: center;
            font-size: 3.2rem;
            font-weight: 900;
            margin-bottom: 70px;
            background: var(--accent-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            text-shadow: var(--neon-glow);
        }

        .floating-badge {
            position: fixed;
            top: 120px;
            right: 40px;
            background: var(--danger-gradient);
            color: white;
            padding: 15px 25px;
            border-radius: 50px;
            font-weight: 800;
            font-size: 1.1rem;
            box-shadow: 0 20px 50px rgba(255,65,108,0.4);
            z-index: 999;
            animation: pulse 2s infinite;
        }

        /* MODAL */
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.8);
            z-index: 10002;
            backdrop-filter: blur(20px);
        }

        .modal-content {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: var(--glass-bg);
            padding: 40px;
            border-radius: 30px;
            max-width: 600px;
            max-height: 80vh;
            overflow-y: auto;
        }

        /* TOAST */
        .toast {
            position: fixed;
            top: 100px;
            right: -400px;
            background: var(--success-gradient);
            color: white;
            padding: 20px 30px;
            border-radius: 25px;
            font-weight: 800;
            box-shadow: 0 20px 50px rgba(56,239,125,0.4);
            z-index: 10003;
            transition: all 0.4s ease;
        }

        .toast.show { right: 40px; transform: translateX(0); }

        /* Responsive */
        @media (max-width: 768px) {
            .mega-menu { width: 100%; left: -100%; }
            .search-input { width: 200px; }
            .search-input:focus { width: 250px; }
            .section { padding: 80px 30px; }
            .hero h1 { font-size: 2.8rem; }
        }
    </style>
</head>
<body>
    <!-- LOADING -->
    <div class="loading" id="loading">
        <div style="text-align: center;">
            <div style="width: 120px; height: 120px; margin: 0 auto 30px; font-size: 3rem; animation: float 2s ease-in-out infinite;">📱</div>
            <h2 style="color: white; font-size: 2rem; font-weight: 900;">Yargı Cep Pro</h2>
            <div style="color: white; font-size: 1.2rem;">Hazır...</div>
        </div>
    </div>

    <!-- HEADER -->
    <header class="header">
        <div class="logo">Yargı Cep Pro</div>
        <div class="search-container">
            <input type="text" class="search-input" placeholder="🔍 iPhone 16 Pro Max, S25 Ultra ara..." id="searchInput">
        </div>
        <div>
            <button class="lang-toggle" onclick="toggleLang()">TR</button>
            <button class="theme-toggle" onclick="toggleTheme()">
                <i class="fas fa-moon"></i>
            </button>
            <button class="hamburger" onclick="toggleMenu()">
                <i class="fas fa-grip-lines"></i>
            </button>
        </div>
    </header>

    <!-- MEGA MENU -->
    <nav class="mega-menu" id="megaMenu">
        <div class="menu-header">
            <div class="menu-profile">
                <h3>👑 Hoş Geldin Kral!</h3>
                <p style="opacity: 0.9;">En iyi teklifler burada ✨</p>
            </div>
            <button class="menu-close" onclick="toggleMenu()">
                <i class="fas fa-times"></i>
            </button>
        </div>

        <!-- ANA MENÜ -->
        <div class="menu-category">
            <div class="category-title">🚀 ANA MENÜ</div>
            <div class="menu-item" onclick="navigateTo('#hero'); toggleMenu()">
                <i class="fas fa-home"></i> Ana Sayfa
            </div>
            <div class="menu-item parent" onclick="toggleSubmenu(this)">
                <i class="fas fa-mobile-alt"></i> Ürünler & Fiyatlar
                <i class="fas fa-chevron-down" style="margin-left: auto;"></i>
            </div>
            <div class="submenu">
                <div class="submenu-item" onclick="filterBrand('iphone'); toggleMenu()">📱 iPhone Modelleri</div>
                <div class="submenu-item" onclick="filterBrand('samsung'); toggleMenu()">📱 Samsung Galaxy</div>
                <div class="submenu-item" onclick="filterBrand('xiaomi'); toggleMenu()">📱 Xiaomi & Redmı</div>
                <div class="submenu-item" onclick="filterGaming(); toggleMenu()">🎮 Gaming Telefonlar</div>
            </div>
        </div>

        <!-- RAPORLAR -->
        <div class="menu-category">
            <div class="category-title">📊 RAPORLAR</div>
            <div class="menu-item" onclick="showStockReport(); toggleMenu()">
                <i class="fas fa-chart-bar"></i> Stok Raporu
            </div>
            <div class="menu-item" onclick="showPriceCompare(); toggleMenu()">
                <i class="fas fa-balance-scale"></i> Fiyat Karşılaştırma
            </div>
            <div class="menu-item parent" onclick="toggleSubmenu(this)">
                <i class="fas fa-calculator"></i> Takas Hesapla
                <i class="fas fa-chevron-down" style="margin-left: auto;"></i>
            </div>
            <div class="submenu">
                <div class="submenu-item" onclick="calculateTradeIn('iphone'); toggleMenu()">📱 iPhone Takas</div>
                <div class="submenu-item" onclick="calculateTradeIn('samsung'); toggleMenu()">📱 Samsung Takas</div>
                <div class="submenu-item" onclick="showTradeInForm(); toggleMenu()">⚡ Hızlı Teklif</div>
            </div>
        </div>

        <!-- KAMPANYALAR -->
        <div class="menu-category">
            <div class="category-title">🔥 KAMPANYALAR</div>
            <div class="menu-item" onclick="showFlashSale(); toggleMenu()">
                <i class="fas fa-bolt"></i> Flaş İndirimler
            </div>
            <div class="menu-item" onclick="filterOutlet(); toggleMenu()">
                <i class="fas fa-tags"></i> Outlet Ürünler
            </div>
            <div class="menu-item" onclick="showPaymentPlans(); toggleMenu()">
                <i class="fas fa-percent"></i> 0 Faiz Taksit
            </div>
        </div>

        <!-- HİZMETLER -->
        <div class="menu-category">
            <div class="category-title">🛠️ HİZMETLER</div>
            <div class="menu-item parent" onclick="toggleSubmenu(this)">
                <i class="fas fa-tools"></i> 1 Saat Tamir
                <i class="fas fa-chevron-down" style="margin-left: auto;"></i>
            </div>
            <div class="submenu">
                <div class="submenu-item" onclick="scrollTo('#products'); toggleMenu()">🖥️ Ekran Değişimi</div>
                <div class="submenu-item" onclick="scrollTo('#products'); toggleMenu()">🔋 Batarya Değişimi</div>
                <div class="submenu-item" onclick="scrollTo('#products'); toggleMenu()">💧 Su Hasarı</div>
            </div>
            <div class="menu-item" onclick="showPremiumServices(); toggleMenu()">
                <i class="fas fa-crown"></i> Premium Bakım
            </div>
        </div>

        <!-- DESTEK -->
        <div class="menu-category">
            <div class="category-title">📞 DESTEK</div>
            <div class="menu-item" onclick="window.open('tel:05344883746')">
                <i class="fas fa-phone"></i> Hemen Ara (0534 488 3746)
            </div>
            <div class="menu-item" onclick="openLiveChat(); toggleMenu()">
                <i class="fas fa-comments"></i> Canlı Destek
            </div>
            <div class="menu-item" onclick="showStoreLocator(); toggleMenu()">
                <i class="fas fa-map-marked-alt"></i> Şube Bul
            </div>
            <div class="menu-item" onclick="showWarrantyInfo(); toggleMenu()">
                <i class="fas fa-shield-alt"></i> Garanti Sorgula
            </div>
        </div>
    </nav>

    <!-- HERO -->
    <section id="hero" class="hero">
        <h1>🏆 YARGI CEP PRO</h1>
        <p style="font-size: 1.4rem; max-width: 900px; line-height: 1.8;">
            <strong style="color: #ff6b6b; font-size: 1.6rem;">Konya Selçuklu Tepekent</strong><br>
            ⚡ <strong>1 Saatte Tamir</strong> | 🔧 %100 Orijinal Parça | 💳 <strong>0 Faiz 12 Taksit</strong>
        </p>
        <div style="display: flex; gap: 30px; flex-wrap: wrap; justify-content: center; margin-top: 50px;">
            <div class="btn" onclick="navigateTo('#products')" style="background: var(--primary-gradient); color: white;">📱 TELEFON STOĞU</div>
            <div class="btn" onclick="window.open('tel:05344883746')" style="background: var(--success-gradient); color: white;">📞 HEMEN ARA</div>
        </div>
    </section>

    <!-- Floating Badge -->
    <div class="floating-badge">
        🚀 <strong>45+ MODEL STOKTA!</strong>
    </div>

    <!-- ÜRÜNLER -->
    <section id="products" class="section">
        <h2 class="section-title">📊 CANLI STOK PANELİ</h2>
        <div class="products-grid" id="productsGrid" style="display: grid; grid-template-columns: repeat(auto-fit, minmax(340px, 1fr)); gap: 40px;">
            <!-- Dinamik -->
        </div>
    </section>

    <!-- MODAL -->
    <div id="stockModal" class="modal">
        <div class="modal-content">
            <h3 style="text-align: center; margin-bottom: 30px; font-size: 2rem;">📊 STOK RAPORU</h3>
            <div id="stockReportContent"></div>
            <button onclick="closeModal()" style="width: 100%; padding: 15px; background: var(--primary-gradient); color: white; border: none; border-radius: 25px; font-weight: 800; margin-top: 25px; cursor: pointer;">Kapat</button>
        </div>
    </div>

    <script>
        // HIZLI YÜKLENME
        window.addEventListener('load', () => {
            setTimeout(() => {
                document.getElementById('loading').classList.add('hidden');
            }, 800);
        });

        // TEMALAR
        function toggleTheme() {
            const body = document.body;
            const icon = document.querySelector('.theme-toggle i');
            if (body.getAttribute('data-theme') === 'dark') {
                body.removeAttribute('data-theme');
                icon.className = 'fas fa-moon';
            } else {
                body.setAttribute('data-theme', 'dark');
                icon.className = 'fas fa-sun';
            }
            showToast('🌙 Tema değiştirildi!');
        }

        function toggleLang() { showToast('🌍 Dil değiştirildi!'); }

        // MENU
        function toggleMenu() {
            document.getElementById('megaMenu').classList.toggle('active');
        }

        function toggleSubmenu(item) {
            const submenu = item.nextElementSibling;
            const arrow = item.querySelector('i:last-child');
            submenu.classList.toggle('active');
            arrow.classList.toggle('fa-chevron-down');
            arrow.classList.toggle('fa-chevron-up');
        }

        // TELEFONLAR
        const phones = [
            {id:1,title:'iPhone 16 Pro Max 1TB',price:'52.999₺',brand:'iphone',stock:5,status:'medium',badge:'YENİ'},
            {id:2,title:'Samsung S25 Ultra 1TB',price:'48.750₺',brand:'samsung',stock:2,status:'low',badge:'%20'},
            {id:3,title:'iPhone 15 Pro Max 512GB',price:'38.999₺',brand:'iphone',stock:8,status:'high',badge:'OUTLET'},
            {id:4,title:'Xiaomi 15 Pro 1TB',price:'29.999₺',brand:'xiaomi',stock:12,status:'high',badge:'STOK'},
            {id:5,title:'ROG Phone 9 Pro 24GB',price:'39.999₺',brand:'asus',stock:1,status:'low',badge:'GAMER'},
            {id:6,title:'Pixel 9 Pro XL 1TB',price:'42.499₺',brand:'pixel',stock:15,status:'high',badge:'PREMİUM'},
            {id:7,title:'iPhone 16 Plus 512GB',price:'39.999₺',brand:'iphone',stock:7,status:'medium',badge:'YENİ'},
            {id:8,title:'S25+ 12GB 512GB',price:'36.250₺',brand:'samsung',stock:4,status:'medium',badge:'POPÜLER'},
            {id:9,title:'Redmi Note 14 Pro+',price:'15.999₺',brand:'xiaomi',stock:25,status:'high',badge:'BEST'},
            {id:10,title:'Asus Zenfone 11 Ultra',price:'28.750₺',brand:'asus',stock:3,status:'medium',badge:'ULTRA'}
        ];

        function renderProducts(products = phones) {
            document.getElementById('productsGrid').innerHTML = products.map(phone => `
                <div class="product-card">
                    <div style="padding: 30px; text-align: center;">
                        <div class="stock-status stock-${phone.status}" style="position: absolute; top: 20px; right: 20px; padding: 8px 15px; border-radius: 20px; font-size: 0.8rem; font-weight: bold; color: white;">
                            📦 ${phone.stock} Adet
                        </div>
                        <div style="background: #000; border-radius: 25px; padding: 40px 20px; margin: 20px 0;">
                            <div style="font-size: 1.2rem; margin-bottom: 10px; font-weight: bold; color: white;">${phone.title}</div>
                            <div style="font-size: 0.9rem; opacity: 0.9; color: #ccc;">${phone.badge}</div>
                        </div>
                        <div style="font-size: 2.2rem; font-weight: 900; margin: 20px 0;">${phone.price}</div>
                        <button onclick="buyNow(${phone.id})" style="width: 100%; padding: 15px; background: var(--success-gradient); color: white; border: none; border-radius: 25px; font-weight: 800; cursor: pointer;">
                            🛒 SEPETE EKLE
                        </button>
                    </div>
                </div>
            `).join('');
        }

        // ARAMA & FİLTRE
        document.getElementById('searchInput').addEventListener('input', (e) => {
            const query = e.target.value.toLowerCase();
            const filtered = phones.filter(phone => phone.title.toLowerCase().includes(query));
            renderProducts(filtered);
        });

        function filterBrand(brand) {
            const filtered = phones.filter(phone => phone.brand === brand);
            renderProducts(filtered);
        }

        function filterGaming() { filterBrand('asus'); }
        function filterOutlet() { 
            const filtered = phones.filter(phone => phone.badge === 'OUTLET');
            renderProducts(filtered); 
        }

        // FONKSİYONLAR
        function buyNow(id) {
            const phone = phones.find(p => p.id === id);
            showToast(`✅ ${phone.title} sepete eklendi! 📦 ${phone.stock} adet`);
        }

        function showToast(message) {
            const toast = document.createElement('div');
            toast.className = 'toast';
            toast.textContent = message;
            document.body.appendChild(toast);
            setTimeout(() => toast.classList.add('show'), 100);
            setTimeout(() => {
                toast.classList.remove('show');
                setTimeout(() => toast.remove(), 400);
            }, 3000);
        }

        function showStockReport() {
            const report = phones.map(phone => `
                <div style="display: flex; justify-content: space-between; padding: 15px; margin: 10px 0; background: rgba(255,255,255,0.7); border-radius: 15px;">
                    <span style="font-weight: 700;">${phone.title}</span>
                    <span style="font-size: 1.2rem; font-weight: 900;">📦 ${phone.stock}</span>
                </div>
            `).join('');
            document.getElementById('stockReportContent').innerHTML = report;
            document.getElementById('stockModal').style.display = 'block';
        }

        function closeModal() { document.getElementById('stockModal').style.display = 'none'; }

        // DEMO FONKSİYONLAR
        function showPriceCompare() { showToast('💎 Fiyat karşılaştırması yakında!'); }
        function calculateTradeIn(type) { showToast(`💰 ${type.toUpperCase()} takas: 15.000-35.000₺`); }
        function showFlashSale() { showToast('⚡ iPhone 15 Pro Max %25 indirim!'); }
        function showPaymentPlans() { showToast('💳 0 Faiz 12 Taksit!'); }
        function showTradeInForm() { showToast('📝 Takas formu açılıyor...'); }
        function showPremiumServices() { showToast('👑 Premium Bakım: 999₺'); }
        function openLiveChat() { showToast('💬 Canlı destek bağlanıyor...'); }
        function showStoreLocator() { showToast('📍 Tepekent şubesi 24/7 açık!'); }
        function showWarrantyInfo() { showToast('🛡️ 2 Yıl Distribütör Garantisi'); }

        function navigateTo(selector) {
            document.querySelector(selector).scrollIntoView({ behavior: 'smooth' });
            toggleMenu();
        }

        function scrollTo(selector) {
            document.querySelector(selector || '#products').scrollIntoView({ behavior: 'smooth' });
        }

        // ESC & CLICK OUTSIDE
        document.addEventListener('keydown', (e) => {
            if (e.key === 'Escape') {
                document.getElementById('megaMenu').classList.remove('active');
                closeModal();
            }
        });

        document.addEventListener('click', (e) => {
            if (!e.target.closest('.mega-menu') && !e.target.closest('.hamburger')) {
                document.getElementById('megaMenu').classList.remove('active');
            }
        });

        // BAŞLANGIÇ
        renderProducts();
    </script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</body>
</html>
