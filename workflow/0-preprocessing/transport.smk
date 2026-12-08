rule prepare_roads:
    input:
        roads = "{data}/incoming/asset/transport/Roads_rmms_2018.gpkg",
        script = "workflow/0-preprocessing/transport_prepare_roads.py",
    output:
        roads = "{data}/processed/asset/transport/road.gpq",
    shell:
        "python {input.script:q} --input {input.roads:q} --output {output.roads:q}"
