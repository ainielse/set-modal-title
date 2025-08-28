prompt --application/set_environment
set define off verify off feedback off
whenever sqlerror exit sql.sqlcode rollback
--------------------------------------------------------------------------------
--
-- Oracle APEX export file
--
-- You should run this script using a SQL client connected to the database as
-- the owner (parsing schema) of the application or as a database user with the
-- APEX_ADMINISTRATOR_ROLE role.
--
-- This export file has been automatically generated. Modifying this file is not
-- supported by Oracle and can lead to unexpected application and/or instance
-- behavior now or in the future.
--
-- NOTE: Calls to apex_application_install override the defaults below.
--
--------------------------------------------------------------------------------
begin
wwv_flow_imp.import_begin (
 p_version_yyyy_mm_dd=>'2023.04.28'
,p_release=>'23.1.5'
,p_default_workspace_id=>17979174728265404
,p_default_application_id=>218
,p_default_id_offset=>0
,p_default_owner=>'TOOLKITS'
);
end;
/
 
prompt APPLICATION 218 - Set Dialog Title Plug-in
--
-- Application Export:
--   Application:     218
--   Name:            Set Dialog Title Plug-in
--   Date and Time:   09:37 Thursday August 28, 2025
--   Exported By:     ANTON.NIELSEN@TALAN.COM
--   Flashback:       0
--   Export Type:     Component Export
--   Manifest
--     PLUGIN: 228631982629432969
--   Manifest End
--   Version:         23.1.5
--   Instance ID:     708623805210038
--

begin
  -- replace components
  wwv_flow_imp.g_mode := 'REPLACE';
end;
/
prompt --application/shared_components/plugins/dynamic_action/com_talan_set_dialog_title_ss
begin
wwv_flow_imp_shared.create_plugin(
 p_id=>wwv_flow_imp.id(228631982629432969)
,p_plugin_type=>'DYNAMIC ACTION'
,p_name=>'COM.TALAN.SET_DIALOG_TITLE_SS'
,p_display_name=>'Set Dialog Title When It Has Substitution Strings'
,p_category=>'EFFECT'
,p_plsql_code=>wwv_flow_string.join(wwv_flow_t_varchar2(
'function f_render (',
'    p_dynamic_action   in   apex_plugin.t_dynamic_action,',
'    p_plugin           in   apex_plugin.t_plugin',
') return apex_plugin.t_dynamic_action_render_result as',
'',
'    l_result            apex_plugin.t_dynamic_action_render_result;',
'    l_title             varchar2(4000);',
'    l_title_after_subs  varchar2(4000);',
'    l_page_mode         varchar2(500);',
'    ',
'begin',
'',
'    select page_title, page_mode',
'      into l_title, l_page_mode',
'      from apex_application_pages aap',
'      where application_id = :APP_ID',
'        and page_id = :APP_PAGE_ID;',
'',
'    if l_page_mode != ''Normal'' then',
'        ',
'        -- Do substitutions. ',
'        -- NOTE: Modal dialog titles automatically escape HTML. Hence, we need to set p_escape to FALSE.',
'        l_title_after_subs := apex_plugin_util.replace_substitutions(p_value => l_title, p_escape => false); ',
'',
'        -- see if page title has a substution string',
'        if l_title != l_title_after_subs then',
'                                                                 ',
'            l_result.javascript_function := ''function () { ',
'                                                      apex.util.getTopApex().jQuery(".ui-dialog-content").last().dialog("option", "title", '' ||',
'                                                        apex_javascript.add_value( p_value       => l_title_after_subs,',
'                                                                                   p_add_comma   => false',
'                                                        ) ||',
'                                                       ''); }'';',
'        end if;',
'    end if;',
'',
'    if l_result.javascript_function is null then',
'        l_result.javascript_function := ''function () { null; }'';',
'    end if;',
'    ',
'    return l_result;',
'exception',
'    when others then apex_debug.message(''Unexpected error in SET_DIALOG_TITLE_SS: %s'', sqlerrm);',
'        return l_result;',
'end;'))
,p_default_escape_mode=>'HTML'
,p_api_version=>2
,p_render_function=>'f_render'
,p_substitute_attributes=>true
,p_subscribe_plugin_settings=>true
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>This plug-in will cause modal dialog page titles to behave like normal page titles. Specifically, substitution strings (e.g &P1_LAST_NAME.) within the title will be replaced.</p>',
'<p>This DA plug-in should be added on page zero and does not require any conditions. It has been optimized for performance.</p>'))
,p_version_identifier=>'1.0'
);
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false));
commit;
end;
/
set verify on feedback on define on
prompt  ...done
