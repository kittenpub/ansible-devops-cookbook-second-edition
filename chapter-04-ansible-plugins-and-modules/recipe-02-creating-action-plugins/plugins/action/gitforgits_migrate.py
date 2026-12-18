from datetime import date

from ansible.errors import AnsibleActionFail
from ansible.plugins.action import ActionBase


class ActionModule(ActionBase):

    def run(self, tmp=None, task_vars=None):
        result = super().run(tmp, task_vars)
        start = task_vars.get("change_freeze_start")
        end = task_vars.get("change_freeze_end")
        today = date.today().isoformat()
        if start and end and start <= today <= end:
            reason = task_vars.get("change_freeze_reason", "a change freeze")
            raise AnsibleActionFail(f"Blocked by {reason} ({start} to {end})")
        result.update(self._execute_module(
            module_name="gitforgits_migrate",
            module_args=self._task.args,
            task_vars=task_vars,
        ))
        return result
