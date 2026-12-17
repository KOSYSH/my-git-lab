# DevOps — Lab 3 · Exercice final

[Lab 3 guidé](https://github.com/KOSYSH/git-advanced-lab) · [Énoncé MLIAEdu](https://mliaedu.toubkalit.com/student/courses/16/labs/419)

## 1. Conflit entre les deux variantes

![Conflit sur hello.sh dans le terminal intégré de VS Code](captures/03-conflit.png)

L’exercice reprend le workflow du lab guidé. Ici, les branches Hello et Goodbye modifient la même ligne de `hello.sh`, ce qui provoque un conflit sur `develop`.

## 2. Résolution et vérification

![Branches et résultats des deux variantes dans VS Code](captures/02-terminal.png)

La résolution conserve les deux messages. La capture montre que chaque argument sélectionne le message attendu.

## 3. Intégration dans main

![Pull request de develop vers main fusionnée sur GitHub](captures/01-pull-request.png)

La [pull request](https://github.com/KOSYSH/my-git-lab/pull/1) confirme la fusion de `develop` dans `main` et conserve l’historique du conflit résolu.
