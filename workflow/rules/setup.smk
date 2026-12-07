import platform

rule install_jasmine_if_Linux_x86_64:
    localrule: True
    output:
        ".snakemake/jasmine.ok"
    conda:
        "../envs/jasmine.yaml" if (
            platform.system() == "Linux" and platform.machine() == "x86_64"
        ) else None
    shell:
        "mkdir -p .snakemake && touch {output}"

rule setup:
    localrule: True
    input:
        config["resources"]["dorado"]["dir"],
        config["resources"]["kraken2_db"]["dir"],
        ".snakemake/jasmine.ok"
    conda:
        "../envs/main.yaml"
