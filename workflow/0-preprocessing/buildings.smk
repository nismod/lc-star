"""
Rules to prepare building assets.
"""

rule prepare_buildings:
    input:
        buildings = "{data}/incoming/asset/building/building_polygons.gpkg",
        script = "workflow/0-preprocessing/buildings_prepare_buildings.py",
    output:
        buildings = "{data}/processed/asset/building/building.gpq",
    shell:
        "python {input.script:q} --input {input.buildings:q} --output {output.buildings:q}"
