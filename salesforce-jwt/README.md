# Certificat JWT pour Connected App Salesforce

Ce dossier fournit un script pour générer localement le couple
clé/certificat requis par le flux **JWT Bearer** d'une Connected App
Salesforce.

## Génération

```bash
./generate-cert.sh
# ou avec un CN personnalisé
./generate-cert.sh mon-integration-sfdc
```

Cela crée, dans ce dossier :

- `server.key` — clé privée RSA 2048 bits, utilisée pour **signer** les JWT
- `server.crt` — certificat public auto-signé (SHA-256), valable 1 an

Ces deux fichiers sont volontairement exclus du dépôt (voir `.gitignore`
à la racine) : **ne jamais committer `server.key`**, c'est un secret.

## Configuration côté Salesforce

1. Setup → App Manager → New Connected App
2. Cocher **Enable OAuth Settings**
3. Cocher **Use digital signatures** puis uploader `server.crt`
4. Sélectionner les OAuth Scopes nécessaires (`api`, `refresh_token`, etc.)
5. Sauvegarder puis récupérer le **Consumer Key** (Client ID)

## Utilisation côté serveur

Conserver `server.key` en lieu sûr (secret manager, variable
d'environnement, etc.) et l'utiliser pour signer le JWT (claims `iss`,
`sub`, `aud`, `exp`) envoyé à `https://login.salesforce.com/services/oauth2/token`
(ou `test.salesforce.com` en sandbox) avec
`grant_type=urn:ietf:params:oauth:grant-type:jwt-bearer`.

## Renouvellement

Le certificat expire après 1 an. Relancer `./generate-cert.sh` puis
re-uploader le nouveau `server.crt` dans la Connected App avant
expiration pour éviter une interruption du flux JWT.
