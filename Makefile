# Same checks as CI: `make check` (lint + test). Needs bash, shellcheck and jq.
SCRIPTS_BASH := local-bin/sgc-launch-screensaver local-bin/sgc-kill-screensaver \
                legacy-hyprland/omarchy-hooks/post-update packaging/package.sh tests/smoke.sh
SCRIPTS_SH   := packaging/files/postinst.sh

.PHONY: check lint test

check: lint test

# Syntax check and ShellCheck of every script
lint:
	@for f in $(SCRIPTS_BASH); do bash -n "$$f" || exit 1; done
	@for f in $(SCRIPTS_SH); do sh -n "$$f" || exit 1; done
	shellcheck $(SCRIPTS_BASH) $(SCRIPTS_SH)

# Smoke test of the launcher and kill script with stand-ins (nothing real is started)
test:
	bash tests/smoke.sh
