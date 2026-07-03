#!/usr/bin/env bash
# Génère un certificat auto-signé (server.key / server.crt) pour une
# Connected App Salesforce en flux JWT Bearer. Valable 1 an (365 jours).
#
# Usage: ./generate-cert.sh [CN]
#   CN (optionnel) : Common Name du certificat, ex: mon-integration-sfdc

set -euo pipefail

CN="${1:-EmailBuilderPrestataire-JWT}"
OUT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

openssl req -x509 -sha256 -nodes -days 365 -newkey rsa:2048 \
  -keyout "$OUT_DIR/server.key" \
  -out "$OUT_DIR/server.crt" \
  -subj "/C=FR/O=EmailBuilderPrestataire/CN=${CN}"

chmod 600 "$OUT_DIR/server.key"

echo "Générés :"
echo "  $OUT_DIR/server.key  (clé privée — à garder secrète, ne jamais committer)"
echo "  $OUT_DIR/server.crt  (certificat public — à uploader dans la Connected App Salesforce)"
