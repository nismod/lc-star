from damages.jba import discover_rasters


def jba_flood_rasters(wildcards):
    input_dir = "{data}/incoming/hazard/flood/JBA".format(data=wildcards.data)
    subperil = wildcards.subperil.removeprefix("subperil-")
    return [str(path) for path in discover_rasters(input_dir, subperil).values()]


rule prepare_jba_flooding:
    input:
        rasters = jba_flood_rasters,
        script = "workflow/0-preprocessing/flood_prepare_jba.py",
        inventory = "src/damages/jba.py",
    output:
        cube = directory("{data}/processed/hazard/rp/peril-flood/{subperil}/source-jba.zarr"),
    wildcard_constraints:
        subperil = r"subperil-(fluvial|pluvial|coastal)",
    params:
        input_dir = "{data}/incoming/hazard/flood/JBA",
        subperil = lambda wildcards: wildcards.subperil.removeprefix("subperil-"),
    shell:
        """
        python {input.script:q} \
            --input-dir {params.input_dir:q} \
            --subperil {params.subperil:q} \
            --output {output.cube:q}
        """
