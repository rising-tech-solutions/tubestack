# TubeStack

TubeStack lets anyone organize YouTube links into personal playlists. User accounts and playlists are stored with Supabase.

## Setup Supabase

1. Create a Supabase project at https://supabase.com/dashboard.
2. Open SQL Editor, create a query, paste all of supabase-schema.sql, then click Run.
3. Open Project Settings > API. Copy Project URL and anon/public (publishable) key.
4. The app is already configured with this project's publishable key.
5. Run the SQL from supabase-schema.sql in this project's SQL Editor. Then in Authentication > URL Configuration, add https://rising-tech-solutions.github.io/tubestack/ to Site URL and Redirect URLs.
6. Commit and push index.html, README.md, and supabase-schema.sql to GitHub. GitHub Pages will redeploy the site.
7. Open the website and create an account. Confirm the email if Supabase asks.

Only use the anon/public key in the browser. Never expose the service_role key. Row Level Security restricts users to their own playlists and videos.

TubeStack stores links and watch status. It does not download or automatically import YouTube videos.
