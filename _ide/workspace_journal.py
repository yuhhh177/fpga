<<<<<<< HEAD
# 2025-09-18T16:13:21.846974300
import vitis

client = vitis.create_client()
client.set_workspace(path="key")

comp = client.create_hls_component(name = "key_hls",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

comp = client.get_component(name="key_hls")
comp.run(operation="C_SIMULATION")

comp.run(operation="SYNTHESIS")

comp.run(operation="C_SIMULATION")

comp.run(operation="C_SIMULATION_DEBUG")

comp.run(operation="SYNTHESIS")

comp.run(operation="SYNTHESIS")

comp.run(operation="PACKAGE")

=======
# 2025-10-13T19:52:00.297946400
import vitis

client = vitis.create_client()
client.set_workspace(path="filter")

comp = client.create_hls_component(name = "filter_1_hls",cfg_file = ["hls_config.cfg"],template = "empty_hls_component")

comp = client.get_component(name="filter_1_hls")
comp.run(operation="SYNTHESIS")

comp = client.clone_component(name="filter_1_hls",new_name="filter_2_hls")

comp = client.get_component(name="filter_2_hls")
>>>>>>> 126dc5ce631b5e8f8552a1484e1c23e3efed92dd
comp.run(operation="SYNTHESIS")

vitis.dispose()

