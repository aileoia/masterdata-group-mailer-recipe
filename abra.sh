# Set any config versions here
# Docs: https://docs.coopcloud.tech/maintainers/handbook/#manage-configs
export ENTRYPOINT_VERSION=v2

# Handle the Catch-All inbox once now; add "-- --dry-run" to only print what
# a cycle would do.
#   abra app cmd <domain> app mail_once [-- --dry-run]
mail_once() {
    /abra-entrypoint.sh run-once "$@"
}

# Print the running service's last cycles.
#   abra app cmd <domain> app mail_health
mail_health() {
    /abra-entrypoint.sh health
}
