#!/bin/bash
# À lancer sur la VM Linux : bash ~/timesheet-project/finish-chap4.sh
# ou : cd ~/timesheet-project && bash finish-chap4.sh

set -e
cd "$(dirname "$0")"
TOKEN="sqa_6b4dc081daaa0e109f7ee3715a5399120210c427"
SONAR_URL="http://localhost:9000"
REPO="https://github.com/slim-hmili/timesheet-project.git"

echo "=== 1) Pull dernières corrections ==="
git pull origin master || true

echo "=== 2) Analyse SonarQube (vérif qualité) ==="
mvn clean compile org.sonarsource.scanner.maven:sonar-maven-plugin:sonar \
  -Dsonar.host.url="$SONAR_URL" \
  -Dsonar.login="$TOKEN"

echo "=== 3) Pipelines Groovy prêts ==="
echo "--- Chap4-GitHub-Selim-4SSA6 ---"
cat Jenkinsfile-Chap4-GitHub
echo "--- Chap4-SonarQube-Selim-4SSA6 ---"
cat Jenkinsfile-Chap4-SonarQube

# Si jenkins-cli.jar est dispo, tentative de rebuild
if [ -f /var/lib/jenkins/war/WEB-INF/lib/cli-*.jar ] || [ -f ~/jenkins-cli.jar ]; then
  echo "Jenkins CLI détecté : lancez Build Now manuellement si besoin."
fi

echo "=== 4) Check-point atelier 4 ==="
if [ -x "$HOME/check-point.sh" ]; then
  "$HOME/check-point.sh" 4
elif [ -x "./check-point.sh" ]; then
  ./check-point.sh 4
else
  echo "check-point.sh introuvable — lancez : cd ~ && ./check-point.sh 4"
fi

echo "=== Terminé ==="
echo "Jenkins : collez les Jenkinsfile-Chap4-* dans les jobs puis Build Now"
echo "Sonar   : $SONAR_URL/dashboard?id=tn.esprit.spring.services%3Atimesheet-devops"
