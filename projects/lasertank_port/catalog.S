    .section .rodata.lasertank_catalog,"a",@progbits
    .globl lasertank_catalog
    .type lasertank_catalog,@object
lasertank_catalog:
    .incbin LASERTANK_LEVELS
    .size lasertank_catalog, . - lasertank_catalog
