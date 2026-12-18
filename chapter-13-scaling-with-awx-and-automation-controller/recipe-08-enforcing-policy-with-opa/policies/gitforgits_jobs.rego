package gitforgits_jobs

freeze_start := time.parse_rfc3339_ns("2026-11-23T00:00:00Z")

freeze_end := time.parse_rfc3339_ns("2026-12-02T00:00:00Z")

in_freeze if {
    created := time.parse_rfc3339_ns(input.created)
    created >= freeze_start
    created < freeze_end
}

production if input.inventory.name == "GitforGits Production"

release_manager if {
    some team in input.created_by.teams
    team.name == "Release Managers"
}

violations contains msg if {
    production
    in_freeze
    not release_manager
    msg := "Production is frozen for Black Friday until 1 December"
}

violations contains msg if {
    production
    not startswith(input.execution_environment.image, "hub.gitforgits.com/")
    msg := sprintf("Execution environment %s is not from our private hub", [input.execution_environment.image])
}

decision := {
    "allowed": count(violations) == 0,
    "violations": violations,
}
