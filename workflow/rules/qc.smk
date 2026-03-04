rule fastqc_raw:
    input:
        r1 = os.path.join(RAW_DIR, "{sample}_1.fastq"),
        r2 = os.path.join(RAW_DIR, "{sample}_2.fastq")
    output:
        html1 = os.path.join(RESULTS_DIR, "qc", "fastqc", "{sample}_1_fastqc.html"),
        zip1  = os.path.join(RESULTS_DIR, "qc", "fastqc", "{sample}_1_fastqc.zip"),
        html2 = os.path.join(RESULTS_DIR, "qc", "fastqc", "{sample}_2_fastqc.html"),
        zip2  = os.path.join(RESULTS_DIR, "qc", "fastqc", "{sample}_2_fastqc.zip")
    conda:
        "../envs/qc.yaml"
    threads: 2
    shell:
        r"""
        mkdir -p {RESULTS_DIR}/qc/fastqc
        fastqc -t {threads} -o {RESULTS_DIR}/qc/fastqc {input.r1} {input.r2}
        """

rule multiqc:
    input:
        expand(os.path.join(RESULTS_DIR, "qc", "fastqc", "{sample}_1_fastqc.zip"), sample=SAMPLES),
        expand(os.path.join(RESULTS_DIR, "qc", "fastqc", "{sample}_2_fastqc.zip"), sample=SAMPLES)
    output:
        os.path.join(RESULTS_DIR, "qc", "multiqc_report.html")
    params:
        extra = config.get("multiqc", {}).get("extra", "")
    conda:
        "../envs/multiqc.yaml"
    shell:
        r"""
        mkdir -p {RESULTS_DIR}/qc
        multiqc {params.extra} {RESULTS_DIR}/qc/fastqc -o {RESULTS_DIR}/qc --force --filename multiqc_report.html
        """
