# Shared budget setup

Anyone with the app link can view and edit this single shared birthday budget. There are no accounts or editor keys. Changes sync through Supabase and appear on other phones within a few seconds.

In the Supabase project's SQL Editor, run `public-view.sql` once. This replaces the earlier key-protected RPCs with public read/write functions for the single shared budget. Then redeploy or wait for the app's Vercel deployment to finish.

The app exposes the budget to anyone who has its URL. Do not store personal or sensitive information in it.
