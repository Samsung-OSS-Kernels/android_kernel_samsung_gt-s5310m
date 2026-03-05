log=@echo [$(shell date "+%Y-%m-%d %H:%M:%S")]

KERNEL_CONFIG?=corsicave3g-native_hw03_defconfig

.PHONY:help
help:
	$(hide)echo "======================================="
	$(hide)echo "= This file wraps the build of kernel and modules"
	$(hide)echo "= make kernel: only make the kernel."
	$(hide)echo "= make mali: only make mali."
	$(hide)echo "= make clean: clean the kernel and mali"
	$(hide)echo "======================================="

all: kernel mali

.PHONY: kernel
kernel:
	$(log) "making kernel [$(KERNEL_CONFIG)]..."

	@cd common && \
	make $(KERNEL_CONFIG) && \
	make
	$(log) "kernel [$(KERNEL_CONFIG)] done"

.PHONY: mali
mali:
	$(log) "making mali..."

	@cd mali && \
	./build.sh
	$(log) "mali done"

clean:
	@cd mali && \
	cp ../common/arch/arm/configs/corsicave3g-native_hw03_defconfig ../common/.config && \
	make clean MALI_PLATFORM=scx15 BUILD=no KDIR=../common && \
	rm -rf ../common/.config
	$(log) "mali cleaned."

	@cd common && \
	make clean
	$(log) "Kernel cleaned."


