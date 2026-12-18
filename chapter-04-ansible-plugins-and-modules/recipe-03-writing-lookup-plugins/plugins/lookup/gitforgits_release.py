DOCUMENTATION = r"""
name: gitforgits_release
short_description: Read releases from the GitforGits manifest
description:
  - Returns the release record for each requested channel.
options:
  _terms:
    description: Release channels to read.
    required: true
  manifest:
    description: Manifest file name, searched in the files path.
    type: str
    default: releases.json
"""

import json

from ansible.errors import AnsibleLookupError
from ansible.plugins.lookup import LookupBase


class LookupModule(LookupBase):

    def run(self, terms, variables=None, **kwargs):
        self.set_options(var_options=variables, direct=kwargs)
        manifest = self.get_option("manifest")
        path = self.find_file_in_search_path(variables, "files", manifest)
        if not path:
            raise AnsibleLookupError(f"Manifest {manifest} not found")
        with open(path) as handle:
            releases = json.load(handle)
        results = []
        for channel in terms:
            if channel not in releases:
                raise AnsibleLookupError(f"No release on channel '{channel}'")
            results.append(releases[channel])
        return results
