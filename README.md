# Veloce : frontend

Client JavaFX de la messagerie Veloce, affiché dans le navigateur avec noVNC. Modules : `commun`, `audio`, `video`, `client`.

Après le déploiement avec `infra-deploy-repo` : http://localhost:6080/vnc.html

Le `Jenkinsfile` teste le code, publie `oumaimatech/frontend` puis lance `infra-deploy`.
