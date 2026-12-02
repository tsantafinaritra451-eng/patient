


mkdir -p /home/tsanta/Documents/S4/webDynamique/cdn/patient
chown -R $USER:www-data /home/tsanta/Documents/S4/webDynamique/cdn
chmod -R 775 /home/tsanta/Documents/S4/webDynamique/cdn

sudo apt update && sudo apt install -y php-cli php-curl php-gd php-mbstring composer(si pas php)
sudo apt update && sudo apt install -y php8.4-gd

mkdir -p /home/tsanta/Documents/S4/webDynamique/qr-service
cd /home/tsanta/Documents/S4/webDynamique/qr-service
composer require endroid/qr-code

Créer le fichier de VirtualHost /etc/apache2/sites-available/cdn-patient.conf

Ajouter le nom de domaine local dans /etc/hosts, activer le site et recharger Apache :
grep -q "cdn.patient.local" /etc/hosts || echo "127.0.0.1 cdn.patient.local" | sudo tee -a /etc/hosts
sudo a2ensite cdn-patient.conf
sudo apache2ctl configtest && sudo systemctl reload apache2

sudo a2ensite cdn-patient.conf
sudo apache2ctl configtest && sudo systemctl reload apache2

1. Vérifier que l'image est servie par Apache

curl -I http://cdn.patient.local/patient/2/qrcode/2.png

1. Donner le droit de traversée (+x) sur les dossiers parents
chmod o+x /home/tsanta /home/tsanta/Documents /home/tsanta/Documents/S4 /home/tsanta/Documents/S4/webDynamique
chmod -R a+rX /home/tsanta/Documents/S4/webDynamique/cdn

cron
(crontab -l 2>/dev/null; echo "* * * * * /usr/bin/php /home/tsanta/Documents/S4/webDynamique/qr-service/generate_qr.php >> /home/tsanta/Documents/S4/webDynamique/qr-service/qr.log 2>&1") | crontab -

### test
Tester l'ajout d'un nouveau patient

    Ajoute un nouveau patient dans ton API Java (par exemple l'ID 3).

    Attends jusqu'à 1 minute pour le prochain passage de cron.

    Vérifie le journal

    ## les nouveua et ancien
    tail -n 10 /home/tsanta/Documents/S4/webDynamique/qr-service/qr.log

    Assure-toi que le nouveau dossier/fichier reste lisible par Apache (www-data) : chmod -R a+rX /home/tsanta/Documents/S4/webDynamique/cdn


    chmod -R a+rX /home/tsanta/Documents/S4/webDynamique/cdn

    php generate_qr.php
ls -la /home/tsanta/Documents/S4/webDynamique/cdn/patient/*/qrcode/*.png