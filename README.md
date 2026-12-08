# Planning YouTube · Fix It With Brannock

Planning de la chaîne YouTube Fix It With Brannock : prompts d'images et de clips par vidéo (copier, cocher « fait »), liens vers le dossier des fichiers et le montage final, calendrier des vidéos longues et des Shorts (liste ou mois), suivi de production (idée, script, voix off, images et lip-sync, montage, miniature, programmée, publiée), checklist de publication par vidéo, objectifs (abonnés, heures, inscrits email, ventes) et mur d'inspirations (liens de vidéos et captures).

- Site statique (un seul `index.html`), hébergé sur Vercel. Chaque push sur `main` est mis en ligne automatiquement.
- Données dans Supabase (projet `planning-createur`, table `yt_items`), protégées par connexion : même compte propriétaire que le planning créateur.
- `seed.json` : planning de départ (24 vidéos longues et 36 Shorts sur 12 semaines à partir du 8 décembre 2026, issus de la stratégie 90 jours, plus quelques chaînes de référence). Chargé une seule fois, quand la table est vide.
- `vendor/supabase.js` : client Supabase JS (build UMD, licence MIT).

La clé Supabase présente dans `index.html` est la clé publique (publishable) : la sécurité repose sur les règles RLS de la base.

## Livraisons de Claude (`inbox.json`)
Claude livre les scripts, prompts et liens de montage en ajoutant une entrée dans `inbox.json` : `{"rev": identifiant unique, "kind": "videos", "id": id de la vidéo, "patch": champs à remplacer}`. À la connexion, l'app applique chaque entrée une seule fois (les `rev` appliqués sont gardés dans les réglages), puis les modifications faites à la main ne sont plus écrasées.
