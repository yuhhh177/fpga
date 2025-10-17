# 2025-10-13T19:52:00.297946400
import vitis

client = vitis.create_client()
client.set_workspace(path="filter")

comp = client.create_hls_component(name = "filter_1_hls",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

comp = client.get_component(name="filter_1_hls")
comp.run(operation="SYNTHESIS")

comp = client.clone_component(name="filter_1_hls",new_name="filter_2_hls")

comp = client.get_component(name="filter_2_hls")
comp.run(operation="SYNTHESIS")

vitis.dispose()

