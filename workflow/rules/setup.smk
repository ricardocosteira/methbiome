import platform

rule setup:
    input:
        config["resources"]["dorado"]["dir"],
        config["resources"]["kraken2_db"]["dir"]
    conda:
        "../envs/jasmine.yaml" if (
            platform.system() == "Linux" and platform.machine() == "x86_64"
        ) else None
