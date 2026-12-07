rule sequali:
    input:
        config["results"]["bam_dir"]
    output:
        directory(config["results"]["qc"]["sequali"]["dir"])
    conda:
        "../envs/main.yaml"
    params:
        threads=config["threads"]
    log:
        config["logs"]["sequali"]
    shell:
        """
        {{
            mkdir -p '{output}'

            for uBAM in '{input}'/*.bam; do
                [ -e "$uBAM" ] || continue

                filename_with_extension="$(basename "$uBAM")"
                filename_without_extension="${{filename_with_extension%.*}}"
                sequali -t "{params.threads}" --html "$filename_without_extension.html" --json "$filename_without_extension.json" "$uBAM" --outdir '{output}'
            done
        }} &> '{log}'
        """
