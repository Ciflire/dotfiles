{ ... }: {
  services.grafana = {
    enable = true;
    settings = {
      security.secret_key = "$__file{/var/lib/secrets/grafana-secret-key}";
      server = {
        http_addr = "127.0.0.1";
        http_port = 3000;
      };
    };
    provision.datasources.settings.datasources = [
      {
        name = "Prometheus";
        type = "prometheus";
        url = "http://127.0.0.1:9090";
      }
    ];
  };
}
