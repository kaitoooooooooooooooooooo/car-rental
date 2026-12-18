# R14 : Documentation de l'authentification Firebase

À rendre le 21.12.2026 à 16:30, environ 20 pages. Plan commencé le 14.12.2026.

Rappel des consignes : expliquer les concepts, pas de tutoriel, pas de blanc dans les pages, un code montré est un code expliqué, lecteur du même niveau que nous.

Fil rouge : un nouvel utilisateur crée son compte pour accéder à la Porsche 911 Turbo S. On le suit de l'inscription à la déconnexion.

## Plan

| N° | Chapitre | Contenu | Source dans le projet | Pages |
|---|---|---|---|---|
| 1 | Introduction | Pourquoi des comptes dans Rivano, ce que couvre ce document | texte ci-dessous | 1 |
| 2 | Authentification et autorisation | Savoir qui est l'utilisateur, puis ce qu'il a le droit de faire | schéma à faire | 2 |
| 3 | Firebase dans Rivano | Rôle de Firebase Auth et de Firestore à côté du serveur Express et de MongoDB | `main.dart`, `firebase_options.dart` | 2 |
| 4 | Les pages Login et Sign up | Présentation des écrans, modes sombre et clair | captures de l'app, vue éclatée | 2 |
| 5 | Créer un compte | Du bouton jusqu'au document dans Firestore | `signUp` dans `auth_repository.dart`, `createUser` dans `user_repository.dart` | 3 |
| 6 | Se connecter et rester connecté | Connexion, case « Remember me », mot de passe oublié, déconnexion | `signIn`, `sendPasswordReset`, `signOut` | 2 |
| 7 | Protéger les pages | Redirection selon l'état de connexion | `redirect` dans `app_router.dart` | 2 |
| 8 | Les données de l'utilisateur | Le document `users/{uid}`, le thème enregistré, les règles de sécurité | `app_user.dart`, `firestore.rules` | 3 |
| 9 | Les erreurs | Traduire les codes Firebase en messages clairs | `authErrorMessage` | 1 |
| 10 | Les tests avec les émulateurs | Travailler sans toucher aux vraies données | `main.dart`, `firebase.json` | 1 |
| 11 | Bilan | Ce qui marche, limites, améliorations | à écrire | 1 |

Total : 20 pages.

## Questions auxquelles le document doit répondre

- Où est stocké le mot de passe ? Chez Firebase Auth. Il n'est jamais écrit dans Firestore.
- Pourquoi deux services ? Auth sait qui est connecté, Firestore garde le nom, l'e-mail et le thème.
- Qu'est-ce qui empêche de lire le compte d'un autre ? La règle Firestore compare l'identifiant connecté avec celui du document.
- Pourquoi le même message pour une adresse inconnue et un mauvais mot de passe ? Pour ne pas révéler quelles adresses ont un compte.

## 1. Introduction (premier jet, à relire)

Jusqu'au sprint 3, Rivano était la même application pour tout le monde. On pouvait chercher une voiture, la comparer et lire ses conditions, mais l'application ne savait pas qui la regardait. Un réglage ou un favori ne pouvait donc appartenir à personne.

Le sprint 4 ajoute les comptes. L'utilisateur s'inscrit avec son nom, son adresse e-mail et un mot de passe, puis il retrouve son profil et son thème à chaque connexion.

Garder des mots de passe soi-même est risqué : il faut les protéger, gérer les oublis et bloquer les essais répétés. Rivano confie ce travail à Firebase Authentication, un service de Google. Les informations du profil sont enregistrées à part, dans la base de données Firestore.

Ce document explique comment ces éléments travaillent ensemble. Il suit un nouvel utilisateur qui crée son compte pour accéder à la Porsche 911 Turbo S, de l'inscription à la déconnexion.

## À faire

- [ ] Captures des pages Login et Sign up (sombre et clair)
- [ ] Schéma : application, Firebase Auth, Firestore
- [ ] Schéma du parcours d'inscription
- [ ] Rédiger les chapitres 2 à 11
- [ ] Mettre en page dans Word avec le modèle de RivanoTom_v2
