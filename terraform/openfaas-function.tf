resource "kubernetes_manifest" "hello_openfaas" {
  manifest = {
    apiVersion = "openfaas.com/v1"
    kind       = "Function"
    metadata = {
      name      = "hello-openfaas"
      namespace = "openfaas-fn"
    }
    spec = {
      image = "manish23bcd32/hello-openfaas:latest"
      name  = "hello-openfaas"
    }
  }
}