rule fastp:
    input:
        r1 = os.path.join(RAW_DIR, "{sample}_1.fastq"),
        r2 = os.path.join(RAW_DIR, "{sample}_2.fastq")
    output:
        r1 = os.path.join(RESULTS_DIR, "fastp", "{sample}_1.trim.fastq.gz"),
        r2 = os.path.join(RESULTS_DIR, "fastp", "{sample}_2.trim.fastq.gz"),
        html = os.path.join(RESULTS_DIR, "fastp", "{sample}.fastp.html"),
        json = os.path.join(RESULTS_DIR, "fastp", "{sample}.fastp.json")
    params:
        qual = config["fastp"]["qualified_quality_phred"],
        minlen = config["fastp"]["length_required"]
    conda:
        "../envs/fastp.yaml"
    threads: 4
    shell:
        r"""
        mkdir -p {RESULTS_DIR}/fastp
        fastp \
            -i {input.r1} -I {input.r2} \
            -o {output.r1} -O {output.r2} \
            -h {output.html} -j {output.json} \
            -q {params.qual} \
            --length_required {params.minlen} \
            -w {threads}
        """
