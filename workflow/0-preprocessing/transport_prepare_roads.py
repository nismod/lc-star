"""Prepare the Saint Lucia RMMS road network for direct damage calculations."""

from pathlib import Path

import click
import geopandas as gpd

ROAD_TYPES = {
    "Main_Roads": "road_primary",
    "Roads": "road_secondary",
    "Paths": "road_path",
}


@click.command()
@click.option("--input", "input_path", required=True, type=click.Path(exists=True, dir_okay=False, path_type=Path))
@click.option("--output", "output_path", required=True, type=click.Path(dir_okay=False, path_type=Path))
def main(input_path, output_path):
    roads = gpd.read_file(input_path, layer="Roads_RMMS_2018", engine="pyogrio")
    roads["asset_id"] = roads["ogc_fid"]
    if roads.asset_id.isna().any() or roads.asset_id.duplicated().any():
        raise click.ClickException("Road ogc_fid values must be present and unique")
    roads["asset_type"] = roads["roads"].map(ROAD_TYPES)
    if roads.asset_type.isna().any():
        classes = roads.loc[roads.asset_type.isna(), "roads"].unique().tolist()
        raise click.ClickException(f"Unrecognised RMMS road classes: {classes}")
    output_path.parent.mkdir(parents=True, exist_ok=True)
    roads.to_parquet(output_path, index=False)


if __name__ == "__main__":
    main()
