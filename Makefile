.PHONY: build push test-setup

IMAGE := darrellmozingo/spideroak-headless:latest

build:
	docker build --platform linux/amd64 -t $(IMAGE) .

push: build
	docker push $(IMAGE)

test: build
	@rm -rf $(CURDIR)/configfolder
	@mkdir -p $(CURDIR)/configfolder

	@rm -f $(CURDIR)/config.json
	@printf '{"username":"random-user","password":"random-password","reinstall":false,"device_name":"random-device"}\n' > $(CURDIR)/config.json

	docker run --rm --platform linux/amd64 \
		-v $(CURDIR)/config.json:/config.json \
		-v $(CURDIR)/configfolder:/spideroak \
		-e HEADLESS=0 \
		-e SLEEP=0 \
		$(IMAGE) \
		--setup=/config.json || exit 1

	@test -f $(CURDIR)/configfolder/.config/SpiderOakONE/prefs.dat || (echo "ERROR: Setup failed - prefs.dat not found. SpiderOak setup may have failed." && exit 1)
	@echo "SpiderOak setup completed successfully with the current docker file."
