OUR CIRCLE — PUBLIC VIEW + ADMIN EDIT

What this package does
- Anyone with the published URL can view Friends, Profiles, Outings, Memories and Ranking.
- Only an authenticated admin can add/edit/delete.
- Data is stored in Supabase online and shared by everyone.
- This is a deployable starter; it is NOT live until you connect your own Supabase project and hosting.

IMPORTANT SECURITY
- Never put your Supabase service_role key in this website.
- Use only the Project URL and anon/public key in index.html.
- Disable public sign-ups in Supabase Authentication settings. Create your own admin user manually.
- The SQL policies allow public reading and authenticated writing. With sign-ups disabled, only your created admin account can log in.

SETUP
1) Create a free project at https://supabase.com/
2) Open SQL Editor and run the complete contents of supabase.sql.
3) In Supabase Authentication > Providers, keep Email enabled.
4) In Authentication settings, turn OFF / disable public sign-ups. Create your own user from Authentication > Users > Add user.
5) In Project Settings > API, copy Project URL and anon/public key.
6) Open index.html in a text editor. Replace:
   https://mtswqhknoeluxkcewvqp.supabase.co/rest/v1/
   sb_publishable_eqIxRopj42UCJx_nxKgiEA_PETVfltq
   with the values from your Supabase project.
7) Publish the folder using https://app.netlify.com/drop (drag the unzipped folder onto the page), or deploy it with GitHub Pages/Netlify.
8) Send the generated public website URL to your friends. They do not need accounts.
9) Use Admin login on the website with the email/password you created.

ADDING CONTENT
- Admin login is required to add/edit/delete.
- For photos, this starter accepts publicly accessible image URLs. You can upload images to a public image host or Supabase Storage and paste the public URL.
- Attendance history and ranking are calculated automatically from outing attendance.

LIMITATIONS / NEXT IMPROVEMENTS
- This starter uses image URLs rather than direct file upload.
- The current policy treats any authenticated account as admin. This is safe only while public sign-ups remain disabled and you create only your own admin account. For multiple admins later, add a dedicated admin role table/policy.
- Test the setup with a second browser/device before sharing.
