PREFIX ?= /usr/local
BINDIR = $(DESTDIR)$(PREFIX)/bin

.PHONY: install uninstall test link

install: link
	install -d $(BINDIR)
	install bin/webopen $(BINDIR)/
	install bin/webopen-tui $(BINDIR)/
	ln -sf webopen $(BINDIR)/wi
	@echo "Installed webopen, webopen-tui and wi to $(BINDIR)"

uninstall:
	rm -f $(BINDIR)/webopen $(BINDIR)/webopen-tui $(BINDIR)/wi
	@echo "Removed webopen, webopen-tui and wi from $(BINDIR)"

test:
	bats tests/

link:
	@ln -sf bin/webopen webopen 2>/dev/null; true
	@ln -sf bin/webopen-tui webopen-tui 2>/dev/null; true
