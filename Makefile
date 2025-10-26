.PHONY: deps build start stop reload logs smoke bench

deps:
	bin/install-deps.sh

build:
	bin/build-unit.sh

start:
	bin/start-unit.sh

stop:
	bin/stop-unit.sh

reload:
	bin/reload-config.sh

logs:
	bin/tail-logs.sh

smoke:
	bin/smoke.sh

bench:
	bin/bench.sh
