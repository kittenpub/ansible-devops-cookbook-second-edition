import pytest
from ansible.errors import AnsibleFilterError

from ansible_collections.gitforgits.platform.plugins.filter.gitforgits import (
    mask_secret,
)


def test_mask_secret_keeps_prefix():
    assert mask_secret("Prod-Secret-42") == "Prod**********"


def test_mask_secret_rejects_numbers():
    with pytest.raises(AnsibleFilterError):
        mask_secret(20261110)
