# Marketly

A responsive marketplace storefront concept for independent shops.

## Included
- Responsive storefront and editorial-style layout
- Product search, category filters, and sorting
- Product details, saved items, and cart persisted in browser localStorage
- Demo checkout and seller-interest form (both local to the current device)
- Supabase/Postgres starter schema with row-level security in `supabase/schema.sql`

## Run locally
Open `index.html`, or run `npm run dev` to serve the folder locally.

## Deploy
Import this repository into Vercel. It is a static site; no build command or output directory is required.

## Important MVP limitations
This is a working storefront prototype, not yet a production multi-vendor platform. Cart, demo orders, saved items, and seller-interest submissions are stored only in the visitor's browser. They do not sync across devices or appear in an admin dashboard. Checkout does not collect payment. Authentication, shared database persistence, seller dashboards, inventory management, order management, and payment processing are not connected yet.

## Supabase next step
Create a dedicated Supabase project, run `supabase/schema.sql` in the SQL Editor, then add authenticated server-side APIs. Never expose a service-role key in browser JavaScript. Review and extend the policies and order workflow before production use.
