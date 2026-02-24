# ============================================================================
# MCP v7 — OpenBao Server Configuration (Persistent File Backend)
# ============================================================================
# WICHTIG: Nach jedem Neustart muss OpenBao manuell geunsealed werden:
#   docker exec mcp-openbao bao operator unseal
#
# Beim ersten Start muss OpenBao initialisiert werden:
#   docker exec mcp-openbao bao operator init
#   → Unseal Keys und Root Token sicher aufbewahren!
# ============================================================================

storage "file" {
  path = "/bao/data"
}

listener "tcp" {
  address     = "0.0.0.0:8200"
  tls_disable = true
  # HINWEIS: TLS deaktiviert für internes Netzwerk (nginx als SSL-Terminator).
  # Für Production: TLS aktivieren und Zertifikate mounten.
}

api_addr     = "http://0.0.0.0:8200"
cluster_addr = "http://0.0.0.0:8201"
ui           = true
