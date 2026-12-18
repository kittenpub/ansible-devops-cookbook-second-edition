DOCUMENTATION = r"""
name: gitforgits_notify
type: notification
short_description: Post a playbook summary to a chat webhook
description:
  - Sends one message per playbook run to an incoming webhook.
options:
  webhook_url:
    description: Incoming webhook that receives the summary.
    required: true
    env:
      - name: GITFORGITS_WEBHOOK_URL
    ini:
      - section: callback_gitforgits_notify
        key: webhook_url
"""

import json
import os

from ansible.module_utils.urls import open_url
from ansible.plugins.callback import CallbackBase


class CallbackModule(CallbackBase):

    CALLBACK_VERSION = 2.0
    CALLBACK_TYPE = "notification"
    CALLBACK_NAME = "gitforgits_notify"
    CALLBACK_NEEDS_ENABLED = True

    def v2_playbook_on_start(self, playbook):
        self.playbook = os.path.basename(playbook._file_name)

    def v2_playbook_on_stats(self, stats):
        failed = sorted(set(stats.failures) | set(stats.dark))
        changes = sum(stats.changed.values())
        icon = ":x:" if failed else ":white_check_mark:"
        outcome = f"failed on {', '.join(failed)}" if failed else "succeeded"
        message = (f"{icon} {self.playbook} {outcome} | "
                   f"hosts: {len(stats.processed)} | changes: {changes}")
        try:
            open_url(self.get_option("webhook_url"), method="POST",
                     data=json.dumps({"text": message}),
                     headers={"Content-Type": "application/json"})
        except Exception as err:
            self._display.warning(f"Notification not sent: {err}")
