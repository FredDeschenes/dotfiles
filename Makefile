.DEFAULT_GOAL:=install

PACKAGES=$(sort $(dir $(wildcard */)))

.PHONY: install
install:
	stow --no-folding -t ~ $(PACKAGES)

.PHONY: uninstall
uninstall:
	stow --no-folding -Dt ~ $(PACKAGES)
