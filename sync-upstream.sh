git fetch upstream

TMP_DIR="$(mktemp -d)"
git archive upstream/main:worker | tar -x -C "$TMP_DIR"
rsync -av --delete --exclude='.git/' "$TMP_DIR/" ./
rm -rf "$TMP_DIR"

git add -A
git commit -m "Sync upstream worker"
git push origin master

