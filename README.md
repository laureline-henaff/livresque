# livresque

Petite bibliothèque en ligne pour lister, ajouter, modifier et supprimer des livres. C'est un projet d'initiation au framework Spring (Java).

_Laureline_

## Fonctionnalités

- Afficher tous les livres dans un tableau (id, titre, langue)
- Consulter un livre par son identifiant
- Ajouter un livre avec un formulaire
- Modifier le titre et la langue d'un livre
- Supprimer un livre

L'interface a une barre de navigation commune, des tableaux et des fiches mis en forme, une confirmation avant suppression et une mise en page adaptée aux téléphones.

Les données sont gardées en mémoire (`HashMap`) et démarrent avec cinq livres : *Les chevaliers d'Emeraude*, *Harry Potter*, *Blade Runner*, *Dracula* et *Terrienne*. Les modifications sont perdues au redémarrage.

## Stack

- Java 17
- Spring Boot 4.2.0 (Spring Web MVC)
- Vues JSP
- Maven (wrapper `mvnw` fourni)
- Packaging WAR

## Routes

| Méthode    | URL                   | Rôle                                   |
|------------|-----------------------|----------------------------------------|
| GET        | `/` ou `/index`       | Page d'accueil                         |
| GET        | `/livres`             | Liste de tous les livres               |
| GET        | `/livres/{id}`        | Détail d'un livre                      |
| POST       | `/livres`             | Création d'un livre (`titre`, `langue`)|
| GET / POST | `/livres-form`        | Formulaire de création ou modification |
| GET / POST | `/livres-put/{id}`    | Mise à jour d'un livre                 |
| GET / POST | `/livres-delete/{id}` | Suppression d'un livre                 |

## Lancer le projet

Générez le WAR :

```bash
./mvnw clean package
```

Puis déployez `target/livresque-0.0.1-SNAPSHOT.war` sur un serveur Tomcat 11 (Jakarta Servlet 6.1), conformément aux [prérequis de Spring Boot](https://docs.spring.io/spring-boot/4.2/system-requirements.html).

## Structure

```
src/main/java/fr/coursspring/livresque/
├── LivresqueApplication.java   # point d'entrée Spring Boot
├── ServletInitializer.java     # déploiement en WAR
└── livres/
    ├── LivreModel.java         # modèle : id, titre, langue
    ├── LivreRepository.java    # stockage en mémoire + opérations CRUD
    └── LivreController.java    # routes et vues
src/main/webapp/WEB-INF/jsp/    # vues JSP (liste, détail, formulaire, confirmations)
                                #   entete.jspf / pied.jspf : haut et bas de page communs
                                #   fiche.jspf : fiche d'un livre
src/main/resources/static/css/  # feuille de style + police SimpleHandmade
```
