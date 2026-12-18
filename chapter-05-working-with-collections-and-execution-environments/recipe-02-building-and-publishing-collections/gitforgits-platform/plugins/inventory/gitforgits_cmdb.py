DOCUMENTATION = r"""
name: gitforgits_cmdb
short_description: Build hosts from the GitforGits CMDB export
description:
  - Adds every live record in the CMDB export as a host.
extends_documentation_fragment:
  - constructed
options:
  plugin:
    description: Marks this file for the gitforgits_cmdb plugin.
    required: true
    choices: [gitforgits.platform.gitforgits_cmdb]
  export:
    description: Path to the CMDB JSON export.
    type: path
    required: true
"""

import json

from ansible.errors import AnsibleParserError
from ansible.plugins.inventory import BaseInventoryPlugin, Constructable


class InventoryModule(BaseInventoryPlugin, Constructable):

    NAME = "gitforgits_cmdb"

    def verify_file(self, path):
        return super().verify_file(path) and path.endswith(".cmdb.yml")

    def parse(self, inventory, loader, path, cache=True):
        super().parse(inventory, loader, path, cache)
        self._read_config_data(path)
        try:
            with open(self.get_option("export")) as handle:
                records = json.load(handle)
        except (OSError, ValueError) as err:
            raise AnsibleParserError(f"Cannot read CMDB export: {err}")
        strict = self.get_option("strict")
        for record in records:
            if record["status"] != "live":
                continue
            host = self.inventory.add_host(record["fqdn"])
            self.inventory.set_variable(host, "ansible_host", record["ip"])
            for key in ("role", "env", "owner"):
                self.inventory.set_variable(host, f"cmdb_{key}", record[key])
            hostvars = self.inventory.get_host(host).get_vars()
            self._set_composite_vars(
                self.get_option("compose"), hostvars, host, strict)
            self._add_host_to_composed_groups(
                self.get_option("groups"), hostvars, host, strict)
            self._add_host_to_keyed_groups(
                self.get_option("keyed_groups"), hostvars, host, strict)
