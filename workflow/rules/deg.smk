rule deg:
    input:
        counts = os.path.join(RESULTS_DIR, "counts", "featureCounts.txt"),
        samplesheet = config["samplesheet"]
    output:
        os.path.join(RESULTS_DIR, "DEG", "DEG_report.html")
    conda:
        "../envs/deg.yaml"
    script:
        "../src/deg.Rmd"
