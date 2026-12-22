"""
Rules to prepare water (potable supply and wastewater) assets.
"""

WATER_POTABLE_LAYERS = [
    "WTP",
    "WTP_intakes",
    "WTP_pump_stations",
    "WTP_storage_tanks",
]

WATER_WASTE_LAYERS = [
    "WWTP",
    "WW_pump_stations",
]


def gpkg_inputs(wildcards, input):
    return " ".join(f"--input '{path}'" for path in input.layers)


rule prepare_water_potable:
    input:
        layers = expand("{{data}}/incoming/asset/water/{layer}.gpkg", layer=WATER_POTABLE_LAYERS),
        script = "workflow/0-preprocessing/water_prepare_potable.py",
    output:
        potable = "{data}/processed/asset/water/potable-water.gpq",
    params:
        inputs = gpkg_inputs,
    shell:
        "python {input.script:q} {params.inputs} --output {output.potable:q}"


rule prepare_water_waste:
    input:
        layers = expand("{{data}}/incoming/asset/water/{layer}.gpkg", layer=WATER_WASTE_LAYERS),
        script = "workflow/0-preprocessing/water_prepare_waste.py",
    output:
        waste = "{data}/processed/asset/water/waste-water.gpq",
    params:
        inputs = gpkg_inputs,
    shell:
        "python {input.script:q} {params.inputs} --output {output.waste:q}"
