-- Retrait du catalogue de 3 badges sans donnee pour les attribuer :
--   style_rereader (aucun historique de relecture), style_classic (pas de notion de classique),
--   style_indie (pas de statut d'editeur independant). Aucun utilisateur ne les possedait.
--
-- ROLLBACK : reinserer les 3 lignes depuis 20260201_complete_badges_system.sql (lignes style_*).

DELETE FROM user_badges WHERE badge_id IN ('style_rereader','style_classic','style_indie');
DELETE FROM badges WHERE id IN ('style_rereader','style_classic','style_indie');
