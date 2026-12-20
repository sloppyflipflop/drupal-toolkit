# Sourced by sandbox/scripts/setup after checking the project and distribution.
# Keep local changes here so the exported Webspark starter stays independent.

mounted_modules=(layout_builder_clipboard playground_isolation)

disabled=(
  asusf_installer_forms acquia_purge purge_drush purge_processor_cron
  purge_processor_lateruntime purge_queuer_coretags purge_ui purge
)

check_requirements() {
  [[ -f composer.lock && -f package-lock.json && -f docroot/modules/custom/playground_isolation/playground_isolation.info.yml ]] ||
    fail "Missing lockfiles or Playground Isolation. Check the project checkout."
  [[ "$profile" == webspark ]] || fail "Unexpected profile. Existing sites cannot be switched by changing the selector."
}

install_dependencies() {
  ddev composer install --no-interaction
  ddev exec npm ci
}

configure_site() {
  ddev drush pm:enable playground_isolation -y
  # Keep the confirmation so unexpected dependent modules can be reviewed.
  ddev drush pm:uninstall "${disabled[@]}"
}

check_modules() {
  local modules module
  modules=$(ddev drush pm:list --status=enabled --type=module --format=list) ||
    fail "Cannot read the module list."
  grep -Fxq playground_isolation <<< "$modules" || fail "Playground Isolation is disabled."
  for module in "${disabled[@]}"; do
    if grep -Fxq "$module" <<< "$modules"; then
      fail "$module is still enabled. Review the site manually."
    fi
  done
}
