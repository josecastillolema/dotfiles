export GOPATH=$HOME/.local/bin/go

tools=(
    github.com/go-delve/delve/cmd/dlv
    github.com/golangci/golangci-lint/cmd/golangci-lint
    github.com/onsi/ginkgo/v2/ginkgo
    golang.org/x/tools/gopls
    honnef.co/go/tools/cmd/staticcheck
    sigs.k8s.io/kind
)

for tool in "${tools[@]}"; do
    go install "$tool@latest"
done
