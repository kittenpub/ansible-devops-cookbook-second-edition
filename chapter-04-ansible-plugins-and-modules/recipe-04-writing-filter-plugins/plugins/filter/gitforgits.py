from ansible.errors import AnsibleFilterError


def mask_secret(value, keep=4):
    if not isinstance(value, str):
        raise AnsibleFilterError("mask_secret expects a string value")
    return value[:keep] + "*" * max(len(value) - keep, 0)


class FilterModule:

    def filters(self):
        return {"mask_secret": mask_secret}
