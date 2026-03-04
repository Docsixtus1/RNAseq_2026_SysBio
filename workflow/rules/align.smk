rule hisat2_align:
    input:
        r1 = os.path.join(RESULTS_DIR, "fastp", "{sample}_1.trim.fastq.gz"),
        r2 = os.path.join(RESULTS_DIR, "fastp", "{sample}_2.trim.fastq.gz")
    output:
        bam    = os.path.join(RESULTS_DIR, "align", "{sample}.sorted.bam"),
        bai    = os.path.join(RESULTS_DIR, "align", "{sample}.sorted.bam.bai"),
        summary = os.path.join(RESULTS_DIR, "align", "{sample}.summary.txt")
    params:
        index = config["hisat2_index_prefix"]
    conda:
        "../envs/align.yaml"
    threads: 8
    shell:
        r"""
        mkdir -p {RESULTS_DIR}/align
        hisat2 -p {threads} \
            -x {params.index} \
            -1 {input.r1} -2 {input.r2} \
            --new-summary --summary-file {output.summary} \
            | samtools sort -@ {threads} -o {output.bam}
        samtools index {output.bam}
        """
