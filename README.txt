TRIP DASHBOARD BANGSAEN 2570 - ONLINE VERSION

Files:
- index.html: public trip page (stars, bird, sparkle/firework effects)
- dashboard.html: edit itinerary and save online
- config.js: already filled with your Supabase Project URL and publishable key
- SETUP_SUPABASE.sql: create the online table and permissions
- trip-data.json: backup of the initial trip data

FIRST-TIME SETUP
1. Open https://supabase.com/dashboard and select project fwmaqjvhytwqtnlmlxrq.
2. Open SQL Editor > New query.
3. Open SETUP_SUPABASE.sql, copy all its contents into the SQL Editor, then click Run.
4. Upload ALL files in this folder to the ROOT of your GitHub repository (not inside another folder).
5. In GitHub: Settings > Pages > Deploy from a branch > main > /(root) > Save.
6. Open the published site URL for index.html. Open dashboard.html to edit.

HOW SAVING WORKS
Dashboard saves the trip plan to Supabase. The public index page reads that same record.
After saving in dashboard, refresh the public page to see the latest plan.

IMPORTANT SECURITY NOTE
This setup intentionally has no admin login. The publishable key is safe to use in a browser,
but the SQL policies allow anonymous visitors to read and write the single trip_plan record.
Anyone who discovers the project endpoint can potentially change the itinerary. Do not store
private information in this database. Never put a Supabase secret key or service_role key in config.js.
