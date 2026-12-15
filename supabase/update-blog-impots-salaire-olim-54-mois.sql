-- Corrige le barème olim (54 mois : +1 / +3 / +2 / +1) et relabellise l'exemple
update articles set contenu = replace(replace(replace(replace(contenu,
 '<tr><td>Olé hadash — 18 premiers mois</td><td>+3</td><td>+726 ₪</td></tr>
<tr><td>Olé hadash — 12 mois suivants</td><td>+2</td><td>+484 ₪</td></tr>
<tr><td>Olé hadash — 12 mois suivants</td><td>+1</td><td>+242 ₪</td></tr>',
 '<tr><td>Olé hadash — mois 1 à 12</td><td>+1</td><td>+242 ₪</td></tr>
<tr><td>Olé hadash — mois 13 à 30</td><td>+3</td><td>+726 ₪</td></tr>
<tr><td>Olé hadash — mois 31 à 42</td><td>+2</td><td>+484 ₪</td></tr>
<tr><td>Olé hadash — mois 43 à 54</td><td>+1</td><td>+242 ₪</td></tr>'),
 '<h2>5. Le bonus des olim : 42 mois d''avantage</h2>','<h2>5. Le bonus des olim : 54 mois d''avantage</h2>'),
 'Le décompte court sur <strong>42 mois</strong> (3 ans et demi) à partir','Pour une alyah depuis 2022, le décompte court sur <strong>54 mois</strong> (4 ans et demi), à raison de +1 point la première année, +3 points du 13e au 30e mois, +2 points du 31e au 42e mois, puis +1 point jusqu''au 54e mois, à partir'),
 '<th>Olé (18 premiers mois)</th>','<th>Olé (mois 13 à 30)</th>')
where slug = 'impots-salaire-israel-nekudot-zikuy';
