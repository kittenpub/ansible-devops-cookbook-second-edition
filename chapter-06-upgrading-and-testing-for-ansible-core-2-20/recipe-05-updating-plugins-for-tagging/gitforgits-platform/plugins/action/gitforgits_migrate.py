from datetime import date

from ansible.errors import AnsibleActionFail
from ansible.plugins.action import ActionBase


class ActionModule(ActionBase):

    def run(self, tmp=None, task_vars=None):
        result = super().run(tmp, task_vars)
        freeze = self._templar.template({
            "start": task_vars.get("change_freeze_start"),
            "end": task_vars.get("change_freeze_end"),
            "reason": task_vars.get("change_freeze_reason", "a change freeze"),
        })
        today = date.today().isoformat()
        if freeze["start"] and freeze["end"] and freeze["start"] <= today <= freeze["end"]:
            raise AnsibleActionFail(
                f"Blocked by {freeze['reason']} ({freeze['start']} to {freeze['end']})")
        result.update(self._execute_module(
            module_args=self._task.args,
            task_vars=task_vars,
        ))
        return result
