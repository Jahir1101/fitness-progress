# Optional RepLog cloud backup setup

This is an experimental, opt-in encrypted snapshot feature, not live background sync. Offline RepLog remains usable without a project. No Supabase account or project has been created by this repository.

1. Create a **free** project at https://supabase.com/dashboard. Do not enable paid upgrades. Review quotas and inactivity policies.
2. In SQL Editor, run the contents of `supabase/replog.sql`. Keep Row Level Security enabled. Do not grant anonymous access.
3. In Authentication settings, enable email/password and email confirmation. Set Site URL to https://jahir1101.github.io/fitness-progress/ and configure confirmation email delivery; hosted email defaults are limited. Do not turn off confirmation to bypass delivery restrictions.
4. In RepLog Settings → Cloud backup setup enter your project's HTTPS URL and **publishable** key (sb_publishable_...). Never enter a secret key, service_role key or database password.
5. Create an account, confirm email, then sign in. Sessions are memory-only and expire. Each user sees only their own encrypted snapshots. Use a separate strong backup passphrase of at least 12 characters; it is never sent to the service and cannot be recovered.
6. Upload a snapshot only after reviewing the consent prompt. Photos, imported Health summaries and friend summaries are excluded. Saved lifting data, notes, measurements, cardio, routines and preferences are encrypted in the browser (AES-GCM, PBKDF2-SHA256 600,000 iterations). Keep local JSON backups too.
7. On another device, sign in, enter the backup passphrase, download/decrypt a snapshot, and import the resulting JSON via Settings. It merges using the existing backup importer. No automatic cross-device merge, remote deletion propagation or real-time sync.
8. Before relying on it: test two separate confirmed accounts, verify neither can list, read, insert as, or delete the other's snapshots, test wrong passphrases, restore on a spare local profile, and check storage limits. Do not deploy for other users until tested. Project administrators may see ciphertext and metadata. No medical compliance claim.

Apple Health / Watch support is limited to manual import of workout summaries from export.xml. Direct HealthKit and native watchOS support require a separate signed native app, Mac/Xcode and relevant Apple capabilities. This repository does not include a tested native build.

Illustration metadata: https://github.com/hitmanrepo/open-exercise-illustrations (CC0; AI-generated and not coach-reviewed). Images load only when requested and require connectivity. Camera counter is experimental, tracks a calibrated colored patch locally, and is not validated for exercise accuracy or form.
