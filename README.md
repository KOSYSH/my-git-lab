# DevOps — Lab 3 · Exercice final

[Énoncé MLIAEdu](https://mliaedu.toubkalit.com/student/courses/16/labs/419) · [Lab 3 guidé](https://github.com/KOSYSH/git-advanced-lab) · [Pull request de l’exercice](https://github.com/KOSYSH/my-git-lab/pull/1)

## Du lab guidé à l’exercice final

Dans le lab guidé, les branches `feature-A` et `feature-B` ajoutent chacune leur version de `greetA.sh`. Leur fusion dans `develop` produit un conflit que l’on résout en réunissant les deux salutations dans un seul message.

L’exercice final reprend ce workflow dans le dépôt `my-git-lab`. Cette fois, les branches `feat-hello` et `feat-goodbye` changent la même ligne d’un fichier commun, `hello.sh`. La résolution conserve les deux messages. L’argument passé au script détermine lequel afficher.

## 1. Initialiser le dépôt et le script

```bash
mkdir my-git-lab
cd my-git-lab
git init --initial-branch=main
```

Le script initial contient une fonction Bash `hello` et l’appelle au démarrage.

```bash
#!/usr/bin/env bash
function hello() {
  echo 'Bonjour du Lab!'
}
hello "$@"
```

`chmod +x` rend le script exécutable. Le premier commit fournit la version commune aux deux branches.

```bash
chmod +x hello.sh
git add hello.sh
git commit -m 'first commit'
git switch -c develop
```

## 2. Développer les deux variantes

Sur `feat-hello`, remplacer le message initial par `Bonjour du Lab – version Hello`, puis enregistrer le changement.

```bash
git switch -c feat-hello
# Modifier le message dans hello.sh.
git add hello.sh
git commit -m 'feat: ajouter la version Hello'
```

Revenir sur `develop` avant de créer `feat-goodbye`. Les deux branches partent ainsi de la même version de `hello.sh`. Sur cette branche, remplacer le message initial par `Au revoir du Lab – version Goodbye`.

```bash
git switch develop
git switch -c feat-goodbye
# Modifier le message dans hello.sh.
git add hello.sh
git commit -m 'feat: ajouter la version Goodbye'
```

## 3. Fusionner et résoudre le conflit

```bash
git switch develop
git merge --no-ff feat-hello -m 'merge: intégrer feat-hello'
git merge feat-goodbye
git status --short
```

La première fusion intègre la variante Hello dans `develop` et crée un commit de fusion grâce à `--no-ff`. La seconde signale un conflit, car Git trouve deux remplacements différents pour la même ligne. L’état `UU hello.sh` indique que la résolution est en attente.

Dans [`hello.sh`](hello.sh), la fonction résolue utilise `case "${1:-hello}"`. Le premier argument, `$1`, sélectionne `hello` ou `goodbye`. Sans argument, le script choisit `hello`. Si l’argument est inconnu, il affiche l’aide et renvoie le code `2`. L’appel `hello "$@"` transmet les arguments du script à la fonction.

Une fois les marqueurs du conflit retirés, ajouter le fichier résolu à l’index et terminer la fusion.

```bash
git add hello.sh
git commit -m 'fix: combiner les variantes Hello et Goodbye'
git log --oneline --graph --all
```

## 4. Vérifier le résultat dans VS Code

```bash
./hello.sh hello
./hello.sh goodbye
```

| Commande | Résultat |
| --- | --- |
| `./hello.sh hello` | `Bonjour du Lab – version Hello` |
| `./hello.sh goodbye` | `Au revoir du Lab – version Goodbye` |
| `./hello.sh` | Même résultat qu’avec `hello` |
| `./hello.sh autre` | Message d’aide et code de retour `2` |

![Commandes Git et résultats de hello.sh dans le terminal intégré de VS Code](captures/02-terminal.png)

Le terminal intégré montre les branches avec `git branch -a`, puis l’exécution des deux variantes du script sur `main`.

## 5. Publier et intégrer dans main

Une fois le dépôt GitHub créé, ajouter `origin` et publier les quatre branches. L’option `-u` configure le suivi des branches distantes.

```bash
git remote add origin https://github.com/KOSYSH/my-git-lab.git
git push -u origin main develop feat-hello feat-goodbye
```

La pull request compare `develop` à `main`. La relecture du diff et les essais ont été effectués avec le compte auteur. La fusion sur GitHub conserve les commits des deux variantes et le commit de résolution.

![Pull request develop vers main fusionnée dans GitHub](captures/01-pull-request.png)

Le statut **Merged** confirme que la pull request a intégré le script résolu dans `main`. Pour retrouver l’état fusionné dans la copie locale, basculer sur `main` puis récupérer les changements.

```bash
git switch main
git pull --ff-only origin main
```
