package gitforgits_jobs_test

import data.gitforgits_jobs

frozen_developer := {
    "created": "2026-11-25T10:00:00Z",
    "inventory": {"name": "GitforGits Production"},
    "created_by": {"teams": [{"name": "Developers"}]},
    "execution_environment": {"image": "hub.gitforgits.com/gitforgits-ee:1.0.0"},
}

test_developer_blocked_during_freeze if {
    not gitforgits_jobs.decision.allowed with input as frozen_developer
}

test_release_manager_allowed_during_freeze if {
    gitforgits_jobs.decision.allowed with input as object.union(frozen_developer, {"created_by": {"teams": [{"name": "Release Managers"}]}})
}

test_developer_allowed_outside_freeze if {
    gitforgits_jobs.decision.allowed with input as object.union(frozen_developer, {"created": "2026-12-05T10:00:00Z"})
}

test_foreign_image_blocked if {
    d := gitforgits_jobs.decision with input as object.union(frozen_developer, {
        "created": "2026-12-05T10:00:00Z",
        "execution_environment": {"image": "quay.io/ansible/awx-ee:24.6.1"},
    })
    not d.allowed
}
