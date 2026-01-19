#!/bin/bash
LATEST_VER=8.17.3
ARTIFACT_APM_SERVER=apm-server
ARTIFACT_BEATS=beats
ARTIFACT_CLOUDBEAT=cloudbeat
ARTIFACT_ENDPOINT_DEV=endpoint-dev
ARTIFACT_FLEET_SERVER=fleet-server
ARTIFACT_PRODFILER=prodfiler
# ARCH=linux-x86_64
AUDITBEAT=auditbeat
ELASTIC_AGENT=elastic-agent
FILEBEAT=filebeat
HEARTBEAT=heartbeat
METRICBEAT=metricbeat
OSQUERYBEAT=osquerybeat
PACKETBEAT=packetbeat

echo "Penarikan package registry untuk elastic agent"
echo "1. Get latest version"
echo "2. custom version (refer to this link: https://www.elastic.co/downloads/past-releases#elastic-agent eg: ${LATEST_VER})"
read choice

function getAll {
	echo "Current latest version: ${LATEST_VER}"
	mkdir -p package-registry
	cd package-registry
	mkdir -p ${ARTIFACT_APM_SERVER}
	cd ${ARTIFACT_APM_SERVER}
	echo "Current Download: ${ARTIFACT_APM_SERVER}-${LATEST_VER}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_APM_SERVER}/${ARTIFACT_APM_SERVER}-${LATEST_VER}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_APM_SERVER}/${ARTIFACT_APM_SERVER}-${LATEST_VER}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_APM_SERVER}/${ARTIFACT_APM_SERVER}-${LATEST_VER}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${ARTIFACT_BEATS}
	cd ${ARTIFACT_BEATS}
	mkdir -p ${AUDITBEAT}
	cd ${AUDITBEAT}
	echo "Current Download: ${AUDITBEAT}-${LATEST_VER}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/auditbeat/auditbeat-${LATEST_VER}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/auditbeat/auditbeat-${LATEST_VER}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/auditbeat/auditbeat-${LATEST_VER}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${ELASTIC_AGENT}
	cd ${ELASTIC_AGENT}
	echo "Current Download: ${ELASTIC_AGENT}-${LATEST_VER}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/elastic-agent/elastic-agent-${LATEST_VER}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/elastic-agent/elastic-agent-${LATEST_VER}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/elastic-agent/elastic-agent-${LATEST_VER}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${FILEBEAT}
	cd ${FILEBEAT}
	echo "Current Download: ${FILEBEAT}-${LATEST_VER}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/filebeat/filebeat-${LATEST_VER}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/filebeat/filebeat-${LATEST_VER}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/filebeat/filebeat-${LATEST_VER}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${HEARTBEAT}
	cd ${HEARTBEAT}
	echo "Current Download: ${HEARTBEAT}-${LATEST_VER}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/heartbeat/heartbeat-${LATEST_VER}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/heartbeat/heartbeat-${LATEST_VER}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/heartbeat/heartbeat-${LATEST_VER}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${METRICBEAT}
	cd ${METRICBEAT}
	echo "Current Download: ${METRICBEAT}-${LATEST_VER}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/metricbeat/metricbeat-${LATEST_VER}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/metricbeat/metricbeat-${LATEST_VER}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/metricbeat/metricbeat-${LATEST_VER}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${OSQUERYBEAT}
	cd ${OSQUERYBEAT}
	echo "Current Download: ${OSQUERYBEAT}-${LATEST_VER}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/osquerybeat/osquerybeat-${LATEST_VER}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/osquerybeat/osquerybeat-${LATEST_VER}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/osquerybeat/osquerybeat-${LATEST_VER}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${PACKETBEAT}
	cd ${PACKETBEAT}
	echo "Current Download: ${PACKETBEAT}-${LATEST_VER}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/packetbeat/packetbeat-${LATEST_VER}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/packetbeat/packetbeat-${LATEST_VER}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/packetbeat/packetbeat-${LATEST_VER}-${ARCH}${ARCHIVE}.asc
	cd ../../
	mkdir -p ${ARTIFACT_CLOUDBEAT}
	cd ${ARTIFACT_CLOUDBEAT}
	echo "Current Download: ${ARTIFACT_CLOUDBEAT}-${LATEST_VER}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_CLOUDBEAT}/${ARTIFACT_CLOUDBEAT}-${LATEST_VER}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_CLOUDBEAT}/${ARTIFACT_CLOUDBEAT}-${LATEST_VER}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_CLOUDBEAT}/${ARTIFACT_CLOUDBEAT}-${LATEST_VER}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${ARTIFACT_ENDPOINT_DEV}
	cd ${ARTIFACT_ENDPOINT_DEV}
	echo "Current Download: ${ARTIFACT_ENDPOINT_DEV}-${LATEST_VER}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_ENDPOINT_DEV}/endpoint-security-${LATEST_VER}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_ENDPOINT_DEV}/endpoint-security-${LATEST_VER}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_ENDPOINT_DEV}/endpoint-security-${LATEST_VER}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${ARTIFACT_FLEET_SERVER}
	cd ${ARTIFACT_FLEET_SERVER}
	echo "Current Download: ${ARTIFACT_FLEET_SERVER}-${LATEST_VER}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_FLEET_SERVER}/${ARTIFACT_FLEET_SERVER}-${LATEST_VER}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_FLEET_SERVER}/${ARTIFACT_FLEET_SERVER}-${LATEST_VER}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_FLEET_SERVER}/${ARTIFACT_FLEET_SERVER}-${LATEST_VER}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${ARTIFACT_PRODFILER}
	cd ${ARTIFACT_PRODFILER}
	echo "Current Download: ${ARTIFACT_PRODFILER}-${LATEST_VER}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-host-agent-${LATEST_VER}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-host-agent-${LATEST_VER}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-host-agent-${LATEST_VER}-${ARCH}${ARCHIVE}.asc
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-elastic-collector-${LATEST_VER}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-elastic-collector-${LATEST_VER}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-elastic-collector-${LATEST_VER}-${ARCH}${ARCHIVE}.asc
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-elastic-symbolizer-${LATEST_VER}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-elastic-symbolizer-${LATEST_VER}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-elastic-symbolizer-${LATEST_VER}-${ARCH}${ARCHIVE}.asc
}

function customVersion {
	mkdir -p package-registry
	cd package-registry
	mkdir -p ${ARTIFACT_APM_SERVER}
	cd ${ARTIFACT_APM_SERVER}
	echo "Current Download: ${ARTIFACT_APM_SERVER}-${VERSION}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_APM_SERVER}/${ARTIFACT_APM_SERVER}-${VERSION}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_APM_SERVER}/${ARTIFACT_APM_SERVER}-${VERSION}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_APM_SERVER}/${ARTIFACT_APM_SERVER}-${VERSION}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${ARTIFACT_BEATS}
	cd ${ARTIFACT_BEATS}
	mkdir -p ${AUDITBEAT}
	cd ${AUDITBEAT}
	echo "Current Download: ${AUDITBEAT}-${VERSION}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/auditbeat/auditbeat-${VERSION}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/auditbeat/auditbeat-${VERSION}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/auditbeat/auditbeat-${VERSION}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${ELASTIC_AGENT}
	cd ${ELASTIC_AGENT}
	echo "Current Download: ${ELASTIC_AGENT}-${VERSION}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/elastic-agent/elastic-agent-${VERSION}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/elastic-agent/elastic-agent-${VERSION}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/elastic-agent/elastic-agent-${VERSION}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${FILEBEAT}
	cd ${FILEBEAT}
	echo "Current Download: ${FILEBEAT}-${VERSION}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/filebeat/filebeat-${VERSION}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/filebeat/filebeat-${VERSION}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/filebeat/filebeat-${VERSION}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${HEARTBEAT}
	cd ${HEARTBEAT}
	echo "Current Download: ${HEARTBEAT}-${VERSION}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/heartbeat/heartbeat-${VERSION}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/heartbeat/heartbeat-${VERSION}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/heartbeat/heartbeat-${VERSION}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${METRICBEAT}
	cd ${METRICBEAT}
	echo "Current Download: ${METRICBEAT}-${VERSION}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/metricbeat/metricbeat-${VERSION}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/metricbeat/metricbeat-${VERSION}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/metricbeat/metricbeat-${VERSION}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${OSQUERYBEAT}
	cd ${OSQUERYBEAT}
	echo "Current Download: ${OSQUERYBEAT}-${VERSION}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/osquerybeat/osquerybeat-${VERSION}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/osquerybeat/osquerybeat-${VERSION}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/osquerybeat/osquerybeat-${VERSION}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${PACKETBEAT}
	cd ${PACKETBEAT}
	echo "Current Download: ${PACKETBEAT}-${VERSION}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/packetbeat/packetbeat-${VERSION}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/packetbeat/packetbeat-${VERSION}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_BEATS}/packetbeat/packetbeat-${VERSION}-${ARCH}${ARCHIVE}.asc
	cd ../../
	mkdir -p ${ARTIFACT_CLOUDBEAT}
	cd ${ARTIFACT_CLOUDBEAT}
	echo "Current Download: ${ARTIFACT_CLOUDBEAT}-${VERSION}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_CLOUDBEAT}/${ARTIFACT_CLOUDBEAT}-${VERSION}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_CLOUDBEAT}/${ARTIFACT_CLOUDBEAT}-${VERSION}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_CLOUDBEAT}/${ARTIFACT_CLOUDBEAT}-${VERSION}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${ARTIFACT_ENDPOINT_DEV}
	cd ${ARTIFACT_ENDPOINT_DEV}
	echo "Current Download: ${ARTIFACT_ENDPOINT_DEV}-${VERSION}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_ENDPOINT_DEV}/endpoint-security-${VERSION}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_ENDPOINT_DEV}/endpoint-security-${VERSION}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_ENDPOINT_DEV}/endpoint-security-${VERSION}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${ARTIFACT_FLEET_SERVER}
	cd ${ARTIFACT_FLEET_SERVER}
	echo "Current Download: ${ARTIFACT_FLEET_SERVER}-${VERSION}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_FLEET_SERVER}/${ARTIFACT_FLEET_SERVER}-${VERSION}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_FLEET_SERVER}/${ARTIFACT_FLEET_SERVER}-${VERSION}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_FLEET_SERVER}/${ARTIFACT_FLEET_SERVER}-${VERSION}-${ARCH}${ARCHIVE}.asc
	cd ../
	mkdir -p ${ARTIFACT_PRODFILER}
	cd ${ARTIFACT_PRODFILER}
	echo "Current Download: ${ARTIFACT_PRODFILER}-${VERSION}"
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-host-agent-${VERSION}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-host-agent-${VERSION}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-host-agent-${VERSION}-${ARCH}${ARCHIVE}.asc
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-elastic-collector-${VERSION}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-elastic-collector-${VERSION}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-elastic-collector-${VERSION}-${ARCH}${ARCHIVE}.asc
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-elastic-symbolizer-${VERSION}-${ARCH}${ARCHIVE}
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-elastic-symbolizer-${VERSION}-${ARCH}${ARCHIVE}.sha512
	curl -O https://artifacts.elastic.co/downloads/${ARTIFACT_PRODFILER}/pf-elastic-symbolizer-${VERSION}-${ARCH}${ARCHIVE}.asc
	echo "All artifact version ${VERSION} success downloaded into categories folder!"
}

case $choice in
	1)
		echo "select arch: (linux-x86_64, linux-arm64, windows-x86_64, darwin-x86_64, darwin-aarch64, amd64, rpm64, aarchdeb64, aarchrpm64)"
		read CHOOSE
		if [[ ${CHOOSE} == "windows-x86_64" ]]; then
			ARCH=windows-x86_64
			ARCHIVE=.zip
			getAll;
		elif [[ ${CHOOSE} == "amd64" ]]; then
			ARCH=amd64
			ARCHIVE=.deb
			getAll;
		elif [[ ${CHOOSE} == "rpm64" ]]; then
			ARCH=x86_64
			ARCHIVE=.rpm
			getAll;
		elif [[ ${CHOOSE} == "aarchdeb64" ]]; then
			ARCH=arm64
			ARCHIVE=.deb
			getAll;
		elif [[ ${CHOOSE} == "aarchrpm64" ]]; then
			ARCH=aarch64
			ARCHIVE=.rpm
			getAll;
		elif [[ ${CHOOSE} == "linux-x86_64" ]]; then
			ARCH=linux-x86_64
			ARCHIVE=.tar.gz
			getAll;
		elif [[ ${CHOOSE} == "linux-arm64" ]]; then
			ARCH=linux-arm64
			ARCHIVE=.tar.gz
			getAll;
		elif [[ ${CHOOSE} == "darwin-x86_64" ]]; then
			ARCH=darwin-x86_64
			ARCHIVE=.tar.gz
			getAll;
		elif [[ ${CHOOSE} == "darwin-aarch64" ]]; then
			ARCH=darwin-aarch64
			ARCHIVE=.tar.gz
			getAll;
		else
			echo "missing operand"
		fi
		;;
	2)
		echo "select arch: (linux-x86_64, linux-arm64, windows-x86_64, darwin-x86_64, darwin-aarch64, amd64, rpm64, aarchdeb64, aarchrpm64)"
		read CHOOSE
		echo "Version:"
		read VERSION
		if [[ ${CHOOSE} == "windows-x86_64" ]]; then
			ARCH=windows-x86_64
			ARCHIVE=.zip
			customVersion;
		elif [[ ${CHOOSE} == "amd64" ]]; then
			ARCH=amd64
			ARCHIVE=.deb
			customVersion;
		elif [[ ${CHOOSE} == "rpm64" ]]; then
			ARCH=x86_64
			ARCHIVE=.rpm
			customVersion;
		elif [[ ${CHOOSE} == "aarchdeb64" ]]; then
			ARCH=arm64
			ARCHIVE=.deb
			customVersion;
		elif [[ ${CHOOSE} == "aarchrpm64" ]]; then
			ARCH=aarch64
			ARCHIVE=.rpm
			customVersion;
		elif [[ ${CHOOSE} == "linux-x86_64" ]]; then
			ARCH=linux-x86_64
			ARCHIVE=.tar.gz
			customVersion;
		elif [[ ${CHOOSE} == "linux-arm64" ]]; then
			ARCH=linux-arm64
			ARCHIVE=.tar.gz
			customVersion;
		elif [[ ${CHOOSE} == "darwin-x86_64" ]]; then
			ARCH=darwin-x86_64
			ARCHIVE=.tar.gz
			customVersion;
		elif [[ ${CHOOSE} == "darwin-aarch64" ]]; then
			ARCH=darwin-aarch64
			ARCHIVE=.tar.gz
			customVersion;
		else
			echo "missing operand"
		fi
esac
