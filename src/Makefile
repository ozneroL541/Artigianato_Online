USER := ${shell whoami}
PWD := $(shell pwd)
SERVICE_FILE := artigianato-online.service

.PHONY: clean release install

clean:
	@echo "Cleaning up Artigianato Online..."
	@rm -f $(SERVICE_FILE)
	@echo "Cleanup completed."

release:
	@echo '[Unit]'	> $(SERVICE_FILE)
	@echo 'Description=Artigianato Online Service'	>> $(SERVICE_FILE)
	@echo 'After=network.target docker.service'	>> $(SERVICE_FILE)
	@echo 'StartLimitIntervalSec=0'	>> $(SERVICE_FILE)
	@echo ''	>> $(SERVICE_FILE)
	@echo '[Service]'	>> $(SERVICE_FILE)
	@echo 'Type=simple'	>> $(SERVICE_FILE)
	@echo 'Restart=on-failure'	>> $(SERVICE_FILE)
	@echo 'RestartSec=1'	>> $(SERVICE_FILE)
	@echo 'User=$(USER)'	>> $(SERVICE_FILE)
	@echo 'WorkingDirectory=$(PWD)'	>> $(SERVICE_FILE)
	@echo 'ExecStart=/usr/bin/docker compose up --remove-orphans -d'	>> $(SERVICE_FILE)
	@echo ''	>> $(SERVICE_FILE)
	@echo '[Install]'	>> $(SERVICE_FILE)
	@echo 'WantedBy=multi-user.target'	>> $(SERVICE_FILE)

install:
	@echo "Installing Artigianato Online..."
	@make release
	@cp $(SERVICE_FILE) /etc/systemd/system/
	@systemctl daemon-reload
	@systemctl enable $(SERVICE_FILE)
	@echo "Artigianato Online installed and started successfully."
