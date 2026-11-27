# Exo.3, première partie : à compléter (les TODO).
# Deux étapes : construire le jar avec un JDK et Maven, puis le faire tourner avec un JRE, sans root.
# Modèle : la slide « Le build multi-stage ».

# Étape 1 : construire le jar
FROM eclipse-temurin:17-jdk AS build
WORKDIR /src
# TODO : copier .mvn/, puis mvnw et pom.xml
# TODO : rendre mvnw exécutable et télécharger les dépendances
#        RUN chmod +x mvnw && ./mvnw -B dependency:go-offline
# TODO : copier src/, puis construire le jar sans les tests (./mvnw -B package -DskipTests)

# Étape 2 : faire tourner le jar (pas la variante alpine : elle ne tourne pas sur les Mac Apple Silicon)
FROM eclipse-temurin:17-jre
RUN groupadd --system app && useradd --system --gid app app
WORKDIR /app
# TODO : copier le jar de l'étape build sous le nom app.jar
#        COPY --from=build /src/target/fablab-api-*.jar app.jar
# TODO : passer à l'utilisateur app
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
