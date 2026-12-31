# Adding New Products to SHERLORA

SHERLORA uses a single catalogue file so adding real handmade products takes less than a minute.

**Catalogue file:** `data/products.json`  
**Product photos folder:** `assets/images/products/`

---

## Step 1: Save Your Real Product Photograph

1. Copy your actual product photo into:
   ```
   assets/images/products/
   ```
2. Use a simple lowercase filename with hyphens and no spaces, for example:
   ```
   floral-canvas-01.jpg
   ```
3. Tip: resize large phone photos to roughly `1000–1400px` wide (JPG or WebP) so the shop loads quickly on mobile data.

---

## Step 2: Add the Product Entry to `data/products.json`

Open `data/products.json` in any text editor (Notepad, VS Code, or an Android code/text editor) and add your product object inside the `"products": [ ... ]` list:

```json
{
  "categories": [
    {
      "id": "Painting",
      "label": "Paintings",
      "description": "Original hand-painted artworks created with care and character."
    },
    {
      "id": "Wall Art",
      "label": "Wall Art",
      "description": "Timeless handmade pieces designed to bring warmth to your walls."
    },
    {
      "id": "Textile Craft",
      "label": "Textile Craft",
      "description": "Tactile handcrafted creations made thread by thread."
    },
    {
      "id": "Gifting",
      "label": "Handmade Gifts",
      "description": "Thoughtful keepsakes crafted for the moments that matter."
    }
  ],
  "products": [
    {
      "id": "sherlora-001",
      "name": "Your Exact Product Name",
      "description": "Short description based strictly on your actual handmade piece.",
      "price": 1250,
      "category": "Painting",
      "image": "assets/images/products/floral-canvas-01.jpg",
      "images": [
        "assets/images/products/floral-canvas-01.jpg"
      ],
      "alt": "Hand-painted floral artwork by SHERLORA",
      "availability": "in_stock",
      "featured": true
    }
  ]
}
```

### Field Reference

| Field | Required | Notes |
|---|---|---|
| `id` | Yes | Unique short ID (no spaces), e.g. `sherlora-001` |
| `name` | Yes | Exact product name shown on cards, details, cart & WhatsApp |
| `description` | Yes | Short appealing description of the real item |
| `price` | Yes | Exact INR number only (no `₹` sign or commas), e.g. `1250` |
| `category` | Yes | Matches a category `id` (or creates a new filter tab automatically) |
| `image` | Yes | Relative path to your real photo inside `assets/images/products/` |
| `images` | Optional | Array of multiple photo paths for the Product Details gallery |
| `alt` | Yes | Meaningful description of the photograph for SEO & accessibility |
| `availability` | Yes | `"in_stock"`, `"made_to_order"`, or `"sold_out"` |
| `featured` | Optional | `true` to highlight on the Home page (up to 4 shown) |

---

## Step 3: Validate Your JSON

- Make sure every item except the last one ends with a comma `,`.
- Do **not** leave a trailing comma after the last item in a list.
- Double-check your price matches the exact INR amount you intend to charge.
- When you add another product later, keep all existing entries untouched — never duplicate an `id`.

See `data/products.example.json` for a ready-to-copy template (that file is **not** loaded by the website).
