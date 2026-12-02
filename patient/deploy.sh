#!/bin/bash

# Chemins
FRAMEWORK_DIR="/home/tsanta/Documents/S4/webDynamique/MyFramework"
TESTWEB_DIR="/home/tsanta/Documents/S4/webDynamique/patientGit/patient"
TOMCAT_WEBAPPS="/home/tsanta/tomcat/webapps"

echo "Arrêt de Tomcat..."
/home/tsanta/tomcat/bin/shutdown.sh > /dev/null 2>&1

echo "Compilation du Framework..."
cd $FRAMEWORK_DIR
./build.sh

if [ $? -ne 0 ]; then
    echo "Erreur lors de la compilation du Framework !"
    exit 1
fi

cd $TESTWEB_DIR

echo "Copie des bibliothèques..."
cp $FRAMEWORK_DIR/framework.jar WEB-INF/lib/
cp $FRAMEWORK_DIR/lib/gson-2.10.1.jar WEB-INF/lib/

echo "Compilation de l'application de test..."
rm -rf WEB-INF/classes
mkdir -p WEB-INF/classes

# Correction du chemin source (src au lieu de src/main/java)
find src -name "*.java" > sources.txt
javac -parameters -cp "WEB-INF/lib/*:/home/tsanta/tomcat/lib/*" -d WEB-INF/classes @sources.txt

if [ $? -ne 0 ]; then
    echo "Erreur lors de la compilation de l'application de test !"
    rm -f sources.txt
    exit 1
fi
rm -f sources.txt

echo "Copie de la configuration upload.properties..."
cp src/upload.properties WEB-INF/classes/

echo "Déploiement vers Tomcat..."
cp -r . $TOMCAT_WEBAPPS/patient

echo "Démarrage de Tomcat..."
/home/tsanta/tomcat/bin/startup.sh

echo "Déploiement terminé."