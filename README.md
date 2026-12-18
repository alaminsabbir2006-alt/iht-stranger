# IHT Stranger — Chat Website Starter

This is a mobile-friendly front-end preview for:
- One common room for all IHT students
- Institute-wise rooms
- A minimal, student-focused chat layout

## Important: not live chat yet
The current files are a visual starter. Messaging, login, profiles, online status, image uploads, moderation and reporting are NOT active. Do not collect student information or share sensitive details through this preview.

## Next setup
1. Create a Supabase project.
2. Review `supabase_setup.sql` with a trusted adult/developer before running it. The SQL is only a starting schema, not a complete production security review.
3. Add verified institute/student registration and stronger access rules before enabling chat.
4. Integrate Supabase Auth and Realtime into `script.js`.
5. Test with a small group before public launch.

## GitHub Pages
Upload `index.html`, `style.css`, `script.js`, `README.md`, and `supabase_setup.sql` to the root of the existing repository. GitHub Pages will publish the front-end only. Never put a Supabase service-role key or other secret in these files.
