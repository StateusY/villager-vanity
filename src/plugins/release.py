import logging
import os

from beet import Context, Language

LOGGER = logging.getLogger(__name__)


def beet_default(ctx: Context):
    """Package the datapack for release"""
    # Get git tag if available
    ref = os.getenv("GITHUB_REF_NAME")
    ref_type = os.getenv("GITHUB_REF_TYPE")

    # Use project version, unless git tag exists
    version = f"v{ctx.project_version}"
    if ref_type == "tag":
        version = ref

    # Set version
    lang = ctx.assets.languages["villager_vanity:en_us"].data
    lang["villager_vanity.version"] = version
    ctx.assets["villager_vanity:en_us"] = Language(lang)

    # Save datapack
    data_pack_path = ctx.directory / ".build" / f"{ctx.project_name}_{version}_data_pack"
    ctx.data.save(path=data_pack_path, overwrite=True, zipped=True)
    ctx.data.save(path=data_pack_path, overwrite=True)

    # Save resourcepack
    resource_pack_path = ctx.directory / ".build" / f"{ctx.project_name}_{version}_resource_pack"
    ctx.assets.save(path=resource_pack_path, overwrite=True, zipped=True)
    ctx.assets.save(path=resource_pack_path, overwrite=True)