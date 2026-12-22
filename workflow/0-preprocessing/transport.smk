rule prepare_roads:
    input:
        roads = "{data}/incoming/asset/transport/Roads_rmms_2018.gpkg",
        script = "workflow/0-preprocessing/transport_prepare_roads.py",
    output:
        roads = "{data}/processed/asset/transport/road.gpq",
    shell:
        "python {input.script:q} --input {input.roads:q} --output {output.roads:q}"


rule prepare_airports:
    input:
        airports = "{data}/incoming/asset/transport/airports.gpkg",
        script = "workflow/0-preprocessing/transport_prepare_airports.py",
    output:
        airports = "{data}/processed/asset/transport/airport.gpq",
    shell:
        "python {input.script:q} --input {input.airports:q} --output {output.airports:q}"


rule prepare_ports:
    input:
        ports = "{data}/incoming/asset/transport/ports.gpkg",
        script = "workflow/0-preprocessing/transport_prepare_ports.py",
    output:
        ports = "{data}/processed/asset/transport/port.gpq",
    shell:
        "python {input.script:q} --input {input.ports:q} --output {output.ports:q}"
