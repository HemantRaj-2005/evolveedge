/* Supabase project configuration — shared by the public site and the admin.
   The anon (publishable) key is safe to expose in client code: row access is
   enforced server-side by the Row Level Security policies in
   supabase/migrations/0001_contact_leads.sql, not by this key. */
window.SUPABASE_CONFIG = {
  url: "https://eecxdcbvvaoujffsckiz.supabase.co",
  anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVlY3hkY2J2dmFvdWpmZnNja2l6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTEyNjg5ODksImV4cCI6MjEwNjg0NDk4OX0.OqPsW1n8FXTcst_Gk0yabWZqPSGDaPAD6Z1fcJRMAVU"
};
