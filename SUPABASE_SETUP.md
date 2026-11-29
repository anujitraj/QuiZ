# Set up free cloud sync for QuiZ (Supabase)

This setup uses the Supabase Free plan. No payment method or paid plan is needed for the initial setup. The free tier has limits and is not a guaranteed permanent backup service.

## What the free tier currently includes

As listed on Supabase's pricing page when this guide was prepared:
- $0/month.
- 500 MB database quota per project.
- 50,000 monthly active users.
- 1 GB file storage.
- 5 GB uncached egress plus 5 GB cached egress (pricing page may change).
- Free projects may pause after one week of inactivity.
- Free plan does not include automatic database backups.

Check the live pricing and billing documentation before relying on limits:
- https://supabase.com/pricing
- https://supabase.com/docs/guides/platform/billing-on-supabase

## Step 1 — Create your free Supabase project

1. Open https://supabase.com/dashboard and sign in or create an account.
2. Create a new organization if asked; choose the Free plan.
3. Create a project named `quiz-gate-cse`.
4. Choose a strong database password and save it somewhere safe. Do not send it to ChatGPT.
5. Choose a region close to your users, such as Mumbai or Singapore if offered.
6. Wait until the database is provisioned.

## Step 2 — Create the database tables securely

1. In the Supabase project, open SQL Editor.
2. Open this repository file: `supabase/schema.sql`.
3. Copy its full contents into a new SQL query and run it.
4. The schema creates question, quiz-attempt and attempt-answer tables.
5. Row Level Security (RLS) policies restrict each signed-in user to their own records.

## Step 3 — Get the public browser configuration

1. In Supabase, open Project Settings -> API (or API Keys, depending on dashboard layout).
2. Copy the Project URL.
3. Copy the publishable key (or legacy anon public key).
4. These two values are intended for browser use. Never expose the service_role or secret key in a website, GitHub repository, or chat.

## Step 4 — Send the two public values for app configuration

Send the Project URL and publishable/anon key in this ChatGPT conversation so the QuiZ front end can be configured. These are public client values; database security is enforced by RLS. Never send your database password or service_role/secret key.

## Important limitations

- Free projects may pause after 1 week of inactivity and can need to be resumed from the dashboard.
- The free plan does not provide automatic database backups. Periodically export your question library and attempt history.
- Usage limits can change. Monitor the project's usage dashboard.
- Do not store sensitive personal information in this study app.
