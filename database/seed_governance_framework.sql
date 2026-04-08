-- ===================================================================
-- GOVERNANCE EVALUATION PLATFORM - COMPLETE DATA SEED
-- Run this in pgAdmin on database: governance_db
-- This will clear existing data and insert all 12 principles with practices and criteria
-- ===================================================================

-- Disable foreign key checks temporarily
SET session_replication_role = 'replica';

-- Clear existing data
TRUNCATE TABLE criteria CASCADE;
TRUNCATE TABLE practices CASCADE;
TRUNCATE TABLE principles CASCADE;

-- Re-enable foreign key checks
SET session_replication_role = 'origin';

-- ===================================================================
-- PRINCIPLE 1: Finalité
-- ===================================================================
INSERT INTO principles (principle_id, name, description, order_index, is_active, created_at) VALUES
(1, 'Finalité', 'PRINCIPE 1 — Finalité', 1, true, NOW());

INSERT INTO practices (practice_id, principle_id, name, description, order_index, is_active, created_at) VALUES
(1, 1, 'Bonne Pratique 1 : Afin de définir la finalité de l''organisme, il faut s''assurer que :', '', 1, true, NOW()),
(2, 1, 'Bonne Pratique 2 : Pour communiquer sur la finalité, il faut s''assurer que :', '', 2, true, NOW());

INSERT INTO criteria (criterion_id, practice_id, description, order_index, is_active, evidence_text, reference_text, created_at) VALUES
(1, 1, 'La mission de l''organisme soit définie', 1, true, 'Document constitutif (de création / statut ou tout autre document pertinent) / information documentée décrivant la mission', 'Texte de création', NOW()),
(2, 1, 'Les valeurs de l''organisme soient définies', 2, true, 'Code d''éthique / code de déontologie / information documentée décrivant les valeurs', 'Décret 2014-4030 du 3 octobre 2014', NOW()),
(3, 1, 'Les composants éthiques soient définis', 3, true, 'Code d''éthique / code de déontologie', 'Décret 2014-4030 du 3 octobre 2014', NOW()),
(4, 1, 'Les parties prenantes soient appréciées', 4, true, 'Documents d''analyse et d''appréciation des parties prenantes', 'Guide pratique des cellules de gouvernance', NOW()),
(5, 1, 'Une analyse interne et externe de l''organisme soit réalisée', 5, true, 'Document à jour définissant les capacités (positives et négatives) et les opportunités de l''organisme', '', NOW()),
(6, 1, 'Un processus d''identification des enjeux internes et externes soit mis en place', 6, true, 'Document à jour décrivant les enjeux (SWOT, PESTEL ou tout autre document pertinent…)', 'Guide pratique des cellules de gouvernance ; Circulaire n° 31 du 23 novembre 2023 relatif à l''élaboration du contrat programme ; Guide d''orientation pour l''élaboration des contrats programmes', NOW()),
(7, 1, 'Un engagement social soit pris', 7, true, 'Document décrivant les actions d''ordre social ; Rapport d''activité', 'Loi 2018-35 sur la responsabilité sociétale des entreprises', NOW()),
(8, 1, 'Un engagement pour réduire les impacts environnementaux soit pris', 8, true, 'Document décrivant les actions pour réduire les impacts environnementaux ; Documents (PV, Rapports…)', 'Loi 35-2018 sur la responsabilité sociétale des entreprises', NOW()),
(9, 2, 'La communication de la finalité avec les parties prenantes soit réalisée', 1, true, 'Site web, rapport d''activité, …', 'Loi organique d''accès à l''information', NOW()),
(10, 2, 'La revue de la finalité soit planifiée (réalisation éventuelle des actions correctives de la finalité)', 2, true, 'Plan des actions correctives', '', NOW());

-- ===================================================================
-- PRINCIPLE 2: Création de Valeur
-- ===================================================================
INSERT INTO principles (principle_id, name, description, order_index, is_active, created_at) VALUES
(2, 'Création de Valeur', 'PRINCIPE 2 — Création de Valeur', 2, true, NOW());

INSERT INTO practices (practice_id, principle_id, name, description, order_index, is_active, created_at) VALUES
(3, 2, 'Bonne Pratique 1 : Afin de définir la valeur, l''organisme doit s''assurer que :', '', 1, true, NOW()),
(4, 2, 'Bonne Pratique 2 : Les paramètres dans le cadre desquels les objectifs de création de valeur doivent être atteints garantissent que :', '', 2, true, NOW()),
(5, 2, 'Bonne Pratique 3 : Afin de fournir la valeur, il faut s''assurer que :', '', 3, true, NOW()),
(6, 2, 'Bonne Pratique 4 : Pour maintenir la valeur, il faut s''assurer que :', '', 4, true, NOW());

INSERT INTO criteria (criterion_id, practice_id, description, order_index, is_active, evidence_text, reference_text, created_at) VALUES
(11, 3, 'Les attentes des principales parties prenantes, les enjeux, les valeurs, et la finalité de l''organisme soient définies', 1, true, 'Information documentée tenant compte des attentes des principales parties prenantes, des enjeux, les valeurs, et la finalité de l''organisme', 'Voir aussi Finalité', NOW()),
(12, 3, 'Les valeurs tiennent compte des besoins et des attentes des parties prenantes (les employés, les citoyens/clients…)', 2, true, 'Code d''éthique / code de déontologie', 'Voir aussi Finalité', NOW()),
(13, 3, 'Les valeurs reflètent l''engagement de l''organisme par rapport à sa responsabilité sociétale et environnementale', 3, true, 'Le rapport RSE ou tout autre document qui présente les politiques et actions de l''organisme en matière de RSE', 'Voir aussi Finalité', NOW()),
(14, 3, 'Une communication multicanale soit mise à disposition', 4, true, 'Plan de communication mis à jour', 'ISO 37000:2021', NOW()),
(15, 4, 'Un équilibre entre l''atteinte des objectifs de création de valeur et les impacts potentiels soit établi', 1, true, 'Documents stratégiques, plan de développement, programmes annuels ou tout autre document pertinent', 'Loi des finances ; Projet annuel de performance ; Rapport annuel de performance', NOW()),
(16, 4, 'Les ressources financières, matérielles, informationnelles et humaines nécessaires à l''atteinte des objectifs de création de la valeur soient allouées', 2, true, 'Budget, rapports financiers, états financiers', '', NOW()),
(17, 4, 'Les interactions entre les ressources nécessaires soient identifiées et optimisées', 3, true, 'Budget, plans stratégiques', '', NOW()),
(18, 5, 'Les actions adéquates aux résultats non escomptés déjà identifiés soient effectuées de manière régulière', 1, true, 'Rapports, procès-verbaux', '', NOW()),
(19, 5, 'Les actions adéquates aux résultats non escomptés déjà identifiés soient évaluées en permanence', 2, true, 'Rapports, procès-verbaux', '', NOW()),
(20, 5, 'Les impacts de l''évolution du contexte soient identifiés, compris et surveillés et que des actions appropriées soient menées', 3, true, 'Analyse du contexte (SWOT, PESTEL, Porter, …)', 'Voir aussi Finalité', NOW()),
(21, 5, 'L''évaluation régulière de la performance de l''organisme (notamment la direction) par rapport aux objectifs de création de valeur soit effectuée', 4, true, 'Rapports, procès-verbaux', '', NOW()),
(22, 6, 'Les performances financières et opérationnelles de l''organisme soient surveillées en permanence', 1, true, 'Rapports financiers, budget', '', NOW()),
(23, 6, 'Les domaines où la valeur est créée ou perdue soient identifiés', 2, true, 'Plan de gestion des risques ou tout autre document pertinent', '', NOW()),
(24, 6, 'Les stratégies soient révisées suite aux changements', 3, true, 'Documents stratégiques, plan de développement, programmes annuels ou tout autre document pertinent', '', NOW());

-- ===================================================================
-- PRINCIPLE 3: Stratégie
-- ===================================================================
INSERT INTO principles (principle_id, name, description, order_index, is_active, created_at) VALUES
(3, 'Stratégie', 'PRINCIPE 3 — Stratégie', 3, true, NOW());

INSERT INTO practices (practice_id, principle_id, name, description, order_index, is_active, created_at) VALUES
(7, 3, 'Bonne Pratique 1 : Afin de définir les objectifs et des résultats stratégiques de l''organisme, il faut s''assurer que :', '', 1, true, NOW()),
(8, 3, 'Bonne Pratique 2 : Établir les politiques de gouvernance de l''organisme', '', 2, true, NOW()),
(9, 3, 'Bonne Pratique 3 : Afin de piloter la mise en œuvre de la stratégie de l''organisme par l''organe de la gouvernance, il faut s''assurer que :', '', 3, true, NOW());

INSERT INTO criteria (criterion_id, practice_id, description, order_index, is_active, evidence_text, reference_text, created_at) VALUES
(25, 7, 'La définition des objectifs et des résultats stratégiques soit effectuée par l''organe de gouvernance', 1, true, 'PV de réunion, décisions, notes émanant de l''organe de gouvernance, Plan stratégique, contrat-programme (entreprises publiques), contrat objectifs (établissements publics à caractère non administratif)', 'ISO 37000 ; ISO 9001 ; Loi n° 89-9 du 1er février 1989 ; Décret n°2002-2197 du 7 octobre 2002 ; IFAC: International good practice guidance: evaluating and improving governance in organisations (principle H)', NOW()),
(26, 7, 'Les objectifs et les résultats stratégiques soient alignés sur la finalité de l''organisme, et sur les objectifs de création de valeur', 2, true, 'Statuts, acte de constitution, plan stratégique (Vision, valeurs, missions), valeurs, PV de réunion de l''organe de gouvernance…', 'ISO 37000', NOW()),
(27, 7, 'Les objectifs et les résultats stratégiques soient assortis de délais', 3, true, 'Plan Stratégique', 'ISO 37000', NOW()),
(28, 7, 'Une analyse du contexte interne et externe soit réalisée', 4, true, 'Document d''analyse du contexte', 'ISO 37000 ; IFAC: International good practice guidance: evaluating and improving governance in organisations (principle G) ; ELOGE (L''efficience et l''efficacité 3.1) — voir Finalité', NOW()),
(29, 7, 'Une analyse des risques soit réalisée', 5, true, 'Document d''analyse de risques', 'ISO 37000 — voir Gouvernance des risques / Finalité', NOW()),
(30, 7, 'Des indicateurs de réalisation et de performance soient identifiés', 6, true, 'Indicateurs de mesure de performance, tableau de bord', 'Voir Surveillance', NOW()),
(31, 7, 'Des besoins en ressources soient identifiés', 7, true, 'Document Plan Stratégique, budget prévisionnel, plan d''action', 'ISO 37000 ; IFAC: International good practice guidance: evaluating and improving governance in organisations (principle J.3) / voir Création de valeur', NOW()),
(32, 7, 'Une analyse des parties prenantes (identification, classification, besoins…) soit réalisée', 8, true, 'Documents d''analyse des parties prenantes', 'ISO 37000 / voir Parties prenantes', NOW()),
(33, 8, 'La politique de gouvernance soit définie', 1, true, 'La politique de gouvernance', '', NOW()),
(34, 8, 'Les rôles concernant le processus stratégique soient définis', 2, true, 'Documents attribution des rôles (fiches de poste, organigramme nominatif…)', '', NOW()),
(35, 8, 'Un dispositif de reporting soit défini', 3, true, 'Procédures de reporting, Rapports, Décisions…', 'ISO 37000', NOW()),
(36, 8, 'Les règles de fonctionnement de l''organe de gouvernance soient définies', 4, true, 'Procédures ou code de fonctionnement, mode opératoire', 'IFAC: International good practice guidance: evaluating and improving governance in organisations (principle E)', NOW()),
(37, 8, 'La performance de l''organe de gouvernance soit mesurée et suivie', 5, true, 'Rapport de l''organe de gouvernance consacré à sa performance, son fonctionnement ; Des indicateurs, tableau de bord', 'ISO 37000 ; IFAC: International good practice guidance: evaluating and improving governance in organisations (principle G1, E.9)', NOW()),
(38, 8, 'La politique de gouvernance soit révisée et mise à jour régulièrement', 6, true, 'Indice de version des politiques de gouvernance', 'ISO 37000', NOW()),
(39, 8, 'Des processus de surveillance permettant de s''assurer que les politiques de gouvernance sont effectivement appliquées soient mis en place', 7, true, 'PV, rapports d''audits, enquêtes…', 'ISO 37000', NOW()),
(40, 9, 'La mise en œuvre du plan stratégique soit effectuée par l''organe de gouvernance', 1, true, 'Rapport de suivi de la mise en œuvre du Plan stratégique ; Indicateurs de mesure de l''atteinte des résultats stratégiques', 'IFAC: International good practice guidance: evaluating and improving governance in organisations (principle k.1) ; ELOGE (L''efficience et l''efficacité 3.3 ; 3.4)', NOW()),
(41, 9, 'Un mécanisme de pilotage du plan stratégique soit mis en place', 2, true, 'PV de réunion de l''organe de gouvernance, plan des activités', 'IFAC (sustainability framework 2.0) ; ELOGE (durabilité et orientation à LT, 9) ; ELOGE (L''obligation de rendre compte, 12.2)', NOW());

-- ===================================================================
-- PRINCIPLE 4: Surveillance
-- ===================================================================
INSERT INTO principles (principle_id, name, description, order_index, is_active, created_at) VALUES
(4, 'Surveillance', 'PRINCIPE 4 — Surveillance', 4, true, NOW());

INSERT INTO practices (practice_id, principle_id, name, description, order_index, is_active, created_at) VALUES
(10, 4, 'Bonne Pratique 1 : Afin de s''assurer que la surveillance effective est efficace, il faut que :', '', 1, true, NOW()),
(11, 4, 'Bonne Pratique 2 : Afin d''assurer la surveillance des performances de l''organisme, il faut que :', '', 2, true, NOW()),
(12, 4, 'Bonne Pratique 3 : Afin d''obtenir une assurance de la surveillance, il faut que :', '', 3, true, NOW());

INSERT INTO criteria (criterion_id, practice_id, description, order_index, is_active, evidence_text, reference_text, created_at) VALUES
(42, 10, 'Un processus de délégation des pouvoirs soit mis en place', 1, true, 'Décisions de délégation', 'Textes régissant l''organisation et le fonctionnement de l''organisation (statuts, textes de création)', NOW()),
(43, 10, 'Un processus de suivi de la gestion soit mis en place', 2, true, 'Rapports, indicateurs de performance, tableaux de bord, revues de direction, rapports selon la périodicité prévue', 'Contrats programme (voir Création de valeur et Stratégie)', NOW()),
(44, 10, 'Un système de contrôle interne effectif soit mis en place', 3, true, 'Organigramme, rapports d''audit, rapport de suivi des indicateurs, rapports CPA', 'Textes régissant l''organisation et le fonctionnement de l''organisation (statuts, textes de création)', NOW()),
(45, 10, 'Un processus d''amélioration soit mis en place', 4, true, 'Tableaux de suivi des recommandations des instances de contrôle, gestion des réclamations, plan d''action corrective', 'Textes régissant l''organisation et le fonctionnement de l''organisation (statuts, textes de création) — voir Redevabilité', NOW()),
(46, 11, 'Les valeurs soient établies', 1, true, 'Chartes, codes éthiques', 'Décret n° 2014-4030 du 3 octobre 2014, approuvant le code de conduite et de déontologie de l''agent public (voir Finalité)', NOW()),
(47, 11, 'La politique de gouvernance soit définie', 2, true, 'Politique de gouvernance', 'Décret gouvernemental n° 2016-1158 du 12 août 2016, portant création des cellules de gouvernance et fixant leurs attributions (voir Stratégie)', NOW()),
(48, 11, 'Un système de reporting soit défini', 3, true, 'Indicateurs de suivi de performances (KPIs)', 'Textes régissant le fonctionnement de l''organisation (voir Redevabilité)', NOW()),
(49, 11, 'Un système de management risque soit défini', 4, true, 'Documents de stratégie de gestion de risque (cartographie des risques…)', 'Textes régissant le fonctionnement de l''organisation (voir Gouvernance des risques)', NOW()),
(50, 11, 'Les critères de vérification de la conformité soient établis', 5, true, 'Décision, PV', '', NOW()),
(51, 11, 'L''identification et classement des parties prenantes soient établis', 6, true, 'Cartographie des Parties Prenantes, documents attestant la prise en compte de leurs intérêts', 'RNG paragraphe 2.1.2a (voir Finalité, Création de valeurs, Stratégie, Dialogue avec les parties prenantes)', NOW()),
(52, 11, 'Les états financiers soient arrêtés', 7, true, 'Documents des états financiers, PVs des organes de gouvernances, JORT', 'Textes régissant le fonctionnement de l''organisation', NOW()),
(53, 11, 'Des indicateurs financiers soient définis', 8, true, 'Documents financiers, rapports, tableaux de bord', 'Textes régissant le fonctionnement de l''organisation', NOW()),
(54, 11, 'Rôles, responsabilités, autorités soient attribués', 9, true, 'Manuels de procédures, grille de compétence, fiches de poste', 'Textes régissant le fonctionnement de l''organisation (voir Stratégie, Création de valeur, Redevabilité)', NOW()),
(55, 12, 'Les organes d''assurance de la surveillance soient constitués', 1, true, 'Comité d''audit, conseil de l''entreprise / d''administration…', 'Textes régissant le fonctionnement de l''organisation', NOW()),
(56, 12, 'Les organes d''assurance de la surveillance soient indépendants de leurs rattachements', 2, true, 'Charte d''audit', 'Norme de l''audit interne', NOW());

-- ===================================================================
-- PRINCIPLE 5: Redevabilité
-- ===================================================================
INSERT INTO principles (principle_id, name, description, order_index, is_active, created_at) VALUES
(5, 'Redevabilité', 'PRINCIPE 5 — Redevabilité', 5, true, NOW());

INSERT INTO practices (practice_id, principle_id, name, description, order_index, is_active, created_at) VALUES
(13, 5, 'Bonne Pratique 1 : Afin que la redevabilité soit assumée, il faut que :', '', 1, true, NOW()),
(14, 5, 'Bonne Pratique 2 : Afin de s''assurer que la communication sur le processus de redevabilité est effectuée, il faut que :', '', 2, true, NOW()),
(15, 5, 'Bonne Pratique 3 : Afin de s''assurer que la demande des comptes est réalisée, il faut que :', '', 3, true, NOW());

INSERT INTO criteria (criterion_id, practice_id, description, order_index, is_active, evidence_text, reference_text, created_at) VALUES
(57, 13, 'Les informations concernant la finalité de l''organisme soient décrites', 1, true, 'Document constitutif (de création / statut ou tout autre document pertinent) / information documentée décrivant la mission', 'Texte de création (voir Finalité)', NOW()),
(58, 13, 'Le modèle de création de valeur soit décrit', 2, true, 'Documents stratégiques, plan de développement, programmes annuels ou tout autre document pertinent', 'Voir Création de valeur', NOW()),
(59, 13, 'La stratégie de l''organisme soit décrite', 3, true, 'PV de réunion, décisions, notes émanant de l''organe de gouvernance, Plan stratégique, contrat-programme (entreprises publiques), contrat objectifs (établissements publics à caractère non administratif)', 'Voir Stratégie', NOW()),
(60, 13, 'Un processus de reporting concernant l''activité et la performance soit mis en place', 4, true, 'Rapport stratégique ; tableaux de bord de suivi de la performance ; rapport du budget par objectif ; rapports des organes de contrôle interne et externe', 'Loi organique n°15-2019 relative à la loi organique du budget ; statut de l''organisme ; manuel de procédures administratif et financier', NOW()),
(61, 13, 'Un dispositif de mesure d''impact des activités sur l''environnement social soit mis en place', 5, true, 'Rapports sur la responsabilité sociétale de l''organisme', 'Loi relative à la responsabilité sociétale des organismes ; norme ISO 26000 fixant les lignes directrices relatives à la responsabilité sociétale', NOW()),
(62, 13, 'Un dispositif de mesure d''impact des activités sur l''environnement naturel soit mis en place', 6, true, 'Rapports sur l''impact des activités de l''organisme sur l''environnement naturel', 'Textes juridiques relatifs à la création de l''organisme ; Décret n°1158-2016 relatif à la création des cellules de gouvernance et fixant leurs prérogatives ; Norme ISO82 : lignes directrices pour la prise en compte du développement durable', NOW()),
(63, 14, 'Des mécanismes de reporting qui tiennent compte des attentes des parties prenantes soient mis en place', 1, true, 'Rapport annuel d''activité ; Rapports d''évaluation ; les rapports et les enquêtes de la société civile et des organismes internationaux ; Rapports d''audit et de contrôle ; Les procès-verbaux ; Sites Web et pages sur les réseaux sociaux', 'Loi N°2017-54 du 24 juillet 2017 portant création du conseil national du dialogue social et fixant ses attributions ; Loi organique n°2018-29 du 9 mai 2018 relative au code des collectivités locales ; Décret gouvernemental n°2018-328 relatif à l''organisation des consultations publiques ; Décret gouvernemental n°2018-1067 du 25 décembre 2018 complétant le décret n°93-982 du 3 mai 1993, fixant le cadre général de la relation entre l''administration et ses usagers (voir Dialogue avec les parties prenantes)', NOW()),
(64, 14, 'Des canaux de communication et de rétroaction soient mis en place', 2, true, 'Plan de communication ; plan de plaidoyer ; réseaux sociaux ; forums, workshops ; séminaires ; visites sur terrains ; les médias ; les enquêtes avec les citoyens et la société civile', 'Décret gouvernemental n°2019-1242 du 19 décembre 2019 relatif au système de communication et d''interactivité avec le citoyen ; Décret gouvernemental n°2019-401 du 6 mai 2019, fixant les conditions et les procédures de la mise en œuvre des mécanismes de la démocratie participative cités dans le code des collectivités locales ; Circulaire n°31 datée du 30 octobre 2014 relative à l''adoption d''un processus participatif dans l''élaboration des textes législatifs', NOW()),
(65, 14, 'Des dispositifs au signalement des dysfonctionnements soient mis à la disposition des Parties Prenantes', 3, true, 'Espace citoyen en ligne ; numéro vert ; plateforme dédiée aux signalements (e-people…) ; bureau de relation avec les citoyens', 'Décret gouvernemental n° 2019-1242 du 19 décembre 2019 relatif au système de communication et d''interactivité en ligne ; Décret n° 93-1549 du 26 juillet 1993, portant création des bureaux des relations avec le citoyen', NOW()),
(66, 14, 'Les informations rapportées soient diffusées', 4, true, 'Plateforme de partage des données (open data) ; dispositifs relatifs à l''accès à l''information ; plateforme open gov', 'Loi organique n° 2016-22 du 24 mars 2016, relative au droit d''accès à l''information ; Décret n°2021-3 du 6 janvier 2021 relatif aux données publiques ouvertes', NOW()),
(67, 14, 'Les informations rapportées soient diffusées dans les délais', 5, true, 'Plateforme de partage des données (open data) ; dispositifs relatifs à l''accès à l''information ; plateforme open gov', 'Loi organique n° 2016-22 du 24 mars 2016, relative au droit d''accès à l''information ; Décret n°2021-3 du 6 janvier 2021 relatif aux données publiques ouvertes', NOW()),
(68, 15, 'Un dispositif d''évaluation des performances soit défini', 1, true, 'Rapports d''audit internes ; Rapports d''audits externes (CAC, corps de contrôles : Cour des comptes, CGF, CGSP, CGDE…) ; Rapports de suivi des recommandations des rapports d''audit et de contrôle ; Plan stratégique ; Rapports des organisations de la société civile', 'Textes juridiques relatifs à l''organisation des organes de contrôle externe (les instances supérieures de contrôle, les inspections, les contrôleurs d''État, les contrôleurs de dépense…) ; le décret relatif à la création des cellules de gouvernance ; le texte juridique relatif à la cour des comptes ; les textes relatifs à l''organisation administrative et financière des organisations (voir Création de valeur et Stratégie)', NOW()),
(69, 15, 'Un processus d''amélioration soit établi', 2, true, 'Système de surveillance, de veille', 'Textes juridiques relatifs à l''organisation des organes de contrôle externe (les instances supérieures de contrôle, les inspections, les contrôleurs d''État, les contrôleurs de dépense…)', NOW()),
(70, 15, 'Un processus d''amélioration soit mis en œuvre', 3, true, 'Plan d''action corrective', 'Textes juridiques relatifs à l''organisation des organes de contrôle externe (les instances supérieures de contrôle, les inspections, les contrôleurs d''État, les contrôleurs de dépense…)', NOW()),
(71, 15, 'Les rôles, responsabilités et autorités soient attribués', 4, true, 'Fiches de poste, fiche de fonction', 'Décret sur le statut et l''organigramme, loi cadre (voir Finalité)', NOW());

-- ===================================================================
-- PRINCIPLE 6: Dialogue avec les Parties Prenantes
-- ===================================================================
INSERT INTO principles (principle_id, name, description, order_index, is_active, created_at) VALUES
(6, 'Dialogue avec les Parties Prenantes', 'PRINCIPE 6 — Dialogue avec les Parties Prenantes', 6, true, NOW());

INSERT INTO practices (practice_id, principle_id, name, description, order_index, is_active, created_at) VALUES
(16, 6, 'Bonne Pratique 1 : Afin d''identifier et classer les parties par type, il faut :', '', 1, true, NOW()),
(17, 6, 'Bonne Pratique 2 : Afin d''identifier les attentes de toutes les parties par type, il faut :', '', 2, true, NOW()),
(18, 6, 'Bonne Pratique 3 : Afin de dialoguer, échanger et communiquer avec les différentes Parties Prenantes, il faut :', '', 3, true, NOW()),
(19, 6, 'Bonne Pratique 4 : Afin d''évaluer régulièrement l''efficacité du dialogue et la communication avec les parties prenantes, il faut que :', '', 4, true, NOW());

INSERT INTO criteria (criterion_id, practice_id, description, order_index, is_active, evidence_text, reference_text, created_at) VALUES
(72, 16, 'Toutes les personnes et tous les groupes susceptibles d''avoir un impact sur l''organisme ou être impactés par l''activité de l''organisme soient identifiés', 1, true, 'Liste des parties prenantes par type et par catégorie (notamment la prise en considération de l''aspect genre)', 'Décret gouvernemental n° 2019-401 du 6 mai 2019 fixant les conditions et les procédures de la mise en œuvre des mécanismes de la démocratie participative ; Décret gouvernemental n° 2018-1067 du 25 décembre 2018, complétant le décret n° 93-982 du 3 mai 1993, fixant le cadre général de la relation entre l''administration et ses usagers ; Réglementation sur la participation citoyenne ; RNG paragraphe 2.1.2 ; Guide pratique des cellules de bonne gouvernance ; Portail e-participation ; Décret 328-2018 relatif à l''organisation des consultations publiques ; Décret gouvernemental n° 2019-1242 du 19 décembre 2019 relatif au système de communication et d''interactivité en ligne avec le citoyen ; Circulaire n° 12 datée du 21 mai 2011 relative à la participation des usagers de l''administration dans l''évaluation des services publics ; Circulaire n° 13 datée du 23 mai 2011 relative à la mise en œuvre de l''approche participative dans le rapprochement des services prioritaires ; Circulaire n° 14 datée du 27 mai 2011 relative à la qualité de la réglementation ; Circulaire n° 31 datée du 30 octobre 2014 relative à l''adoption d''un processus participatif dans l''élaboration des textes législatifs', NOW()),
(73, 16, 'Les Parties Prenantes soient hiérarchisées et classées selon leur pertinence (voir les autres principes)', 2, true, 'Cartographie des Parties Prenantes', '', NOW()),
(74, 17, 'Les questions qui intéressent les parties prenantes soient déterminées', 1, true, 'Cartographie des attentes / intérêts des parties prenantes ; Enquêtes concernant les attentes ; PVs de Réunions', '', NOW()),
(75, 17, 'Les interactions entre les différents groupes et la manière dont ces interactions peuvent aider ou nuire aux intérêts de l''organisme soient identifiées', 2, true, 'Une information documentée qui définit les interactions entre les différents groupes des parties prenantes et leurs conséquences', '', NOW()),
(76, 17, 'Les risques, les problèmes ou les malentendus qui pourraient perturber le fonctionnement de l''organisme soient identifiés', 3, true, 'Documents, PVs, réclamations…', '', NOW()),
(77, 18, 'Un processus du dialogue avec les parties prenantes soit conçu', 1, true, 'Document qui définit les activités, fiche processus dialogue', '', NOW()),
(78, 18, 'Des espaces de dialogue propices soient créés', 2, true, 'Espace physique, espaces virtuels', '', NOW()),
(79, 18, 'Les parties prenantes soient impliquées dans une approche stratégique', 3, true, 'PVs d''élaboration des plans stratégiques', '', NOW()),
(80, 18, 'Les bonnes pratiques de gouvernance soient diffusées aux différentes Parties Prenantes', 4, true, 'Les supports de diffusion (papier, virtuel, oral…)', '', NOW()),
(81, 18, 'Les représentants des parties prenantes soient intégrés dans les instances de gouvernance (CA par ex.)', 5, true, 'Composition de l''instance de gouvernance', '', NOW()),
(82, 18, 'Des comités des parties prenantes soient créés', 6, true, 'Document de création des comités des parties prenantes', '', NOW()),
(83, 19, 'Un processus de prise en compte des préoccupations et des commentaires des Parties Prenantes soit formalisé', 1, true, 'Listes des commentaires et réponses ; Enquêtes de satisfactions / d''opinions ; Débat public ; Référendum ; Sondage ; Mécanismes de règlement des griefs ; Mécanismes de réception, de traitement et de suivi des requêtes des Parties Prenantes', '', NOW()),
(84, 19, 'L''approche du « reporting intégré » soit adoptée (Integrated Reporting) dans la réalisation du rapport annuel', 2, true, 'Rapports', '', NOW()),
(85, 19, 'L''accès à l''information aux parties prenantes et la publication de manière volontaire et proactive des informations qui les intéressent soient assurés', 3, true, 'Décision de nomination de responsable accès à l''information et son suppléant ; Rapports périodiques sur la gestion de l''accès à l''information ; Supports physiques et virtuels', 'Loi organique n° 2016-22 du 24 mars 2016 relative au droit d''accès à l''information ; Décret gouvernemental n° 2021-3 du 6 janvier 2021, relatif aux données publiques ouvertes', NOW());

-- ===================================================================
-- PRINCIPLE 7: Leadership
-- ===================================================================
INSERT INTO principles (principle_id, name, description, order_index, is_active, created_at) VALUES
(7, 'Leadership', 'PRINCIPE 7 — Leadership', 7, true, NOW());

INSERT INTO practices (practice_id, principle_id, name, description, order_index, is_active, created_at) VALUES
(20, 7, 'Bonne Pratique 1 : Afin de faire preuve d''un leadership authentique, il faut vérifier que :', '', 1, true, NOW()),
(21, 7, 'Bonne Pratique 2 : Afin d''agir comme modèle et démontrer un engagement envers les valeurs de l''organisme par les membres de l''organe de gouvernance, il faut que :', '', 2, true, NOW()),
(22, 7, 'Bonne Pratique 3 : Afin d''assurer un leadership éthique, il faut vérifier que :', '', 3, true, NOW()),
(23, 7, 'Bonne Pratique 4 : Afin de résoudre les dilemmes, il faut s''assurer que :', '', 4, true, NOW());

INSERT INTO criteria (criterion_id, practice_id, description, order_index, is_active, evidence_text, reference_text, created_at) VALUES
(86, 20, 'Les règles de fonctionnement de l''organe de gouvernance soient définies', 1, true, 'La charte ou les statuts ou le règlement intérieur de l''organe de gouvernance ; les PV de réunion de l''organe de gouvernance (donnant une idée sur sa composition, fréquence des réunions, rôles et responsabilités des membres, processus de prise de décision, communication et transparence, etc.)', '', NOW()),
(87, 20, 'Les valeurs et les objectifs de performance de l''organisme soient définis', 2, true, 'Objectifs de performance (Plan stratégique, Plans opérationnels) ; Valeurs (Code de conduite) — voir Création de valeur / voir Stratégie', '', NOW()),
(88, 20, 'Les attentes vis-à-vis des parties prenantes soient définies', 3, true, 'Politiques et procédures spécifiques à la gestion des parties prenantes (voir Dialogue avec les parties prenantes)', '', NOW()),
(89, 20, 'Les processus de suivi et d''évaluation de l''atteinte des attentes de l''organe de gouvernance soient mis en place', 4, true, 'Tableaux de bord, rapport de suivi et d''évaluation de la performance / interviews ou analyses de documents permettant de suivre des aspects tels que la satisfaction, la communication, la collaboration des parties prenantes', '', NOW()),
(90, 20, 'Les processus de suivi et d''évaluation de l''atteinte des attentes des Parties Prenantes soient mis en place', 5, true, 'Interviews ou analyses de documents permettant de suivre des aspects tels que la satisfaction, la communication, la collaboration des parties prenantes', '', NOW()),
(91, 21, 'Une communication claire et régulière sur les valeurs de l''organisme à l''ensemble du personnel soit assurée par l''organe de gouvernance', 1, true, 'Messagerie interne, notes internes, PV de réunions, newsletter, plan de communication dédié aux valeurs, atelier de travail, séminaires, etc. (voir Finalité)', '', NOW()),
(92, 21, 'Un code d''éthique soit signé par les membres de l''organe de gouvernance', 2, true, 'Code d''éthique signé', '', NOW()),
(93, 21, 'Les comportements et les réalisations qui illustrent les valeurs de l''organisme soient encouragés', 3, true, 'Différentes formes de reconnaissance', '', NOW()),
(94, 21, 'Des programmes de formation pour aider le personnel à comprendre et à mettre en pratique les valeurs de l''organisme soient mis en place', 4, true, 'Programmes de formation', '', NOW()),
(95, 22, 'Les valeurs soient prises en compte dans les décisions', 1, true, 'Décisions', '', NOW()),
(96, 22, 'Une cellule de veille soit mise en place pour surveiller le respect des valeurs de l''organisme', 2, true, 'Rapport, document de création de la cellule', '', NOW()),
(97, 22, 'Des mesures soient mises en place en cas de non-respect des valeurs de l''organisme', 3, true, 'Document des mesures de non-respect des valeurs', '', NOW()),
(98, 23, 'Les décisions soient prises sur la base d''une analyse des scénarios possibles', 1, true, 'Document d''analyse des décisions possibles', '', NOW()),
(99, 23, 'Les décisions et les conséquences soient communiquées', 2, true, 'Documentation prouvant la communication d''une décision relative à un dilemme et le processus de sa résolution', '', NOW()),
(100, 23, 'Un dispositif de dialogue et de résolution constructive des conflits soit mis en place', 3, true, 'Procédures pour la gestion des conflits', '', NOW());

-- ===================================================================
-- PRINCIPLE 8: Données et Décisions
-- ===================================================================
INSERT INTO principles (principle_id, name, description, order_index, is_active, created_at) VALUES
(8, 'Données et Décisions', 'PRINCIPE 8 — Données et Décisions', 8, true, NOW());

INSERT INTO practices (practice_id, principle_id, name, description, order_index, is_active, created_at) VALUES
(24, 8, 'Bonne Pratique 1 : Afin de garantir un processus efficace de prise de décision au sein de l''organe de gouvernance, il faut que :', '', 1, true, NOW()),
(25, 8, 'Bonne Pratique 2 : Afin de vérifier la reconnaissance des données comme ressource stratégique, il faut s''assurer que :', '', 2, true, NOW()),
(26, 8, 'Bonne Pratique 3 : Afin de s''assurer de l''utilisation responsable des données, il faut vérifier que :', '', 3, true, NOW()),
(27, 8, 'Bonne Pratique 4 : Afin de s''assurer que le processus de prise de décision au sein de l''organisme soit efficace, il faut que :', '', 4, true, NOW());

INSERT INTO criteria (criterion_id, practice_id, description, order_index, is_active, evidence_text, reference_text, created_at) VALUES
(101, 24, 'Un équilibre entre la prise de décision et le fait que chaque membre ait la possibilité d''exprimer son avis en toute indépendance soit maintenu', 1, true, 'PVs de l''organe de gouvernance', 'Statut, ISO 37000', NOW()),
(102, 24, 'Un engagement à soutenir la décision collective, à la documenter clairement et à y donner suite soit assuré', 2, true, 'Document, charte…', '', NOW()),
(103, 24, 'Les liens d''intérêts lors de la prise de décision soient traités avec soins', 3, true, 'PVs', '', NOW()),
(104, 24, 'La dynamique de l''organe de gouvernance, y compris la dépendance excessive à l''égard d''un membre pour la prise de décision, soit considérée', 4, true, 'Conflits, réclamations…', '', NOW()),
(105, 25, 'L''utilisation des données soit comprise par toutes les parties prenantes', 1, true, 'Politique de traitement, de gestion et de protection des données ; Accès à l''information (site web)', 'Loi organique n° 2016-22 du 24 mars 2016, relative au droit d''accès à l''information ; Loi organique n° 63-2004 du 27 juillet 2004, portant sur la protection des données', NOW()),
(106, 25, 'Les outils, les technologies et les moyens appropriés soient mis en place pour le traitement des données', 2, true, 'Moyens, logiciels…', '', NOW()),
(107, 25, 'Un dispositif d''intégrité et fiabilité des données soit mis en place', 3, true, 'Document de politique gestion de la qualité des données', 'Loi organique n° 2016-22 du 24 mars 2016, relative au droit d''accès à l''information ; Loi organique n° 63-2004 du 27 juillet 2004, portant sur la protection des données', NOW()),
(108, 26, 'Un processus de l''utilisation éthique des données soit mis en place', 1, true, 'Politique de gestion et traitement des données', 'Code éthique ou de déontologie', NOW()),
(109, 26, 'Un système de management de la sécurité de l''information, de la protection des données et de la sécurisation des documents soit mis en place', 2, true, 'Système de management de la sécurité de l''information', 'Loi n° 5-2004 du 3 février 2004, relative à la sécurité informatique ; Loi organique n° 63-2004 du 27 juillet 2004, portant sur la protection des données à caractère personnel ; Loi n° 99-89 du 2 août 1999 (Articles : 199 bis et 199 ter), modifiant et complétant certaines dispositions du code pénal relative à la Cybercriminalité', NOW()),
(110, 26, 'Des procédures de conformité de conservation des données selon la réglementation en vigueur soient mises en place', 3, true, 'Procédure de conservation des données', 'Loi organique n° 63-2004 du 27 juillet 2004, portant sur la protection des données à caractère personnel', NOW()),
(111, 26, 'Un dispositif pour garantir que les droits, obligations et contraintes des ensembles de données soit adopté', 4, true, 'Procédure de gestion et traitement des données', 'Loi n° 5-2004 du 3 février 2004, relative à la sécurité informatique ; Loi organique n° 63-2004 du 27 juillet 2004, portant sur la protection des données à caractère personnel', NOW()),
(112, 27, 'Un processus de délégation soit mis en place', 1, true, 'PVs, notes, décision de délégation…', 'Article 32 de la constitution tunisienne ; Loi organique n° 2016-22 du 24 mars 2016, relative au droit d''accès à l''information', NOW()),
(113, 27, 'L''adéquation entre l''autorité et le niveau de responsabilités associé aux décisions prises soit vérifiée', 2, true, 'Fiche de poste, organigramme nominatif…', 'Textes d''organisation de la structure', NOW()),
(114, 27, 'Le suivi et l''atténuation potentielle des décisions erronées soient suffisants pour garantir la conformité aux exigences de l''organisme', 3, true, 'Procédure de suivi et d''atténuation des décisions erronées', 'Article 32 de la constitution tunisienne ; Loi organique n° 2016-22 du 24 mars 2016, relative au droit d''accès à l''information', NOW());

-- ===================================================================
-- PRINCIPLE 9: Gouvernance du Risque
-- ===================================================================
INSERT INTO principles (principle_id, name, description, order_index, is_active, created_at) VALUES
(9, 'Gouvernance du Risque', 'PRINCIPE 9 — Gouvernance du Risque', 9, true, NOW());

INSERT INTO practices (practice_id, principle_id, name, description, order_index, is_active, created_at) VALUES
(28, 9, 'Bonne Pratique 1 : Établir un cadre de gestion des risques — Afin de vérifier qu''un cadre de management des risques est établi, il faut s''assurer que :', '', 1, true, NOW()),
(29, 9, 'Bonne Pratique 2 : Intégration de la gestion des risques', '', 2, true, NOW()),
(30, 9, 'Bonne Pratique 3 : Assurer une gestion efficace des risques — Pour assurer une gestion efficace des risques, il faut vérifier que :', '', 3, true, NOW()),
(31, 9, 'Bonne Pratique 4 : Surveiller et communiquer sur les résultats du processus de gestion des risques — Pour surveiller et communiquer sur les risques, il faut vérifier que :', '', 4, true, NOW());

INSERT INTO criteria (criterion_id, practice_id, description, order_index, is_active, evidence_text, reference_text, created_at) VALUES
(115, 28, 'Un processus de gestion des risques soit mis en place', 1, true, 'Fiche processus', 'ISO 31000:2018, Management du risque — Principes et lignes directrices ; ISO 37000: Gouvernance des organismes — Recommandations', NOW()),
(116, 28, 'Des sessions de formation sur la gestion des risques soient assurées', 2, true, 'Plan de formation', '', NOW()),
(117, 29, 'La gestion des risques soit intégrée dans toutes les activités et les fonctions', 1, true, 'Procédures ; Cartographies des risques par activité ; Plans (stratégique, opérationnel…)', '', NOW()),
(118, 30, 'Un processus d''identification précoce des risques pour identifier les menaces potentielles soit mis en place', 1, true, 'Fiche descriptive du Processus', '', NOW()),
(119, 30, 'Un dispositif de traitement des risques en cohérence avec la politique de gouvernance de l''organisme soit mis en place', 2, true, 'Plan de Traitement des risques', '', NOW()),
(120, 30, 'Des ressources humaines soient déployées', 3, true, 'Fiche de poste ; Décision d''affectation ; Loi cadre', '', NOW()),
(121, 30, 'Des ressources financières soient allouées', 4, true, 'Budget', '', NOW()),
(122, 30, 'Les parties prenantes soient impliquées dans le processus d''évaluation des risques', 5, true, 'PV de réunions ; Ateliers', '', NOW()),
(123, 30, 'Les risques résiduels soient évalués', 6, true, 'Fiche ou rapport d''évaluation des risques', '', NOW()),
(124, 31, 'Le processus d''évaluation des risques soit revu régulièrement', 1, true, 'Revue de processus de gestion des risques', '', NOW()),
(125, 31, 'Un mécanisme de communication sur les risques aux parties prenantes intervenant dans les processus de réalisation des activités soit mis en place', 2, true, 'Rapport sur les risques', '', NOW());

-- ===================================================================
-- PRINCIPLE 10: Responsabilité Sociétale
-- ===================================================================
INSERT INTO principles (principle_id, name, description, order_index, is_active, created_at) VALUES
(10, 'Responsabilité Sociétale', 'PRINCIPE 10 — Responsabilité Sociétale', 10, true, NOW());

INSERT INTO practices (practice_id, principle_id, name, description, order_index, is_active, created_at) VALUES
(32, 10, 'Bonne Pratique 1 : Instaurer un dialogue avec les PP pour comprendre leurs attentes et objectifs', '', 1, true, NOW()),
(33, 10, 'Bonne Pratique 2 : Adapter les objectifs et les valeurs de l''organisme aux attentes des PP', '', 2, true, NOW()),
(34, 10, 'Bonne Pratique 3 : Intégrer les valeurs et éthiques orientés PP', '', 3, true, NOW()),
(35, 10, 'Bonne Pratique 4 : Intégrer les attentes des PP dans les activités de pilotage et de réalisation', '', 4, true, NOW()),
(36, 10, 'Bonne Pratique 5 : Prise en considération des attentes des PP dans la définition des attributions', '', 5, true, NOW()),
(37, 10, 'Bonne Pratique 6 : Mesurer les performances par rapport aux objectifs liés aux comportements socialement responsables', '', 6, true, NOW()),
(38, 10, 'Bonne Pratique 7 : Mesures de performances', '', 7, true, NOW());

INSERT INTO criteria (criterion_id, practice_id, description, order_index, is_active, evidence_text, reference_text, created_at) VALUES
(126, 32, 'Un dispositif de communication active soit mis en place', 1, true, 'Plan de communication, PVs, plateforme, site web, réseaux sociaux, communiqués…', 'ISO 37000 — ISO 26000', NOW()),
(127, 33, 'Objectifs RS inscrits dans la politique de gouvernance de l''organisme', 1, true, 'Politique de gouvernance des organismes', '', NOW()),
(128, 34, 'Des valeurs et éthiques orientés PP soient intégrés dans les valeurs et les documents éthiques de l''organisme', 1, true, 'Document éthique — valeurs', '', NOW()),
(129, 35, 'Une organisation administrative soit adaptée à la RS', 1, true, 'Organigramme renfermant une structure fonctionnelle dédiée à la participation citoyenne', '', NOW()),
(130, 36, 'Les attentes des PP soient prises en considération dans la définition des attributions', 1, true, 'Manuel de procédures, fiches de poste…', '', NOW()),
(131, 37, 'Des indicateurs de mesure de suivi et d''évaluation soient mis en place conformément aux attentes des PP', 1, true, 'Rapport d''évaluation, de suivi ; Fiche d''évaluation', '', NOW()),
(132, 38, 'Des mesures de performances par rapport aux objectifs liés aux comportements socialement responsables soient établies', 1, true, '', '', NOW());

-- ===================================================================
-- PRINCIPLE 11: Viabilité et Pérennité de la Performance
-- ===================================================================
INSERT INTO principles (principle_id, name, description, order_index, is_active, created_at) VALUES
(11, 'Viabilité et Pérennité de la Performance', 'PRINCIPE 11 — Viabilité et Pérennité de la Performance', 11, true, NOW());

INSERT INTO practices (practice_id, principle_id, name, description, order_index, is_active, created_at) VALUES
(39, 11, 'Bonne Pratique 1 : Avoir une vue complète et intégrée du fonctionnement de l''organisation — Pour avoir une vue complète et intégrée du fonctionnement de l''organisme, il faut s''assurer que :', '', 1, true, NOW()),
(40, 11, 'Bonne Pratique 2 : Analyse de l''environnement externe', '', 2, true, NOW()),
(41, 11, 'Bonne Pratique 3 : Assurer la durabilité de l''organisme dans le temps — Pour s''assurer de la durabilité de l''organisme dans le temps, il faut vérifier :', '', 3, true, NOW());

INSERT INTO criteria (criterion_id, practice_id, description, order_index, is_active, evidence_text, reference_text, created_at) VALUES
(133, 39, 'La performance et les attentes des PP soient identifiées', 1, true, 'Document Attentes des PP ; Les indicateurs de performances ; Stratégie', 'ISO 37000', NOW()),
(134, 39, 'Les ressources clés de l''organisme soient identifiées', 2, true, 'Contrat programme approuvé, budget approuvé', '', NOW()),
(135, 39, 'Un système de contrôle interne soit mis en place', 3, true, 'Les rapports de contrôle interne', '', NOW()),
(136, 40, 'Les PP externes soient identifiées', 1, true, 'Cartographie des PP', '', NOW()),
(137, 40, 'Un dispositif de veille stratégique soit mis en place', 2, true, 'Contrats de veille ; Décision de nomination d''un responsable de veille', '', NOW()),
(138, 40, 'L''analyse stratégique soit actualisée', 3, true, 'Document d''analyse stratégique', '', NOW()),
(139, 41, 'Un audit stratégique soit réalisé périodiquement', 1, true, 'Rapport d''audit stratégique', '', NOW()),
(140, 41, 'Un audit environnemental et RSE soit réalisé périodiquement', 2, true, 'Rapport d''audit environnemental', '', NOW());

-- ===================================================================
-- PRINCIPLE 12: Maîtrise de la Corruption
-- ===================================================================
INSERT INTO principles (principle_id, name, description, order_index, is_active, created_at) VALUES
(12, 'Maîtrise de la Corruption', 'PRINCIPE 12 — Maîtrise de la Corruption', 12, true, NOW());

INSERT INTO practices (practice_id, principle_id, name, description, order_index, is_active, created_at) VALUES
(42, 12, 'Bonne Pratique 1 : Code d''éthique', '', 1, true, NOW()),
(43, 12, 'Bonne Pratique 2 : Gestion des conflits d''intérêts', '', 2, true, NOW()),
(44, 12, 'Bonne Pratique 3 : Gestion des requêtes et des signalements', '', 3, true, NOW()),
(45, 12, 'Bonne Pratique 4 : Népotisme dans les recrutements', '', 4, true, NOW()),
(46, 12, 'Bonne Pratique 5 : Corruption liée aux achats', '', 5, true, NOW());

INSERT INTO criteria (criterion_id, practice_id, description, order_index, is_active, evidence_text, reference_text, created_at) VALUES
(141, 42, 'Un code d''éthique soit élaboré', 1, true, 'Code ou charte d''éthique', 'Décret 4030 ; Code d''éthique de l''agent public ; Codes d''éthiques sectoriels', NOW()),
(142, 42, 'Le personnel de l''organisme soit sensibilisé sur le code d''éthique', 2, true, 'Plan de sensibilisation ; État de présence aux séances de sensibilisation', '', NOW()),
(143, 42, 'Le code d''éthique soit signé par tous les membres de l''organisme', 3, true, 'Registre des signataires ayant reçu le code', '', NOW()),
(144, 42, 'Le code d''éthique soit révisé périodiquement', 4, true, 'Indice et date de révision', '', NOW()),
(145, 42, 'Le suivi, le respect du code et sanctions éventuelles soient assurés', 5, true, 'Rapport périodique', '', NOW()),
(146, 43, 'Un processus de déclaration et de vérification des biens et intérêts soit défini', 1, true, 'Registre des personnes ayant l''obligation de déclarer leurs patrimoine et intérêt ; Fiche descriptive du processus (objectif, activités, informations documentées…)', 'Loi n°2018-46 du 1er Août 2018 relative à la déclaration du patrimoine et des intérêts, et de la lutte contre l''enrichissement illégal et le conflit d''intérêt ; Loi organique 10 de 2017 sur la dénonciation et la protection des dénonciateurs ; Décret 1039 de 2014 ; Guide pratique des cellules de Gouvernance', NOW()),
(147, 43, 'La mise à jour des déclarations des biens et intérêts soit assurée', 2, true, 'Périodicité et plan de mise à jour ; Calendrier de réalisation des mises à jour ; Registre des personnes ayant l''obligation de déclarer leurs patrimoine et intérêt', '', NOW()),
(148, 43, 'La vérification des biens et intérêts soit assurée', 3, true, 'Rapport de vérification', '', NOW()),
(149, 43, 'L''analyse et l''évaluation des risques de corruption soit élaborée', 4, true, 'Cartographie des risques de corruption', '', NOW()),
(150, 43, 'Une politique des cadeaux soit mise en place', 5, true, 'Politique de cadeaux', '', NOW()),
(151, 43, 'La transparence des décisions et actes publics soit assurée', 6, true, 'Politique de transparence et de communication', '', NOW()),
(152, 43, 'Un organe chargé de gestion des conflits d''intérêts soit créé', 7, true, 'Composition de la cellule de Gouvernance ; Composition de la cellule d''écoute', '', NOW()),
(153, 43, 'Des mesures de prévention du Népotisme dans les recrutements soient mises en place', 8, true, 'Des procédures de prévention du Népotisme dans les recrutements', '', NOW()),
(154, 44, 'Une gestion des requêtes et signalements soit mise en place', 1, true, 'Création de cellule de gouvernance ou cellule d''écoute BRC ; Registre de traitement des requêtes', 'Loi organique 10 de 2017 sur la dénonciation et la protection des dénonciateurs ; Décret 1039 de 2014 ; E-people : plateforme de dénonciation des actes de suspicion de corruption', NOW()),
(155, 44, 'Des actions correctives au système soient engagées', 2, true, 'Plan d''actions correctives ; Suivi des actions correctives', '', NOW()),
(156, 44, 'Des poursuites contre les personnes concernées soient engagées', 3, true, 'PVs conseil de discipline ; Décisions disciplinaires', '', NOW()),
(157, 44, 'Un dispositif d''alerte interne soit mis en place', 4, true, 'Création de cellule de gouvernance ou cellule d''écoute BRC ; Formulaire et registre d''enregistrement des signalements', '', NOW()),
(158, 44, 'Un dispositif de protection des lanceurs d''alerte soit mis en place', 5, true, 'Procédures et actions de protection des lanceurs d''alerte', '', NOW()),
(159, 45, 'Les besoins réels de l''organisme en ressources humaines soient fixés', 1, true, 'Loi cadre ; Budget ; Loi des finances', 'Loi n° 83-112 du 12 décembre 1983, portant statut général des personnels de l''État, des collectivités publiques locales et des établissements publics ; Loi n° 85-78 du 5 août 1985, portant statut général des agents des offices, des établissements publics à caractère industriel et commercial et des sociétés dont le capital appartient directement et entièrement à l''État ou aux collectivités publiques locales ; Circulaire 38-1997', NOW()),
(160, 45, 'Le processus d''élaboration des critères de recrutement soit transparent', 2, true, 'Procédures ressources humaines ; Politique de communication', '', NOW()),
(161, 45, 'Les résultats de recrutement soient publiés', 3, true, 'Insertions sur les supports de communication', '', NOW()),
(162, 45, 'Les compétences des membres du comité de recrutement soient démontrées', 4, true, 'Critères de choix des membres du comité ; Rapport d''évaluation des candidats en fonction des critères arrêtés', '', NOW()),
(163, 46, 'Les besoins réels de l''organisme en matière d''achat soient fixés', 1, true, 'Budget ; Plan de passation des marchés ; Plan prévisionnel de passation des marchés ; Plan annuel des dépenses ; Projet annuel des performances', 'Décret n° 2014-1039 du 13 mars 2014, portant réglementation des marchés publics', NOW()),
(164, 46, 'Les procédures d''achat soient transparentes', 2, true, 'Manuel des procédures', '', NOW()),
(165, 46, 'Les critères de choix des membres des commissions des achats soient définis', 3, true, 'Décision commission des marchés', '', NOW());

-- ===================================================================
-- UPDATE SEQUENCES
-- ===================================================================
SELECT setval('principles_principle_id_seq', 12, true);
SELECT setval('practices_practice_id_seq', 46, true);
SELECT setval('criteria_criterion_id_seq', 165, true);

-- ===================================================================
-- VERIFICATION
-- ===================================================================
SELECT 'Principles' as table_name, COUNT(*) as count FROM principles
UNION ALL
SELECT 'Practices', COUNT(*) FROM practices
UNION ALL
SELECT 'Criteria', COUNT(*) FROM criteria;