#!/usr/bin/python
DOCUMENTATION = r"""
module: gitforgits_migrate
short_description: Apply pending GitforGits database migrations
description:
  - Runs the GitforGits command line tool and reports a change only
    when migrations were pending.
options:
  cli:
    description: Path to the GitforGits command line tool.
    type: path
    default: /usr/local/bin/gitforgits-cli
author: GitforGits
"""

RETURN = r"""
pending:
  description: Migrations that were pending before the run.
  returned: always
  type: list
  elements: str
"""

from ansible.module_utils.basic import AnsibleModule


def main():
    module = AnsibleModule(
        argument_spec=dict(
            cli=dict(type="path", default="/usr/local/bin/gitforgits-cli"),
        ),
        supports_check_mode=True,
    )
    cli = module.params["cli"]
    rc, out, err = module.run_command([cli, "status"], check_rc=True)
    pending = [] if "No pending migrations" in out else out.split()
    if pending and not module.check_mode:
        module.run_command([cli, "migrate"], check_rc=True)
    module.exit_json(changed=bool(pending), pending=pending)


if __name__ == "__main__":
    main()
