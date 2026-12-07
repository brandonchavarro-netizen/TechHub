# TechHub
PHP + PostgreSQL + HTML/CSS/JavaScript + SendGrid. Demo checkout only.

## Deploy
1. Create a private GitHub repository and upload Dockerfile, README.md and the public folder (preserve folder structure).
2. In Render create a PostgreSQL database. Copy its internal database URL.
3. Create a Render Web Service from the repository, choose Docker runtime and the same region as the database.
4. Add environment variables DATABASE_URL (internal URL), ADMIN_PASSWORD (your own strong password), SENDGRID_API_KEY, MAIL_FROM (verified sender), OWNER_EMAIL (recipient). Never commit secrets.
5. Deploy and open the service URL. Tables and six sample products initialize automatically.
6. In SendGrid verify a sender and create an API key with Mail Send permission. Set the three email variables in Render and redeploy. Account availability and pricing may vary.

## Test checklist
- Search for mouse, filter Accessories, sort by price.
- Add two mice; subtotal $39.98, tax $2.65, total $42.63.
- Change quantity and remove an item. Try exceeding stock.
- Place a demo order using your own test email; confirm stock decreases and order number appears.
- Open Admin, sign in, add/edit/remove a test product. Check order details and email status. Verify actual email arrival in owner inbox.
- Open the public URL on another device. Cart is session-specific; inventory is shared. Reload to see updated stock.

## Files
public/index.php: PHP backend, database schema, session cart, checkout, admin and HTML.
public/style.css: responsive design.
public/app.js: catalog search/filter/sort.
public/images: original SVG product illustrations.
Dockerfile: PHP/Apache runtime and database/email extensions.

Tax is a fixed illustrative NJ rate, not a production tax engine. No payment processing. Email is attempted after the order commits; failed sends are shown in admin, with no automatic retry. Not production hardened. PHP and JS syntax checked; live database, email and hosting need testing after configuration.
