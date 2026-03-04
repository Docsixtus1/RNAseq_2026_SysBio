rule featurecounts:
    input:
        bams = expand(os.path.join(RESULTS_DIR, "align", "{sample}.sorted.bam"), sample=SAMPLES),
        gtf  = config["gtf_url"]
    output:
        counts  = os.path.join(RESULTS_DIR, "counts", "featureCounts.txt"),
        summary = os.path.join(RESULTS_DIR, "counts", "featureCounts.txt.summary")
    params:
        strand  = config["featurecounts"]["strand"],
        threads = config["featurecounts"]["threads"]
    conda:
        "../envs/counts.yaml"
    shell:
        r"""
        mkdir -p {RESULTS_DIR}/counts
        featureCounts \
            -T {params.threads} \
            -s {params.strand} \
            -t exon -g gene_id \
            -p \
            -a {input.gtf} \
            -o {output.counts} \
            {input.bams}
        """
