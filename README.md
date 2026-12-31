# SHERLORA — Handmade Arts & Crafts Storefront

**Handmade With Love · Beautiful Things, Made By Hand.**

A production-quality, mobile-first static e-commerce storefront built for **SHERLORA** with **direct WhatsApp ordering** — zero database, zero PostgreSQL, zero payment gateway, zero login, and zero npm build steps required.

---

## Official Business Contact Details

All business details live in a single file: **`config/site.config.json`**

- **Business Name:** SHERLORA
- **Business Email:** `by.sherlyy@gmail.com` (`mailto:by.sherlyy@gmail.com`)
- **Business WhatsApp:** `+91 95781 06906` (`https://wa.me/919578106906`)
- **Country Code:** `+91`

---

## Folder Structure

```
SHERLORA/
├── index.html                  # Home page
├── shop.html                   # Shop / All Products with category filters, search & sort
├── product.html                # Product Details with gallery, quantity & WhatsApp Order Now
├── about.html                  # About Us
├── contact.html                # Contact page with WhatsApp & email enquiry composer
├── cart.html                   # Shopping Cart (localStorage persistence, live INR totals)
├── checkout.html               # Checkout with validation & formatted WhatsApp order handoff
├── 404.html                    # Branded 404 page
├── config/
│   └── site.config.json        # Central business contact, branding & social settings
├── data/
│   ├── products.json           # Central product catalogue (starts empty — zero fake products)
│   └── products.example.json   # Copy-paste template (not loaded by site)
├── css/
│   ├── tokens.css              # Palette (forest green, warm ivory, brass gold) & typography
│   ├── base.css                # Reset, buttons, forms, stitch divider, animations
│   ├── components.css          # Header, mobile drawer, footer, cards, toast, WhatsApp button
│   └── pages.css               # Page-specific editorial layouts
├── js/
│   ├── config.js               # Loads config/site.config.json
│   ├── catalogue.js            # Loads data/products.json & INR currency formatting
│   ├── cart.js                 # localStorage cart engine synced to live catalogue prices
│   ├── whatsapp.js             # Official wa.me URL builder, message formatter & phone validator
│   ├── components.js           # Shared header, drawer, footer, product card & toast components
│   └── pages/                  # Page controllers (home, shop, product, contact, cart, checkout)
├── assets/
│   ├── images/editorial/       # Your supplied SHERLORA studio photographs
│   │   ├── hero-atelier.jpg
│   │   ├── atelier-story.jpg
│   │   └── studio-flatlay.jpg
│   ├── icons/favicon.svg       # Branded SVG favicon
│   └── images/
│       ├── editorial/          # Original decorative brand illustrations (not product photography)
│       └── products/           # Place your real uploaded product photos here
├── start-windows.bat           # 1-click local server preview for Windows 11
├── start-preview.sh            # Local server preview for Linux/macOS/Termux
├── ADDING-PRODUCTS.md          # Step-by-step product addition guide
├── robots.txt
└── sitemap.xml
```

---

## How to Open & Preview

### On Windows 11 Laptop
1. Right-click the downloaded SHERLORA ZIP → **Extract All…**
2. Open the extracted `SHERLORA` folder.
3. Double-click **`start-windows.bat`** — it launches a local server using Python or Node.js (whichever is installed) and opens `http://localhost:8000` in your browser.
   - *Alternative:* Open the folder in VS Code and click **Go Live** (Live Server extension).
   - *Note:* Opening `index.html` directly by double-clicking it shows the website layout and contact links, but modern browsers block reading `data/products.json` over `file://` URLs. Use `start-windows.bat` or a live host so products load correctly.

### On Android Phone
1. Tap `SHERLORA-store.zip` in **Files** (or ZArchiver) and tap **Extract**.
2. To browse and test the full live website on both Android and Windows 11 simultaneously, publish the folder to a free static host (takes under 2 minutes):
   - **Netlify Drop:** drag the extracted `SHERLORA` folder onto [app.netlify.com/drop](https://app.netlify.com/drop) — gives you an instant `https://...netlify.app` link you can open on any phone or laptop!
   - **GitHub Pages / Cloudflare Pages / Vercel:** upload the folder contents (no build command required, publish directory is `/`).
3. On Android, you can also edit `data/products.json` and `config/site.config.json` with any plain-text editor (e.g., Acode, QuickEdit, or GitHub web editor).

---

## How to Add Products & Prices

Full instructions with examples are in **`ADDING-PRODUCTS.md`**.

Short version:
1. Place your real product photo inside `assets/images/products/`.
2. Open `data/products.json` and add an entry under `"products"` with `id`, `name`, `description`, `price` (exact INR number), `category`, `image`, `alt`, `availability`, and optional `featured`.
3. Save — the product immediately appears in the Shop, Home (if `featured: true`), Product Details, Cart, and WhatsApp Checkout!

No real products or fake customer reviews are preloaded in this package. The three SVG illustrations are decorative brand artwork only; replace them with your own studio/editorial images if desired. Product listings must use your actual uploaded product photographs.

## Quick Technical Check

With Node.js installed, run `node tests/smoke-test.cjs` from the project folder. This checks cart totals and updates, removal/clear behavior, Indian phone validation, and the WhatsApp URL/message encoding.

---

## How to Update WhatsApp Number, Email or Instagram

Open **`config/site.config.json`** and update the values:

```json
{
  "businessName": "SHERLORA",
  "email": "by.sherlyy@gmail.com",
  "whatsappNumber": "919578106906",
  "whatsappDisplay": "+91 95781 06906",
  "countryCode": "+91",
  "instagramHandle": "@yourhandle",
  "instagramUrl": "https://instagram.com/yourhandle"
}
```

- `whatsappNumber` must contain **digits only** with country code and no `+` or spaces (e.g. `919578106906`).
- Every header button, footer link, floating WhatsApp icon, Contact page card, single-product "Order Now", and Checkout button reads from this file automatically.

---

## How WhatsApp Ordering Works

1. Customer adds products to their cart (saved in `localStorage` so it stays intact across refreshes).
2. Customer reviews quantities and INR subtotals in **Cart**.
3. On **Checkout**, customer enters Full Name, Indian Mobile Number (validated), Delivery Address, and optional Order Notes.
4. Clicking **Place Order via WhatsApp** opens:
   ```
   https://wa.me/919578106906?text=URL_ENCODED_MESSAGE
   ```
   with the complete formatted message containing customer details, every cart product, quantity, unit price, subtotal, total amount, and notes.
5. **Important:** Opening WhatsApp prepares the message — the customer must tap **Send** manually. Orders are never marked as confirmed or paid by the website.
6. A **Copy Message** button and clickable **Open WhatsApp Now** fallback are shown on screen for smooth support on Android, iPhone, and WhatsApp Web.

---

## Before Going Live Checklist

- Add your real product photographs to `assets/images/products/` and real product entries to `data/products.json`.
- Optionally add your real Instagram handle & URL to `config/site.config.json`.
- Replace `https://your-domain.com` in `robots.txt` and `sitemap.xml` once you connect your final domain.
- Set `"siteUrl"` in `config/site.config.json` if needed.
- Test opening the live HTTPS link on both an Android phone and a Windows 11 laptop, including tapping WhatsApp and email links.
