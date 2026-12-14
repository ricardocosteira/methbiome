rule tabix:
    input:
        config["results"]["modkit"]["dir"]
    output:
        directory(config["results"]["tabix"]["dir"])
    conda:
        "../envs/main.yaml"
    params:
        threads=config["threads"]
    log:
        config["logs"]["tabix"]
    shell:
        """
        {{
        cp -R '{input}' '{output}'
        for BED in '{output}'/*.bed; do
                [ -e "$BED" ] || continue
                bgzip -@ "{params.threads}" "$BED"
                tabix -@ "{params.threads}" "$BED.gz"
            done
        }} &> '{log}'
        """
