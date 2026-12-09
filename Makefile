PDK_ROOT := $(CURDIR)
PDK := ics55

.PHONY: init-pdk link-upstream install-klayout verify verify-analog verify-stdcell verify-digital verify-misc

link-upstream:
	mkdir -p ics55/libs.doc ics55/libs.ref ics55/libs.tech/parasitics
	ln -sfn ../../upstream/icsprout55-pdk/docs ics55/libs.doc/doc
	ln -sfn ../../upstream/icsprout55-pdk/IP/STD_cell/ICsprout55_SC9T_BASIC_SVT ics55/libs.ref/ics55_stdcell_svt
	ln -sfn ../../upstream/icsprout55-pdk/IP/STD_cell/ICsprout55_SC9T_BASIC_HVT ics55/libs.ref/ics55_stdcell_hvt
	ln -sfn ../../upstream/icsprout55-pdk/IP/STD_cell/ICsprout55_SC9T_BASIC_LVT ics55/libs.ref/ics55_stdcell_lvt
	ln -sfn ../../upstream/icsprout55-pdk/IP/IO ics55/libs.ref/ics55_io
	ln -sfn ../../upstream/icsprout55-pdk/pv ics55/libs.tech/calibre
	ln -sfn ../../upstream/icsprout55-pdk/model/hspice ics55/libs.tech/hspice
	ln -sfn ../../upstream/icsprout55-pdk/model/spectre ics55/libs.tech/spectre
	ln -sfn ../../../upstream/icsprout55-pdk/techfile ics55/libs.tech/parasitics/techfile
	ln -sfn ../../../upstream/icsprout55-pdk/prtech/techLEF ics55/libs.tech/parasitics/techLEF

init-pdk:
	git submodule update --init --recursive
	$(MAKE) -C upstream/icsprout55-pdk unzip
	$(MAKE) link-upstream

install-klayout:
	mkdir -p $(HOME)/.klayout/salt/ics55/tech
	ln -sfn $(CURDIR)/ics55/libs.tech/klayout/grain.xml $(HOME)/.klayout/salt/ics55/grain.xml
	ln -sfn $(CURDIR)/ics55/libs.tech/klayout/python $(HOME)/.klayout/salt/ics55/python
	ln -sfn $(CURDIR)/ics55/libs.tech/klayout/tech $(HOME)/.klayout/salt/ics55/tech/ics55
	ln -sfn $(CURDIR)/ics55/libs.tech/klayout/tech/macros $(HOME)/.klayout/salt/ics55/macros
	ln -sfn $(CURDIR)/ics55/libs.tech/klayout/tech/d25 $(HOME)/.klayout/salt/ics55/d25

verify-analog:
	PDK_ROOT=$(PDK_ROOT) PDK=$(PDK) bash ics55/libs.qa/run_analog_qa.sh

verify-stdcell:
	PDK_ROOT=$(PDK_ROOT) PDK=$(PDK) bash ics55/libs.qa/run_stdcell_qa.sh

verify-digital:
	PDK_ROOT=$(PDK_ROOT) PDK=$(PDK) bash ics55/libs.qa/run_digital_qa.sh

verify-misc:
	PDK_ROOT=$(PDK_ROOT) PDK=$(PDK) bash ics55/libs.qa/run_misc_qa.sh

verify: verify-analog verify-stdcell verify-digital verify-misc
