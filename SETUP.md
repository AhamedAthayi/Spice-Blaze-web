# 🌶️ SPICE BLAZE - VERCEL + SUPABASE SETUP GUIDE

## FILES IN THIS FOLDER
```
├── api/
│   └── index.js          ← Node.js backend (Vercel serverless)
├── index.html            ← Homepage
├── order.html            ← Order + WhatsApp + PDF
├── reviews.html          ← Customer reviews
├── login.html            ← Sign In / Sign Up
├── admin.html            ← Admin dashboard
├── style.css             ← Global styles
├── app.js                ← JavaScript (updated for Vercel)
├── supabase_schema.sql   ← Database tables + seed data
├── package.json          ← Node.js dependencies
├── vercel.json           ← Vercel routing config
└── SETUP.md              ← This file
```

---

## STEP 1 — SUPABASE (Free Database)

1. Go to **https://supabase.com** → Sign Up (free)
2. Click **"New Project"** → Enter name: `spiceblaze` → Set a database password → Create
3. Wait ~2 minutes for project to be ready
4. Click **"SQL Editor"** in the left sidebar
5. Click **"New Query"** → Paste the entire contents of `supabase_schema.sql` → Click **RUN**
6. Go to **Settings → API** and copy:
   - **Project URL** (looks like: `https://xxxxxxxxxxxx.supabase.co`)
   - **anon public key** (long string starting with `eyJ...`)

---

## STEP 2 — GITHUB

1. Go to **https://github.com** → New Repository → Name: `spice-blaze`
2. Upload ALL files from this folder to the repository
3. Make sure `api/index.js` is in the `api` folder

---

## STEP 3 — VERCEL DEPLOY

1. Go to **https://vercel.com** → Login with GitHub
2. Click **"Add New Project"** → Import your `spice-blaze` repo
3. Click **"Environment Variables"** and add these 3 variables:

   | Name | Value |
   |------|-------|
   | `SUPABASE_URL` | Your Supabase Project URL |
   | `SUPABASE_KEY` | Your Supabase anon public key |
   | `WHATSAPP_NUMBER` | `94756997974` (your number, no + sign) |

4. Click **"Deploy"** → Wait 1-2 minutes ✅

---

## STEP 4 — CREATE ADMIN ACCOUNT

1. Go to your Vercel site URL → `login.html`
2. Click **"Sign Up"** tab
3. Register with your email and password
4. Go to **Supabase → Table Editor → users table**
5. Find your row → Click **Edit** → Change `role` from `customer` to `admin` → Save
6. Now login → you will be redirected to `admin.html` ✅

---

## YOUR WHATSAPP NUMBER
Update in Vercel Environment Variables:
- Variable: `WHATSAPP_NUMBER`  
- Value: `94756997974` (no + sign, no spaces)

---

## TROUBLESHOOTING

**"Network error"** → Check Supabase URL and KEY in Vercel Environment Variables
**"Admin only"** → Make sure your user role is set to `admin` in Supabase
**Products not showing** → Make sure you ran the SQL schema in Supabase
**PDF not downloading** → Make sure jsPDF CDN loads (needs internet)
