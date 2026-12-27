module github.com/ffreis/platform-guardian

go 1.26.0

// scan-fix(govulncheck:GO-2026-7052,GO-2026-7051,GO-2026-7049,GO-2026-6859,GO-2026-6809):
// 5 reachable stdlib CVEs on go1.26.9, all in net/http except GO-2026-6809
// (crypto/x509): GO-2026-6809 (distrust of compromised intermediate certs)
// fixed in go1.26.10; GO-2026-6859 (MaxBytesReader header race, HTTP/1 server
// crash) fixed in go1.26.11; GO-2026-7052 (ReverseProxy trailer CPU),
// GO-2026-7051 (IDNA processing CPU) and GO-2026-7049 (HTTPS proxy HTTP/2
// connection pooled under target authority) fixed in go1.26.12. `make sec`
// (govulncheck ./...) failed the lefthook pre-push gate on the stale pin;
// bumping the toolchain to go1.26.12 clears all 5.
toolchain go1.26.12

require (
	github.com/hashicorp/hcl/v2 v2.24.0
	github.com/spf13/cobra v1.10.2
	go.uber.org/zap v1.28.0
	gopkg.in/yaml.v3 v3.0.1
)

require (
	github.com/charmbracelet/colorprofile v0.2.3-0.20250311203215-f60798e515dc // indirect
	github.com/charmbracelet/lipgloss v1.1.0 // indirect
	github.com/charmbracelet/x/cellbuf v0.0.13-0.20250311204145-2c3ea96c31dd // indirect
	github.com/charmbracelet/x/term v0.2.1 // indirect
	github.com/xo/terminfo v0.0.0-20220910002029-abceb7e1c41e // indirect
)

require (
	github.com/FelipeFuhr/ffreis-platform-cli v0.3.2
	github.com/agext/levenshtein v1.2.3 // indirect
	github.com/apparentlymart/go-textseg/v15 v15.0.0 // indirect
	github.com/aymanbagabas/go-osc52/v2 v2.0.1 // indirect
	github.com/charmbracelet/x/ansi v0.8.0 // indirect
	github.com/inconshreveable/mousetrap v1.1.0 // indirect
	github.com/lucasb-eyer/go-colorful v1.2.0 // indirect
	github.com/mattn/go-isatty v0.0.20 // indirect
	github.com/mattn/go-runewidth v0.0.16 // indirect
	github.com/mitchellh/go-wordwrap v1.0.1 // indirect
	github.com/muesli/termenv v0.16.0 // indirect
	github.com/rivo/uniseg v0.4.7 // indirect
	github.com/spf13/pflag v1.0.9 // indirect
	github.com/zclconf/go-cty v1.16.3 // indirect
	go.uber.org/multierr v1.11.0 // indirect
	golang.org/x/mod v0.37.0 // indirect
	golang.org/x/sync v0.21.0 // indirect
	golang.org/x/sys v0.46.0 // indirect
	golang.org/x/text v0.39.0 // indirect
	golang.org/x/tools v0.47.0 // indirect
)
