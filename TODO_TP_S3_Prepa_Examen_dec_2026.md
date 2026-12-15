# TODO — TP Préparation Examen (Décembre 2026)

**Coopérative de livraison à moto, Antananarivo** — PHP Flight MVC, MySQL ou PostgreSQL

## Consignes de remplissage

- Ce fichier est à placer à la racine du dépôt Git du groupe, sous le nom `TODO.md`.
- Cocher chaque case terminée : `[ ]` devient `[x]`.
- Renseigner la colonne **Statut** : `À faire`, `En cours`, `Fait` ou `Bloqué`.
- Renseigner la colonne **Qui** avec le prénom de la personne responsable.
- Faire un commit à chaque étape cochée, puis pousser sur le dépôt (`git push`) afin de rendre l'avancement visible.
- Indiquer en dernière colonne le point bloquant éventuel ou une remarque courte.

## Identification du groupe

| Champ | Valeur |
|---|---|
| Étudiant 1 : nom, prénom | RAZANAMPARANY Aina Maharisoa|
| Étudiant 1 : numéro étudiant | 4948|
| Étudiant 1 : user Git |razanamparany535-cpu|
| Étudiant 2 : nom, prénom |RAVAKINIAINA Mampiandrarivelo Landry |
| Étudiant 2 : numéro étudiant |ETU004890 |
| Étudiant 2 : user Git | Landryx119|
| SGBD choisi (MySQL ou PostgreSQL) | MySQL|
| Lien du dépôt Git | https://github.com/razanamparany535-cpu/Moto-livraison.git |
| Date de dernière mise à jour | |

## Avancement global

| Partie | Progression (cases cochées / total) |
|---|---|
| 0. Préparation | 6 / 6 |
| 1. Conception de la base | 6 / 8 |
| 2. Jeu de données de test | / 6 |
| 3. Saisie des tournées | / 5 |
| 4. Requêtes : bénéfices et rentabilité | / 6 |
| 5. Pannes et disponibilité | / 5 |
| 6. Salaire des livreurs | / 7 |
| 7. Application web (Flight MVC) | / 7 |
| 8. Finalisation | / 5 |

---

## 0. Préparation

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [X] | Dépôt Git créé et partagé avec l'enseignant | Etudiant 1 | Fait | |
| [X] | Projet Flight MVC installé (`composer install`) et page d'accueil affichée |Etudiant 1 et 2 | Fait | |
| [X] | Structure MVC en place (`controllers`, `models`, `views`, `config`) |Etudiant 1 et 2 | Fait | |
| [X] | Connexion à la base configurée et testée | Etudiant 2| Fait | |
| [X] | Lecture complète du sujet et liste des questions au besoin | Etudiant 1 et 2| Fait | |

## 1. Conception de la base de données

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [x] | Règles de gestion listées (livreur change de moto d'un jour à l'autre, jamais en cours de tournée) | Etudiant 1 | Fait | Règles formalisées dans README.md §Règles de gestion : (1) un livreur peut changer de moto d'un jour à l'autre mais jamais en cours de tournée ; (2) une tournée = aller dépôt → zone + retour zone → dépôt, donc km effectués = 2 × km_aller ; (3) fin > début ; (4) bénéfice = recette − carburant ; (5) salaire = 25 % si versement ≥ minimum, sinon 8 % ; (6) paramètres historisés par date_application. Validées en binôme.|
| [ ] | Modèle conceptuel de données (MCD) dessiné | Etudiant 1| À faire | |
| [ ] | Modèle logique de données (MLD) rédigé | Etudiant 1| A faire | |
| [x] | Tables de référence : motos, livreurs, dépôts, zones de livraison | Etudiant 1 | Fait | Tables motos, livreurs, depots, zones_livraison créées dans create_tables.sql.|
| [x] | Distance en km définie par couple (dépôt de départ, zone de livraison) | Etudiant 1 | Fait | Table `distance_depot_zone(depot_id, zone_id, distance_km)` avec clé primaire composite `(depot_id, zone_id)`.|
| [x] | Table des tournées : début, fin, recette, carburant, moto, livreur, dépôt, zone | Etudiant 1 | Fait |  Table `tournee` avec `date_heure_debut`, `date_heure_fin`, `montant_recette`, `montant_carburant`, `moto_id`, `livreur_id`, `depot_id`, `zone_id`avec 4 cle etrangere.|
| [x] | Table des pannes de moto (date de début, date de fin) | Etudiant 1 | Fait | Table `panne(moto_id, date_debut, date_fin NULL, description)` ; `date_fin NULL` = panne en cours. Une cle etrangere avec la table moto.|
| [x] | Paramètres du salaire : versement minimum par moto, pourcentages 25 % et 8 % (historisés) | Etudiant 1 | Fait | Table `parametre_salaire` historisée par `date_application` + table `salaire_journalier` pour conserver le pourcentage et le versement minimum appliqués.|

Livrables de cette partie : schéma (image ou PDF) et script `create_tables.sql` dans le dépôt.

## 2. Jeu de données de test

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [X] | Script `insert_data.sql` créé | Etudiant 1| Fait |Script placé dans `database/insert_data.sql`, avec réinitialisation des tables puis insertion des données. |
| [x] | Au moins 4 motos et 4 livreurs | Etudiant 1| Fait | 4 motos (`AA-101-BB` à `AA-404-EE`) et 4 livreurs (Rakoto Jean, Rabe Paul, Randria Luc, Rasoa Marie). |
| [x] | Au moins 2 dépôts et 4 zones (ex : Analakely, Ivandry) avec distances | Etudiant 1| Fait | 2 dépôts : Analakely et Ivandry ; 4 zones : Analakely, Ivandry, Antanimena, Ankorondrano ; 8 couples dépôt/zone avec distance en km.|
| [x] | Tournées réparties sur au moins 2 mois, avec plusieurs tournées par jour | Etudiant 1| Fait| 25 tournées du `2026-10-01` au `2026-11-16` ; plusieurs tournées par jour, par exemple 3 le `2026-10-01`, 3 le `2026-11-01`, 3 le `2026-11-16`.|
| [x] | Cas particuliers présents : un livreur sur deux motos à deux jours différents | Etudiant 1| Fait | Le livreur 1 (Rakoto Jean) utilise la moto 1 le `2026-10-01` puis la moto 2 le `2026-10-02`.|
| [x] | Pannes insérées, dont une qui chevauche deux mois | Etudiant 1| Fait | Panne moto 3 du `2026-10-28 08:00:00` au `2026-11-04 18:00:00` ; autres pannes : moto 2 du 10 au 12 novembre, moto 4 du 25 au 26 octobre.|

## 3. Saisie des tournées

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Formulaire de saisie : date et heure de début | | À faire | |
| [ ] | Formulaire de saisie : date et heure de fin | | À faire | |
| [ ] | Formulaire de saisie : montant de la recette (frais de livraison encaissés) | | À faire | |
| [ ] | Formulaire de saisie : montant du carburant | | À faire | |
| [ ] | Contrôle : un livreur ne change pas de moto en cours de tournée, et la fin est postérieure au début | | À faire | |

## 4. Requêtes : bénéfices et rentabilité

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | 1. Liste par jour des motos et du livreur correspondant | | À faire | |
| [ ] | 1.a Colonne « kilomètres effectués » | | À faire | |
| [ ] | 1.b Colonne « montant recette » | | À faire | |
| [ ] | 1.c Colonne « montant carburant » | | À faire | |
| [ ] | 2. Total du montant bénéfice par moto, avec bénéfice = recette − carburant | | À faire | |
| [ ] | 3. Total du montant bénéfice par jour | | À faire | |
| [ ] | 4. Tournées les plus rentables par jour | | À faire | |

Livrable : fichier `requetes.sql` contenant les requêtes numérotées comme dans le sujet.

## 5. Pannes et disponibilité

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Saisie d'une période de panne pour une moto | | À faire | |
| [ ] | 1. Motos disponibles à une date donnée (non en panne à cette date) | | À faire | |
| [ ] | 2. Taux de pannes par mois et par moto, en pourcentage (base : 25 jours de travail par mois) | | À faire | |
| [ ] | Cas testé : panne à cheval sur deux mois | | À faire | |
| [ ] | Résultats vérifiés à la main sur un exemple | | À faire | |

## 6. Salaire des livreurs

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Saisie du versement minimum par moto | | À faire | |
| [ ] | Versement du jour = total des recettes de la moto pour la journée | | À faire | |
| [ ] | Règle : 25 % du versement si versement ≥ minimum | | À faire | |
| [ ] | Règle : 8 % du versement si versement < minimum | | À faire | |
| [ ] | Pourcentages (25 % et 8 %) modifiables depuis l'application | | À faire | |
| [ ] | Affichage du salaire journalier de chaque livreur | | À faire | |
| [ ] | Vérification : après modification des pourcentages, les anciens salaires restent inchangés | | À faire | |

Indice de conception : conserver l'historique des paramètres avec une date d'application, ou enregistrer le pourcentage utilisé au moment du calcul.

## 7. Application web (Flight MVC)

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Routes définies et documentées | | À faire | |
| [ ] | Page liste journalière motos / livreurs (requête 1) | | À faire | |
| [ ] | Pages bénéfice par moto et bénéfice par jour (requêtes 2 et 3) | | À faire | |
| [ ] | Page des tournées les plus rentables par jour (requête 4) | | À faire | |
| [ ] | Pages pannes : saisie, motos disponibles, taux de pannes | | À faire | |
| [ ] | Page salaire journalier et page de paramétrage des pourcentages | | À faire | |
| [ ] | Navigation entre les pages (menu) | | À faire | |

## 8. Finalisation

| ✔ | Tâche | Qui | Statut | Remarque |
|---|---|---|---|---|
| [ ] | Application testée de bout en bout avec le jeu de données | | À faire | |
| [ ] | Dépôt propre : `create_tables.sql`, `insert_data.sql`, `requetes.sql`, schéma, `README.md` | | À faire | |
| [ ] | `README.md` : installation, identifiants de test, répartition du travail | | À faire | |
| [ ] | Dernier commit poussé avant l'heure limite | | À faire | |
| [ ] | Les deux membres du binôme sont capables d'expliquer toutes les requêtes | | À faire | |

---

## Journal de bord 

| Date | Travail réalisé | Difficultés rencontrées | Prochaine étape |
|---|---|---|---|
| | | | |
| | | | |
| | | | |


