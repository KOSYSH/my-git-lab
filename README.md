# DevOps — Lab 3 · Exercice final

[Lab principal](https://github.com/KOSYSH/git-advanced-lab) · [Pull request](https://github.com/KOSYSH/my-git-lab/pull/1)

| Étape | Commande et rôle |
| --- | --- |
| Créer le dépôt | `git init --initial-branch=main` initialise le dépôt. `git add hello.sh` puis `git commit -m 'first commit'` enregistrent la salutation initiale. |
| Préparer l’intégration | `git switch -c develop` sépare l’intégration de la version stable. |
| Créer les variantes | `git switch -c feat-hello`, puis `git switch develop` et `git switch -c feat-goodbye` créent deux branches depuis le même point. Chaque version de `hello.sh` est ajoutée et commitée sur sa branche. |
| Fusionner | `git switch develop` puis `git merge --no-ff feat-hello` intègrent la variante Hello. `git merge feat-goodbye` provoque le conflit sur le même texte. |
| Résoudre et tester | La fonction utilise son premier argument pour choisir le message. `git add hello.sh` et `git commit` terminent la fusion. `./hello.sh hello` et `./hello.sh goodbye` vérifient les deux messages. |
| Publier et relire | `git push -u origin main develop feat-hello feat-goodbye` publie les branches. Après relecture du diff, la pull request de `develop` vers `main` est intégrée par un commit de fusion. |

![Commandes et résultats de hello.sh dans le terminal intégré de VS Code](captures/02-terminal.png)

`git branch -a` affiche les branches locales et distantes. Les commandes `./hello.sh hello` et `./hello.sh goodbye` affichent chacune le message attendu.

![Pull request Hello et Goodbye fusionnée dans GitHub](captures/01-pull-request.png)

GitHub conserve les deux fonctionnalités et la résolution dans l’historique de la PR. L’exercice a été relu avec le compte auteur.
