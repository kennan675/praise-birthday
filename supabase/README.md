# Enable cross-phone sync

This planner keeps working locally until cloud sync is connected.

1. In Supabase, open **SQL Editor** for the project in `src/main.tsx` and run the local `private-setup.sql` file. It creates private storage and two token-checked RPC functions. The private setup file contains this planner's sync token and is intentionally excluded from Git.
2. Open the deployed planner on the first phone, choose **Set up phone sync**, and paste the value from `sync-link-key.txt`.
3. Choose **Copy sync link** and open that link on the other phone. Changes will sync between devices.

Anyone with the sync link can read and change the budget. Keep both local setup files private and do not commit them.
