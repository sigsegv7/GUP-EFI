LDFLAGS = \
        -target x86_64-unknown-windows \
        -nostdlib \
        -Wl,-entry:efi_main \
        -Wl,-subsystem:efi_application \
        -fuse-ld=lld-link

.PHONY: all
all:
	gup efi.gup -fwin64
	clang $(LDFLAGS) gupgen.obj -o BOOTX64.EFI
	rm gupgen.obj
	bash mkiso.sh

.PHONY: run
run:
	qemu-system-x86_64 -bios ovmf.fd -cdrom boot.iso
