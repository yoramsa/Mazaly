-- ============================================================
--  Mazaly — News : nouveaux radars à vitesse moyenne (2027)
--  Suite logique de seed-news-radars.sql (seuils de tolérance).
--  Relançable sans doublon (upsert sur le slug).
-- ============================================================

insert into articles (titre, slug, extrait, contenu, image_cover, statut, featured, auteur_id, categorie_id, published_at)
values
(
  'Radars à vitesse moyenne : la police israélienne prépare 250 caméras pour début 2027',
  'radars-vitesse-moyenne-israel-2027',
  $ex$Entre janvier et mars 2027, un nouveau système de contrôle mesurera votre vitesse non pas à un instant précis, mais sur toute la distance entre deux caméras. Explication du mécanisme, avec un exemple chiffré qui change tout.$ex$,
  $md$<p>La police israélienne s'apprête à changer la façon dont elle traque les excès de vitesse. Un nouveau dispositif, baptisé <strong>contrôle de vitesse moyenne</strong>, doit entrer en service entre <strong>janvier et mars 2027</strong>. La date exacte de mise en marche dépendra de l'achèvement des <strong>tests de fiabilité</strong> du système et de l'obtention des <strong>autorisations</strong> nécessaires. Le plan national prévoit l'installation de <strong>250 caméras</strong> à travers le pays.</p>

<h2>Comment ça fonctionne</h2>
<p>Le principe rompt avec celui des radars classiques, qui ne mesurent la vitesse qu'à un seul point du trajet. Ici, deux caméras travaillent en tandem sur un même tronçon de route :</p>
<ul>
<li>Une première caméra enregistre l'heure exacte à laquelle le véhicule <strong>entre</strong> dans le tronçon contrôlé.</li>
<li>Une seconde caméra identifie ce même véhicule à sa <strong>sortie</strong> du tronçon, et enregistre l'heure à laquelle il l'atteint.</li>
</ul>
<p>La distance entre les deux caméras est connue à l'avance. Le système peut donc calculer, pour chaque véhicule, la <strong>vitesse moyenne réelle</strong> sur l'ensemble du tronçon, à partir du temps écoulé entre les deux passages.</p>

<h2>L'exemple qui change tout</h2>
<p>Prenons un tronçon de <strong>10 kilomètres</strong>, où la vitesse autorisée est de <strong>100 km/h</strong>. À cette vitesse, le parcourir prend exactement <strong>6 minutes</strong>.</p>
<p>Un conducteur qui franchit ce même tronçon en <strong>5 minutes</strong> aura, par définition, roulé à une vitesse moyenne de <strong>120 km/h</strong> — et un avis de contravention lui sera envoyé. Peu importe que, au moment précis où il passait devant la seconde caméra, son <strong>compteur affichait 100 km/h</strong> : ce qui compte n'est plus la vitesse instantanée à un point donné, mais la vitesse moyenne sur l'ensemble du trajet.</p>

<h2>Pourquoi ce changement de méthode</h2>
<p>Avec les radars fixes classiques, il suffisait de freiner quelques secondes avant le point de contrôle, puis de réaccélérer juste après — une pratique bien connue des conducteurs israéliens. Le contrôle de vitesse moyenne rend ce réflexe inutile : impossible de « rattraper le temps perdu » sur le reste du tronçon sans que la moyenne calculée ne trahisse l'excès de vitesse. La seule façon d'éviter un dépassement de moyenne est de rouler dans les limites tout au long du trajet, et pas seulement devant la caméra.</p>
<p>Ce dispositif s'inscrit dans un plan plus large de la police visant à réduire la mortalité routière, aux côtés du renforcement des patrouilles et de l'abaissement des seuils de tolérance déjà engagé sur les radars fixes.</p>

<h2>Un calendrier encore conditionnel</h2>
<p>La police israélienne n'a pas fixé de date unique de mise en service : le lancement, annoncé entre janvier et mars 2027, reste <strong>conditionné à la validation technique du système</strong>. Les tests de fiabilité doivent confirmer que les mesures de vitesse moyenne résistent aux contestations devant les tribunaux, avant que les autorisations officielles ne soient délivrées pour l'activation à grande échelle des 250 caméras.</p>

<h2>Ce qu'il faut retenir au volant</h2>
<p>Le message est simple : la notion de « marge » au passage d'un point précis perd une partie de son sens sur les tronçons équipés. Mieux vaut maintenir une vitesse constante et conforme à la limitation sur toute la durée du trajet, plutôt que de compter sur un freinage de dernière seconde.</p>
<p><em>Cet article sera mis à jour dès que la police précisera les tronçons concernés et la date de mise en service.</em></p>$md$,
  '/images/radars-vitesse-moyenne-israel-2027.jpg',
  'published', true,
  (select id from profiles where role = 'admin' limit 1),
  (select id from categories where slug = 'actualites'),
  now()
)
on conflict (slug) do update set
  titre = excluded.titre,
  extrait = excluded.extrait,
  contenu = excluded.contenu,
  image_cover = excluded.image_cover,
  statut = excluded.statut,
  featured = excluded.featured,
  categorie_id = excluded.categorie_id;

-- Mivzak lié (flash info)
update mivzakim
set texte = 'La police prépare 250 radars à vitesse moyenne, en service entre janvier et mars 2027 : la vitesse sera calculée sur tout le trajet, pas à un seul point.',
    urgent = true,
    actif = true
where lien = '/news/radars-vitesse-moyenne-israel-2027';

insert into mivzakim (texte, lien, urgent, actif)
select
  'La police prépare 250 radars à vitesse moyenne, en service entre janvier et mars 2027 : la vitesse sera calculée sur tout le trajet, pas à un seul point.',
  '/news/radars-vitesse-moyenne-israel-2027',
  true,
  true
where not exists (
  select 1 from mivzakim
  where lien = '/news/radars-vitesse-moyenne-israel-2027'
);
