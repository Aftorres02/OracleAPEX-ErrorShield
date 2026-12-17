create or replace package elab_automation_api
as
-- =============================================================================
-- Package: elab_automation_api
-- Purpose: Error Lab demo (app 10402). Support code for the ten APEX
--          Automations the lab app owns: three of them fail on purpose and
--          report themselves to ErrorShield, so their errors reach the admin
--          app's Incidents page (10400) like any other consumer error.
--
--          Lives in the CONSUMER schema, next to the app that owns the
--          automations. Reaches ErrorShield and Logger only through the
--          synonyms created by scripts/consumer/create_ersh_synonyms.sql and
--          scripts/consumer/create_logger_synonyms.sql.
--
-- @author  Angel Flores (Consultant)
-- @created October 04, 2026
-- @ticket  ERSH-050, ERSH-053
-- =============================================================================

  gc_application_id constant number := 10402;


  /**
   * Records a failed automation action in ErrorShield (one Logger error plus
   * one incident hit). Never raises: the caller re-raises its own error.
   */
  procedure report_failure(
      p_static_id                               in varchar2
    , p_sqlcode                                 in number
    , p_error_message                           in varchar2
  );


  /**
   * Enables every scheduled automation of the lab app except the one meant
   * to stay disabled. `apex import` brings every schedule in as Disabled.
   */
  procedure enable_schedules;


  /** Runs every enabled automation of the lab app once, right now. */
  procedure execute_all;


end elab_automation_api;
/
