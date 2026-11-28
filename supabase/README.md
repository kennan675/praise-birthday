# Enable cross-phone sync

This planner's shared budget is publicly readable. Anyone who opens the app can see all items, planned amounts, and payment statuses. Only a phone with the editor key can change the shared budget.

1. In Supabase, run the local `private-setup.sql` file once. It creates private storage and the editor function. The file contains the editor key and is intentionally excluded from Git.
2. Run `public-view.sql` in the same project to enable public, read-only viewing.
3. Open the deployed planner on the phone you use to make changes, choose **Enable editing**, and paste the value from `sync-link-key.txt`. That phone will upload its local budget and keep changes in sync.
4. Anyone can open the regular app URL to see the latest budget. Viewers do not need a key or a special link.

Keep the local editor setup files private and do not commit them. Public access is read-only; the editor key must stay private.
