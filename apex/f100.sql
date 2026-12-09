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
 p_version_yyyy_mm_dd=>'2026.04.07'
,p_release=>'26.2.1'
,p_default_workspace_id=>8573845664339331
,p_default_application_id=>100
,p_default_id_offset=>0
,p_default_owner=>'WKSP_P2P'
);
end;
/
 
prompt APPLICATION 100 - PIM - Procure to Pay
--
-- Application Export:
--   Application:     100
--   Name:            PIM - Procure to Pay
--   Date and Time:   09:19 Tuesday December 8, 2026
--   Exported By:     BASKAR
--   Flashback:       0
--   Export Type:     Application Export
--     Pages:                     20
--       Items:                    3
--       Processes:               20
--       Regions:                 37
--       Buttons:                  1
--     Shared Components:
--       Logic:
--         Build Options:          1
--       Navigation:
--         Lists:                  3
--         Breadcrumbs:            1
--           Entries:             18
--       Security:
--         Authentication:         1
--         Authorization:          1
--       User Interface:
--         Themes:                 1
--         Templates:
--         LOVs:                  11
--       PWA:
--       Globalization:
--       Reports:
--       E-Mail:
--     Supporting Objects:  Included
--   Version:         26.2.1
--   Instance ID:     8556989048744423
--

prompt --application/delete_application
begin
wwv_flow_imp.remove_flow(wwv_flow.g_flow_id);
end;
/
prompt --application/create_application
begin
wwv_imp_workspace.create_flow(
 p_id=>wwv_flow.g_flow_id
,p_owner=>nvl(wwv_flow_application_install.get_schema,'WKSP_P2P')
,p_name=>nvl(wwv_flow_application_install.get_application_name,'PIM - Procure to Pay')
,p_alias=>nvl(wwv_flow_application_install.get_application_alias,'PIM')
,p_page_view_logging=>'YES'
,p_page_protection_enabled_y_n=>'Y'
,p_checksum_salt=>'6BCBC8EAE1C58AD8AA9786DA582F9D53624869FDCA9337BE5EC2A5ABAA03F79F'
,p_bookmark_checksum_function=>'SH512'
,p_compatibility_mode=>'26.1'
,p_flow_language=>'en'
,p_flow_language_derived_from=>'FLOW_PRIMARY_LANGUAGE'
,p_allow_feedback_yn=>'Y'
,p_date_format=>'DS'
,p_timestamp_format=>'DS'
,p_timestamp_tz_format=>'DS'
,p_flow_image_prefix=>nvl(wwv_flow_application_install.get_image_prefix,'')
,p_authentication_id=>wwv_flow_imp.id(9031435582617541)
,p_application_tab_set=>1
,p_logo_type=>'T'
,p_logo_text=>'PIM - Procure to Pay'
,p_proxy_server=>nvl(wwv_flow_application_install.get_proxy,'')
,p_no_proxy_domains=>nvl(wwv_flow_application_install.get_no_proxy_domains,'')
,p_flow_version=>'Release 1.0'
,p_flow_status=>'AVAILABLE_W_EDIT_LINK'
,p_browser_cache=>'N'
,p_browser_frame=>'D'
,p_authorize_batch_job=>'N'
,p_rejoin_existing_sessions=>'N'
,p_csv_encoding=>'Y'
,p_substitution_string_01=>'APP_NAME'
,p_substitution_value_01=>'PIM - Procure to Pay'
,p_created_on=>wwv_flow_imp.dz('20261208085458Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208090423Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_app_file_prefix,'')
,p_files_version=>2461383085500
,p_version_scn=>'51368880624276'
,p_print_server_type=>'NATIVE'
,p_file_storage=>'DB'
,p_is_pwa=>'Y'
,p_pwa_is_installable=>'N'
,p_pwa_is_push_enabled=>'N'
,p_theme_id=>42
,p_home_url=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_login_url=>'f?p=&APP_ID.:LOGIN:&APP_SESSION.::&DEBUG.:::'
,p_theme_style_by_user_pref=>false
,p_built_with_love=>false
,p_global_page_id=>0
,p_navigation_list_id=>wwv_flow_imp.id(9032300221617556)
,p_navigation_list_position=>'SIDE'
,p_navigation_list_template_id=>2471166859590295591
,p_nav_list_template_options=>'#DEFAULT#:t-TreeNav--styleA:js-navCollapsed--hidden'
,p_nav_bar_type=>'LIST'
,p_nav_bar_list_id=>wwv_flow_imp.id(9033126793617627)
,p_nav_bar_list_template_id=>2850970698196720012
,p_nav_bar_template_options=>'#DEFAULT#'
);
end;
/
prompt --application/plugin_settings
begin
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9027160262617483)
,p_plugin_type=>'DYNAMIC ACTION'
,p_plugin=>'NATIVE_OPEN_AI_ASSISTANT'
,p_version_scn=>'SH256:NcagEyRP_F17oe14bnrSYSYienkBgpdRSvH17g_NxoE'
,p_created_on=>wwv_flow_imp.dz('20261208085458Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085459Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9027635099617514)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_COLOR_PICKER'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'mode', 'FULL')).to_clob
,p_version_scn=>'SH256:FJR60MFzlfEjx0PvnpYBK4631rNeUHXaF3eGFKxcTgE'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085459Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9027967363617515)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_DATE_PICKER_APEX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'appearance_behavior', 'MONTH-PICKER:YEAR-PICKER:TODAY-BUTTON',
  'days_outside_month', 'VISIBLE',
  'show_on', 'FOCUS',
  'time_increment', '15')).to_clob
,p_version_scn=>'SH256:dQTHqehcDG0h-d-qmHe5lf-DuViElEHDw9zMkscLr6M'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085459Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9028219023617517)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_GEOCODED_ADDRESS'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'background', 'default',
  'display_as', 'LIST',
  'map_preview', 'POPUP:ITEM',
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:CU9J9l4sUtY-UffjdBCosfDW6ER-I0swXpw8GekLiYQ'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085459Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9029147856617521)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SELECT_MANY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_values_as', 'separated')).to_clob
,p_version_scn=>'SH256:jJTPfH8wphTXe7ahDytF6PbWlPl1mXrDRYylCDda0k0'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085459Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9027490137617512)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_SINGLE_CHECKBOX'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'checked_value', 'Y',
  'unchecked_value', 'N')).to_clob
,p_version_scn=>'SH256:oAqKgc-cSRXHDMjfwwNIgo78WqYXKjQz8MWGBG6Euj0'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085459Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9028535540617518)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_STAR_RATING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'default_icon', 'fa-star',
  'tooltip', '#VALUE#')).to_clob
,p_version_scn=>'SH256:uT4QhQbZQY61UFxAGl7ieo2urrCo8jUsFNprrg7lGHo'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085459Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9028896033617520)
,p_plugin_type=>'ITEM TYPE'
,p_plugin=>'NATIVE_YES_NO'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_style', 'SWITCH_CB',
  'off_value', 'N',
  'on_value', 'Y')).to_clob
,p_version_scn=>'SH256:wAjuCAsVhoIbbuKGWTMQ__Rd_YS_sY9KgWhpqOO11mc'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085459Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9029482075617523)
,p_plugin_type=>'PROCESS TYPE'
,p_plugin=>'NATIVE_GEOCODING'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'match_mode', 'RELAX_HOUSE_NUMBER')).to_clob
,p_version_scn=>'SH256:GIeRbUJQ8yKfen6-dFvkghmSUZXFoUAXCCTNRhCJgh0'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085459Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9029775667617524)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_DISPLAY_SELECTOR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'include_slider', 'Y')).to_clob
,p_version_scn=>'SH256:4M27aN0U-JyQ0prILtI8ITLXOphqUdO-xWNcwkSL1SI'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085459Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9030032884617525)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_IR'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'actions_menu_structure', 'IG',
  'auto_ir_reset_button', 'Y')).to_clob
,p_version_scn=>'SH256:TC1mqO_n1hWvorH6XHVejgQzJq9VjDsWoq0rKaIQUNo'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085459Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9030337067617527)
,p_plugin_type=>'REGION TYPE'
,p_plugin=>'NATIVE_MAP_REGION'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_vector_tile_layers', 'Y')).to_clob
,p_version_scn=>'SH256:vJP7K77hiNj1R2RE6dHVyRAhlmxDg6KGn4yRE20J9Qw'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085459Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9030937910617530)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_ADFBC'
,p_version_scn=>'SH256:fiSZ-OfcUl-d0e0dtJUYffG7q61xKsHlomsv7ZU1BMw'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085459Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_plugin_setting(
 p_id=>wwv_flow_imp.id(9030609075617529)
,p_plugin_type=>'WEB SOURCE TYPE'
,p_plugin=>'NATIVE_BOSS'
,p_version_scn=>'SH256:dRkCWi6vQMhdQUSqb0QlRls9iYcsZ93IPYrbTqFqJFE'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085459Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_bar
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(9033126793617627)
,p_name=>'Navigation Bar'
,p_static_id=>'navigation-bar'
,p_version_scn=>'SH256:vnb1-G39r80BPE-5P2Enpuf0sMSVvBeNQDVbFiNwRto'
,p_created_on=>wwv_flow_imp.dz('20261208085500Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085521Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9470107821619697)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'&APP_USER.'
,p_static_id=>'app-user'
,p_list_item_link_target=>'#'
,p_list_item_icon=>'fa-user'
,p_list_text_02=>'has-username'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9470745358619700)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'---'
,p_static_id=>'list_item'
,p_list_item_link_target=>'separator'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(9470107821619697)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085521Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085521Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9471173842619702)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Sign Out'
,p_static_id=>'sign-out'
,p_list_item_link_target=>'&LOGOUT_URL.'
,p_list_item_icon=>'fa-sign-out'
,p_list_item_disp_cond_type=>'USER_IS_NOT_PUBLIC_USER'
,p_parent_list_item_id=>wwv_flow_imp.id(9470107821619697)
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085521Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085521Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/navigation/lists/navigation_menu
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(9032300221617556)
,p_name=>'Navigation Menu'
,p_static_id=>'navigation-menu'
,p_version_scn=>'SH256:_cq_Bfx_jCixV9MGCmDobOtabOXOXCgAZjPY92fyCLg'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208090419Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9472712289673544)
,p_list_item_display_sequence=>180
,p_list_item_link_text=>'3-Way Match'
,p_static_id=>'3-way-match'
,p_list_item_link_target=>'f?p=&APP_ID.:18:&APP_SESSION.::&DEBUG.:::'
,p_list_item_current_type=>'COLON_DELIMITED_PAGE_LIST'
,p_list_item_current_for_pages=>'18'
,p_created_on=>wwv_flow_imp.dz('20261208090419Z')
,p_updated_on=>wwv_flow_imp.dz('20261208090419Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9197042507618743)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>'Approval History'
,p_static_id=>'approval-history'
,p_list_item_link_target=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085511Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085511Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9212083829618800)
,p_list_item_display_sequence=>100
,p_list_item_link_text=>'Audit History'
,p_static_id=>'audit-history'
,p_list_item_link_target=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085512Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085512Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9319761848619203)
,p_list_item_display_sequence=>160
,p_list_item_link_text=>'Departments'
,p_static_id=>'departments'
,p_list_item_link_target=>'f?p=&APP_ID.:16:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085516Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085516Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9333795347619253)
,p_list_item_display_sequence=>170
,p_list_item_link_text=>'Employees'
,p_static_id=>'employees'
,p_list_item_link_target=>'f?p=&APP_ID.:17:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085516Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085516Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9065665499617875)
,p_list_item_display_sequence=>10
,p_list_item_link_text=>'Home'
,p_static_id=>'home'
,p_list_item_link_target=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-home'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9301858417619132)
,p_list_item_display_sequence=>150
,p_list_item_link_text=>'Invoice Lines'
,p_static_id=>'invoice-lines'
,p_list_item_link_target=>'f?p=&APP_ID.:15:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085515Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085515Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9125005529618472)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Invoices'
,p_static_id=>'invoices'
,p_list_item_link_target=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085508Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9160847255618609)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Items'
,p_static_id=>'items'
,p_list_item_link_target=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085510Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9177868476618671)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'Payments'
,p_static_id=>'payments'
,p_list_item_link_target=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085510Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9266346690619000)
,p_list_item_display_sequence=>130
,p_list_item_link_text=>'PO Lines'
,p_static_id=>'po-lines'
,p_list_item_link_target=>'f?p=&APP_ID.:13:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085514Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085514Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9086237011618325)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Purchase Orders'
,p_static_id=>'purchase-orders'
,p_list_item_link_target=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085507Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085507Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9285377411619070)
,p_list_item_display_sequence=>140
,p_list_item_link_text=>'Receipt Lines'
,p_static_id=>'receipt-lines'
,p_list_item_link_target=>'f?p=&APP_ID.:14:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085514Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085514Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9107760239618409)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Receipts'
,p_static_id=>'receipts'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085508Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9248823137618933)
,p_list_item_display_sequence=>120
,p_list_item_link_text=>'Requisition Lines'
,p_static_id=>'requisition-lines'
,p_list_item_link_target=>'f?p=&APP_ID.:12:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085513Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085513Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9067113347617887)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Requisitions'
,p_static_id=>'requisitions'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9225903439618850)
,p_list_item_display_sequence=>110
,p_list_item_link_text=>'Supplier Sites'
,p_static_id=>'supplier-sites'
,p_list_item_link_target=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085512Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085512Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9144951187618546)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Suppliers'
,p_static_id=>'suppliers'
,p_list_item_link_target=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085509Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085509Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/navigation/lists/page_navigation
begin
wwv_flow_imp_shared.create_list(
 p_id=>wwv_flow_imp.id(9460304960619660)
,p_name=>'Page Navigation'
,p_static_id=>'page-navigation'
,p_version_scn=>'SH256:CmrWgIp7hd2-H2TlHTtBrr0DNBEuGtphay2MNK_UgOo'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9464335624619672)
,p_list_item_display_sequence=>90
,p_list_item_link_text=>'Approval History'
,p_static_id=>'approval-history'
,p_list_item_link_target=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9464811879619674)
,p_list_item_display_sequence=>100
,p_list_item_link_text=>'Audit History'
,p_static_id=>'audit-history'
,p_list_item_link_target=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9467838046619683)
,p_list_item_display_sequence=>160
,p_list_item_link_text=>'Departments'
,p_static_id=>'departments'
,p_list_item_link_target=>'f?p=&APP_ID.:16:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9468377203619685)
,p_list_item_display_sequence=>170
,p_list_item_link_text=>'Employees'
,p_static_id=>'employees'
,p_list_item_link_target=>'f?p=&APP_ID.:17:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9467347503619681)
,p_list_item_display_sequence=>150
,p_list_item_link_text=>'Invoice Lines'
,p_static_id=>'invoice-lines'
,p_list_item_link_target=>'f?p=&APP_ID.:15:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9462350117619666)
,p_list_item_display_sequence=>50
,p_list_item_link_text=>'Invoices'
,p_static_id=>'invoices'
,p_list_item_link_target=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9463356119619669)
,p_list_item_display_sequence=>70
,p_list_item_link_text=>'Items'
,p_static_id=>'items'
,p_list_item_link_target=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9463838188619671)
,p_list_item_display_sequence=>80
,p_list_item_link_text=>'Payments'
,p_static_id=>'payments'
,p_list_item_link_target=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9466334775619678)
,p_list_item_display_sequence=>130
,p_list_item_link_text=>'PO Lines'
,p_static_id=>'po-lines'
,p_list_item_link_target=>'f?p=&APP_ID.:13:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9461334571619663)
,p_list_item_display_sequence=>30
,p_list_item_link_text=>'Purchase Orders'
,p_static_id=>'purchase-orders'
,p_list_item_link_target=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9466837859619680)
,p_list_item_display_sequence=>140
,p_list_item_link_text=>'Receipt Lines'
,p_static_id=>'receipt-lines'
,p_list_item_link_target=>'f?p=&APP_ID.:14:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9461863714619665)
,p_list_item_display_sequence=>40
,p_list_item_link_text=>'Receipts'
,p_static_id=>'receipts'
,p_list_item_link_target=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9465853293619677)
,p_list_item_display_sequence=>120
,p_list_item_link_text=>'Requisition Lines'
,p_static_id=>'requisition-lines'
,p_list_item_link_target=>'f?p=&APP_ID.:12:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9460843355619662)
,p_list_item_display_sequence=>20
,p_list_item_link_text=>'Requisitions'
,p_static_id=>'requisitions'
,p_list_item_link_target=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9465348929619675)
,p_list_item_display_sequence=>110
,p_list_item_link_text=>'Supplier Sites'
,p_static_id=>'supplier-sites'
,p_list_item_link_target=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_list_item(
 p_id=>wwv_flow_imp.id(9462846578619668)
,p_list_item_display_sequence=>60
,p_list_item_link_text=>'Suppliers'
,p_static_id=>'suppliers'
,p_list_item_link_target=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_list_item_icon=>'fa-table-pointer'
,p_list_item_current_type=>'TARGET_PAGE'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/navigation/listentry
begin
null;
end;
/
prompt --application/shared_components/files/icons_app_icon_144_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000090000000900806000000E746E2B800001000494441547801EC5D097415E5BDFF7D73B7DCEC7B4212202C65555C001114650B8B56D4D6A7D42A89D5B65A7BDEE93BBE3EB5B524A1BE9ED367EDB1A7EFD9D6';
wwv_flow_imp.g_varchar2_table(2) := 'E7B321B5CFA794A33C3796206811A5804041400504219040969B9B3DB9F74EBFFF77130F7002E67E3377999BEF32DFCCDC99F96FBFFF2FDF7CCBDC4183FA28040C20A00864003C250A2802291618424011C8107C4A58114871C010028A4086E053C28A40';
wwv_flow_imp.g_varchar2_table(3) := '8A03861090269021AB4A386E1050048A9B5446271045A0E8E01E37561581E22695D1094411283AB8C78D5545A0B84965740251048A0EEE716335F2041A0474FFB6F63B29159BCBF27FBEA974CCCA75F75CF1E4A6FB6655D6949554AE2FBB6548141E2BC5';
wwv_flow_imp.g_varchar2_table(4) := '4CB113068405613208E8227E495409A4EB6015EBCB2654D62C2FADDC58FA6C654DE94EBEED494AF47B994F3F1D08E0B06EB3EDF10702EF43D73740D3FF7F48141E2BC54CB1130684056142D81046151BCBFEAB926346D811861167CD3906234AA05FBC75';
wwv_flow_imp.g_varchar2_table(5) := '5F4EC586D2A5153565FFBE7263E9C69535A5CD4CD30F426755DCA787A0632ADF3A7851CBC00838082306FD07E0981176842161C9C9F524D5CE15EBEECF1C58343C47234620FA4BE975F867F1E01F65BAFE131D58C0434AE3452DC61048EBC3F2A7BC767E';
wwv_flow_imp.g_varchar2_table(6) := '14F6DE5984B5319583970E3B81FEB0F37B8ECA8D65DFE57F298700F61A189B05F5091702D7319DBDBEB266F9C1CA9AD2FB09FB7019EAD71B56023DB96979619DA7FB03407F8E1B1CC78B5A2282001B0F1DCFD735776FA36643384D868D401535F74DF207';
wwv_flow_imp.g_varchar2_table(7) := 'D8761E08B56BC21983D27D7104A6F53A021FAC7CA774F2C52F3176262C042ADF78EFF54C0F6CE3AE15F262D2A2D448223046F7E3FD951BEEBD5152FE9262A613886A1E0DDA7A6E553590390831B2A4E94C7B2B1C3591A904AA78FD7B89BCE659CD414BE4';
wwv_flow_imp.g_varchar2_table(8) := '452DB18540A2EEC3CB942333DD329540CCD5F32C776E122F6A8945041826F7E5C834EF4C23D0CA0D6565607AA9699E2945E14180E748E4CA24EDA610E8D7DBFEC9AD6BFAAF4DF249A90933023AD39F36EB56660A81DADA924A79773D23CC712BF5E62190';
wwv_flow_imp.g_varchar2_table(9) := 'A9B97A969BA1CE3081749DDFB858E047663813261D4AED0008F05AE89F2977039C0AE9906102556E2A5B04F0914FA88FC5109818CC9D31AF0D1388E950B50FACF9312377860854B1B92C81CF739558133EE535E58E3A404690304420F8702D376E4C0757';
wwv_flow_imp.g_varchar2_table(10) := 'A096A821A079DB936618B16E28F95C980864C4BE928D32024673C8E5E523D0216A2079054A32EA0818CDA13481825D40FDFAA82310460786866ADDD05D449A40955BCAF238C059BCA8C5DA08E4FDA266B9741EA509A4E9BAB4516BE31D7FDEFB34962F1B';
wwv_flow_imp.g_varchar2_table(11) := '9534811060EA910D59D4634DCE402E0D10C8AF08146B4490F527209F4B690231CDE696F557C9C516023A34BBAC47D204F2EBF2AC957556C98507014D63D23FE6942610639AAA812E964F8B1D3752191820903C6B6311DFEE8E5E74B676A3ADB913DE860E';
wwv_flow_imp.g_varchar2_table(12) := '78EADBD074AA5514DAA763748EAEE9E9F4C56208D23E19A90CA409047FC0D228EA7C24B4ABAD07CD756DA83BD284C65AAFD8EF274A87B71B5DED3DA2D03E9187CED1F50D275B840C118B747055D2C9B3BAA03C812C1A39D51E54B3D41D6946D3E95651EB';
wwv_flow_imp.g_varchar2_table(13) := '24B993F1B51113306DD24CCC9BB604B7CE5E867B173F88647E3C33251B4FDFFF673C76D7AFF0C0924770CBAC65983A7E16125DC92062918E3A4EC066AE8B745B141669B7870C817C3D7E51CB50ED41354B4E661EAE993C0BDF9C730FEE9A7B3F6E9CB218';
wwv_flow_imp.g_varchar2_table(14) := '578E9E81D1F9E39193960F973DE14B50939CA928CE1C8F69C57370F315DFC677E73D8EA74A5FC463773E859B66DC81ECB45C74F2DA8C7413397BBBFD5FCAC6FB4EDC13C8EF0B885BD399E31E503BE7AA09D37177C903583A7319A68CBA0619C9D917CD31';
wwv_flow_imp.g_varchar2_table(15) := '9F68E4E7826BBE73DEC2DB0D28CE9A80A55797E2E7DF7A1EE5DFFE2D664E9E236E7967BFF0089B64FB3CA138FC12D704A25AE1CCE7CDE2363576F8382C2BF90EA68EBD4EDC7E06934B262E0AAEC5EE2556C3528B517AC32378E25BCF604CE10461936C53';
wwv_flow_imp.g_varchar2_table(16) := '1BE91262963F159704A2466DCBD97650BB243B230FB7DD7837E65C7113925DA9614F5851FA18FC78E953F8E1AD4F202FAB50B4B3BC673B0669D77A97C51D81027E1D8DBC97D4EEE9C2E43153B0F4BA65C84EC98D78662E2B98819FDDF19FA2C1DDE6E9E4';
wwv_flow_imp.g_varchar2_table(17) := '3E7911080C7C3B8CB873261A8C2B02514399DA1F3D5D3E4CE70DE49913E781F17F26E215922A1B9F217860EE639877F5CDE8EEEC45C3172D201F435212E317C70D8182358F17019F8E395317E10ADE408E05EC1963B873C683B87DF63DF0F5067B82E46B';
wwv_flow_imp.g_varchar2_table(18) := '2CF866860F7143A0A6535EF8FD01CCBE7A3EC60E9B68063630F386B3E8B2BBF8EDF46E50CF8C7C35C5C11850121704A2C632DDB6268EBA0CE30A2E330D56669AA6A0A29BA62CC355E3AE05F94AA3D8C1A3D65E5B9E4034C540DDF5FCEC02CC9C342FC6B3';
wwv_flow_imp.g_varchar2_table(19) := 'C170DF9C4730226F9418C5A6867E8C3BFC95EE599A40D4A668E5139F6E971B25D3964263B11F8ED39680876FAA404A622ABC7CA88162F8CA2C7DF50551BB22F611BF043434BE42ED94D9572D386FEAE1122231712A2D2113F7CC7F58B4B1E80F20269C92';
wwv_flow_imp.g_varchar2_table(20) := '74C2B204A2768498D34ACFC188EC3192E1474FEC8AA259185D304ECCA1F5765BF7C106CB12A8E54CBBC8FE35936F105BB356BDFE5E3478EB71E4F44174F7F6A0B3BB03BB4F6C85A7B3C12C135FEAB96BF6F7C57E7F2CE28BC556962410359AE9AFB630B7';
wwv_flow_imp.g_varchar2_table(21) := '08C332869B02F9596F1DDED9FD26AADF7E16AFBDF71236EF5A8F5E1F27504F07FEF0C62FF158D57D78FCC532AC7AEF691CAADB6D8ACD9199E3307DC2F5A25766D539334B12A8BDB9532470FAC4D9626B64D5C909B27EC7AB58FBDEFFE168ED67B0393424';
wwv_flow_imp.g_varchar2_table(22) := 'A525202D2709990529C81C9622F6E9586B97071F7CBC05CFBCBA02FFBBEDB7E8F67519312D64975C7D97D85AB547A609EF2DB4A2515C6AFF64A565F339AE3C439ED7794E62CD966A9CA83F0E97DB819C11E9C82D4E475A6E1292D2139090E44442B253EC';
wwv_flow_imp.g_varchar2_table(23) := 'D3313A9733220DCE043BDEDBBB012B5FFE018E347C6CC88782B462E466E4A3874F755871AE4C33147D1484A9E14C668B0BC6D246BAD4B79CC29B5BD7F0764E37D273939155940A87CBF695FA1C2E3BB287A70999A6D606FC6AF5E3F8BCE1E057CA5DEA82';
wwv_flow_imp.g_varchar2_table(24) := '1913E7881E59777BCFA52E0BCB39A34AAD47A0B620C84539C5D2B177FBBA51F3B73778D2744E865424A6B942D64532D9C353858EFF5EFF4B7E3BEB0C5947BFC09523678A5D2BB6832C47207AAA30810F1CE6A4E60BD065565BF76D14BDAB8CFC645EEBD8';
wwv_flow_imp.g_varchar2_table(25) := '65540819AA8DD2F392D1E46DC42B1F3E278EC9AC0AD3478BDB18C526231F4D194B11887A5EF46B8A5185F2E33E2D1DCDF8BCF6B068DFB85342AF792E4C5662AA4BE87A7F5F0DFE5EFBE185A707FD7D6CD124F1BC50AFC59EA7B61481FCBD019190ECB45C';
wwv_flow_imp.g_varchar2_table(26) := 'B19559EDFE2C98E4D49C4419F1016552B383BAD6ED5C3DE0F9C11CCC4D0BD6A8017F30C6C1C8C4C235D622501FB86E57921476F453B623273E15BD28BBC326A5632021BBD326747E7EFA330474B95F6464A50409D4FF47028B7CAC45A0BE1AC8ED942350';
wwv_flow_imp.g_varchar2_table(27) := '23EF35E9BCD94BDD73B3F3E3E25D7E5DD771D273544A755672B056F5FBE4082865D404216B11C817ACDEDD92043ACBBBEE84998DD718B435B3502D44FABE68384C9B904B66529E90A107CEC44EACAFFAFCB31481027D044A7425F7B91FDA86E6B548C266';
wwv_flow_imp.g_varchar2_table(28) := '333F6C4D0B3E7EF662CDB378F077B7845C68AA847C53B7304221CC45D7833551A8666C9A7C973D545B43E57AF3FF14C3889C660FBADBC3070265CCD86C4102D1B3D332F29792E9EF3D5D3EFE4ADC7CC3ED219705339708F55A5F8CE28B0556C18C58C051';
wwv_flow_imp.g_varchar2_table(29) := '72B1FFD6234BA0F4A44C52035F189EBFE91FBFC94809DA1086425875750747B2FB630C4134AA975A8A409A3DD8CE90255041D608688C211C23BEA4D3A6D9C4A3AA3219EDEA09FE7AB53F46191DD190B114816C7DD57B6B678B145676CD8EC2BC91E2F91B';
wwv_flow_imp.g_varchar2_table(30) := '5FAF79DD65FAB1602FAFD5B232B2B95F4192F39D90968EAEBE1AC8C4F1A9901C90BCD85204D2FA7A4F673D7592E10253C707272EE9796A69251708D28BA7E8D09811E3692355C2D9439472689042A11368908AC3719923C12E7EA85CD7704A5A7D764A1E';
wwv_flow_imp.g_varchar2_table(31) := '46178D13AF61A1D7D5492BEA13241DF488C9F06123919992D57734F44D734B9388CD3E88474A42D71E3E094B1148D3189C890E34349F014D4BC8C2326BF25CA424A5C253DF0EBAF5C8EAA107DBE895774EA71393465F2EAB06D4A6F3789B41A3D914A3B4';
wwv_flow_imp.g_varchar2_table(32) := 'A228086A51B069C8243D2148D311B54DC7A5F52438DCB879E61D70395CE2AD193D9DBE907551A3B9A9D62BE4521253A0F106B4F822B1AA6B0CD6A8097C3A44423CAA22D623501FC8878EEF37045C72422A96CCFC06129C6ED0ABE9A84D349886355D43EF';
wwv_flow_imp.g_varchar2_table(33) := '1EA297723A6C4E14E414A1D1D3885D073FE4B36CF42BB5D0DDAA3BDB47A06467E8C25196B01C816CBC2746CF249F387D0C1D3D6D86E0CB4AC9C537E794A2B87034DA3C9D3873CC8386132DE267C754C39C5B3A5ABAC539BA861E801F913F1277CC2DC5A2';
wwv_flow_imp.g_varchar2_table(34) := 'E9B76138EFD99D69A8C74707B7874CA28EAE369C6D3A2366F3359B5C0FCE100806852D47208A3729C32D12F5F7A33BE8ABA1E2B2BBB0E0AAA5583CF356D06BF0A85DE3A96F03D530E716CF9936D1FD1F55381625D7DE8285D36E87DB99089B66C782A9B7';
wwv_flow_imp.g_varchar2_table(35) := '0812D59D3D1D32893E3D1E7C9E9A6232144894842D492077B2533C8ABAFFF05E783B9B4D81AE286B14E83578A54B1EC6E26B6FC3B597CF06BDC5950AED13C1962F7E08F3AFFA3A465EF04B5822D17C4EA2A2DC11088544ED9D6DA8AD3F2962A1984C0924';
wwv_flow_imp.g_varchar2_table(36) := 'C24A2248207323EB7F0A70C7A1F74D55ECB03950945D8CCB464E156F71A537B9D23E11CCC96BAB8B19B3534D346D290A738B0489761DE06D22FDD26DA24F8F1F10EAFA63115F2CB6B22C815CBC3BEF723BC4F3CD759E9331013B91A864DA6D8244F50D75';
wwv_flow_imp.g_varchar2_table(37) := 'D8F3C90E71AB1DC8B9B64E2F4E9DA905C540B10C748D158E599640046EFF73CD9B77AD03FD54878E45BB9C4B2222C89E439C4417D44401DD8FDD0782EDB7D49CA468BB6CC8BEA509443FAB49C97483DA129B77BF75D1BF7643084908F79368584E81A865';
wwv_flow_imp.g_varchar2_table(38) := '444D740E89F67EB20BDE762FC87787CBBC67B3255C352C62690251F4295989E2673527EB8F63DFB19D7428260A9168D1F4DB712E89C0297EE4E42782546EDE1120DF63C259034E589E40147BC6B064506DB463FF361C3E1DEC16D3F16817BBE610DDFD7E';
wwv_flow_imp.g_varchar2_table(39) := '127DB86F2B0E1D3D207C4DCF4F8EB67BA6D88F0B0231C6905990021A88DBB26B3D0E9DDC670A38662871D88224CA48CD446373036C7C20947C658C99A13EEA3AAC40A04181241253982A12B475CF261C38B1675072E1BE48E7B7AD035FEC46B3B709369B';
wwv_flow_imp.g_varchar2_table(40) := '86AC3E1FC36D3752FAE38640041835487346A48B69816D7BB760EBC71BD1EB0FBE8C81CE47BAF8023EF1D2AA1D1F6F133EE58C4C87DD69ED46F38518C6158128388DCF276515A5817EB37EE8F38FB166CB9F50E7A9A553112DA73D27B0E6DD6A314E45BE';
wwv_flow_imp.g_varchar2_table(41) := '904FE45B449D8880B1B823106146CD0B7A6B06BD14AABDB3156F6C5D8DCD7BDE02BD5881CE87B374F4B4735B6F8B770FB5F1AE3AF940BE904FE1B41B2DDD7149A07E30E9B57474DB484872E2C8C94FB1FA9D55F8EBFE1A3E7FE6E9BFC4B46D7B772B3E3A';
wwv_flow_imp.g_varchar2_table(42) := 'FC01D66CAEE6B63E11430B649B7C30CD480C2A8A6B0211DED4E6A05E0FBD9A8EA60C3E39B63FA57BAC000004F6494441541FAF6CAAC26B5BFF2CC68DBC1DCD749954A1F6153DD856B3FB0DBCB4F17FF0D1A1ED802300B24536C9B694620B096916F2D590';
wwv_flow_imp.g_varchar2_table(43) := 'AB344E443D202A542335B63460FBFEAD7885D74A6B3999F61CFD109F9D3E80DAC6636868AD477B779BB0271E376D6FC269DEA6395A77087B8FED10B7A8D55BFE88556F3F8BB7B7BD8AE3A78E800606B379DB8BF4932D213C0456714DA081F247B510D50E';
wwv_flow_imp.g_varchar2_table(44) := 'F96332C41B58DD292E347A1BB093CF9EBFBB6B03DEFEE035BCF6EE4BBC46791ECFBFF10CAAD7FD0E7FE1B7A537B7AEC13B3BD761C7FEF7C52DAAB5C30B92A5B7B892AE8C612970BAED03998CEB63438E40FDD9648C8937B0D26BEEF2C7648AF119DAA747';
wwv_flow_imp.g_varchar2_table(45) := '2B9233DCA21747351515EA45D1BC159DA36BA8A62119DAA767B4198B8F41C17E6C42D94A1328C0F48E500CC5FAB55433518D42E421A250CF896A2A2AB44FF356748EAE89B79A46D703C15F354A24499A4036668B2B0249601737224672294D203DE09766';
wwv_flow_imp.g_varchar2_table(46) := '6DDC201F278118C9A53481F8CCA5AA81E284404672698040F1D5068A172E48C5A1C9E7529A4081802D7E6F615259B0AE90915C4A1308B680BA85599733E77B6E2097D2043A95E26CE45E74F1A2166B23D0D5974BA928A409F4DCB4E77A01C6277FA03E96';
wwv_flow_imp.g_varchar2_table(47) := '46806D0FE6522E086902F599DBD2B7551BEB226028878608A403868C437DA28E80D11C1A2210ECA0FFB944B583A24E036907BAFA7228ADC010812AE65671F2B0B5D2D6E34ED06A01B1B5C11CCAFB6D884064965781CFD05615EB216046EE0C13A8A2A48A';
wwv_flow_imp.g_varchar2_table(48) := 'DFC6546FCC7AF461DB83B933E6B961029179C6A06A2158EB6356CE4C2150C076EC2FD071D25A100E696F6B45CE4C80C0140255CCDDE203D37F68823F4A45241008B08744CE4CB0650A81C88FF292EAB560EC37B4AF4A0C23C07354BEA8EA75B33C348D40';
wwv_flow_imp.g_varchar2_table(49) := 'E4507EBAF3C77C1B7C7312DF51CBA01188C8850CD8D29723D3EC994AA0EFF3F931DDC7EEE4DE99FFCB3DAE542D8610A8B731C732CA91212D17089B4A20D25DB1A4EA18833E0F0CC7A03E3182807E9CF96D8B7EBAE0F97AB31D329D40E4E08A92EADD0EE8';
wwv_flow_imp.g_varchar2_table(50) := 'D378955943DF55891E028CE9EF3818A6AE58FCC2DE707811160291A33F5950DD38A1B963311FEDFC3D7D57250A08303C3DA1A97321E5225CD6C3462072F8CE3B57FB2B4A563DC474F610FFDEC38B5A228340271F565956BE60D5BF520EC26932AC04EA77';
wwv_flow_imp.g_varchar2_table(51) := '7CC5C2AADFDB347D34D351CE8F9DE0452DE140400CE6EA151CEBAF952FA87E391C262ED419110291D127E657D7AE58B86AE5C4E68E51D0F56F006C3D007E87E36BB54823C005FDBCC342E33A5F9FE8E928E6E3719584353F1E91256204EA8F86AAD4F285';
wwv_flow_imp.g_varchar2_table(52) := 'D5AF9697542D76C195A107702327D48FA0B355FC9A7DBCF87851CBC0081036FBF85F5D3503FB17A607E624B86D19FC56B5B4BC64D59B84EDC062E13B1A71029D1BCA6325CFB5542C5AF51E27D46FCA1756957110A6F0E268EFB0A5EA76364CD33096F9FD';
wwv_flow_imp.g_varchar2_table(53) := '57DA34ED3A30B61001B67448141E2BC54CB16B1C03C28230216C7899C2DB95A52B4AAA9E59B1F04FEF3E7AFD0BADE7621AE9FDA812E862C1FEC7AD2FB456CCADAAFBD9FC5547562C7E71EF13F3FFB8AD7C41D5461A821F1285C74A3153EC84016141985C';
wwv_flow_imp.g_varchar2_table(54) := '0CAF681E8F4902451310653B3404148142C34B5D7D01028A401700A2BE86868022506878C5CFD52645A20864129043558D22D050CDBC49712B029904E45055A3083454336F52DC8A4026013954D528020DD5CC9B14B7229049400E1D35E747AA08743E1E';
wwv_flow_imp.g_varchar2_table(55) := 'EA5B88082802850898BAFC7C04FE010000FFFF8DE82284000000064944415403000C6BBD99608E0B020000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(9034528187617656)
,p_file_name=>'icons/app-icon-144-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261208085500Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085500Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_192_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000000C0000000C0080600000052DC6C0700001000494441547801EC5D097414C799FE5AA363748D46278784309700636E03B6B9D6407CAC8F8063627CE45AC789F7C8269BB7BBC96EF6B05FDECB66F3B26FB359';
wwv_flow_imp.g_varchar2_table(2) := 'BF1C1B6F1CB38ED7B189F12604DB18830D36C658189BDB80840402745F481A8D46236D7F3D74754B801999E999E9EE0255F7DFD5D5557F7D7F7D7576D7A43CFEDA1706A59318B8B50CA440FE9308B818014900171B5F661D900490A5C0D5084802B8DAFC';
wwv_flow_imp.g_varchar2_table(3) := '32F32E268034BE444076816419703902B205707901707BF62501DC5E025C9E7F4900971700B7675F12C08D2540E65920200920A090821B11900470A3D5659E05029200020A29B811014900375A5DE65920200920A090821B10189E474980E188C86B5721';
wwv_flow_imp.g_varchar2_table(4) := '2009E02A73CBCC0E474012603822F2DA55084802B8CADC32B3C3119004188E88BC7615022E2280ABEC2A331B2502920051022583391301490067DA55E62A4A042401A2044A067326029200CEB4ABCC5594084802440994AD8349E52F8B8024C065A19137';
wwv_flow_imp.g_varchar2_table(5) := 'DC808024801BAC2CF378590424012E0B8DBCE106042401DC606599C7CB222009705968E40D272070A53C48025C092179DFD108480238DABC327357424012E04A08C9FB8E464012C0D1E69599BB12029200574248DE7734020E2680A3ED26331723042401';
wwv_flow_imp.g_varchar2_table(6) := '6204A48CC69E084802D8D36E52EB182120091023206534F6444012C09E76935AC70801498018019954D14865A2464012206AA8644027222009E044ABCA3C458D802440D450C9804E444012C0895695798A1A014980A8A19201ED80C04875940418296223';
wwv_flow_imp.g_varchar2_table(7) := '08DF1F0AA3B7AB0F5DAD01B43774A1F974079A6ADBD170B20DF5D5AD387BBC457394E9C77B0CC3B07CA6B7BB0F8C630449CAA0234440126084805D2EF84078502BEC9DCD3D68A9EBC4B913AD68AC6947EBB9F3E86CE9414F67107DBDFD08F58511EE1F00';
wwv_flow_imp.g_varchar2_table(8) := 'C3EB7151A61FEF310CC3F299D6B3E7B5381817E364DC2414C3EBCFCAF3D52120097015F80D0E0E6A059BB5366B7116F6AEB60082811078EF2AA21EF228E3629C8C9B69302DA649A2F0DE90C0F262440848028C08AE48E05030AC7569EAABDAB4336BEDC8';
wwv_flow_imp.g_varchar2_table(9) := '1DE398919681227F3126944EC6CC297371E3AC6558B5F00E7C7AD93A3CF0A92F63C18C9B44E0354B1FC2BF7EE957F8F67D3FC4A3777E0B6BFFE84FB072DE9D98336521CA8AC7233D354384D505A6C9AE92AE0375D2EFC973F4084802448F15823D21B49C';
wwv_flow_imp.g_varchar2_table(10) := 'E944D3A976ADE61F5EFB6667E660FEF41BF0D9955FC4E76EFD53AC5EF22056CEBD138BA62EC78CF279B8A6640A8A7DA391959103C5946E8A92823C6F21AE29988A39E39660E5F43558BBE8AB7874D53FE21FEE7D023F7E6403BEB3EEDF71DBA27B909F5B';
wwv_flow_imp.g_varchar2_table(11) := '687A125A4BC396803AB1CBD417E81F725F5E7C3C020E22C0C767F46AEEB2DFCD2E070B3F49608E2B2D350DD3275E87BB96AEC5BA950F63EEA41BE0CBF49B83C4441E973F19ABE77D09DF7BF0297CEBB33FC0AAF977C1979D37246E0E9A9BEB3AB4C136E5';
wwv_flow_imp.g_varchar2_table(12) := '2137E5C525119004B8242C114F762B58F0D9EF669723E20BB5F656503E6682DAA5F9633C78CB57B1F8DA55189557AAF9C3E27F8AA26042E174DCBBF02BF8C1E79FC15FDFFB3D2C9F73EB9054A92B5B03EADEAF0EBA87DC941743109004180247E4825D9B';
wwv_flow_imp.g_varchar2_table(13) := '8EA66E34AB5D1D16A6886FE4C83EFDDA159FC72DF33FAD76692A909A921AB991A0E3E4E299B8FFC6BFD0C6104B66AD1A4242EACEA955CE1E314F095231A993950418669E50B05F9B7AEC6EEFC5A0E95E81AF10772FFDACD6A7F765E59BEE2487C831C443';
wwv_flow_imp.g_varchar2_table(14) := '8BBF8EC71EFA09664C982394621E387BD454DB81903A781737A4A0212009A0C1103970F1A9F95487364F1FF10138B05D71FD6D58B3EC2194E48DD5BD93F63C2AB70C5FBBEDBBF8AB7BBE8B7125E3859E5C506B565B34125B784A0192006A21E0C2528BBA';
wwv_flow_imp.g_varchar2_table(15) := '78C5C527D698AA17523DA9EA54E562ACBDF98B98387ADA90AE05EF2795BB84325347CDC1DFDFF39F78F8F66FC29F53A08560DED8B5E3607E6080579AB7AB0FAE270007894DB5ED08AA8B577A49F0E5E4E15EB59F3F7BC20224BA8FAFEBF449CE8AA260C1';
wwv_flow_imp.g_varchar2_table(16) := '3537E3B1FB7F86EB26CC155170268B7966DE85A74B055713402B08ECF2840784F9CB4ACAB17AC903C8C9F0093FBB0BDED44CFCF9AD8F61D99C5B4456F8EA0567898881F074A1E05A0270F1A8555DD432CF8ECCAE988F5B16ACB9E4CAABDDCB86A22EB63D';
wwv_flow_imp.g_varchar2_table(17) := '70E3D7B06EC52350D4FFCC0FBB41C420703EC84B573A5712A0A723A8BDC2A0F78215450107BA0B2A962245959D5C12FE68EADDF8FA9AC791E649D7B2490CDAEABBB4956DCDC36507D711802BA4ED8D5DC2CCDE74AFF67E0E07BAC2D3E1C2B4D173F177F7';
wwv_flow_imp.g_varchar2_table(18) := 'FD10FAE098D9ED68E8821DBB43D4FD6A9CAB08D017E807574875C0F27D0558B3FC4114E58ED2BD5C731E9B3701DFBEF7DF90979DAFE5992D01B1E1E299E6E192836B08C045A0D6B39DC2AC19E919B875E16A6467E40A3FB709FECC22FCE5DD8FA9DDA134';
wwv_flow_imp.g_varchar2_table(19) := '2DEB1C0F714CE0A6D9215710401BECA9859F675A9A83C04F2DBC1B395EE7CCF4305F9FC495FA27E22B777C4B3C4A8C5ACF9ED7DE32159E0E165C4100F66F39EDA7DB71D1CCA518ED2FD52F5D7F9E59BA0877DDB44EE0C055E38EC66E71ED64C1F104E074';
wwv_flow_imp.g_varchar2_table(20) := '67A0AB4FD870625905AE1B3F4F5C4B2182C01DB31FC0ECC90B2217EA71386EAA9723FF6C4C802BDB83AF387436193559BEAF10CB67198B41578EC14D21143CBCE26F51567C8DC8345B4E62283C1C28389A007CEF857D5ADA2D32E8FD343C097E7D99BA24';
wwv_flow_imp.g_varchar2_table(21) := 'AB4BF778F1B53B1F474E66646280D875361B1548B2EA7D357A3996009CF234AF702EBA6E19E4A0F7CA4525CF5B808756FE9908C8AE9093A7461D49804175529B1F8CEB56F4E7FA3179CCB5FAA53C5F01017E975C3E6A8208C5AE1031151E0E12521C9417';
wwv_flow_imp.g_varchar2_table(22) := '91954067109CC9D03D165CBBD8F1AF38E8798DD579DDB2474554DCAFC8DC9A8A1B0E101C49007E01A5DBA6D85F8CF1C553F44B679CE3908B8945D7625EC50D22257E2C242E1C24388E00DCC1C15CFB2F9CB12CE1E6E20A6B7B771BAAEA8FE2DDA36FE2F7';
wwv_flow_imp.g_varchar2_table(23) := 'EFFC069547DE157AFD76C77A3CF6FCA3F8C996C7F1C29E9F6377F56BE8EDEF11F71325AC5EF84591343175E2BB428E2380B9F62F2D29C398FC71C288F1167A4301EC3FB907CF6EFD2F6CD8FE34B657BE820327F6A1A1E51C0606C243D4A96F3983FD5595';
wwv_flow_imp.g_varchar2_table(24) := '787DEF26FCEAD51FE31BBFB80F4F6EFF3E8ED6BF3F245C3C2F4A724B71F3DCDB45924E6C051C4500CE56D0E9165B383D31B57F7B772B761DDE86675F7B127B0EED422018D0551AD1B9F2E8DBF8D1C67FC67F6CFE0E5ABAEB47F46CAC02DF39EF21F17D44';
wwv_flow_imp.g_varchar2_table(25) := '30104228E8AC8DB71C45809E8E5E61F789659351985B22AEE321B0ABB3AF6A37366C5F8FC3D5FB87D4F28AA220CB9781C2521F8ACBFD1835211F632617688E32FD782FC79F89D434CF10758FD4EEC777D63F822D075F18E21F8F8BEC741F6E9A79B348AA';
wwv_flow_imp.g_varchar2_table(26) := 'A723286427088E21000B1FFBFFBA51664EB85E17E3720E867AF16AE54BD87B64F790F45898F347E760F4A47CF847E520232B0D69191E785253A0288AE628D38FF77CC55928B9C6AFB9EC3C2FCCFF5EDCB91E4FBCFA4FE80B1B4437DFB74A9E377189883A';
wwv_flow_imp.g_varchar2_table(27) := 'D1B3414291180929318A27E1D1F47687D41A575D005035F16664A2282F7EEFF8B79C6FC48B3B9E415D43AD9A7AE42FC5A320AF241BC5E3FDC8CCCDD00A7AE44E74471287CF97A8CF6764465E57E69307ABF7E1071BFF061DBD2DBC8C8B9B523C1359DE6C';
wwv_flow_imp.g_varchar2_table(28) := '2D2DAE0E9B2B1ACDD3C607C7108073FFBA1D26944E82A2FED7AFAD3CB3BFFFBBB79E4777C0F8CA8C3537BB353CAB95FC55259F9AEE4161994F23931E515D530DFEE5856FA23DD0AC7B597A569414CC9F7A9348C349AD802308C055CA60B7F1C66779C924';
wwv_flow_imp.g_varchar2_table(29) := '612C2B85BE701FB6EC7909E1706460A8280A0AC6E46A8555519498264D32718C90921289B7BDAB154FFCE13184C2F1E993CF377583D8DA12F398663041913982007DEAEC44A4F303A4A47830B6609CE5700E6210DBF76D466777E42B3316CCE2F23C7873';
wwv_flow_imp.g_varchar2_table(30) := 'D22D4B9B638422350DA6C544EA9A6AF18B6DDF8FCBC72B534A66896E10C75BA1DE08E9A9879D9D2308605EA0291B551E97373EF79FACC4E9FA1ACDF68A7ACC576B7E765754D1D23F8E0D9816D36442FB4F54E2ED132F53B4D47952523177CA0D220D4E89';
wwv_flow_imp.g_varchar2_table(31) := '8A0B1B0B3622C0E551660BA0DF1D3F7AA22E5A76EEE9EB42A53ABFAF27E05307BBAC9DF56BABCF4CCB579C2D927971E7D3E8EE3B2FAEAD12E64D5C2CA2EEEB0909D9CE82ED09C0E6D8BCF8555E6C7DFFFF40F55EB50314E974718686FDF37817826CBF17';
wwv_flow_imp.g_varchar2_table(32) := '4C9BE9F6047BB0E9FD67285AEAC6175688F859E9107BE16153C1F60408F58605F4C5FE6264A667896B2B04CEF773914B8FDB5C13EB7EF13A9BD3DEF1C12B6A2B10198F58957E4E461ED2D332B4E849FF9003B65BB73D01F892966611F5505460FDDCFFE1';
wwv_flow_imp.g_varchar2_table(33) := '531F207CE13D1EAEECA6A98B5A6AD209F963DA5C6360E2E1C101BC57FD06454B5DB17FB4883F1C322A1FE16933C1F604301BC19B666DED4FDB1E3F759827CD65E579B573220FEC0AE9E9BF75F0355DB4EC5C923F46C4DD1F1A10B25D05DB13C06C04AE00';
wwv_flow_imp.g_varchar2_table(34) := '5B698840A8C798F654577AD3BDA9562667C4FD31127548517561903A7581EC4CC7498A96B9229FF17E5558B60096E11C75C403FD462D9499616D0BD0D8714EE8E5CDB66EBE5F2412A560D6E5F8B9FD513EF5C98215F98C6E6658B6009F0CC4583EC57753';
wwv_flow_imp.g_varchar2_table(35) := 'F4F8BC69D676491A5ACFEA4921DD6BBC9F233C1324A4995AA286F633966A5190631040CE02590A7574910F9A7EEAC76BF10C50438B41004F5AF2F41E3DA9862EF5AD5613C0E8023961CF2003B9E8CA5BD2851A1830BA40E916B700ED9DAD22FFE642273C';
wwv_flow_imp.g_varchar2_table(36) := '132478523D22E5530DD578EDD00B96B9BD553B445AE6CA4778DA4CB03F01C29C918EA09E959E1D112C3A7A3C4641F324690BD0DDDB85DFEE586F99DBFCEE0681EE80A9F5159E3116AC8ECEF604300364759F34D593F8591F737E7559499015ADC65BCF9F';
wwv_flow_imp.g_varchar2_table(37) := '95E7044117BB2CA55C9802648C7DFDD6BE1AECF118035FF36ED34C3B91CEAC4BBA4AD2E913AF85556EF2F8A922AB66EC85A7CD04DB134051F4F72201AB09606E0106FA8DAE57A26D6ED62537370F13CBA65AE6C616978AEC2A8A81BDF0B4992009300283';
wwv_flow_imp.g_varchar2_table(38) := 'E5FBF245E8B0E9A7558567828470BFF14A426E76AEA55AF4F619DF23EBDF25589AA0C591DB9E00E666D8EA16A0D4B4757828893E0809995E08CCCEB29600815E63B768E5C2D7691697514BA34F62024497EF148F9185BE90B56380D2C2F142A964FA2ED6';
wwv_flow_imp.g_varchar2_table(39) := 'AC0B7F034128698110081A2D80C7B4FE6041527189D2283D71492EF68998BFC2EAEB378C13FB94006F5A260A7C45E03F0E3C4349B04914BF85D0BB6399E95EF1AB8FD4D10AD71B345A00CFB0FD8BAC48CFEA38ED4F009311DABBDAADC60B65A38D56A0BB';
wwv_flow_imp.g_varchar2_table(40) := 'DD5AC2459319B30E63465BFF2D744F6F8F50CB5CF9084F9B09F62740BAB13855DF6CED6B00B4EDB471B3C456EBFCF18844FEA468281886DEFD51A060FCE86BA8A2A5AE3B60B400920096421D5DE4695E8300CD6D8D0885ADFD56D59799871993E708E53A';
wwv_flow_imp.g_varchar2_table(41) := '9B8D1A5178C64930FF7C51D9D8726479732C4D990B5FC160649CA5A829F1831CF564EB3FDBB7008AA220FDC2DB90DCAAA4B9B3DE7283CC9EB81069A99145B1DEEE3E510BC72CE1282262EBA3EF8691A2D6FE15E5D3A278EAEA82702F223D06BE81AA28A4';
wwv_flow_imp.g_varchar2_table(42) := '81EE63CF738A3DD51EAA75BA69EBC0C676EB09C0C1F0FCE9C61621EDF55DE80BC46F9F1C0E2770187600000B86494441547C3B1ABA04081513A7C36BF19BB04CACA1D5C0D68C39EFD9D5398400A902FF86D63A215B29CC289F87711706C45C136E3DD739';
wwv_flow_imp.g_varchar2_table(43) := 'E46799AC4ABB3F1446EB994E304DA651945F844965C66E0DF4B3CA9DAD3F25A2CEC84A13B29D054710C06C8CBAFAD3EA38C0D826D12AE3288A8295F3EE4291BF584B82EFC6379FEAB0B425602BC334F4B7301545C1DC690BD4F4ADEF8A9C0F7420605A03';
wwv_flow_imp.g_varchar2_table(44) := '48CF342A1D5501DBFE3982008AA220E3423768607000D5F51FC5C520A929A9B875E11AF8B27D5A7A2C982D751DE836FD4E8176230687EEF65E306EA6A147C741E9F15347F44B4BCF8D2DC6E7A0AC7014C57AD2599AA10B91A75C38DBFE94E98BEC57C38C';
wwv_flow_imp.g_varchar2_table(45) := '1CAD39C8535C1CF721BAFDC6CFA87DF0C8E798EC9A743476A345EDA6C4628A34A44E75B6D475823FFACDB899296F46264F9AAB395383C3D51F68B29587738D6744F4DC0E465CC458887774CE21406E3A1425522B35B535A0AD3B7EFBE7E77AF3B07AD983';
wwv_flow_imp.g_varchar2_table(46) := '185B5C26ECC7199AC6DA76900CECB78B1B510A7CA65D1DE8369D6A4730604CEDCE9C320FEB563E0CF320FC64DD494B49D0DB1740475764D32D455160E506C051C213B3608E2180A228C85449A02373E2ACB17F8FEE67E539C79B8BDB177D064BE7AE40AA';
wwv_flow_imp.g_varchar2_table(47) := 'C7E81FB33BD458D38E26950C9D4D3D203158ABF3550A7661E828D38FF7188661F90CA73A759D73D56ED65D4BD662D1D46560D76BEEA41B2E22C19193D6EC085173F684AE8686B1A2442A1AE16963C13104A00DCC1B551D3D79101C0FD03F5E4E8182A9A5';
wwv_flow_imp.g_varchar2_table(48) := 'B370EFCD5F18D21A30FD505F185DED01AD6BC45ABDE1641BCE9D68D51C65FAB1DBC4300CCB67743763D22CDCB3EC7318E52FD5BDB4F37012549FAE42AC49C0AD2019AF96A07A3063AC5EDAFECF5104E082181DAD12EC0BE2F8D94314E3EEF4D660F5F2FB';
wwv_flow_imp.g_varchar2_table(49) := '31AB623E32BD469F3D5A65B2BDD9983B7521D6AEF8026E9CBE0269A6AFD1CC719004B32BAE175E2CACB124C1F1D347C5EF0F70A241C757246873C15104A02D720B8DCDB12A8FEC52A7448DFE33EFC7CBB13528CA1D8585154BF1E0AAAFE28EC59FC1ECA9';
wwv_flow_imp.g_varchar2_table(50) := 'F331C6F445D5705D4A0AC6E0BAC97371DB8D6B70FFAA47307FCA4DC8CB323EC2191E5EBF5E50B144238B7E1D2B120482DD385557A3478B9C829113593C9CA4421211203608718A2E2D3DF27E50A0378083357B6313F155C632267F1C164C598A3B16ADC5';
wwv_flow_imp.g_varchar2_table(51) := '97EFFCC625DDDD37DD871BA62D4759E1F811A746B2C4BA2538567B585D708BCC3DA565A482D88E58B1247FC0710420DE39A656E0C36395E8E933DE60E47DA73AB604B1224157E03CEAEAEB0454B90EACFD993947122033271DACB198C1FE703FF61EDB45';
wwv_flow_imp.g_varchar2_table(52) := 'D1152E5624385A7D40E0452C9D34F52932A60A8E24809A2FF84765F3A4B98F6A0EA1B5BB4993DD7020093880D6F3AA8D096AA29F22E5F68A0D2D0DFAE3F08FCA11B2D304C71280B556B63FB23A4BA36D7D6F53C206C44C3FDEEEA231C1A9E8A6487B7ABB';
wwv_flow_imp.g_varchar2_table(53) := 'F0C1A14AA16E8E3F536D4D23632AE1E920C1B104A08D3823E4B9F0D17C675707DE3AB085DEC9E72CD2882DC148C604E1817EBC777037F86B335489D8E516396FE68779D39DA309C07D6BFCA38DE6BBAAEE388ED6197D5B1D04279F4742820F3FAA44578F';
wwv_flow_imp.g_varchar2_table(54) := 'F16B93C44E511427C30347138096E3D49D790663D787DBD0DAE59EF10031B814098ED60E7D61B0A6BE0AE79A8C373ED97A123B3EEF64E77802D07834A6BE82393038882DEFFE4E1D0F58FFCD00D34E16379C0455B56A6B7881041DDD6D3872CC6819B9E2';
wwv_flow_imp.g_varchar2_table(55) := '6BAE3492250F56E8E10A0210B882B13EA45ED8428573DCAFECD9A8922031ABC4D427118E249853C10F6822A99304874FEEC7DE03BB31A02E79D19718E58FB5767739A6932CCE350448F1282828CD05C70504BFA1E51C36EFDE60F986BA4C2B99DCF5158B';
wwv_flow_imp.g_varchar2_table(56) := '3173F25CA1D2C9D355085CD8EF93D81496F9044622908542A2A3760D0108B456BB8D316A377E37F0B24A82A0C5DBAA33ED64728BA62DC7B409332E5289ADA4C701DB1D5E94B18FF170150188030776F9A699A1A6F6266C7EE705F0B55FDE77833BD77E1A';
wwv_flow_imp.g_varchar2_table(57) := '27EB8C77FC996762929E994AD155CE7504A075337333E02FC9A1A8B9968E666C524910E84BDC26579A2271381C3AB50F9BDF7A51257C64832B26492C880965B73957128046CECACB40813AD8D367B9DB3A5BF0D2CE67516FF1CF8C32ED44B8F040186F7C';
wwv_flow_imp.g_varchar2_table(58) := 'B819EFEC7F531DEE46DEF064DE8901B148844EC990A66B0940F0BDD9E9282CCB1383BEEE401736BDF502DEFD6807C2EAAA28C338C1B165DBF4CE6F70E2F431911D6DC03B2E0FC44078BA5048200192036DF67B8BCAF3A07F4340AD0E1C7F1F2FBDF52CDA';
wwv_flow_imp.g_varchar2_table(59) := 'BA9A79695BC7358F8FCE1CC086379E46535BA3C807F35A3CDE0F7D6D44DC70A1E07A02D0E69C1D2A2AF7C3BCDD475B672B36BEF96BBC7DF87574078DD70318DE0EAEA9B35EEDD2FD1A3BF7BD0E7E1EAAEB9C9DE705F3EAB6D91E3DFFC3CF29C33DDC7ACD';
wwv_flow_imp.g_varchar2_table(60) := '575EF8DA6FBE3A4DAA28EC1D03AC418F541FC0F35B9F52BB456F22104AFE41724FB01B3BF6BF8AFFDBF11C5A3B8D164C51D47510356F7925D95045B79AF9A27C4B020C83841FD3945CE31FD237E6DB91078EEFC3735B7F89BD27DE46324E99B67635E2ED';
wwv_flow_imp.g_varchar2_table(61) := '435BF19B6D4FE1D8B0DDE2449E72D287E5565E4A025CA20CB07BC0D991C2521FD83DD28384C3FDD877F43D3CF7FA2FB1E7D84E74063AF45B093B57D71FC3A6DDCFE3C5379EC5919307411D7565A83BF3C056CDE3B2052E1D832B9D25013E06212E9A71B0';
wwv_flow_imp.g_varchar2_table(62) := 'C845A2B40B1FDA3378A8BF0FFB8FEDC5F3AF3F8597F76C404DE33175D628CC5BD1B9AB0CD513ECC2BEAA77F1EBAD3FC7B6CACDA86F3E3B24467E0C449DA93BF330E4A6BC18828024C010382EBE607F998B442C4CAC4D8717A8338D75D8BA6733FEE7D59F';
wwv_flow_imp.g_varchar2_table(63) := 'E295F736E283EADD38D35A1BB3778C06D559FBCE403BAAEA8F62D7E16DD8B8F319FCEF6BFF8DBD47DE41A037304461EA461D8BD5592DEA4CDD870490171721200970112497F7300A981F39FE4C98BB15FCF8BEAEA116958777E3E55D1BB1FE959FE2F937';
wwv_flow_imp.g_varchar2_table(64) := '9EC2D6F77F8FF74FEC02BB2A8D1DF568EF6E556795BA100A475EC70EA9DDAA9EBE6ECD9F3337358DC771B0762FDE39B20D5B2A37E2992D3F535B9A5F617BE52B385CBD1F2DEAAA3549A16B491D72545D8ACBFD60E1A78EFA3D79BE3202920057C6E8A210';
wwv_flow_imp.g_varchar2_table(65) := '69191EF88AB3306A423E8AC6E56964607F7B78407E865973B60AEF1FDDA375557EB7F3396CD8BE5EADC19FC4D32FFF044F6EFA917A7E02CF6EF985E6CF999BAD7BFE80DD0776E250D57E9CAAAF85790A538F9F69B1D0336DEA405DA8937E5F9EA3474012';
wwv_flow_imp.g_varchar2_table(66) := '207AAC2E19928B492C8025EACC111DA719B9BACA95D64B3EF0093C1917E364DC2CF04C876932ED4F109D7CC484802480098CAB15593373A1893348A32715800595B2AF304B5B646381E5609ADD96148F2292A34C3FDE63182EC8F1193ECB38181765C6CD';
wwv_flow_imp.g_varchar2_table(67) := '70E2411B0AC9A6B22480851621215873734F4D2EB2B1CB523CDEAF759D464F2CC0D829859AA3CC9A9DF7188661F90C9F651C16AAE8FAA825015C5F04DC0D802480BBEDEFFADC4B02B8BE08B81B00490077DBDFF5B98F23015C8FB50420091190044842A3';
wwv_flow_imp.g_varchar2_table(68) := '4895E287802440FCB096292521029200496814A952FC109004881FD632A524444012201E469169242D029200496B1AA9583C1090048807CA328DA445401220694D23158B07029200F14059A691B408480224AD699CA158B2E7421220D92D24F5B3140149';
wwv_flow_imp.g_varchar2_table(69) := '004BE19591273B029200C96E21A99FA5084802580AAF8C3CD911900448760B49FD2C45C0420258AAB78C5C2210130424016202A38CC4AE084802D8D57252EF98202009101318652476454012C0AE96937AC70401498098C0382C1279691B0424016C632A';
wwv_flow_imp.g_varchar2_table(70) := 'A9A8150848025881AA8CD336084802D8C65452512B109004B0025519A76D109004B08DA9ECA1A8DDB49404B09BC5A4BE3145401220A670CAC8EC86802480DD2C26F58D29029200318553466637042401EC6631A96F4C1188210162AA978C4C2210170424';
wwv_flow_imp.g_varchar2_table(71) := '01E202B34C24591190044856CB48BDE2828024405C609689242B029200C96A19A9575C1090048805CC320EDB222009605BD349C563818024402C509471D816014900DB9A4E2A1E0B0424016281A28CC3B6084802D8D674C9A1B8DDB5F87F000000FFFF33';
wwv_flow_imp.g_varchar2_table(72) := 'FCB580000000064944415403000CE9F997F19263EA0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(9034886062617672)
,p_file_name=>'icons/app-icon-192.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261208085500Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085500Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_256_rounded_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D49484452000001000000010008060000005C72A86600001000494441547801EC7D099C14459AEF1755D5DDF47D43733437C8082A87A22072683730281E88C73822AD33EB3CDFBC9DE7DB757E33EB2814E0EEF87676DF6FC6';
wwv_flow_imp.g_varchar2_table(2) := '793BCECEEECA3538335EC8888A80022A2A971C8A729FCDD9277D777557E5C697D57954D1477575666456E5D75D51191999F11DFF88F8671C99592EA03F428010702C0244008E2D7A729C10002002A05A4008381801220007173EB9EE6C04D07B22004481';
wwv_flow_imp.g_varchar2_table(3) := '0221E0500488001C5AF0E4362180081001200A14080187224004E0D08227B79D8D80E23D118082046D090107224004E0C04227970901050122000509DA12020E448008C081854E2E3B1B01BDF744007A34284E08380C012200871538B94B08E8112002D0';
wwv_flow_imp.g_varchar2_table(4) := 'A3417142C06108100138ACC0C95D672310EE3D11403822B44F083808012200071536B94A0884234004108E08ED13020E428008C041854DAE3A1B81F6BC2702680F154A23041C82001180430A9ADC2404DA438008A03D54288D1070080244000E296872D3';
wwv_flow_imp.g_varchar2_table(5) := 'D90874E43D114047C8503A21E000048800C20AF9A5F7FE36C9BBA5248B878217B63D5EB86CDB8221CB36968CF06E7EFC5AEFE6C7AEF77EF8F8F8A51F2C9C40C17E1860D9C865C4CB0ACB0CCB0ECB10CB92872C2CDBB0E276FCAE230960D9870B87793795';
wwv_flow_imp.g_varchar2_table(6) := 'CCF36E5EB864C9A692B7976C5AB89787733C485509354DAC55AAE2E182DF173813F0B94E049874844981834C62FB5920B04772C16E0AF6C300CB462E235E565866015E76588658963C5461D96219F38065CDCBBCE46DAC03C1BAF0C45027B2812308C0BB';
wwv_flow_imp.g_varchar2_table(7) := 'B164EC92CD25CF2FD9BC701B2FFCBA40008E3190DE64122C0290EEE1053F96877E3CD0C719086059F33297EEC13AC0E4BAE03F8E75835F10B62EDDB4F0B9A51B9EB8215EA0E8CC8FB82400EF6B0F24F2463F8717E8EF7838C398B4172469294830958391';
wwv_flow_imp.g_varchar2_table(8) := 'CA037D0881F610E075439A26012C93DCFE7DBCEE9CE0178E5F2FD9B8F00EAC53ED6588F5B4B82200EF864787F3C2FA27969D728237FA7779E13CC543210FF42104A2416008BF70FC6F60B019EB947773C93F621D8B46905DF3C43C0178B73C90B67453C9';
wwv_flow_imp.g_varchar2_table(9) := '139CAD3F616EF7515E58FFC0C1EECF037D08012311E8CF24E959AC63BCAE7DBC74634909D63D231558212BA60960C9C6C7EE632D295F4820FD17076F0A0FF421044420709BC4A4E5CC9FB275C9A605B344288C564757F9629200F8ACED74CEC29F03636F';
wwv_flow_imp.g_varchar2_table(10) := '0183D15D3949C709015310906002806B03D645AC93A6E83059684C110076B9BC1B17FE89CFDA6EE1B8DCC2037D08013B20700BD649BEA4B81AEBA81D0C8AD486982100EF878F4F66AD29FB19838723758ECE23044422C097141FE575741FDE2426526F4F';
wwv_flow_imp.g_varchar2_table(11) := '74C50401F075D9C7582080577D47DEACD19302A6BCC2111826B9E033ACB3C23587298C64D7D6042049C070E9450258C99D49E4813E84402C20908875D6BB69E132BB1B6B5B02C01B2F966D7EEC0D5C7AB13B88641F21D01E020CE0394E022BB12EB777DC';
wwv_flow_imp.g_varchar2_table(12) := '0E69B62400EF96E91E5776CA9B12B0797600896C2004A2458093C063BC2EBF8E753A5A1966E6B32501B0D641AB2480BBCC749C641302A210E075F96EF00F5A2E4A1FEA8934D88E00966C2E79911BFF3D1EE84308C40D02B842D056B76DE593AD0860E9A6';
wwv_flow_imp.g_varchar2_table(13) := '92A741927E662B84C81842C0280478DD96EBB851F20C90631B0258BA71E1AD1248FF6A804F248210B02D02BC8EFFCBE24D0B6C73DBBA2D0800674925262FF5D9C21EDBD61E322C1E1070BBC0B51CEBBC59CE7447AE2D1A1CCB495DCA8D1EC6037D080127';
wwv_flow_imp.g_varchar2_table(14) := '2030BCADCE5BEEABE504E0FD60C1183EEE7FC67224C8004240240292F40C9F0FB84EA4CAF674594E00CCE57E811BE6E6813E8480931070F3E5C165563B6C2901E0033E6DEFE4B31A07D24F08588080748FD11382DD75C25202607EFFAFBA6B309D4F08C4';
wwv_flow_imp.g_varchar2_table(15) := '13022E907BC096B9641901783797DC0B8C4DB6CC73524C08D80201691A6F0BB3AD32C5320260123C0DF447081002C0DBC2CFAD82C1120278E1C31F0CE263FFA956394D7A09017B21204D5DF6C182213DB5299AFC9610803FE07F9C1BCB78A00F21400800';
wwv_flow_imp.g_varchar2_table(16) := 'B080CBBD102CF8134E00F8920F80408905BE924A42C0C608488F05DB8658138513C092CD253703303E0400FA230408010D8121C1B6A1258888092700C6E05EA03F428010B80A013E268E7A35E02A611126082700DEFD17EE648458D0698480D508086F1B';
wwv_flow_imp.g_varchar2_table(17) := '4209C0BBF1897E20B1EBAD4699F41302F644409AF8E2A6273345DA2694005C1098C99DE33D1DFE4D1F428010084780F998EFBBE18966EE0B250009807ECDC7CCD224D9318F801480E9D0CDBF9E9C2E940080C158A03F428010E81801C16D44180178BD5E';
wwv_flow_imp.g_varchar2_table(18) := 'AE4BA2F17FC7454F4708018E80745DB0ADF0A8800F6F9402B4A08AC9A7B0F1276394022140087488400A4C3A35B2C3A3061F1046005C118DFF0D2E3C12179F08B8DC10F150197AF8C7DB650F2544989D4F000A732A4293E83442C09608886C2BC208804F';
wwv_flow_imp.g_varchar2_table(19) := '000EB625DA641421603704241825CA248104102810E514E92104621A01161076B114470012230288E95A49C60B4320C2B662843D4208A06D5923D70883490621E0000472DADA8CE9AE0A218086716752B9271E1EE8430810025D23900013CEF7EAFAB49E';
wwv_flow_imp.g_varchar2_table(20) := '9F218400523202EE9E9B4A120801072190E64B14E1AD1002009F5F88332200231D84801004BA683346D9208400129225EA0118556224C71108886A334208406A4CA0F1BF23AA2D39691402A2DA8C1002680D500FC0A88A41729C8180A836238400DC8944';
wwv_flow_imp.g_varchar2_table(21) := '00CEA8B6E4A5510874D6668CD28172841000040234098868DB2004FC12B4B6F8A1A5D90FBEC65639601CD3F0980D4C241338027E49CC45530C017087E8230E017F6B009AEA7C505BD908D597EAA0FCEC15B878BC12CE1FAD808B272AE1F2A96A283B530D';
wwv_flow_imp.g_varchar2_table(22) := 'E5A557E480714CC363F239FC5CCC8379EBB80C948532C579409ADC44005409224500AFDC8DB5CD7263C7867CE96415545EA885DA8A0668A869065F532BEF8449918A93CFC53C98B786CB40592813652329347272419D110BA4136D8B00F5006C5B349D1B';
wwv_flow_imp.g_varchar2_table(23) := '160848D070A5397875E757F5AA8B757263C7AE7CE739A33F8AB29114AA38B9606FA1A2B446D6294991934BF4DA29272260742002301A5193E53537B4003676ECD2575FAE93AFEE1DA9CC48CB84C1FD86C1B86B26C2D471C530FB967B61DEF4EFC3F7673E';
wwv_flow_imp.g_varchar2_table(24) := '09D70EC517340573DE3EFE4E78B16439FC74FE2FA164D64FE0CE5B1E849B464D81817D8640A2272978523BDFCD8D2D72AFE3C2B14A798BB6B5731A25D9180122001B178EDE34BCF2969DAE868A733580DD7DFD31253EA0CF209874DD54B877DA235032E7';
wwv_flow_imp.g_varchar2_table(25) := '7FC183D31F87A2F17361C288C930B2FF681890371872D2F22139310598EEE5EC8C31C84ACE8361F963E096A1C53077DC02F8C18C9FC1B3F35E8297FEE60DF8D513ABE0A70FBC08DFBD793EE466E42BEA42B6681FDA863676645F4806DAB105024400B628';
wwv_flow_imp.g_varchar2_table(26) := '868E8DA8AF6E824B27AAE42B6C8BCF7FD589DF193A46BEB297CCF931CCBEE93E183D683CE4A5F7068FCB73D5B9A1091A033060A187C2F6D293B26158DE68B867FC42F8C7EFBF02CF7FEF373077F2C35090DB1FC2FFD046ECA1E09C41FD95A6F0C3B46F33';
wwv_flow_imp.g_varchar2_table(27) := '0488006C56208A3938D1860DFF4A593DF8FD012559DE66A567C3E41BA6C382D94FC1ADD716C957768F2B413E16CD9704DD1BC3F7CF1A0A77DEF07DF03EF87B58F2E8CB70FFD48530A8CFD010D5B86A70E5723D2011D0D020049AA877CCC848046006AA3D';
wwv_flow_imp.g_varchar2_table(28) := '90890D07BBD238D116DEF0FBE4F68539B7CE83F9D316C2B5856321A993F179D726688D9E75D103E84C569FF401503C7A3EFCC3BCDFC83D83F1D74C0A395DF1A7F27C2D603CE420ED588E001180E545A019805D665C6A0BBF6216E4F583BBA6CC87B9931E';
wwv_flow_imp.g_varchar2_table(29) := '827ED903B50C3D8A313577777B006AC6B008F60C9EBCFD5958F4C84B70E3A85B438E36D5FBE4FB0F70AE20E400ED588A001180A5F00795E3921E5E21B1CBAC5F524B4D4E835993EE81BBF8AC7C41D680E0C931F0DD2F7308FC70C6CFE1D987FE1F0CC8D7';
wwv_flow_imp.g_varchar2_table(30) := '5E6F87BEE17D04E82BFA1C03AEC4BD8944001617315EEDCB4E55035E2115535C7C567EFCA889F0C08C1228CC1DA224C7DC7660CE0878F6FE5FC32377FC0892939255FBD1575C2DF035B6AA6914E91C01B38E120198856C0472EBAA1AE5653DFD58BF6F5E';
wwv_flow_imp.g_varchar2_table(31) := '7F987FFB42183F7C720433F91128B1F8141773C3D4917781F791DFC3D0FED7A8D6E07C4079E915F96626359122C2112002100E79502176856BCA1B823BFC9BF189B85BAEBB0DE6DC321F3292B3784A7C7D327BE5C03373FFAFBC7C88BE2ADEE1CD4C3565';
wwv_flow_imp.g_varchar2_table(32) := '1A0E4A3A6DC5204004200667550B8E8371965F3F199694900473A6CC83318326701A60EAB9F116C1DE002E1FE24D4519A999AA7B75D58D80F302888D9A481121081001088139A844EEF69EB90238EE0FA600E466E6C1BCE90BA06F56A192247CCB38ED88';
wwv_flow_imp.g_varchar2_table(33) := '543A34EF5A78EEC197A0B0B736BF81F302E5676B801E32BABA24CC4C210230135D9D6C9CF5AE3C570378A79C928CE3FDB9B73E04A949694A92255BA99B3702196164060E09EEF967183D64AC2AAEA5B9152AF8BC0062A52652C4540488004C8537281CBB';
wwv_flow_imp.g_varchar2_table(34) := 'B6E18DBFB0CF20983DF13E3ED117FD1D7C41E9B1FB9DE4E9053F9EE58549A3A7AB4E20412256F480A10A89A911220053E10D0AAFBA5017F2D41E36FEA20973C1DDE5FDFAC1FCE67C1B7327604F6DC379818553FF0E268DD14800DF45507DB1B6A7A2297F';
wwv_flow_imp.g_varchar2_table(35) := '040810014400524F4EC1196E1CDF2A32F2B2F2E10ECB1B3F5AC3F04B0E560C0164C5EA178305539E86EB868E5753F059087CA1899AE0D088D96E130198883036FC3A3EC3ADA848ED9506B3E46E7F574FEA29399CB3C59EC09345CFC2907E2355A7F19566';
wwv_flow_imp.g_varchar2_table(36) := 'FA0953F500450C438008C030284305E18C3F76FD95545CEABBF3D6F980CFE22B69B40D4520C19D043FFEEE22C84ACB510F54F1A10062A92650C4500488000C8533280C27B0821359DA38BBF8E6BBE3F2069FA0C7C67DA72566C25377FE02180B0E517059';
wwv_flow_imp.g_varchar2_table(37) := '109F8C444C8DD342921404880014240CDCD694D5872CF7E12BB90AB2FA1BA821BE450DCA19090F4DFFA1EA244E0AD6EAEE9A540FC47944847B440006A38C0FB8E063BD8AD8FCEC3E306E78E833F2CA31DA768CC0F45177C3D81113D513702E0589404DA0';
wwv_flow_imp.g_varchar2_table(38) := '882108100118026350087653F11EFFE01E008EFB8B6EBC0BF0E93E258DB69123F0D8D4A701274E951CF8B8B412A7AD310810011883A32CA5A1A649FED51D79877F4D1C33055293D2798C3ED1209092980E0F4EFB819A15EF146CA86956F729D273048800';
wwv_flow_imp.g_varchar2_table(39) := '7A8EA12C016F5FD58F537332F26044BF31F231FA8A1E819B87DE01C3078C5205D494D7CB3F5CA226C46944945B440006215D5FD51852316F1B5B445D7F43B065F0E8B49F00E3FF280E57051AAAE96DC38885118108C00014F15EFF7A5DA51C563812F233';
wwv_flow_imp.g_varchar2_table(40) := '0A0C906C8E085F6B3334356BCFE0D7D45743634BBD39CA0C905A90510893AE9BA14AC209417587223D428008A047F00533E3B8148700C13D800923262951CBB73831595A711A0E9CDC091FED5B0FAF6D7905566D78198E971E556DDB75E853F83FFFF930';
wwv_flow_imp.g_varchar2_table(41) := 'FC62CD13F01F1FFD123EF8FA2F70A1E6947ADC0E91E2EBE7A966C8BD009A0B50F1E8498408A027E8B5E5ADAFD2BAA4C3068C848C94ECB623D66D6A9BAEC09EA3DB61CDA67F870D9FAF859D073F8313A5C7A0A6BEA643A32A6ACA60CFE1CF60ED277F8425';
wwv_flow_imp.g_varchar2_table(42) := '6BFE16BCAFFD0FD870E0CF50D970B9C33CA20EF4CD1804D70F9BA0AAC32197BA13671191EEF9FBA14E00001000494441541001F4106DBCDFBFB545FBC59EEB87DDD843893DCB7EB1FA1C6CFA721DFC65F372D87B781734F91AAF12E87233F024B821B197';
wwv_flow_imp.g_varchar2_table(43) := '470E18C73408FBBB58710EDEDEBE069E5BFD24ACDFBB1A9A5B9BC2CE10BB3B73DCFDAA427C6C989E1350E1883A4204103574C18C8DBAAE28FE365F6E7AEFE001C1DF012900BB8E7C02EB3F7D1D4E9F3F19A2DDE56290929104B9FD33A0DF885C28189A03';
wwv_flow_imp.g_varchar2_table(44) := 'BD0767415E61A61C308E69780CCFC173318F222410F0C3FA2F5E83C57FFA11EC3BBB5D4916BE1D9E7F1DF4C9E9A7EAC5A197BA4391A8102002880AB660261CF7E363ABC13D805183B55FDC55D2446C1B7D0DF0DE8E3760FF913D21EAF0CA9EDD371D0A86';
wwv_flow_imp.g_varchar2_table(45) := 'E540569F34484A490839DEDE0E9E83E7621ECC8B3294F3AAEB2AE1F7EB5F84573FFB2DF803AD4AB2D0EDC45153557D4D753EC00958358122DD468008A0DB9069199A6A7DEA4E8227110A7307A9FBA22297AF9C87B7B6AD868BE5E755956E8F0BB27AA741';
wwv_flow_imp.g_varchar2_table(46) := 'FEA02C484E4B54D3BB1BC1BC280365A14C25FFC7FB37C2BFAEFF39D436572B49C2B663076913ACD8F89104842917A048B40A22801E20DE58DBACE61E3E70A4F037FC54D695C33BBCCBDFD8AC8DF37BA526CADDFB94CC24687BA04EB5319A08CA4059384C';
wwv_flow_imp.g_varchar2_table(47) := 'C0DE8122E3C4B9C3F04FAF3F0D579A2A942421DBFE5943212F531B66D130A067B0130144891F76FF9B1B5BD4DC43FB5DA3C645449AF95AFE075FBC1DD2054ECDEA0539FDD279C367869BC01893E710707E40115E555B01BF5DEF059F5FECE4A07E18E06B';
wwv_flow_imp.g_varchar2_table(48) := '6809C140B18DB69121400410194E579D85154F4974BB3D50903940D9357D8BAFF0DAB2773DD437D5A9BA32725320333F55DD372B82F303E95C9722BFB4EC14BCB2E557421BE1D8219315F5F2FB8C7DF413632A1EDD8D10017417B1B6F39B7557FFFEBD0B';
wwv_flow_imp.g_varchar2_table(49) := '4DB9EAB6A9BA6A73E0E42E28BD74564D4F4E4F82B49C6475DFEC483AD7A5EF09EC3BBA13B61FDB60B65A55FEC0ECE190939EABEE37D76B3D313531062356984C041025EAFA1E40FFFCC228A5743F5B757D05EC3AF8999A31293901B20BC4FFAE00F604F0';
wwv_flow_imp.g_varchar2_table(50) := '3E02C590B73E59010D3E516FF26570D377B4D5003D192BF6D0363204880022C329E42C1CFFE38D284A6241B6B8EEFFFEE3BB14B5C0782CCB82C6CFD5CA1F5C26640CAD0068686E80B777AF90D3457C8D1DACAD06E063C2B82220426FBCE9200288A2445B';
wwv_flow_imp.g_varchar2_table(51) := '9A5AD55C099E04DE1DCD57F7CD8C34F8EAE0D899C3AA0AECF6EB97E7D4038222A81B271E1575B83C78BAF288B26BEA165F1BC6640A0CAAF1D13C4010886E7E13017413303CBDD5E7C78D1C7AE7F4E1D590C971B3BFF61FDFC927BD822F1AC55B779100CC';
wwv_flow_imp.g_varchar2_table(52) := 'D6D9957CB4016D51CEDBB8EF4D256AEAD6C5DC90959EA3EAD0DF8EAD26C650C42A538900A2405E4F001969621EFC696A69826F4F1E54ADCDC84D05C6C4108FAAB49D08DE32AC5F15D8CF27047D829E19C8CBD2EE07F0FB02ED5847495D214004D01542ED';
wwv_flow_imp.g_varchar2_table(53) := '1C6FD5F5003253C510C099B2E380F7E4A339D8EC7BA52762D416015704D02634A635D00A072FECC6A8E92137432300EA01440737114014B8E92B5B464A561412BA9FA5BCFA929A29312501F0CAAB26581C618C01DAA49871E4DC01256AEA56FFE0959E94';
wwv_flow_imp.g_varchar2_table(54) := '4D551A67C25D71E68F1077F4BF54939C9422446779B5F64C7EAF1EDCDF6F96B1780BB222BBB45CCCCB44B2D3B4C9577D992876C4CAD64A3B8900BA897EF87213FE9C55374574FB747CD4B7AC52D703E8E5E9B60CB33324E86C3A7B511401E4A96E85978B';
wwv_flow_imp.g_varchar2_table(55) := '7A80229D224004D0293C571F94C2E69A123CE637C6EAFA7275F61F2D727BDCB8B155707BB4AAD4D4D2085502DE22949DA211008281F767E09642E40868A516791E479F1908843280C76DFE645C4DA376871D630CF4CB6E60933F3D01A049EFEFFF0B6C3A';
wwv_flow_imp.g_varchar2_table(56) := 'F8BAA961F7F18F51951AA4407089544DA04897081001740951E809E1952CD1633E0124B8B42B7E78430BB5CEDA3DFDCB433EDEB711DEFC7895A9015F82A2F7185F16AADF8F85B8D536120174BB049405AF60C6F01E4130D5D86F978E008C954CD29C8E00';
wwv_flow_imp.g_varchar2_table(57) := '1140376B000B43CCD7AABD14A49BA2223EDDE3D25EE515F0870E41221622E044FD4C7C61DF41F09DA1D79A1A460C1A19E295CB1D4ACE210769A75D04C2AA73BBE750A20E01972B14322104A09BF40BF0712EBEEB5F67922DA241BBB431F8B0812361E880';
wwv_flow_imp.g_varchar2_table(58) := '6B4C0D7D7B873E84C5181140772B43686DEE6E6E079E6F450FC0C542571AFCADDAB30876298240ABD63371018394C454D34D6BD2BD0A0D9531576C1100DA6C7570596D40ACE9672CB49289E801A4F5CA008FDBA342A57F1A514DB438E2D33D2199929206';
wwv_flow_imp.g_varchar2_table(59) := '8C85E26486790D4D0D216205A80CD1170F3B44005194A2DBADC1D6EC337F0EC0ED72C3E07EC3544BEDF8265CBD4DB9D9B9AAAD66461A9B3502B0F3EA889918F454B656937B2AC941F93D89DAB29C881E00423BB8AF8E00EAEDF5224CBC0BAFB95E7B457A';
wwv_flow_imp.g_varchar2_table(60) := '416E3F34D9F4D0D8A81180BE4C4C571C470A8800A2284C7782065B4D839877E3F7CF1DA276ABB1C135D6680D2E0A170CCD82B628D37F6E3E54C9CDD4EED137545198B046DD1C40AC1140982B96ED6A35D93213624FB1BEB25DAED47E90C34C4F12DC0930';
wwv_flow_imp.g_varchar2_table(61) := 'A4BFD60BA8AD6810FA26DE8E7C4332425B94E303FB0DE24425A65A3534D62B6A417F13929A48912E111053525D9A115B27E82B5B59C525C087754478307EC46460FC1F75F9FD01A8AF16FB3E7ED41B1EEAAB9A006DC174179F851BD67F04464D0F01C90F';
wwv_flow_imp.g_varchar2_table(62) := 'FAF9177DAFCC74E571A48008208AC2D43FF9E69702505957168594EE67C94ACD816B875DA766ACAB6C045C7F5713044750775D95F6AB4403F9D53F2951CCEBC9AFD4850EBD1293B59BA504C310D3EA8800A2283EB7C705FA5EC0E5AA0B20EA6FDCF04990';
wwv_flow_imp.g_varchar2_table(63) := 'E00956766C80D517EB44A9BE4A0FEA461BF000F64C86178EC2A890A07F3C1ACBC2E56242F41AA1C44E328800A22C8DC4646D5DBEACFA629452BA9FAD5742328CFFCECD6AC6263EFB5E53D6A0EE8B8A545FAA03D4ADE81B31641488BAFAA3CEF3974B7123';
wwv_flow_imp.g_varchar2_table(64) := '07FD6F16CA09F415310244001143157AA2BED25DAA103311A8583066E004282C18A4EC425D7523E070404D303952CB871E0D35DAFD0FD999D930BC50DC6F233634D541BD6E0250FF3A32935D8F3BF14400511669A26ECC59535F0355F5E27E2597310677';
wwv_flow_imp.g_varchar2_table(65) := '8C9F0BBD730A54EB6B2A1A00AFCA6A824911D4A19FF5677C5272DCA89BF8373349E3D5622F5785F6B892746571F5D994D2190244009DA1D3C931379F07D0FF34D6B1F3DF7472B6F1873C2E0FCC9A781F64676877DDE155B9FCEC1508F8955579E3F4A2CC';
wwv_flow_imp.g_varchar2_table(66) := 'B233570075E8A54A20C1A153DF085D92BC54AECDB96019B862E829403D7676881301F4A014923392D4DC874E7C0DFE80F68B41EA011323499E249833E97E48ED95A66AC17BF22F9FAE9297088D786A1065E04C3FCAC49FE05215E922E72F95C2BE23BB85';
wwv_flow_imp.g_varchar2_table(67) := '90408BBF05CAABCA55ED2919BDD43845BA8F001140F731537324A76B04D0DCD20C67CB4FAAC74445921352E0DEA98F843C2B8057EB2B65F55076BA1A1AEB7C51354C89B7FCC6DA6659464D794348AFA26F7E3F987FFB02C8CFEEA3BA8924B0FFD81EBE6F';
wwv_flow_imp.g_varchar2_table(68) := '7CEF830B553F65BAD7A363627286F96F64423DF11A88007A50B2B8F4A47F1DF6E1D35FF7405AF459931353A088CF09144D9C0349091A29E1EF17545DA8850BC72AA1A2B4469E28C41E021244B8364CC363389988E7629E2ABEC4883294735D2E374CBE61';
wwv_flow_imp.g_varchar2_table(69) := '3ACCB9F901C84AC98539B7CC0F21817317CECA3D01E0C302258FD1DBD3A5C75491C96989C098B8B90755711C4588007A589829995A832BBD7406EA9AB41778F65074B7B30FEE3D12E6CF5818D21B50843437B6004E14E21CC1C513953229E0981E7B09D8';
wwv_flow_imp.g_varchar2_table(70) := 'D8310D8FE13978AE924FD9E6E7F4E1B217C0B5856381F17F4CC7DB939104FAE4F6C55D399CBB586A1A0994F1E5D6CA2B55B21EFC4AC98CADEE3FDA6CB74004D0C312C11E00DE888262247EE5FBEAE42E8C5A1692DB7A03F74F7F14C65E73239F1F68FFC5';
wwv_flow_imp.g_varchar2_table(71) := '1CD8C5C7317D8BCFDFE110017B13A3875D0F736F7B10EE9EFC306424675DE51792C0776F9E07E124B0F7B0F17302DF1CD37A5809896E484A4900FAEB190244003DC34FCE9D9E9B2C6FF1EBE0F103505D5F89514B43765A1EDC38620A7CAFE86FE0CE5BEF';
wwv_flow_imp.g_varchar2_table(72) := '876B068F81F4D48C2E6D4A4B4E83A10346C2AC5BEE8605B39E8249DFB91DFA64F6E3D77CD6615E8F2B01664F9C070579FDD473704E60DFE11D9C128D9913B854751EEA1AB4DE555A8E86B9AA9422DD468008A0DB905D9D012703DD7C595039B2F3D03625';
wwv_flow_imp.g_varchar2_table(73) := '6A8B6DDFEC42B86D4C113C34E309786CF6533077CA035034F14E3E9E9F0693AF9F2EC7F12A8FC71EBEE38770FBD839509837B45BB6634F60D64DF741DFFCFE6ABEF3972FC0DE6F8D2001BED4785CFB6564C43A593701AB2AA448B7112002E83664ED6748';
wwv_flow_imp.g_varchar2_table(74) := 'CBD6AE48672E9C86F35567DB3FD1E2D444BE74D827AB3F0CEE3D828FE7C7C1B503C7CA71BCCAE3B19E981724817B43860317CADA4880AF2A442BFB5C5929BFFA6BCF3CC4E2D53F5ADFCDCE47046010C23821A5CC05A0C8CFBFDA6258F717E5C54AC0E140';
wwv_flow_imp.g_varchar2_table(75) := 'F89C804C0287784F200A12C0B98AC327B59BAC10635AFB37AE361001188425AE4665F64E55A555D554C2B10B5AC5550F3820A29040DF3C6D38102D099CBD7C0A1A752FFF448C116B07C028C44522000361C659695C155044EEF8FA5368F0696FAD51D29D';
wwv_flow_imp.g_varchar2_table(76) := 'B04512C05B95FBEBDEDDAF9200EF1B45824163733D1C3AAECDFCE3BA3F621C495E3A273204880022C329E2B3E42B54DBD9F8DEFAAD7BDF8740145DDF361131BDF1B83C30F3C67B21BC27B0FBE0E71D2E3D2A0E07243FECFAFA0B68690DDE5ECD18838C7C';
wwv_flow_imp.g_varchar2_table(77) := 'AD87A59C170B5B3BDB48046070E9B8F96A80BEA29EE713587B8F7D6EB096D811E77679F812215F1DD00D072E575C82DDDF744E02FB0FEF81DAFA1AD5D18CFC1470736CD5048A18820011802130860A49CDEA05FAA1C0DEC33B6DBB2A106AB9397BDD2581';
wwv_flow_imp.g_varchar2_table(78) := 'D3178FC3F9CBE7546310CB54BAEB4FC5C3C80811809168EA646515A481DBADC1FBE1CEF550DFACDDC8A23BD511D14849A0BAAE0ABE39F2958A095EF5114B3581228622A0D55043C592307C5028BB6FBA0A043E2DB879F73B7C3E40FB0D3DF5A043220A09';
wwv_flow_imp.g_varchar2_table(79) := '14F619A47AAC1F0EF85A9AF8B8FF3308E826091143C452CD106311BB9B4B0460620925267B20533771555675193EDAF79EE349A068C2DD104E025FF261D29E6F7680CFA7FDE0094EA8E20B3F4C2C22C78B260230B90AE07C807EFC7AEADC31D8FCE53BE0';
wwv_flow_imp.g_varchar2_table(80) := '0FF84DD66C5FF16E971BC249E0E2E5F35079457B86222D2B19F4B8D9D79BD8B68C084040F9E1954CBF7E7DE6C249D8BCE7AF9C04824B5C024CB09D8AF64840311227FD70D65FD9A7AD7908100198876D88E49C7EE9808FB02A89672F9D860D3BD7426BA0';
wwv_flow_imp.g_varchar2_table(81) := '454972DC167DC7B911BDE309491EC8EE9BA64F8AD9782C184E0420A894186390D33F2384042E949F83F777BC05F89E3B4166D8460DFE9AD2DA6D7F84CB95DA1B7E91207339468C75FCE8B16D1C88134388000416242E69E51666827E62EB52C50558F7E9';
wwv_flow_imp.g_varchar2_table(82) := 'AB5055A7BDE852A04996A83A55761CD67DFC67A86BD49EF0434C101B17BDE1576899100108851BC0E562903B2033E446A1EADA2A58BB6D0D7C756A375F2130E6051A82DD8A481DDE12BDEBC8A7B07947E824288EF91113C4262241749261081001180665';
wwv_flow_imp.g_varchar2_table(83) := 'E482B0878B730229BAD78A63E3C08787DEFDE23568F06957C6C8A5DAFBCC4ADEC3F9EBF65761FF91DD21862206CD48662300000B3B49444154880562127220C67762C57C22000B4B2AAB4F1AE00A01634CB50287046F6C5905272E1D56D36239E2F3FB60';
wwv_flow_imp.g_varchar2_table(84) := 'E7E14F60EDD635505E5DA6BAC218937D470CD4448A084780084038E4A10A71AD3B8FCF0B2424BAD503BE161F7CB4EB7D787FE71B50517B594D8FB5C8E9B2A3F0C6472BE0C0D13D20F17FC57EF4357F6026ADF32B8058B82502B0107C457542921BF20666';
wwv_flow_imp.g_varchar2_table(85) := '5DD520CE5D2E85B5DB5E858D7BD641455DEC10416DD31599BC36ED78171A9A437FB93835AB97ECAB4747780A0EB4158F804BBC4AD2D81E02BC472C7789F3F804215E21F5E7E08D436BB7BE0A1FED5B0FD5027F84546F435771BCC25FAC3E07DB0EBC0FAF';
wwv_flow_imp.g_varchar2_table(86) := '7FB80290BCF479D027ECE9E0ADD1E8ABFE58BCC563C91F22009B95163E3F903F284B2683F025B113A5C7E08D2DABE1BD1D6FF0398243B6B889A8B9B519BE39B30FDEDCB60AD67FFA3A1C3D73386425037DC0790EF40997FA6C06B7E3CD2102B06915C0B9';
wwv_flow_imp.g_varchar2_table(87) := '813E43B221232F25E4B16234175F32F2D1AE0DB0E6833FC0F66F36C3A52BE731596828ABB9089F7CBD09566F78193E3BB0157029536F80DBED921F84421FD017FD318ADB07012200FB94C5559630C6005F37DE9B1301CE9663375A7F12DE41F8ED89AFE1';
wwv_flow_imp.g_varchar2_table(88) := '9D4F5E8395EFFF9BFC90D1B767F7F36182F6508DFEFC68E3A80749E6EBD35FC2967DEFC2AB9BFE20DFC873F894F6AE7E4536DA88B6A2CD38DE674C5BE150CEA1AD7D102002B04F59746809B6215C2FC76E34DE2A8B2FC70C3F191BE9A9F3C761FBFE2D7C';
wwv_flow_imp.g_varchar2_table(89) := '98B00A567FF032BCBBE335D87E70331C3CF32594969F8272BEA250D358CD27E6EA0197E750466BA0151A5B1A00D3CBAE5C84D28A9370A8F400EC39B61DB6EE7F1FD6F1B57B241724992FBEFA188E971EE5F94327F6500EDA84B6A18D682BDA8CE94E0BB1';
wwv_flow_imp.g_varchar2_table(90) := 'E62F11408C95183E5598DD371DFA0ECF81ACDE69D0D1B81A1FB2B950761EBE3DF9357C7EE063D8F0C5DBF0365F51788D4FD0BDBAE93F60D5FBBF83FF5CFF6B58F1DEFF97871298BEEE933FC386CFD7C1A7FB3E82BD8776C1B1B38701DF61D0114449C909';
wwv_flow_imp.g_varchar2_table(91) := 'B20D680BDA84B675742EA5DB130122007B964B975631C6202533097066BD60680E6417A4015E79F18733BACC1CE509281B756063479DB90332006D608C452991B2598D001180D52560807E979B01FE569E3CF61E9C0538F1868D34233705B0C1622FA13B';
wwv_flow_imp.g_varchar2_table(92) := 'F7D9E3B99807F3A6731939BCC781327B73D9A803BBFBA8D300D34984C5081001585C0066A8C7A70EB191E26FE86183957B09C372A0DF885CC02B3736E4FC815980F71C60C0786FDEB8F1987C0E3F17F360DEF49C64E895960828D30C5BE349662CFA2284';
wwv_flow_imp.g_varchar2_table(93) := '00FC8CF963119C78B4D9C57B0BD895C7BB0FF19E030C18C7343C168F3EC7A44F2E974F84DD4208C04D0420A22C49471C21E0F789B9680A210051CEC451F9932B0E47C0E38A230210E58CC3EB0CB96F210246AB66C92DAD46CB6C4F9E901E802867DA7390';
wwv_flow_imp.g_varchar2_table(94) := 'D208815844A0A5318E7A002D7E4F632C1602D94C08588640A23B7E2601A177FDD5F78E5A862C292604620001416D46C810C03BFA7564B3E618809D4C2404BA8D8009199ADBDA8C09A243450A2180A04AE962704BDF840021D03902E2DA8A400270110174';
wwv_flow_imp.g_varchar2_table(95) := '5EEA7494106843C075AA2D62FAC665BA064D0111808605C50881CE1010D656C4110083439D794CC708815844C0149B19C45F0F8001EC03FA230408812E1110D95684F500027E200200FA2304BA4640645B114600F0F9E023DCF5000FF4210408818E1168';
wwv_flow_imp.g_varchar2_table(96) := '686B2B1D9F61E0116104E0F57A79E3978E1A683B8922042C45C01CE5ECAB605B31477AB85461041054ECA261401008FA2604DA474002A16DC40502FF98045B81FE080142A04304444E00A21142092090D0B29E2B9578A00F2140085C8D801400D75FAF4E';
wwv_flow_imp.g_varchar2_table(97) := '362F4528017867AC2905261D30CF1D924C088841C0142DBC6D7867BE72DE14D91D08154A00411B5C1B825BFA260408815004C4B70DE10420494004105AEAB44708C808F0B6F1B61C11F8259C00FA66276E07904E0BF491541102B180C019F09CDA2DDA50';
wwv_flow_imp.g_varchar2_table(98) := 'E104F0A31BFFD002E05A21DA51D247081885803972D872EF8CAD42DE03A8B7DFA5DF111577BBDCCBB92E8907FA10028400406B00FCAF5801842504F0DC1DFFC587006CA3150E934E42C07E08B0779714AF3E63855D9610003ACA2FFF2FE2960221E07404';
wwv_flow_imp.g_varchar2_table(99) := '785BF8B55518584600DEE2155B01D807407F84400C2160BCA9EC83605B305E7224122D2300348EF95D3FC32D0542C0A90830809F5AE9BBA504B068F62BFB01D83AA03F42C09108B0758B8A577C65A5EB9612003A2EF95B9FE1DB3A1EE843083809817A97';
wwv_flow_imp.g_varchar2_table(100) := '4BFA7BAB1DB69C00BCB3FF788C017BDE6A20483F21D01502461E67127BE6F93B561E37526634B22C2700347A5455FD6FF9F6531EE84308380181ED8B66AEF8BD1D1CB505013CF8E0EB7EC9EF7F9C034243010E027DE21A01DEF5878576F1D016048060E0';
wwv_flow_imp.g_varchar2_table(101) := '50806F4B7808F0401F42201E110880242DB043D75F01D7360480062D2E5EF9269F0FF805C62910027642C0085B78DDFEFBC53357AD35429651326C4500E8145F16C13B04F15901DCA54008C407028CFD86D76DCBEEF8EB0844DB11001A5A909DF4239060';
wwv_flow_imp.g_varchar2_table(102) := '13C6291002318F0083B5D2A783FFCE8E7ED89200F09161A939E95E06D25B76048D6C2204224780AD931A931EF57AF1B5F891E71275A62D09009DF7CEFD43C3F345ABE64B002FE03E0542C02A04A2D62BC12F1715ADB80FEB72D4324CCE685B0240BF19EF';
wwv_flow_imp.g_varchar2_table(103) := '02788B573ECF0070D9C48F691408811840C0070C1E5D3C73E5B35887ED6CAFAD0940016E51F1CA552C10B815403AACA4D19610B029025F4952E0D6C5452BD7D8D4BE10B3628200D0E245B356EF903CAEB1006C0900B4F0401F42C04E08B480242DE313D8';
wwv_flow_imp.g_varchar2_table(104) := '13BC33570B7FB75FB440B8A2CD68453EEF8C154D8B8B577825268DE15DAC77ACB081743A0B8108BCE5D511DE90FCFE6BF91AFF229CC08E208F6D4E8929025050F316AD3AC2BB58773309A6F0B4ED3CD08710108E009F9BDACAA7A9262C9AB9F281B63B59';
wwv_flow_imp.g_varchar2_table(105) := '85DBD053853149008AD31CF8ED8B8B574E91804DE2F303AB797A330FF42104CC4400EBD81ABCF8F0B9A9198B8A57ED355399D9B2639A001470BCC52BBE585CBCEA31C9E31BC05919DFB062F963968A6DB48D1B044E30063FC33AB6B878E5A378F18907CF';
wwv_flow_imp.g_varchar2_table(106) := 'E282009482F0CEF853F9A2E295FFC20B6838406036EF19FC8E1F3BCB037D08816E23C03360DD7919189BC9EBD4B045452BFF19EB184F8F9B4F5C1180BE541617AFC6972DFE9817DC40E6778FE53D83E781C1C7FC9C7A1EE84308B48740BD5C47185B2449';
wwv_flow_imp.g_varchar2_table(107) := '6C1CD61D1EFEE7E2A215717B5B7ADC1280BE74F1DD838B8A57BEB0B868E5345EA06912730FE3BD83FB25064B21F84EC27D0020F45759B93EFA58870096352F73B60EEB00D605970B8663DD90EB48D18A65DE992BF871EB0C14A5D91104100EA6B7E89513';
wwv_flow_imp.g_varchar2_table(108) := '7CDEE02D6FD1CAC58B8B57DCBBB87825B27D7FBE65D92D19BD240FCBE6A1AF3BD135D0951818EA92D84889B946F3F59E1B24976B020BC08D14EC8701968D5C46BCACB0CCB0ECB00CB12C79C8C6B2C532E601CB7ADC625EF65807B02ED8E919FDF0FA6AE6';
wwv_flow_imp.g_varchar2_table(109) := 'BE2309A033407F32E7B7CDDE192BAA79B8F8DCB4E5679F9FB6FAE4F333571CF5162DFF862F3F1EF0DEB1FCCB45B356EEA1603F0CB06CE432E2658565866587658865C94335966D6765AF3FE694381180534A9AFC2404DA418008A01D50288910700A0244';
wwv_flow_imp.g_varchar2_table(110) := '004E2969F2931068070122807640A1246723E024EF89009C54DAE42B2110860011401820B44B083809012200279536F94A0884214004100608ED3A1B01A7794F04E0B412277F09011D0244003A30284A08380D012200A79538F94B08E8102002D0814151';
wwv_flow_imp.g_varchar2_table(111) := '6723E044EF89009C58EAE43321D0860011401B10B421049C88001180134B9D7C2604DA10200268038236CE46C0A9DE130138B5E4C96F4280234004C041A00F21E0540488009C5AF2E43721C0112002E020D0C7D90838D97B220027973EF9EE780488001C';
wwv_flow_imp.g_varchar2_table(112) := '5F05080027234004E0E4D227DF1D8F001180E3AB80B30170BAF7FF0D0000FFFFF274D56E00000006494441540300959D08F1CB5419D90000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(9035174068617673)
,p_file_name=>'icons/app-icon-256-rounded.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261208085500Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085500Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_32_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000020000000200806000000737A7AF4000002F2494441547801EC544B4F135114FEDAE963E80B4A23915A29100D02561636986802040DF8881A95AD31D1B876E94237BAF017B836EE0C2E4C7C447C04E2238A';
wwv_flow_imp.g_varchar2_table(2) := '510C94121BA84079BF849456DBE974DA716E2565864E9D696242623AC969EF39E7FBBEF972EEBDA3BDF5FA12BF9DA1C5363F4503C509142750F004588643721D30A5CA61E52AE0367A5069D80B2EA205E9157AAB551BE079201EE6E075B5E16CF345B435';
wwv_flow_imp.g_varchar2_table(3) := '9C429DCB83968693B8DA7203B7CFDFC399FD97331882556B44950122C847F5E86CEA82CB519357BBB9BA1DD73AEE4013358270F202450D5506E2EB2C5A3D2760A1AD22AAFC72A7AD0A57DAAFE3579891076CA92A1A20FBDAE8F4C24A974AA8713686D995';
wwv_flow_imp.g_varchar2_table(4) := '108642FD980D8F4B7ABBCA6A71ACFE02928914941E45034C84CDECB558683E3C8D1EFF03CC2582185A7983BB7D37F176ECA91882B67DA7118F242435B944D140A9D901AD661396E0187C99EC036D3180D2693361B219F12AD08DB5D872F61D061D8DCA32';
wwv_flow_imp.g_varchar2_table(5) := '7736CFB7D854CE83705876483AA1E520283A97A6A7297C187D89C9D540366CB45DC2954B7295B6A0284A27A9501A3D205C49497123092EFAF03EF82C1B0BC2566DB4F2FE291A60B89884EC74EC069FD4486A24E19814DC95B5B05B1DD9486BFFC1215CFD';
wwv_flow_imp.g_varchar2_table(6) := 'B984B4E8529B0C661CAA390A2E0EA4533C525C1A31E1B0695823345A8A78C9042F70626C34B3FEDB8FE20460E430B71A926854D89CE868EC82DBD420443D0EEFE940E7C173088CFBC126FF9CFCE9A509D01661BB24CCDC44D1804E4F21F8C387642A2961';
wwv_flow_imp.g_varchar2_table(7) := 'D3FA1278AABD3850D30CA7BD0A246F6D3A8ED1D037AC8417856FC3040857429249140D104E1C51BC1BE9C931417AE22026BC7547E01B1B40897035C5BD7C6B550634C299638CEB78E17B88F9B52959AD349FC6C8D457F48E3C41B9CB06C291056E29AA32';
wwv_flow_imp.g_varchar2_table(8) := '4038449032A7F179A60FCF07BB313CFD09FEA9010C4E7C44AFFF311EF5DFC7F7F030CC7683EA97135DD5060898848116BE0B2616B3F1206698001692E34818223039F4C8F408A88028D84001DAAAA04503C509FCFF1350BA0ABF010000FFFF498D0D4F00';
wwv_flow_imp.g_varchar2_table(9) := '000006494441540300B49B4A902FADD1790000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(9034284915617653)
,p_file_name=>'icons/app-icon-32.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261208085500Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085500Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/files/icons_app_icon_512_png
begin
wwv_flow_imp.g_varchar2_table := wwv_flow_imp.empty_varchar2_table;
wwv_flow_imp.g_varchar2_table(1) := '89504E470D0A1A0A0000000D4948445200000200000002000806000000F478D4FA00001000494441547801ECBD077C1CD77DEFFB9B5D6017BB58748200C15EC52252EC4594A84651549725D9D64DE4B8C4C9E7DA79378E7373539D7A6F12BFE4DDE4A5BC';
wwv_flow_imp.g_varchar2_table(2) := '97FAE2B83759CD92D525ABB09392D84951EC1D00D1DB56BCF92F450A24316766FBEE9CDF12C3DD9D53FFDF333BE777EA78FEF495CF0EF320035E03BC06780DF01AE035A0D735E0015F2440022440022440029A11002800B42B721A4C0224400224400214';
wwv_flow_imp.g_varchar2_table(3) := '00BC0648800448800448403B0262307B0084020F12200112200112D08C00058066054E73498004488004742770D17E0A808B1CF83F099000099000096845800240ABE2A6B1244002244002BA13B8643F05C025127C27011220011220018D0850006854D8';
wwv_flow_imp.g_varchar2_table(4) := '349504488004484077021FDB4F01F0310B7E22011220011220016D0850006853D43494044880044840770223EDA7001849839F4980044880044840130214009A1434CD240112200112D09DC095F653005CC983DF48800448800448400B0214005A14338D';
wwv_flow_imp.g_varchar2_table(5) := '240112200112D09DC0D5F653005C4D84DF4980044880044840030214001A14324D240112200112D09DC0B5F653005CCB846748800448800448C0F50428005C5FC434900448800448407702A3D94F01301A159E23011220011220019713A000707901D33C';
wwv_flow_imp.g_varchar2_table(6) := '122001122001DD098C6E3F05C0E85C7896044880044880045C4D8002C0D5C54BE3488004488004742760653F058015199E27011220011220011713A0007071E1D234122001122001DD0958DB4F0160CD862E24400224400224E05A021400AE2D5A1A4602';
wwv_flow_imp.g_varchar2_table(7) := '24400224A03B0195FD14002A3A7423011220011220019712A0007069C1D22C122001122001DD09A8EDA70050F3A12B09900009900009B8920005802B8B9546910009900009E84EC0CE7E0A003B427427011220011220011712A0007061A1D22412200112';
wwv_flow_imp.g_varchar2_table(8) := '2001DD09D8DB4F0160CF883E48800448800448C0750428005C57A4348804488004484077024EECA7007042897E48800448800448C0650428005C56A034870448800448407702CEECA70070C689BE48800448800448C0550428005C559C34860448800448';
wwv_flow_imp.g_varchar2_table(9) := '4077024EEDA700704A8AFE48800448800448C0450428005C549834850448800448407702CEEDA70070CE8A3E49800448800448C0350428005C539434840448800448407702A9D84F01900A2DFA25011220011220019710A000704941D20C122001122001';
wwv_flow_imp.g_varchar2_table(10) := 'DD09A4663F05406ABCE89B044880044880045C418002C015C54823488004488004742790AAFD1400A912A37F122001122001127001010A001714224D200112200112D09D40EAF65300A4CE8C2148800448800448A0E4095000947C11D200122001122001';
wwv_flow_imp.g_varchar2_table(11) := 'DD09A4633F05403AD41886044880044880044A9C000540891720B34F0224400224A03B81F4ECA700488F1B4391000990000990404913A00028E9E263E6498004488004742790AEFD1400E9926338122001122001122861021400255C78CC3A0990000990';
wwv_flow_imp.g_varchar2_table(12) := '80EE04D2B79F02207D760C4902244002244002254B8002A0648B8E19270112200112D09D4026F6530064428F6149800448800448A0440950009468C131DB244002244002BA13C8CC7E0A80CCF83134099000099000099424010A80922C36669A04488004';
wwv_flow_imp.g_varchar2_table(13) := '4840770299DA4F0190294186270112200112208112244001508285C62C930009900009E84E2073FB29003267C81848800448800448A0E4085000945C9131C3244002244002BA13C886FD1400D9A0C83848800448800448A0C408500094588131BB244002';
wwv_flow_imp.g_varchar2_table(14) := '244002BA13C88EFD1400D9E1C85848800448800448A0A408500094547131B3244002244002BA13C896FD1400D922C97848800448800448A08408500094506131AB244002244002BA13C89EFD1400D963C99848800448800448A064085000944C5131A324';
wwv_flow_imp.g_varchar2_table(15) := '4002244002BA13C8A6FD1400D9A4C9B848800448800448A044085000944841319B244002244002BA13C8AEFD1400D9E5C9D848800448800448A0240850009444313193244002244002BA13C8B6FD1400D926CAF848800448800448A00408500094402131';
wwv_flow_imp.g_varchar2_table(16) := '8B244002244002BA13C8BEFD1400D967CA1849800448800448A0E8095000147D113183244002244002BA13C885FD1400B9A0CA3849800448800448A0C8095000147901317B244002244002BA13C88DFD1400B9E1CA5849800448800448A0A80950001475';
wwv_flow_imp.g_varchar2_table(17) := 'F13073244002244002BA13C895FD1400B922CB7849800448800448A0880950001471E1306B244002244002BA13C89DFD1400B963CB9849800448800448A068095000146DD13063244002244002BA13C8A5FD1400B9A4CBB849800448800448A048095000';
wwv_flow_imp.g_varchar2_table(18) := '1469C1305B244002244002BA13C8ADFD1400B9E5CBD849800448800448A0280950001465B13053244002244002BA13C8B5FD1400B926CCF849800448800448A0080950001461A1304B244002244002BA13C8BDFD1400B967CC1448800448800448A0E808';
wwv_flow_imp.g_varchar2_table(19) := '5000145D913043244002244002BA13C887FD1400F9A0CC3448800448800448A0C8085000145981303B244002244002BA13C88FFD1400F9E1CC5448800448800448A0A80850001455713033244002244002BA13C897FD1400F922CD7448800448800448A0';
wwv_flow_imp.g_varchar2_table(20) := '88085000145161302B244002244002BA13C89FFD1400F963CD9448800448800448A068085000144D513023244002244002BA13C8A7FD1400F9A4CDB448800448800448A048085000144941301B244002244002BA13C8AFFD1400F9E5CDD4488004488004';
wwv_flow_imp.g_varchar2_table(21) := '48A0280850001445313013244002244002BA13C8B7FD1400F926CEF448800448800448A008085000144121300B244002244002BA13C8BFFD1400F967CE1449800448800448A0E00428000A5E04CC00099000099080EE040A613F054021A8334D12200112';
wwv_flow_imp.g_varchar2_table(22) := '2001122830010A8002170093270112200112D09D4061ECA700280C77A64A02244002244002052540015050FC4C9C044880044840770285B29F02A050E4992E09900009900009149000054001E13369122001122001DD0914CE7E0A80C2B167CA24400224';
wwv_flow_imp.g_varchar2_table(23) := '40022450300214000543CF8449800448800474275048FB29000A499F6993000990000990408108500014083C93250112200112D09D4061EDA700282C7FA64E02244002244002052140015010EC4C94040A4F6078B8F079600E4840670285B69D02A0D025';
wwv_flow_imp.g_varchar2_table(24) := 'C0F449204D02528147C3710CF645D0D73188EED67E749EEB43C799DEE471E1740F2E9CEA41DB896EB41EEB4A1EE78F76E2FC918F8EA31D173F9BE7DA8E77A1FD6437248CC42171F5B40F24E3EDEF1AC2404F1843663AE1812812712A87348B8CC148A0A8';
wwv_flow_imp.g_varchar2_table(25) := '085000145571303324702501A9E4138961C46309C422F16425DCD779B1B2EF38D383AE73BD66C5DF879E0B03E8EF1EC260AF5951F74730641E52598707A38886638845E3C943E289C71390432A727997735133EEC8500C1246E290B8241D89B7BBADDF4C';
wwv_flow_imp.g_varchar2_table(26) := 'C33C3E7A97743B4C912122A1D7141E220E245CD41423928EC43B6C66DCFCBBD2187E2301121841A0F01F29000A5F06CC01095C41402A64696DF79A957A8759C94BEBBCD56CA5B79AADF48EB3BD9096B954D0C94AD7ACB8A5C2BD22821C7C910A5DF22515';
wwv_flow_imp.g_varchar2_table(27) := 'BC080511189207C963D7F9BE64CF41DB892EB4993D0D92DFF6933D49712279155B246C0EB2C5284980043220400190013C0625814C0948C518198C25BBD8A5A5DD6676D7B79B8774C34BEB5A2A79F1532A9DEE924FE955889ABD0EC9A109B3B7426C119B';
wwv_flow_imp.g_varchar2_table(28) := '441848AF81F418888848DA25013285C8F0245082048A21CB1400C5500ACC835604A4E293CA515AC79D668B5E5AF9D28A96B176A938A5029516B75BA0882D62930C3348AF81D82A7313C4F6DEF601B087C02D254D3B4A8D000540A99518F35B7204A2E6D8';
wwv_flow_imp.g_varchar2_table(29) := 'B84CD293097632014FBAF3A5F29331766909CB187FC919956186451488ED7D5D8390610D61226C3ACEF442B808B30C93607012286202C591350A80E22807E6C26504A4952F2D5B69ED4A652F93E992DDF9F104D8EB7D6D610B13E92590B905977A46849D';
wwv_flow_imp.g_varchar2_table(30) := '88041D05D2B584788604B24F800220FB4C19A3A604A4552B95BE54F832DE2D2D5B19EF9689739A2249DB6C6126EC6469A2F40EC83C0211505C59903652062C2202C592150A80622909E6A324098C6CE9B71DEF8654FE32BE9FAF56ABC763A0ACDC8B6020';
wwv_flow_imp.g_varchar2_table(31) := '80EAAA6A8CA96BC0F8A6F19832613A664D9983EB672CC492D9AB70D382B59834769A2DE3FF76DF9FE00BEB7E138FDEF279DCBDE2D164B81B662CC1D4F133D060C6EDAB284BA6E7F57A2069DB4698050FC2529626769CEE41DBF1AEE49244115AC23E0BD1';
wwv_flow_imp.g_varchar2_table(32) := '330A12D096000580B6454FC3332120958FCCD2970A7F644B5FBAB23389D72A6CB9D7879A603D26354EC7C2E9CBB166C17ADCB7F253F8A459513F76EBAF98EF5FC0C337FF12EE5FF50BB86BE923B8E386FB70F3F5EBB062F62D58346305664FBA1E4BE6AC';
wwv_flow_imp.g_varchar2_table(33) := '82CFEFB34A0252A9CF9BB804CBA7DF86B5731FC6838B3F8BC7577F055FBAF34FF03B0FFC2DFEFCB1FFC4DF7FFE297CFD33DFC41F3EF60FF8F507FF14FFE5F65FC5AD0BEFC17513AF47C85F651977361C84ADF40CC84442619E9C2FD03198DCDF201BF133';
wwv_flow_imp.g_varchar2_table(34) := '0E12C80F81E2498502A078CA8239290102D20D2D95BE744BCB1A7819A3CE66B63D860715BE201A6B9B3163C275587CDD0ADCB2E44EDCB9F25EAC5B751F6E5FB61E4BE7DC88599366A3794C0BAA2AAB51E1AF40795939CA3C65F07ABC90380CC3C0A57FF8';
wwv_flow_imp.g_varchar2_table(35) := 'E815AC08C2E3F17CF4EDDA374F99B5DB48DF217F0D9AAB276176F322DC72DDFD786CD597F0D5FBFE12FFD717BE87FFFDCBDFC3EF7EEAAFF1F9BBBE82F5CB1FC182A9CBD05035369997917164E373341C83CCAD905D0EA54CA46C3844900DB28C431702CE';
wwv_flow_imp.g_varchar2_table(36) := '7EF1BAD0A09D246041201A8E27B7D9958A46BAF8A5356AE135ADD3A18A2AB3153D1F6B97DE6FB6E41FC77DAB3E0569E52F9EB90A33C7CD434BDD64D404EACD4ABE3CADF825D050740030AC736E6A0664FAAAF455614AC36CAC98B6160F2DF91CBEBCFE8F';
wwv_flow_imp.g_varchar2_table(37) := 'F0E78FFF7FF89B2F7E1F5FBAF70F70CBFCBB511F6ACC34996BC24B99749EEB4D6E3E24FB2A5CE3812748A0480814533628008AA9349897A22320158B4C446B3BD195DC6657C6A333CDA4B4CCAB0235983C760696CD5E8D7B6F7C140FDFFA386EBAE1764C';
wwv_flow_imp.g_varchar2_table(38) := '6A9A6A8EE707E1F57ACCD6BA01B7BC02E595B861D24AFC979BBE8CBFF8CC7FE07F3EFE2FF885DBBE94EC21F095F9B362A6EC88982CAF53DDC9E71AC88A82AC44CC4848C0A50428005C5AB0342B7D025291C80CF44B9BD564A39BDF303BC1AB0255983E7E';
wwv_flow_imp.g_varchar2_table(39) := '16562FB80DEB563C80DB97DE8305D397615CFD044825287ED2CF7569856CAC6AC19AD9F7247B08FEF6977F80FFF1C8D771DF8A4F634AF34C784C56995A2365D679A6F7A210E88BF00146990265F82C1128AE683CC5951DE686040A4740C68F93B3CDCFF4';
wwv_flow_imp.g_varchar2_table(40) := '40D6A08707A31967A63A588B45D357E1811B1FC3236B3E079930377BD202D4851AE0F578908D6EF78C3359E008BC9E324C1F3B0FF72D7E1CBFFB89BFC15F7CF63FF0D0AACFA0A1BA29A39CC9608708818B13067B923B0E661421039380CB08785C660FCD';
wwv_flow_imp.g_varchar2_table(41) := '2181B40848C52F4BCC64BDB9541A6945620692567CD057899913E660EDB2FB70DFEA4F63F1EC1568AC6F822CD763856F42B2F9AB0D8EC1FA859FC2FFFAC57FC36F3FFA75DC347F2DFCFECC8609A44C4508C8708E2C2114B167930D3A9340D609145B8414';
wwv_flow_imp.g_varchar2_table(42) := '00C55622CC4F5E09C8723EA9F4BBCEF767B49CCC3073DD58D78C55F36FC1FDAB1FC3CD0BD6105985640000100049444154614AD30C04FD01B6F24D36E9FC193030AD711E1EBFE92BF8AB5FFA363EB7EED73173E21C1886914E74C9302204A4BC6532672C';
wwv_flow_imp.g_varchar2_table(43) := '124F9EE37F24A02B010A005D4B5E73BBA505287BCE4BAB5F5AFFB28B5FAA480CC34063CD38AC987B0B3E79FBE770FF8D9FC2DCC90B515559058F27FD4A2AD57CE8E0DF5F16C0CAE977E2BFDFF757F8D3C7FF09F7AEFA146A42B569992E652D1304DB4E74';
wwv_flow_imp.g_varchar2_table(44) := '63A03B9C561C0C4402A91328BE109EE2CB12734402B9252037FF0BA7BA217BCEA733AB5FAAF6F18D1371C7D27B70D7CA07307FDA22C858BFACBFCF6DCE19BB10181B1A8FFB177E067FF9F87FE20B777F154D0DE32065226EA91C2204BA5AFB201B0AC91E';
wwv_flow_imp.g_varchar2_table(45) := '02A984A55F127003010A003794226D7044406EF8B2794FE7D93E4857B0A34057791AD7D082BB6F7C04B2C9CD94A699A8280F5CE5835FF345C06378B17CCAEDF8E34FFE13BE78CF6FA1D92C9B74D21641287B08C8CE8ED233944E1C0C430276048AD19D02';
wwv_flow_imp.g_varchar2_table(46) := 'A0184B8579CA2A01B9A94B576FDBF16E5CBCC9CBFC70E749783C5E4C1A3705F7DDF428EE5EF9285AEA27C2ECFD771E017DE69480088125936F490A812FDDFFBB98D03C09A9BE64E9A788C3B6E35D90BD04E49A49350EFA278152234001506A25C6FCA644';
wwv_flow_imp.g_varchar2_table(47) := '40267A759CE941B7D9D52BFBC8A71258BA95A55579FBD2F5B863D1FD68AE9D008FC19F4C2A0CF3E9D730CBE68609ABF1070FFD23BE7CFFEF6352F3544819A69207B946BACEF5A575BDA4920EFDEA46A038EDE5DDAC38CB85B9CA020119D795655FF29E4A';
wwv_flow_imp.g_varchar2_table(48) := '9BDF30AB8D894D5371EF4D9F4C6EC93B65EC4C78CD5E802C648951E481806118583061157EFF137F87FFE3A13F4A3EC930956465A828B911D4C91EC8B5934A58FA258152224001504AA5C5BC3A222037F0BE8EC1E4E4AE5427F935D59B63FC2B1FC61D4B';
wwv_flow_imp.g_varchar2_table(49) := 'EE355BFCE31DA5474FC54AC0C0BC71CBF03B0FFC0DBE78CF6FA23A54955246E3F1042E9CEE496BD828A584E8D9F5048AD5400A80622D19E62B2D02B2AEBFE34C2FE4297122049C46222DFCE5F36EC2BD2B3F8996311351E629731A94FE8A9E8081A5936F';
wwv_flow_imp.g_varchar2_table(50) := 'C31F7FFA9F71F3A2B5F0A4B84453E606C8B080CC13287A5399411248810005400AB0E8B5B80948B7AD4CE24AB5DB76E6C4B978E4D6C7B160EAD2942B87E226C2DC8D2450E9ABC62FAEFC0AFEFB237F8196A6F1239D6C3FCBC4C0B68F1E0865EB991E48E0';
wwv_flow_imp.g_varchar2_table(51) := '0A02C5FB8502A078CB8639734840BAF9BBCEF7A1DB3CE4B3C36008540470CBE23BB17AFEEDA80ED6390D467F254E60FA98EBF17B0FFE3DEE5FFD6994FB9CF7F448EF52776B3FA4472095EBACC47131FB2E264001E0E2C2D5C1B468388E76D9D1AD270CA7';
wwv_flow_imp.g_varchar2_table(52) := '13FD6492DFF5D317E2D15B3F87992DF3D8DDAFC38572958DE55E1FEE5DF038FEE0537F875953665FE56AFD552A7E594A2A4F1A144160ED932E2470914031FF4F0150CCA5C3BC2909C816BE1DA77B52DAC37F52F3347CF2B6CF61E59C5BE12FCBEC0133CA';
wwv_flow_imp.g_varchar2_table(53) := 'CCD1B1240834574DC257D7FF9FF8CCBA2F2318A8749C677952647248A02FE2380C3D9240B111A00028B612617E1C11E8EF1E823CD445666A3B09601806E6CD58803B16DD8BEACA1A2741E847130286E1C1EAE977E30F3FFD0F9831F13AC756CBA44079A8';
wwv_flow_imp.g_varchar2_table(54) := '906C29ED38103D6A46A0B8CDA50028EEF261EEAE222033FB651C568EAB9C2CBFD656D562FD8D0F62D5ECDBE1F57A2DFDD1416F027581467CF59EAFE3EE550F23959502F250A90BA77AC02101BDAF9F52B49E02A0144B4DD33CCB0D562A7E69FD3B4520DB';
wwv_flow_imp.g_varchar2_table(55) := 'C2AE5D763FC6D74D711A84FE3426E0F594E1C1859FC77F7BF08F114A61DF0019129089A8B2F3A4C6F868FA55048AFD2B0540B19710F397242093AF642DB62CF54B9E70F0DFFCEB1661DD9207511B6C70E09B5E48E06302739A97E06B8FFE1D664E763E41';
wwv_flow_imp.g_varchar2_table(56) := '50969FCA1E14B29DF0C731F11309142F010A80E22D1BE6EC2302D1702C39D35F5A591F9D52BE55062A71E7F2FBB07CE61A780C76F92B61D1D19240AD3924F01BEBFF12EB577D021EAF61E96FA48354FE1DA77BB985F04828DA7E2E7EC329008ABF8CB4CE';
wwv_flow_imp.g_varchar2_table(57) := '61643086CEB37D8E67FAD756D561DDF2073179EC0C18E63FADE1D1F88C0978CD218187167E01BFFEC09F4084A593084504486F95F40838F14F3F2450280214008522CF746D09C8EE6BB217BBDC506D3D9B1EE64C9B8F076E7A0C0D5563CD6FFC2381EC11';
wwv_flow_imp.g_varchar2_table(58) := '98DDBC185F4B619580AC4EE938DD03790C75F672C1984A894029E49502A0144A49C33CF6770DA1EB6C2F64D6BF9DF9E51E2F56CC5F8D95B36F85CFCBB5FD76BCE89E1E015925F01BF77C1D4BAEBBD15104B23155776B1F7ADA061CF9A72712C837010A80';
wwv_flow_imp.g_varchar2_table(59) := '7C13677AB604645955775BBFA39DFD3C6637FF8D8B6FC7FCC9CBE03585806DE4F4400219109087447DF1B6DFC5AD8BD63B8A4544405FD760F289828E02D0934B089486199ED2C82673A90B0169F93BDD58A5C217C05D373E8499CDF374C1433B8B808061';
wwv_flow_imp.g_varchar2_table(60) := '18786CE5AFE113373D6ECA4F671992E707F4750C3AF34C5F2490270214007902CD64EC09C8D6BE3D66CBDFDE2750E9AFC2AD4BD6617CFD6427DEE98704B24EE0AEF99FC6E7EEFA0D781CCA007986C010B70ECE7A39146384A592274FA96494F974370199';
wwv_flow_imp.g_varchar2_table(61) := '312D33A7A5CBD4CE52BFDF9FDCD96F42C3543BAF7427819C125831ED0EFCDA835F4399D7FEA982329F45B60E1EEAE7F303725A288CDC31010A00C7A8E831570452A9FC1BAAC7E0DE558FA0AE724CAEB2C37849202502F35A96E3371FFE7354F803B6E144';
wwv_flow_imp.g_varchar2_table(62) := 'E0CAA440B9E66D3DD3438912289D6C5300944E59B932A7B2C4AFF35C2F64D9949D81636A1B71EBD2F5A80F71999F1D2BBAE797C0B43173F13B8FFC156A42B5B609CB352FDB06CBD6D6B69EE981047248800220877019B59A80EC9BDE71BA17F25435B54F';
wwv_flow_imp.g_varchar2_table(63) := 'A0A9611CEE5AFE09D405D9F2B76345F7C21018573305BFFDF05FA336546F9B01A9FC65C84BC480AD677A282902A594590A80522A2D17E5556E80B2D4CFC90D705CC304DCB6E86E047C411711A0296E24D050D98CAF3EF4E70856D85FABE1C168728F0099';
wwv_flow_imp.g_varchar2_table(64) := '1BE04616B4A9F8095000147F19B92E8772C393D68F9371D09AAA1ADCB2683D4215D5AEE34083DC49A0A96A02BEF2E09FA1DC633F31502604CA0384E437E14E1ABA59555AF65200945679957C6E878781DEF64148EBC7CE98AA6035D62D7BC8ACFC43765E';
wwv_flow_imp.g_varchar2_table(65) := 'E94E0245456072FD75F8D2035F83C7637F8B15212CBF09F96D149511CC8CEB09D85F9DAE474003F349A0BF6B10B2339A5D9AFEB20ADC78C3ADA809D6D979A53B09142581B9E396E073EBBEE2286FF29B18E81E72E4979E8A9740A9E58C02A0D44AAC84F3';
wwv_flow_imp.g_varchar2_table(66) := '1B198A41B6F97562C2CD8BD76262C334275EE987048A96C0F2A9B7E3D15B3EEF287FB203A64C8C75E4999E48200B042800B2009151D8139099FE32EE2FEF2ADF866160E5FC3598327686CA1BDD48A06408AC9DFB30D62D7DD036BF320F80CB036D3115B1';
wwv_flow_imp.g_varchar2_table(67) := '87D2CB1A0540E9955949E6D8E98CFF05B316E1FAC98B4BD246669A04AC083CBCEC97B1EAFA5BAD9C2F9F975E32796EC0E513FC4002392440019043B88CFA220179C0CF506FF8E217C5FF73A72DC0E2E9AB153EE84402A54AC0C0676EFA0D5C3F7591AD01';
wwv_flow_imp.g_varchar2_table(68) := '83BD110CF29901B69C8ACD4329E68702A0144BAD84F22CEBFC656C73D826CF8DF563B17CF61A783D5E1B9F742681D224E031BCF895B5BF8FC6DA26A5013214D0DDDAE768832C65447424011B0214003680E89C3E0119EFEF3EDF0FB9A1A962A90E55E396';
wwv_flow_imp.g_varchar2_table(69) := '8577A1CCC1BA69553C742381622720AB5BBE74CF1FA2DC5BAECC6AF2B7D366FFDB514642C73C1228CDA428004AB3DC4A22D77D1D838ED6FBAFBCFE16D4061B4AC2266692043225D05233198FDDF6ABB6D10C9AC366BD17066DFDD10309A44B8002205D72';
wwv_flow_imp.g_varchar2_table(70) := '0CA72420372F59F3AFF4643ACE9D398FCBFD4C0EFCD38BC0EA99EBB1ECBA9B6C8D9665B391C198AD3F7A282C81524D9D02A0544BAE88F32D6B99BBA4EBDF268F32EEBF62D66D300CC3C6279D49C07D041E5FF31534D58FB3354CE603C85C1A5B8FF44002';
wwv_flow_imp.g_varchar2_table(71) := '2912A000481118BDAB09C876A6B2E4CF6EDCBFA2A202CBE7DD04AF61BF5FBA3A45BA9240691290F900FF75FD1FC06EEE4B3412870CA795A6953AE4BA746DA40028DDB22BCA9C4BD77F6420AACC9BB4F797CF5B8D71359394FEE848026E2730AE66323E7D';
wwv_flow_imp.g_varchar2_table(72) := 'DBAFD89A294B03E59901B61EE981045220400190022C7A551390D6BFB454EC96FC4D1A3F0533C75DAF8E8CAE24A009819B67DD83A536F301A447ADBB95AB028AF19228E53C51009472E91559DEFB3B07613756D950DB80E5736E8161FE2BB2EC333B2450';
wwv_flow_imp.g_varchar2_table(73) := '3002BFB4E62B68A86954A62FBF2D11D84A4F74248114085000A4008B5EAD09C84C6579A299B50FC0300C2C99BD1A351575E08B0448E06302BEB20AFCE2AD5FFEF884C5A781EE30A2E1B8852B4FE79F4069A7480150DAE55734B997E54AB279892A4337CC';
wwv_flow_imp.g_varchar2_table(74) := '5984090D93555EE84602DA1298DBB214374C5BA6B43F1E4F407E6B4A4F742401870428001C82A2376B02B26F79B83F62EDC174A9AA0E61C1E41590ED50CDAFFC2301121885C02FACF935F8CAFDA3B87C7C4A9EAB213D6E1F9FE1A7421128F57429004ABD';
wwv_flow_imp.g_varchar2_table(75) := '040B9CFF4462183D323949910FC330B078D64AF8BCEA1B9B220A3A918016046A020D7870D52F2A6D9549B63DEDFD7C568092121D9D10A0007042897E2C09F45D1884744B5A7A301DA64F9A81A963679B9FF84702246047E0D6B90FA0A561A2D29B3C36B8';
wwv_flow_imp.g_varchar2_table(76) := 'BF7B48E9878EB92650FAF15300947E1916CC02E9861CE855DF840CC3C0F55397DA6E76523023983009141901AFE1C567D7FE060C9B7C0D9802405606D878A333095812A000B04443073B02BD17066CBB21674F9F8D86D058BBA8E84E02243082C0E4FA59';
wwv_flow_imp.g_varchar2_table(77) := 'B869FEBA1167AEFD188F25D06BF6C05DEBC233F920E086342800DC508A05B04176250B0FAA77FCABA9AEC1A26937992D19BBB64C010C60922450E4043EB1FC730805AA94B94CEEBC39C487052921D1D192000580251A3A5811905DC9FABBD45DFF12F6FA';
wwv_flow_imp.g_varchar2_table(78) := 'E98B10F455CA471E454040268FC96E8D45901566C10181A0AF0A9F5CF3055B9F3214C072B5C594650FEE888E02C01DE598572BC2FD51846D96FD353736636AD37579CD17135313F07B033044055878B3DBC7C122184FE790C08A6977A0B97EBC3285A1BE';
wwv_flow_imp.g_varchar2_table(79) := '082236BD71CA08E8A82D010A006D8B3E7DC3077AC250D423F07864D9DF2A549405D24F8421B346405A8772F4F6F52212B11EB68947B9C35CD6A0672D22030FAC542F0B94A5B8DC22386BC01D45E4164F14006E29C93CD921DB90CAF8BF2AB996A60968A9';
wwv_flow_imp.g_varchar2_table(80) := 'E38E7F2A46B974930A412AFA0BDDED3871FE280E9ED88D9D87B663C3AE579148242C931651F74F2FFE4FFC70E33FE3953D4F60DBB13770B0F57D740CB45A86A143EE092C9E7C33C6354C502624F371B8224089888EA310A00018050A4F5913906D48650E';
wwv_flow_imp.g_varchar2_table(81) := '80958FB2F232CC9DBAD0CA99E7B34C209118C6E0D0203ACCCAFE8393FBF08E59C9BFB2ED19BCB0E549BCBEE3F9E4F78D7BDEC0F60FDE4167FF05DBD4771EDD8A37763E8F9FBCFD4DFCC70B7F83FFFBC93FC2D7BEF345FCD637FF0BFEDF97FE043FDBF97D';
wwv_flow_imp.g_varchar2_table(82) := 'EC39B30DE198FD1C10DBC4E8C131817B977FDAD6EF4077D8D60F3D6483807BE2A000704F59E6DC126961C836A4AA8426344FC484BA292A2F74CB908074E7CB12B093E78F63FB8177F0D2D6A7F0D43BDFC55B3B5FC681137B70B2ED18DABACFA27BA01303';
wwv_flow_imp.g_varchar2_table(83) := 'E17E2486AD5BFDAAAC488F80883D991BD037D0875D4776E0D98DDFC33F3EF367F81FFFF90BF8E7D7FE0C5B8EBDE72E77F400001000494441548ABE70972A1ABA658180F4028CA96952C63420FB0244388CA38444C72B0850005C81835F5404FA3B879463';
wwv_flow_imp.g_varchar2_table(84) := 'FF1276EEE41BB8DFBF80C8C131181EC4F1738793ADFA27DEFC265EDEF674B2526EEF698554D43948D232CA48348AF73FD8866FBCF077F8EDFFFC25FCFD8B5FC3BBC7DFB2F44F87CC08C83334EE5BF1983212E90D92F9394A4F74CC98809B22A000705369';
wwv_flow_imp.g_varchar2_table(85) := 'E6D096683806996DAC4AA2B1BE0963ABC7ABBCD02D4502D2DA1F181AC0DE63EFE1B5EDCFE1D51DCFE1E0C93DE81DEC36C598B4D1538C3007DEA5E2D9777427FEED677F8DDFFBEE67F1F29E27CC5E81EE1CA4A47794CBA6DE8A869A314A08F21B95F2507A';
wwv_flow_imp.g_varchar2_table(86) := 'A223097C44C0F3D13BDF484049405A16AA3DFF65AB9FC5B356A0CC53AE8C878ECE0974F6B79BDDFA2FE187AFFF0736ED7913E73A4FE7BDA5EF3CB7300509D0D9D38127DFFE267EEB3F1EC7F737FC3FE81EBC904A14F4AB20E0F594E11E9BB900324C37E0';
wwv_flow_imp.g_varchar2_table(87) := '608F0E45327452127097230580BBCA3327D6488B62B027AC8C7B8CD9FA9FD03055E9878EF60412C37174F6B761F38137F0ECDB3FC4A153FB114FC4EC0316A18F3777BD88DFFFD617F1E32DFF829EA1CE22CC61E96569E5B4B5A8ADAA53665C36E992DFAC';
wwv_flow_imp.g_varchar2_table(88) := 'D2131D49C02440016042E09F9A806CFA6377439935611E0C43FA01D471D1D59A40F7D0056C322BFE9FBEF323ECF97027A231EB35FBD6B158BB48E9240FB39C64AF068FD780BC1B86912C3B03C0A503597A897879EDDDE7922B099EDEF10DF44538349009';
wwv_flow_imp.g_varchar2_table(89) := '5AAFD90B603717407AEA22DC182813CC9661DDE64001E0B612CDB23DC3E620F4606F44196B634D13A634CF50FAA1A3358181482F361C7C194FBDF93DEC3FBC0732C1CEDAB7BD8B6118F055942158ED47557D0035632B5137AE0A0D136AD038B91663A7D4';
wwv_flow_imp.g_varchar2_table(90) := 'A2695A1D9AA7D59BEF72D425CF895BC3C41AD4B554A1766C08550DC1641C12977DAA6A1F9168042F6E7D127FF49D5FC5A6C3AFA83DD3554960E5F4B5A80C542AFDC85C00A5073A928049C0631EFC23014B02D170DC76DBDFF9339620E00B5AC64187D109';
wwv_flow_imp.g_varchar2_table(91) := '0C9BA3E647DB0FE095F79EC1810FF743C66F47F7697F565AF352514B85DF30BE3A59E1D73685929578654D0502211F7C813294F9BCF09679601846325279935E0039276E124745A50FC11A3F42750154375626E31A638A876A5310F803E5F07A3DC9B0E9';
wwv_flow_imp.g_varchar2_table(92) := 'FC37101EC0375FFE7BFCC30B7F88CE81B674A2D03E4C99C78795736E577290CDBAA2E1D21C3A521A565047F7259EFE2FD97D2C68D12804A4FB5F35D7BCC217C0E426B6FE4741A73C253D2BEF1DDF809F6F7F196D6DED694DEE33CC14A4C2AE312BE9C649';
wwv_flow_imp.g_varchar2_table(93) := 'B51863B6DEA5D52E15BD54E8A673467F23C581C419327B131A265463CCA41A548F0942D2963CA493C8DE63EFE34FBFF765EC39BD057CA54E60E5AC3B2E8BB8D142CB3E1143FDD91D421A2D1D9E2B6D021400A55D7E39CFBDDD4D644ACB34783DBC8C5229';
wwv_flow_imp.g_varchar2_table(94) := '88EEC14EBCBAF319BCBB7B3BE4469D4A58C330202DF4BAE610C64EAD4B56FA95B515C84685EF341F9296F40E88E0903C484F83E4C969F84BFE86A243F8C767FF179ED8FAAF253BD1F1922DF97E9F58371DE31B272993958D81941EE8981201377AE69DDB';
wwv_flow_imp.g_varchar2_table(95) := '8DA59A259B228331C4143B8B9579CA306D1C9FF8970AEED6EEB3C90D7C8E9F3A964AB0A45F69714BC55F6F8ED107AAFC79ADF4931918E53FAF399C20730DEAC6852079F3A6313CF0EA8E9FE26F5FFC3D740D72486014C496A76E9E7797A59B3888B88C9A';
wwv_flow_imp.g_varchar2_table(96) := '4378F29907098C46800260342A3C972430D033A4EC9AAE0ED5A2B1A625E997FFD913D877F27D3CBFE10974F7A436135E2A7E19D797167745C8679F50017C1886011125D223503FAE2A393C904A363E3C7E005F7FEAAB38D9F521F8724660E9B45BE131B9';
wwv_flow_imp.g_varchar2_table(97) := 'AB7C0FD93CB65B15966E2309B8F33305803BCB3563AB64FF77BB9BC794961928F396659C96DB2388C623D8FEE13BD8B2FB6DB3AB3BEED8DC727F1964067FFDF86AF883E58EC315D2A3D447225224CF358D95282BF73ACE4E577737FEE699DFC7FEF3EF3A';
wwv_flow_imp.g_varchar2_table(98) := '0EA3B3C74A5F1516CD5AA54420AB01A42740E9898EDA12A000D0B6E8D58647C3318808B0F2E5F17831B9691AE4866FE587E7818859F96F39F826DE3FB0DD71E5EFF11AC949766326564366F07B3C46C9A1943CCBDC0499302813130DC3990D830383F8C7';
wwv_flow_imp.g_varchar2_table(99) := 'A7FF34F990A19233BA0019BE71CE5A65AAF23B560DE32903D3F13201B77EA000706BC96668975DEB7F6C6D33AA83B519A6E2EEE052F9BFB2FD191C38B2D7B1A1329E3E66624D72099E6138AB341D475E008F22046469E2D829B5C9C98B4EB2104F24924B';
wwv_flow_imp.g_varchar2_table(100) := '055FDEF72327DEB5F6336FDC3254876A940C066C76F15406A6A3AB095000B8BA78D3334ED6A3876D96104D1F3F1BE55E5F7A0968104A2A7FD9CEF76CDB6947D64A551FAA0DA0666C28A56E7347911781276F990775E3AA50595BE12837D2FBF4D45BDFC1';
wwv_flow_imp.g_varchar2_table(101) := 'DB1F3EE7C8BFCE9E6E9CABEE05905D01ED76F2D4999FBDEDEEF54101E0DEB24DDB32D944241EB51EAB360C03131AA7A41DBF0E01DFFDF01D7C7074BF23530DC340AD59395637065D3DA4629A0999172042407A06ECE0C85E09DF7FFD5FF1FEA90D765EB5';
wwv_flow_imp.g_varchar2_table(102) := '765F3D6B1D44405A4148C41290DFB4953BCFEB4B800240DFB2B7B45C5AFFAACD7F1AEB9B110A545986D7D94176F77BF7C826ECFB708F230C32492EB9ACAF4867F73B3222454F01D3D6DAE610CA7DF61304A527E01B2FFF6F7CD8BE3BC554F4F1DE58D582';
wwv_flow_imp.g_varchar2_table(103) := '96B1132D0D96DFF250AFFA615E9681E9003723A0007073E9A661DBB079B7880C59EF2066986D8DA9CDD321ADB934A2777D90A3E73FC0BBFBB620319CB0B55566F9D78FAF2A9919FEB606A5E041360E929E00114076C1C2E128FEE5C5BF407BFF193BAFDA';
wwv_flow_imp.g_varchar2_table(104) := 'BACF9BB244697B78300A0E03281169E94801A065B15B1B2D5DFFC37153055878A9F005D1D430DEC255EFD3E77B4E61E3CE371C419056B04CF67352013A8AB0043DC9B3076495804C7CB4CB7E6F6F1FFEF5B5BF40243E64E7554BF7D92D3728ED969E14AE';
wwv_flow_imp.g_varchar2_table(105) := '065022B27074F7690A0077976FCAD6458662B0AEFE81BAEA7A34849A528ED7ED01E28938B6EDDF80A1887D0525AD5FE902672F0A207301AA1B2BE144049C387D1CDFDDF4F76EBF94D2B26FC6D8F930CC7FAAC0B22450E54E37FD085000E857E696164BF7';
wwv_flow_imp.g_varchar2_table(106) := '7FD41400961E4C87A68666EEFD6F72B8FAEFDDC31B71AEEDECD5A7AFF92EDDFE75E342300CE31A375D4F880890D50FB2E3A11D03D94C69C3E117ECBC69E7EEF3FA3173E25CA5DDEC0150E219D5D1ED272900DC5EC229D8978827204B86AC824895D55837';
wwv_flow_imp.g_varchar2_table(107) := 'CECA59DBF327DA8F62E7C11DB6F64B773F2BFFD131891E925D0F9D4C0CFCE19BFF8EF67E7BB1357A4AEE3D3B6FF262A571B1703CE5874F2923A463C913A00028F922CC9E01D24290C32A46C36BA036D460E5ACE5F981483FDEDDBFD9D676114F52C18908';
wwv_flow_imp.g_varchar2_table(108) := 'B0F5ACA907E91D91E10061A542100947F09DB7FE41E5454BB7D9E36F480EA958191F8DC4940FF7B20AA7EF79F75B4E01E0FE32766CA16C00A41AFFAFAEAC41A03CE8383E1D3CEE3AB20DEDDDE76D4D958ACD1F2C8DFDFC6D8DC9A1076124ACEC9238786C';
wwv_flow_imp.g_varchar2_table(109) := '37B61E7FCDCE9B56EE13EB662010A8B4B439111F06E70158E2D1D2810240CB621FDD68BBF1FF718D13218F001E3DB47E67FB23BDD87FD47EBDBFCCF8AF74B8039E7E14AFB558588910B8D6E5E33322547FF4D6BFA32F9CDA93153F8EC17D9F3C86177327';
wwv_flow_imp.g_varchar2_table(110) := 'A95703D8FDC6DD47257D8B74084901A043293BB4517573300C032DF5133979ED239632EB7FFBC10D88C7631F9D19FD4D66FCD734854677E4594B0275E3AA6C9F1DD0D7D78717767FDF320E1D1DE64C5CA4345B56F9283DD0512B0214005A15B7B5B132F6';
wwv_flow_imp.g_varchar2_table(111) := '1F8F5B6F5E53EE29C7D89A16EB08347339DD7102874F1C545A7DE9A97E32CB5DE9918ED7101066326742185EE338E2C45B3B5F445BDF991167F4FE38B369BE12800C03F0F1C04A441F39EAF14601A04739DB5A293B85A93600AAABAD47C0673DBE689B80';
wwv_flow_imp.g_varchar2_table(112) := '8B3CC876BFFB8EBC8784AC9B54D855D510846C76A3F042270501798050754325549302A391385E789FBD00973036865A50E10F5CFA7ACDBB3C5F41C4FE350E3CA125010A002D8BFD5AA36589908CAB5EEB72F14C635D330C43752BBEE84F87FF8F9C3F88';
wwv_flow_imp.g_varchar2_table(113) := 'D3AD2795A6CA9AF6607585D20F1DED095454F9505E51A6F4B869F7CF71AEF784D28F4E8E539A6728CDE54440259EA4A32EFF5100E852D20A3BA555607753A8ABAA37058022124D9CA4D5BFF3E076482F80CAE4604D0579A900397493A180CA3AEB16AD44';
wwv_flow_imp.g_varchar2_table(114) := '23C2F5D9EDDF968F3C4C02131BA79AFF5BFF490F009F0B60CD4727170A009D4ADBC256796E8DDDB86055B0D622B45EA7BBFB3AD0D1D3AE34DA1F2C47C06CB92A3DD1D131019948293D2AAA003B0F6DC5F95E75AF8C2ABC9BDC5A1AA6C050182402603821';
wwv_flow_imp.g_varchar2_table(115) := 'B249E1496B277D8CA700D0A7AC2D2D951E8044CC7A026055453502FEA065789D1C0E9EDAAB34576EBC55F54118867C527AA5A3430282B27A4CA592A94C60DD74E8158731BADB5B4BED2498B060F5120190504CF8B50AC7F3EE234001E0BE324DD922690D';
wwv_flow_imp.g_varchar2_table(116) := 'A8DA03A16035FC651529C7EBB600DD039D3879EEA8D22C7FA50FBE807ACC5A19011D4725204CA5676554C78F4E6EDCF71AE209F5B2CC8FBCBAFA6D5C8DD903A0B8B34BF77F22AEFAC5BB1A8FAD713A79505C263A61D0DB566911A808840255A600508FC3';
wwv_flow_imp.g_varchar2_table(117) := 'AAC2BBC5ED44EB5174F7775A9A234BD62AB9E18F259F4C1D84ADAA5FA5AFBF173BCF6CC83499920F2F0F06AAAF6A54DA212240E9818E5A10A000D0A298D546CA16C02A1FD5A13A783D5E9517D7BBC98ABFC3A70E28EDF407CA61D74A554640472501E905';
wwv_flow_imp.g_varchar2_table(118) := 'A8A8F25BFA914A6DEB876F5ABAEBE430718C7A22603C1AD709470AB6EAE5950240AFF21ED55AFB098035A386D3E964EF50373A7B3A9426FB82E54A773A6646C0300CC8B6CAAA58F61D7E1FE1D8A0CA8B166EE3C74C51DA69D7EBA70C4C47D710A000704D';
wwv_flow_imp.g_varchar2_table(119) := '51A66F886A02A0C763A03A589D7EE42E0979B2FDB0EDF8325BFFB92F6C1159724D5AA5148944B1EFEC762B676DCEB7D44F56DACA3900A3E3D1ED2C05806E257E95BDD2FD1F57AC00F0783C0805F4EE018825A2387B41BDC4CC575186B272BD8749AEBAB4';
wwv_flow_imp.g_varchar2_table(120) := '72F2D5630AD2727F9932EE9DC7362BDD75706CA9B31300D6AB7E74E0431B2F12A000B8C841DBFF13B161A85A03E53E1FFC3EEB71571DC00D0C0DE06C9B7ABFF980626C5A0746F9B4517A0154E9ED3EBADDB6B74615DE0D6E75C1B1F07AAD6FEFF29B4F70';
wwv_flow_imp.g_varchar2_table(121) := '2F80AB8A5ABFAFD657887E2CB4B4381E8B43D50310A808C063E87D99F40D75211C0E5B5E1F1EAF818A90CFD29D0ED92520932DBD8ACA6D707010C73AD40F6ACA6E8E8A2F3659B6EBF35B5F93B2F437A1E8F92B3E8B98A35C10D0FBCE9E0BA22516A754FE';
wwv_flow_imp.g_varchar2_table(122) := 'B2119055B62B2B42806AED15DCFF3ADF794E69A474FD7BCBF8535242CAA263798557F97C0069D99E68FD308B29966654D595B596191FC6B0B2E7CF32A08B1D74348D772D1D4B7D84CDD21218F1F59A8F55811AB3FE37AE39AFD389361B01E00B94EB84A3';
wwv_flow_imp.g_varchar2_table(123) := 'E0B61A86019FCD664B475B3F28783E0B9D81EA608D75168601D93DD1DA035D7420E0D1C148DA684D40D6B75BBB02159A6F013C181B806C30A362645719A9C2D22D3D023E1BD175F4ACDE4300423554A11000A6070E0198102EFFE9F9810240CF72BF6CB5';
wwv_flow_imp.g_varchar2_table(124) := '5D0F808C255EF6ACE1879E810E84A3D6EBCA3D5E03ECFE47DE5FC25CD52F75A1A715FD919EBCE7AB98120C05AC97EF8AF04FC413B64B60C03500001000494441540D8062B28779C93E010A80EC332DA91865BC5495E172AFF544225538B7B8F50DF52012';
wwv_flow_imp.g_varchar2_table(125) := '8B5A9A23E3FF1EC58434CB8074C888806118F028E65D88B06DED3D059D5F327C6765BFCCFB91A7805AB9EB765E577B2900742DF98FEC961BE5471FAF7933CCD17FAF57EFB5ED7D033D88C522D7B0B97422D912352BA34BDFF99E3F021E8F61999839C48D';
wwv_flow_imp.g_varchar2_table(126) := 'CE81764B771D1CEC86004404E8C081365A13A000B066A3858B4A00F8CB03D059004837694F5F0FA432B1BA18A415EA318701ACDC793E37046465AAB057C5DED9DFA67276BD5BA5BF4A69A35DEF9F32B0AB1CF535860240DFB24F5AAE6A05480BCB6B9425';
wwv_flow_imp.g_varchar2_table(127) := 'FDE9F89FB0E9EEB37EFA9F30F1B2FB5F3014E03020BD2F50BC641E80C2D9F54E957EEB390062FC45F1AF92B7E28B879B095000B8B9741DD826AD5C2B6F063C08FA2BA1EB6BD86CFB0F0E594F00142EDE72FE848443BE0FC3ECFDF7967BCD412AEB94CFB7';
wwv_flow_imp.g_varchar2_table(128) := '9FB576D4C025E00D29AD9449804A0F9A38EA6C26EF5E3A97BE69FBC55680F961943F8FC70B7F5900BABEA407201E8F599A6FD641F078F913B20494638732115FA2042CD2D97BFC3DFCD77FBA1F5F92E39F1FC097743A4C9BFFFAC9DFB12073F1B4FCF655';
wwv_flow_imp.g_varchar2_table(129) := '0D808BBEF8BF9B09F0EEE5E6D275609BDC04ACBC1986018F2902A0E94B04402C612D00040B05805028CCE12D337B001CDCC1A4935BCA52ABC34191700E8040D2FB70F0F3D11B909BAD17F52FDDDC56367ACDCADF63E87B890C0F27A012481081E4957E00';
wwv_flow_imp.g_varchar2_table(130) := '2B823C9F4B021E93BD01239749B83BEEA43272B789B44E4D40DFBBBB9A0B5D4D025EC30B8FC7637ED2F34FC4512C11B734DEACFF617858015902CAB183B09723C7C9B8367AB9BE87A515E05A0BED0DD3DD87BE7777DD4BDE81FDC3C371B09BD01A14EF9D';
wwv_flow_imp.g_varchar2_table(131) := 'D66CE8520204A407A004B2C92CE68E000540EED8167DCC864DE3359648209EB0DE04A7E80DCC308386D9BD6CD8C4319CE05DD406514E9DD982CD00AFDDC59D41D4A51194B9A400D0FC1A30CC4ACE0A41CCACFC652B5C2B77B79FF7181E78BD5E6B33CD2E';
wwv_flow_imp.g_varchar2_table(132) := '000A006B3CB97689C712A000489FB26198BF7EF3483F06862C75021400A55E8299E6DFB08E206EF6000C291E84631DD21D2E8661A0CCABDE082911670F40A14A3B610A00D8E0F7780CF82ACAE00F96A3A2D2A7C521B696957B6D8BC5300C28F43FDCFEA2';
wwv_flow_imp.g_varchar2_table(133) := '7D808710F426601886250059031F51EC836F19D02D0E261BBF5FFD30A4443CE1166B4BCE8E640F806208A6A9A119772EBF2F79AC5D7A1FEE5872AF1687D8BA6EC5FD5836F74665999A97B7D29D8EEE274001E0FE32565AA8BA0944E31144E3616578373B';
wwv_flow_imp.g_varchar2_table(134) := '1A66F3A8C217B434511A9F5209597AA043CE0898A32F8845E2CA0E80AAAA6A94F9A4256CE42C1FC51AB161F67CC0AB16A7E247F5FB2F56DBB2932FC6220428008482C687DC0454E647A2FA0A00B3FE4785BF428507F1A8FA26AB0C4CC70C080CC34E7C85';
wwv_flow_imp.g_varchar2_table(135) := '02B28DB57E95FF25A8F144F4D2C751DF0D435F36A302D1F024058086853ED264C350DF04C2B1B0D9CA92B6EEC8507A7C364C0510F05BF7000885B83904905074438B1F1ED927203D0076C32FC18A50F6132EA1182351F50A1E3BF15F42A6A69C5506B848';
wwv_flow_imp.g_varchar2_table(136) := '8002E022076DFFB7BB0984A38366356868C947B45175659D69BFB5F952090D53005803CA958BA949138A099872C56A2F00CC213C15FE8BBF7D21A5F245373713A0007073E93AB0EDE24DC0DA63383AA4F552ABDA50037CE5D6C3007173088002C0FAFAC9';
wwv_flow_imp.g_varchar2_table(137) := '958B2CFF4B98BD2F56F1CBF24DBFA2DCACC2B9E97CD4A607405648B8C95EE7B6D0E725021400974868FA2EAD5C95E9914844DB2100E1525B590FD530402C1A4742D112953878649F40C2ACFC55432FC180DEDDFF423C6CB382C7E365EB5F38E97C5000E8';
wwv_flow_imp.g_varchar2_table(138) := '5CFAA6ED86A1BE09C4921389CCFE56D3AF8E7F95BE2AD454D6284D8F0CA9275B2903D3312D02D121EB67344884A1CA2A79D3FA882A26F01A8601C390433F44B4F8630214001FB3D0F293DD10403416358700B44473D9E89AEA86CB9F47FB30D4A79E6C35';
wwv_flow_imp.g_varchar2_table(139) := '5A189E4B9F804C001CEA5733AFD4BC074086A5A4F7CE8AB259F7C3EEB76F1596E7DD438002C03D6599962576DD80B1A82900CC4180B4227749A0B1354D4A4BE2D10487019484B2EB188BC4100DC72C23350C03F536A2CD32B04B1C12896184153D0062A6';
wwv_flow_imp.g_varchar2_table(140) := 'B74CC7DBBF58CEE312015E01974868FA2E3701950888C663660F80BE43007259D45436C0EBB1FEA9C878347B0184547E8E707F54B90780CF576E0A8031F9C94C91A6323C9C402CAA16495E07DB0517A979CC56960858DFD5B29400A3296E027213F0A82A';
wwv_flow_imp.g_varchar2_table(141) := 'B7581CB22570715B91DBDC55062A31A6AED132119147837D1A6F98644926370E76DDFF4D63C641754DE72657C515EB6064C01400D6F3240C8F016FB97EB77FF07505015E0157E0D0EF8B6C952ABD005696271209446C9613598575CB795F991FD3C6CF56';
wwv_flow_imp.g_varchar2_table(142) := '9A13198CC16E673A65047474442061766D47C3D6159B44D2DCD0226F5A1F0343FD4AFB3D5E031E5304802FAD095000685DFC48DE04542D01B9E146626CDD4E1E3BDD6425FBCA8F7EC10C0F0F233264DDE53A7A289E4D95406420AA1C922A2B2B437D95DE';
wwv_flow_imp.g_varchar2_table(143) := 'DDFFC2B47FB047DE2C0F8F57C75BBF250E6D1D7815685BF41F1BAEEA01908AADA7AFEB63CF9A7EAAF457A3A1465DB10CF684CDCA49534079305BAEC50193B12AA9B10DCDF07ACB545EB470EBE9570B80328EFF6B711DD819490160474803776F9975CB56';
wwv_flow_imp.g_varchar2_table(144) := 'CCEFE8699737AD0FC30026354D553208F7472087D2131DD32610365BFF76E3FFE31AD9FD2F807B077AE5CDF2F0FAF4BBF55BC2D0D8815781C6857FC9F432BF5A00B4759E47C4665FF14B71B9F97D62D314042A029626CA64C0BECE414B773A6446A0AF43';
wwv_flow_imp.g_varchar2_table(145) := 'CDD6EBF1A0B1B629B3445C103AD95332D8A7B4C4CB25804A3EBA385200E852D20A3B654290C2195DFD1DE80FABBB1455E1DDE2561F6AC494E6E94A73641E80B454959EE89832015966296C55015BC64E84D7C3EEFF81481F1209EBC7549B9D59D06F0E80';
wwv_flow_imp.g_varchar2_table(146) := 'EACAD1D78D0240DFB2BF6CB96118C96D412F9FB8EAC340B80FBDFD9C07E031BC983E41BD1A40D0492F80B4C2E4338FEC10E8691F5046E4313C9839C9BE6C9491B8C4B1DFFCBD0E4B7794853DDE722F3C5C01604147AFD31EBDCCA5B5A31130CC9B8157D1';
wwv_flow_imp.g_varchar2_table(147) := '25388C6174F5758C1654BB73636B5AD0D4304E69B7F400D84D56534640C72B080CF645946BDAC5F3A49649E6F04C503E6A7FF4F5F740254065E9AF6E3D00DA5F14160028002CC0E874DA300CC84D4165737B579B795351F9D0C34D5A9A0B672D83BCAB2C';
wwv_flow_imp.g_varchar2_table(148) := '1EE81A3279299A61AAC074BB4C20111F46DF0575EBDFECBF72D433733952577F18464F9F7AB84E5600D80DFBB91A118DBB4C8002E0320A7D3F98F53F7C8132180A0417BA5BA1FB8E8097F04C68988AA646752F403412C74037F74FB8C42CDDF7819E2108';
wwv_flow_imp.g_varchar2_table(149) := '4B55F8492D5350E1B79E9CA90AEB36B76173E8BFB35BDD5B576EFED6DD66B7DA1EBA5A11A000B022A3D9797FD007190AB0327B606810BD369B8B588575DB79C3944AF3A62C34FF575BD66BB65CB93BA09A91CA55BAB1FB3B87545E50E6F562C6448EFD5F';
wwv_flow_imp.g_varchar2_table(150) := '8224F3750607AC7B4C0CD363B9CDAA1FD30BFF34214001A04941DB992943001EC5EE60B17814EDDDE7ECA2D1C67DC2982998306EB2D2DE4462185DE7FBCCA100A5373A8E424026B1759EED337B9DCC26ED28EE974E4D6A996CB6FE2B2E7DD5FEBDB3BF03';
wwv_flow_imp.g_varchar2_table(151) := 'AA8127C36BC06BB3EF075CF6A239D6042800ACD968E562984D03110156464B6BEC6CC72924E4CE6CE549A3F3659E722C9EB5C2762E804C08EC69EBD7884C764CED6EED83DDA63FDE320FA64DB82E3B09BA2416BB4DBBCAFDE6509FF95B7789B934234302';
wwv_flow_imp.g_varchar2_table(152) := '140019027453705F4599D29C731DA7114B44947E74726CAC6AC1ACA9736C4DEEEF1EE27C005B4A1F7B48F2B2D9F2577CCF9B391FFE72B6FE85C5A5A3BDB3F5D2C751DF7D81F251CFBBF7242D5311A00050D1D1CCCD6E47C0BE811E0C46D4BBB169860C4B';
wwv_flow_imp.g_varchar2_table(153) := '66AE46435D83ADD9DD662F802C67B3F5A8B907D9F0A7BBD5BEC7645C533326364ED39CD695E6F70E75231A895E7972C437C3306027F24778E7470D087834B091263A24204300E53EAFA5EF6119D3EEE3730146020A9407B1F4BAD5234F8DFA5986507ADB';
wwv_flow_imp.g_varchar2_table(154) := '0760F728DB51036B72521EA92C42C9CEDC603088F93396DA79D3CEBDA3BB1DAA49A732F94F7EE33A81A1AD6A0214006A3E5AB9CA986AB962184026175DE86EE3A4B6ABAE8AF10D533073B2FD4CF458348ECEB3BD48C485E4559168FE552AAECE73BDCA0A';
wwv_flow_imp.g_varchar2_table(155) := '4C10796060F19CE528F7B22B5B788C3C2EEED5617D6DC9F8BFFCC64786E167BD0978F4369FD68F24601806ECC6082F74B5219E888D0CA6FD678FE1C1CA39B7A222E0B3652122A0BBB5CFB6A2B38DC8451EA4F2EF36BBFDE5DDCEAC5953E7A2A6B2CECE9B';
wwv_flow_imp.g_varchar2_table(156) := '76EEC3C3097474AA7BE7EC86F8DC078D16D911F0D879A0BB5E047C8A1E002121938C7A063BE5238F1104FC6515B865D1DDF095DBB74C652E80D30A6F4412AEFC2895BEB0B09BF12FC637D43660FAC499F291C755047A23DDCAF17FF15EEE534FF2153F3C';
wwv_flow_imp.g_varchar2_table(157) := 'F422E0D1CB5C5A6B47C05BEE85C76BBD4E481E3472B2FD985D345ABA4FAC9F8A9B16DE01C3B0E677098C5478174EF5D82E75BBE4DF8DEFC2A0FD44B723063E4F3916CE5C6662B0676B7AD2EEAFB3A75DB9FE5F1EFEA3DBF8BF7617411A067BD208C3202E';
wwv_flow_imp.g_varchar2_table(158) := '26207597AF42DD8A3D7AE603CE03B0B806A635CDC6A2D94BE1A49A4A0E079CEFD77289A02CF5934D92E271F5463F97308F6F9C02BF9F4BFE2EF1B8FAFDFC05F5265DFE60B952D85F1D1FBFEB418002408F724EC94A7FA55A00747577A0BB5FBDDF784A09';
wwv_flow_imp.g_varchar2_table(159) := 'BACCF3A2E93762DE8C858EAC920AB0ABB50F768FBB7514598978922D92BBCD31FF5426439E683F8CCE810B2562617EB3D93BD88DAE2EEB613911A31555FEFC66AAE0A931034E08500038A1A4991F692D949943015666C7E2711C397BC0EC72B49E716C15';
wwv_flow_imp.g_varchar2_table(160) := '5687F386D9FE5F36EB66CC9C3CC7B1B97D9D83E838D3EBEA150252E18B8DBD1DA9EF2511377B0A76ECDD840E2E43BDE69A3AD7791AAA072679CDDF72858DA8BF26529ED08200058016C59C9A9152F9DBF5021C3E7D08E1A8FA412DA9A5EA2EDF5E8F176B';
wwv_flow_imp.g_varchar2_table(161) := 'AE5F87B9D3E63B364CC6C43BCEF44086061C072A118FB1481C174E753B1AEFB73229128E61FB9E4DEC09180168D894E1A7CF9F1C71E6DA8FBE40190CC3B8D6C1C567689A33021400CE3869E72B1052771976F775E25CD729EDB8A462B061185839E736DC';
wwv_flow_imp.g_varchar2_table(162) := '306BB1E36091A11864629CB4926586BCE38045EA51C44C4FDB00DA4F762B5BA94EB31F8DC4B06DD746F6047C04ACABBF1D8303EA1E958A4AFBE5A91F45C737CD0850006856E04ECD9535C35EC5D301259E23670E7232A080501C1EC383A533D760EEF4F9';
wwv_flow_imp.g_varchar2_table(163) := '70DA064B248621E3E4B24AA0BF6BC8645C7A432DC3C3C390BC779CEE455FD720C42605A6949C4404C87040673FE7049C693FA51C3692CD7F7CDAEDFF9FD2E5A4B5670A00AD8BDFDA788FC740A05ADD0B70BEFD1C6459A0752C7411026647006E9C730796';
wwv_flow_imp.g_varchar2_table(164) := 'CDBF111EC73200C9A100D91AB7F5681764D6BC59A74A74457D48C52FF319CE1FED84E45D7A009C66D85FEEC3947133E133DFEDC2C870C0D69D1BD0D9A7AF08900DB9CE9E3FAD4415347FC31EAF53E9A98C8A8E2E24E071A14D34294B0402557E1886F5CD';
wwv_flow_imp.g_varchar2_table(165) := 'A37FB00F874EEDCD526AEE8F66C1E4E558B3622DFC29B6C864029CCC9A6F3BDE955C322893E98A8D960C570CF484D176BC3BB9A221D53C8EA96BC02D4BA7DD07700000100049444154D7E3D68577E1E625B7231808D89A188BC5B17DAFBEC301E7BACE20';
wwv_flow_imp.g_varchar2_table(166) := '3CA47EF84F4548BFEE7FDB0B871E2E13A000B88C821FAE2650EEF7A24CF17020F17FE4B4390C80D2EBA296BC17E298D1380FF7DFF8185AC68E4F3979694DCB92419928D8D7315814DB094B9E242F325C21EBFAE57BAA86CD9C321BF7ACFC1426354C4399';
wwv_flow_imp.g_varchar2_table(167) := 'B70C53C7CCC69DCB1E406530681B95F4042427066A381C70FAFC71251FF9ED72EF7F2522ED1D2900B4BF04D4000255EA164457AFEC09D0A58E84AE5710A80D34E0B645F7E0FA590BE0F5A4FE138C0CC5D0736100AD66377BDB896E48EF80AC20C8E638FB';
wwv_flow_imp.g_varchar2_table(168) := '15191EF145D2080F4421DDFBADC7BAD0661E9297742A7E9FAF1CCB17DC889BE7DD099FD73F2215A0B17A1CD62CB913559555579C1FED8BCC09D8B2F31D5CE86E1DCDD995E70623FDE854ACFD17A3F56CFD8BE53C9C1248FDEEE33466FA730501D913C0E3';
wwv_flow_imp.g_varchar2_table(169) := '312C6D91B6FF9133072CDDE9303A8140792556CEBA1DAB6E5803BFFFCACA6FF410D79E15F6D1702C393FA0EB5C1F3ACFF44236141AEA8B24E70F48652D878CCBA7327F40FC4A18092B473C96482EDF93B83B4EF7409E68D8DF35944C43F2706DCEECCFD4';
wwv_flow_imp.g_varchar2_table(170) := '37D4E1AE950F62C1A4E5F018DE51038CAF998A358BEE34F9948FEA3EF2A4E471C7FE2DDACC09387EEE4892FF4806233F4BCB9F6BFF4712E1E7D10850008C4685E72E13906E441101974F8CF2E1E89943E80FF78EE2C2537604668F5F884FACF9455C376D';
wwv_flow_imp.g_varchar2_table(171) := '0ECA3C6576DE2DDDA5A20E0F462113F03ACEF642C6E22F9CEC8654D8220E7ADAFB215DF583BD614406639075F95269CA110DC721AD7A71938A5D5620749DEF87080A89A3ED7857729322895B7A1F242DCB8CD838F8CBFC5879C36ADCB3EC9368AA9E60E3';
wwv_flow_imp.g_varchar2_table(172) := '1B18573B09EB563C84CA40C8D6AFF4046CDDB5C1F54B04A389084E9E3DA6E42133FFCB347CF88F120A1DAF214001700D129E1849C0300C04AAD42DD44E7318E074C7F191C1F8390502217F3556CFB913EB6E7C00935BA6C1BABFC579A4D2828F46E2900A';
wwv_flow_imp.g_varchar2_table(173) := '5B9E3E3860B6D8656F01192EE838DB830B664B5EC6ED657DBE8884CE73BD904ABFA7AD1FFD9D83103110360585C49149857F29C73E9F0F3327CDC63D373D8AEB272D434559F09293ED7B53F578DCB4E836543A9813109389817B36E1424F9B6DBCA5EAE1';
wwv_flow_imp.g_varchar2_table(174) := 'CC85E390B90FAAFC07ABFD307FBA2A2F7423015000F022B025E0AF2C376F26EA6AE9C8693E20C816A4C283C7F0A0C56CEDAE5DF400EE5CF1006AABEA15BE537792AE7A11055299CB0CFDB8D9AD2FE3F6F22EAB0CE49CB827FDA51EBD32C47593E7E2A19B';
wwv_flow_imp.g_varchar2_table(175) := '7F01B72C588F865023D299333AB17E3A6E59B4DE1C0EF029D312C7682486E4C440176E1B2C4BFF8E9C3C2C665A1E5EAF07D20360E9C1B50E342C55029E5403D0BF7E040CC34065ADFA496CE7DB4FF3014159B8344CD498D4380DF7DFF429DCBA6C1DC68D';
wwv_flow_imp.g_varchar2_table(176) := '1D0FAF290EB210755EA308054398356D36EEBBF951DC34FF4E54076A334EBFA56E12EE58762F42C12ADBB862664FC0D6DD1B5DD71370AAFD3806FBD43BFF05CDDFAA5C47B690E8417B021400DA5F02CE00046BFC282B1F7DB296C410356FB8EF1DDA5A92';
wwv_flow_imp.g_varchar2_table(177) := 'BBD649FE8BEDF07B2B30A3692EEE5EF6086E5DB61EE39B26C0EB29EE9FABC763A0BAA60A8BE72DC3DD2B1FC69AB9EBD15C330186F92F5B7C5B6A2763F5C2DB5151E1B78D527A3876ECDBEC9A390189E1388E9EFE50D98152EEF3225417B065E3460FB429';
wwv_flow_imp.g_varchar2_table(178) := '75029ED48330848E04A4F297A10095ED874F1FC0D9CE132A2F744B91800C0D4C1D3BCB14028FE291DB7F09F3AF5B88DAAACC5BD3296643E93D140A61F6F439B86BF5037878F567B178EA6AD404B33B8431320313EBA762EDD2FB10F0DB5774321C203B06';
wwv_flow_imp.g_varchar2_table(179) := 'BAE12982ADDD6730D03B3012C5359F2BCDCA9FADFF6BB0F08405018FC5799E26816B0854D654D8B6E5F61DDD8578227E4D589EC89C4075452D96CDB81977AD7CC8AC6CEFC7F2F9AB31A179324281AAE40A826CB6B4AD726B980EE5BE72D4D4D660EAB429';
wwv_flow_imp.g_varchar2_table(180) := '58BD740DD6AFF804565E770764D95E262B19CCA81DFF35D74EC49AA56B1DED1320731C644E40294F0C1C36DBFD874F7D60FE6F8D48C6FEED56EC58872E7517E63F1D029E7402318C9E04CACCEEC5CA5A75AB4BD6271F3BFFA19E80F260B5C7F0A2CA5F8B';
wwv_flow_imp.g_varchar2_table(181) := '8975D3B160F232DCB5E413F8C4CD8F63EDB2FB307FFA1234D5B5A0A2BC226B39910ADFE335100C0630AEA905F3E72CC46D4BD6E3FE958FE18EB90F614EF362D4061A9202246B893A8C4818DCB2F82EF84C416217447A0244047496E8C4C0F69E73E8EEE8';
wwv_flow_imp.g_varchar2_table(182) := '519A1934C7FEBD65BCA52B21D1F10A02BC5AAEC0C12F76042AEB2A6018522D8CEE737878189B76BF81483C3CBA079ECD2A01290ABFCF8F098D53B07CCE4DB867D523F8D4DACFE393B77FDEFCFC306EBAE10E2C9AB502F3A6DE8019E3676372D3348C1F33';
wwv_flow_imp.g_varchar2_table(183) := '092D8D1392DB11B7344DC0C496499836717A72D2DEBC99F371C3EC25587EC38DB879C91DB8FF964FE1D3777C018FACF91CD62F7918CBA6DF82490DD3515116C8AA1DE94626730C44FC848221DB284A7962E0A1E30794AD7F997F213D74B6105CEA8166A5';
wwv_flow_imp.g_varchar2_table(184) := '478002203D6EDA869216464565B9D2FEA1C8100E9DDEA7F443C7DC10F07ABCC96D756B823568699884EB26CCC7A2192BB162CEAD58B3E02EDCB1F87EAC5BF610D62D7908772C7A00B2EC70EDC20771DB0DF72527EDAD32BBF2659861C1C4E5B86EDC7C8C';
wwv_flow_imp.g_varchar2_table(185) := 'AD6A41A5AF0AB2818FD75306C3FC87227BB5D44DC6AA05B7211808DAE6ECF2C4C0DE765BBFC5E2E15CE7697475752BB323DBFE7ACC9E1AA5273A92C055043C577DE75712B02510AA0FC0E33194FE761F7A1703D13EA51F3AE69E80F4104859250FB38290';
wwv_flow_imp.g_varchar2_table(186) := '4AC2EBF5A0ACAC0CFE723F7C653E783D5EB35A5797278AFC3579CCF4E40384FC666F885D56653860CBCE0D25B14430311CC7FEC3BB95AB6B3CE66F31585D6167B68BDD695ABA042800D225A771B8325F19A4C501C5AB6FB0177B8FBDA7F0412712C82E81';
wwv_flow_imp.g_varchar2_table(187) := 'C6EA66DCB6F46E5487AA6D234E2412D8BE7713DABB8B7BC7C063AD873130A05EF72FBF455FA0CCD6667A2081AB0950005C4D84DF6D0948ABB2B2D6BEC5B1FFC82EF40CAABB2E6D13A307124881C084FA29587DC31D8E760C94E180ED7B3716ED3E014391';
wwv_flow_imp.g_varchar2_table(188) := '017C78F4A0ADF5C11AFBDFA26D2425EC81594F9F000540FAECB40E59EE2F4320E483EA158946B1E3830D2A2F742381AC13185F3719EB573CEC6C89602C0179805031F604EC3BBA13325CA10224BF415F055BFF2A4674B326400160CD862E3604642E80D7';
wwv_flow_imp.g_varchar2_table(189) := '66D9D191931FA0ABFF824D4C742681EC1290E180D50BEE70341C103745C08E7D9BD0514413032FF4B6E27CDB792514AFD783AA31F6131F959194BC230DC88400054026F4340F2BBD0076DD8FF270996D1FBC8D5822A6392D9A9F6F02131AA6E0F625F7C0';
wwv_flow_imp.g_varchar2_table(190) := 'EF53F75449BE6438A0582606CAA63FFB0EEF422221BF1EC9DDE887DDF6DCA387E25912F8980005C0C72CF8290D02B2F6D8AE17E0C499E33872DE7E2C338DE41984049404C6543563DD8A07505355A3F4278E099918B86713DABB5AE56BC10ED94CABA7A7';
wwv_flow_imp.g_varchar2_table(191) := '57997EB9CF0B3BF1AD8CC0258E34233302140099F1D33EB4C76BA0DAEC86341424868787B1E7F07BE016C10A4874CA1981A69A09B871FE6DA80C56DAA6118BC593AB032EF4146675402416866CFA639751E9FAB713DE7671D09D042800780D644C2050E5';
wwv_flow_imp.g_varchar2_table(192) := '87BFD2A78CA7A3AB1D074FEF52FAA12309E48AC0F8FA29C97D029C88007976C0B63D1B518889817B8EBC874838A2C4E00F96A3C2E6F7A68CC0358E342453029E4C236078121002321E6918867CB43C36ED7C1367BBF8B4404B4074C8298131554D58B368';
wwv_flow_imp.g_varchar2_table(193) := '9DA3E180B84C0C947D02F2D81370E6C2719C3B7756C9407ADCAAEA39F14F09898E8E0950003846458F2A02FEA00FC16ABFCA4B722FF38DBB7E8EC168BFD21F1D492057046489E09A85773A9B18680E076CDBB901ED79100103E13EEC39B42BF91B51D91E';
wwv_flow_imp.g_varchar2_table(194) := '08F9C14D7F2E12E2FF9913A000C89C2163300948E3BFBA310869A1985F2DFF3A7B3AF0CE9E5791184E58FAA10309E49280CC0958BFF261B327C0C18E81C3C3D82EC301399C18386CFE16DE3BB0D576CDBF6CF91BAA2F8E8730E5B27C1877FE085000E48F';
wwv_flow_imp.g_varchar2_table(195) := 'B5EB53320C03219BC7050B84E3A78FE2D0D9BDF2910709148480EC13B0EAFADB1D6F16B4DD1C0EB890A39E8043A7F7A3ABDB7EC74C4EFC1B79A9F07336085000648322E3B84C409626C9FE00974F587CD8B2FB2DB4F69CB370E56912C83D01D927E08E65';
wwv_flow_imp.g_varchar2_table(196) := 'F7225061DFAA4E4E0CDCBD116D9DD95D22D8DEDD8A43473EB035D61F28872CB9055F2490450214005984C9A8901C02A86AB0BFA1CA36C19BF6BE8E704CFDA0133225815C1218136AC66D4BEE41AD837D024404ECD8BF296BAB0364C9DFAE0F76D89A6718';
wwv_flow_imp.g_varchar2_table(197) := '66CF1ABBFEAFE0C42FD9214001901D8E8C65040159A254DD603F53B9ED422BDE78FF05EE0F30821D3FE69F404BDD44DCB8E07604FCF6D76C3C96C0B65D1BB22202761EDC8EC1C121D8BD4450CBD23F3B7F74278154095000A44A8CFE1D1190C94A019B87';
wwv_flow_imp.g_varchar2_table(198) := '054944A7CE9DC0AE635BE4230F1228188196BAC958B7E241842A43B67948C8C4C0BD1B331A0E387EF643B49A02D82E31E9FA0FD5D9F7A8D9C5E32E775A932D021400D922C978AE215065F60238D9AD6CD707EFE258DBA16BC2F30409E493406375136EBE';
wwv_flow_imp.g_varchar2_table(199) := '612DAA43F6DB064B4F803C40289D25821DDDEDD87B688FAD6965E55ED48CADB4F5470F24902E010A8074C9319C2D81329FB31B583416C3869DAFA36FA8C7364E7A20815C12901D036F5D7217FC7EBF6D32322760DBAED47A02FA077AB1DD0C336CBBE21F';
wwv_flow_imp.g_varchar2_table(200) := 'C9CA5F7E43B619D1CC03CDCD1E010A80ECB1644CA31090F9004E662F0F0E0D62C3DED7108987478985A748207F04C656B560DDB207CC9E0007FB042412703A31301C1EC2E6DD1B101D8EDB1A23DDFE1CF7B7C5440F1912A000C8102083DB13900D827C15';
wwv_flow_imp.g_varchar2_table(201) := '65B61E4F9E3D8E7DC7DFB7F5470F24906B024DB5E3B17AE1EDA80CD8CF0990E180E4C440C56641F1781C5BF76EC450D87ED58B54FCF280AD5CDB589AF133D7D9244001904D9A8C6B5402866198DD9921188631AAFBC893EF1FDC8AE3ED9C0F3092093F17';
wwv_flow_imp.g_varchar2_table(202) := '86C0F8DA2958BBEC3E0403F6AB032E4E0CDC84D68EF3D76476787818EFEEDF8A9E3EFBCD7E64CE0C2BFF6B10F2448E087872142FA325812B0894FBBDA86B3645C01567AFFD12335B4A3FDFF1322EF45D7B23BDD637CF90406E09C88E81B72EBECBD17040';
wwv_flow_imp.g_varchar2_table(203) := '3C9EC08E7D9BD19EEC09184E666C38318C8327F699C2C0D9A657D58D9528F7DBF7962523D7F03F9A9C5D021400D9E5C9D814042A423E548DB16F4D45A351BCBAFD7974F4B7812F12283401592278D3C2B5A8F057D86625914860DBEE8D38D726027618C7';
wwv_flow_imp.g_varchar2_table(204) := 'CF1CC5E1E3F63BFD49C43257C6C9D259F1CB8304B2418002201B141987630295B51590898176017AFB7AF0E296A7D03970C1CE2BDD4920E7045A6A27E1AEE50F22140CD9A625C301EFEEDF8483C7F663EF919DB6FEC583FC269C8863F1ABEF41CBB34D80';
wwv_flow_imp.g_varchar2_table(205) := '0220DB44199F928061C87C804AC81A67A547D3716060002F6EFE89D913D06E7EE31F0914964063CD38484F402850659B111900F8F0C4415B7FE2417E0BB54D21C8D3FEE43B0F12C817010A807C91663A970978CB3CA81B57E568ACB3DF14012F6D357B02';
wwv_flow_imp.g_varchar2_table(206) := 'FAD9137019203F148CC084FA29B87DD9DD8EF609709249591DD330A11A768FD1761297DBFDD0BEEC13A000C83E53C6E880804C0A945DCE9CDCF8FAFBFBF1FCA61F9BC3019C1677A0D6000010004944415413E0002DBDE498C0D8EA16DCB9EC7E5457DAEF';
wwv_flow_imp.g_varchar2_table(207) := '13A0CA8AB4FCE537208258E58F6E24902B021400B922CB786D0948EBA7BEA51A5EAFFD653834348497B73C630E0764F771ACB699A4071218854073ED04AC5E7887A37D0246090EA9F4EB5BAA1CF5828D165EBF73B4381704ECEFBCB948957192C0470444';
wwv_flow_imp.g_varchar2_table(208) := '04548FAD74D405DADBDF879F6D7A12ED7D673F0ACD3712281C81F1F200A1650F20E00FA4940969F9CB983FB7F94D091B3DE7800005400EA032CAD40804423ED48EB59F5D2DB14A4FC08B9B9F411B4580E0E051600215151508D5543ACE85615C9C042BBB';
wwv_flow_imp.g_varchar2_table(209) := 'FD390E448F2082DC10A000C80D57C69A2201D9234044809399D022025EDAFC245A7BCFA4980ABD9340F6080C0F0367DBCEA0ABBDCB51A41EAF01E9F667E5EF08173DE5810005401E203309670482357E471B05496C434351BCB4E9299CEF39255F799040';
wwv_flow_imp.g_varchar2_table(210) := '5E09C8DEFE9B0FBC8E9FBFF722A289986DDA86E9431E8FCDCADF0491F21F03E48A000540AEC832DEB408C86E68D213601872CB5447118E44F1F29667D1DAC39E003529BA6693C06064002F6E791A7B0FEF7214AD6118A86D0E41AE6D4701E88904F24480';
wwv_flow_imp.g_varchar2_table(211) := '02204FA0998C7302D21350D3E86C6260381CC14BE6CDF85C377B029C13A6CF740974F45EC0D36F7F17673B4E3A8AC2EBF54096FA05AAFC8EFCD3D3B50478267704280072C7963167404044405D73159CCC091011F0E2C6A770E8DC5E2486E319A4CAA024';
wwv_flow_imp.g_varchar2_table(212) := '303A81610CE344DB513CBFF1C7E81FEC1FDDD35567E5DA95967FB09A95FF5568F8B548085000144941301BD71290F152D927C0C9D3D162F138DEDAFE0A36EDFF3986A243D746C6332490268178228E5DC7B6E11573B829ECF0DA926BB661420DE41A4E33';
wwv_flow_imp.g_varchar2_table(213) := '59064B12E07FB9244001904BBA8C3B6302BE401964CDB4DC50ED221B363DEC3FB21BCF6DFE3E4E771E37BFF18F04322330141BC4EBEF3F8B6D7B369A7D007285D9C727D7EAC56BD66BEF993E48A0800428000A089F493B2320DB06374CA876F4144189B1';
wwv_flow_imp.g_varchar2_table(214) := 'ABBB1BAF6E7E0EEF1DD984B88319DA128607095C4DA0B5FB1C5EDAF20C8E9F712E26FD8172C8B52AD7ECD5F1F17BEA041822B704280072CB97B16789808CA7CA642AA7E3A9D178143BF66DC16BEFFF14FDE1DE2CE582D1E842E064FB51BCBCED69B4759E';
wwv_flow_imp.g_varchar2_table(215) := '736CB24CF493875CC9B5EA38103D92400109500014103E934E8D80EC9F5E333604A72240623F61B6DE9E79FBFBF8F0FC3E248613728A07095812889BE3FDEF1DD98297363F03D970CAD2E3550EB29B655D73081EAFFDF2D5AB82F2AB25013AE49A000540';
wwv_flow_imp.g_varchar2_table(216) := 'AE0933FEAC1230CCFBAB88005926687E7414F7C0D000DEDAF12AB67DF0360622CE66703B8A989E5C4560303C807776BF6AF61C6D726C97615CDCDA575AFE8E03D123091409010A8022290866C33901F39E8BCADA0AC84DD769776B2291C0EE43EFE1856D';
wwv_flow_imp.g_varchar2_table(217) := '4F805B0883AF110412C3C338787A0F7EF2D6B770E8E4FE112EEA8F72ED49AB9F1BFCA839A5EBCA70B9274001907BC64C214704E4F9016326D540265E394DA2B3B313CFBFFD13EC3BF91EA4BBD76938FA731F8161B3E23F7DE1389EDBF843BCF3DE6B180A';
wwv_flow_imp.g_varchar2_table(218) := '3B5F3E2ACBFBC64CAC815C83EE23438B74214001A04B49BBD44E79B4AAF404C8042CA7430252F16FDAF92636EC7B15FDE13E9792A1592A0203E17E6C39F0265EDAF4345A3BCF395EE227D798B4F865991F1FE7AB229CA91BC3E7830005403E28338D9C12';
wwv_flow_imp.g_varchar2_table(219) := '908957D2155B3DB6127283769298ACE8FEE0D87E3CF9E6B7B1FDD0060C46069C04A39F122720AB43DE3BB2113F7CFD1BD873F87D24CCAADFA9498661A0BAB132B9B5AF4C48751A8EFE48A058095000146BC9305F29139096990C09C8462C4E03872361BC';
wwv_flow_imp.g_varchar2_table(220) := '7F701B9EDBF023EC3BBE13D232741A96FE4A87402C11C789F6A3F8D9A627B063DF56C4E3F64FF01B699D5C53B2BE5FE69E8C3CCFCFB921C058F3438002203F9C994A9E08C88DBA6E5CC8F1A64197B2D5DDDF858DBBDFC04FCDF1E083A7F6209EE092C14B';
wwv_flow_imp.g_varchar2_table(221) := '6C4AFDBD67B00B6FEF79112F6F7E066D5DE7533647C6FBEB5BAAE0AB284B392C0390403113A00028E6D261DED22220F302E4865D551F703C247029A1DEFE1EBCFDFEAB78EAAD6F63DF89F7393470094C09BEF7477AB1F58337F1C41BDFC2E1138752B6C0';
wwv_flow_imp.g_varchar2_table(222) := '30CC2EFF3141348CAF06BBFC53C697410006CD17010A807C91663A792750D51044EDB8AAB46EDE5D7D9DD8B4EB4DBCB2ED591C6FFD10B28C30EF0630C1B40844E2111C3AB7072F6E790ABB3E782FADB21311294FF20BD505D2CA030391402910F0944226';
wwv_flow_imp.g_varchar2_table(223) := '994712489780ECD0D638A916323FC0E904C14B690D63383943FC95ADCFE1E977BE83C3670F40968E5D72E77B7111889A15FF91B603787AE377F0E6F657D1D9DD917206E51A09D506204BFCE4DA49390206C8980023C81F010A80FCB1664A0522E0F11AC9';
wwv_flow_imp.g_varchar2_table(224) := '99DB8D936B937303E4269F6A563A7A3AF0F3775FC2F39B9FC0E9F6E388C6A2A94641FF3920204B3A3BFADBF0EE918D7876D30FF0C69697D0D3DD93724A724D5454FA20D7487563905BFAA64C90014A9100054029961AF39C160159B75D670E09548FAD44';
wwv_flow_imp.g_varchar2_table(225) := '3A63BAD2FA3F77E1345ED8FC145E7FEF399C353F0FCB7AC2B472C3409910480C2770AEFB14361E7805CF6FFC31DEDDB7159D5D1D669F4DEA0522DDFDB2BDB45C1B728D64922F86CD9400C3E7930005403E6933AD821330CCA69E0C078C9D528BE4244139';
wwv_flow_imp.g_varchar2_table(226) := '9146AE4E9E3F8EE737FD184FBEF56DBC7B6833DA7BCE435AA36944C5200E09880093D6FEF623EFE0276F7D13CFBDFD040E1E39807038E230862BBDC956BE720D344EAE41B0C68F342F852B23E537122821021400255458CC6AF60818860199242833BC65';
wwv_flow_imp.g_varchar2_table(227) := '9997A90BD28ABCB3F702DE3DB8192F6F79166FBCFB3C0E9EDC83FEA1BEB4269EA595010D0289B03ADB7D021BF6BF62727E1A3BF76D47776F77DA964B594B77BFB4F8E51A300C399376740C9845028C2ABF042800F2CB9BA91519015FA02CB9CCABA62994';
wwv_flow_imp.g_varchar2_table(228) := 'D1B8AF6C2074ECDC11BCBDF3D5E42E73AFED780EC7CF1F4624965EEBB4C83015243B32A9EFD0B9BD7876F3F7F1B3B79FC48123FBD037D06F76F3A79F1DAFD70329EBFA962A88F04B3F26862481D227400150FA65480BB2402058ED47D3D43AD48CAD44B9';
wwv_flow_imp.g_varchar2_table(229) := 'CF9B518C8944DCACFC8FE0D56DCFE147AF7D03AF6CFB290E9F39809E811E70CE8035DAA1D8205A7B4E63DFC977F1C6CE9FE1276F7E0B6F6E7F05173ADA33AAF42545D9204A1E213D766A2DA4ACE51C8F6223C0FCE49B000540BE8933BDA22560184672B9';
wwv_flow_imp.g_varchar2_table(230) := '60FDF86A48652193C332C9ECB0596D0D45074D317038B982E0956DCF60C7071BD0DA750ED178547B31207CC266A57FBAF304761EDD82B776BD045972B971E75B387CF203B3B59FF9839A44CC89A893167F656D8539CECFEEFE4CAE69867517010A007795';
wwv_flow_imp.g_varchar2_table(231) := '27ADC9020159212095854C14943902325E9C69B452D9C97C81F70F6DC3B3EFFC20D933F0CECED770F2DC718487A28845135A0882A1E8104EB41FC6A603AFE3E90DDFC5F75EFE77BCB0E1496CDBBB0927CE1CC3E0D060A6A893E1E5E990B2965F96F5C9A4';
wwv_flow_imp.g_varchar2_table(232) := '4F29D3A403FF2B5A02CC58FE095000E49F39532C2102324E5C372E949C2720958AC79B9D16E4606400074FEDC6EBEF3F8F97B6FD04DB0F6CC0C1A37B71A6F534BA7A3ACD8A7008F158028984291D525FD956148465F2DE40A41F6DBDE7B0E7C476BCB1EB';
wwv_flow_imp.g_varchar2_table(233) := '39BCB0F527C9DE90BD1FEEC285CEF6ACAE9CF09AE3FBD2BD2FA2ADB62904EEDD5F1497013351C40428008AB87098B5E22060184672C2983C72585A95956657B22C21CB46EEA2B1085ABBCD0AF2F80EBCB3EF15B3827C022F6C79126FBEF712B6EFDF8423';
wwv_flow_imp.g_varchar2_table(234) := '273E4047E705B3972082783C51F4BD04B23EBF77A80B87CF1DC0A6FDAF277B3B9E79F307D8BCEB1D1C3EF1A159E9B72112C9EEC448298B90ECDE37A90652F18B68338B2C1BC5C338F2468009158280A71089324D12285502322F40E60748D7B20802D92E';
wwv_flow_imp.g_varchar2_table(235) := '565A9ED9B26718C3E80FF7E2D485A3D87D7C1BDEDCF3229ED9FC3DFCE08D7FC7933FFF365EDDFE2CB6EE7D1B1F9CD88FF31DE7108DC490889BA186B39503EB78CC543010E943475F1BCE749DC087E7F663F7896DD87CF075BCB6F3593CB3E9BBF8FEEBFF';
wwv_flow_imp.g_varchar2_table(236) := '86275EFF167EBEFD451C307B34FA067AAD23CCC04598CBD08CB4F69BA6D54176EF63377F064019544B0214005A163B8DCE94805436322450DB5C85BA71559087C648A59469BC5787974A57561544E311740F76E2F8F923D875740736EE7DDDEC2578112F';
wwv_flow_imp.g_varchar2_table(237) := '9B826093F979E7875B71F0C41E9C683D82D6CEF3E8EAEB40DF600F06C27D66A5DD6F790C9A5DF452A9F70DF5A0ABBF23B9A1D1D9AE93C971FA23E70FE2C0995DD8757C2BB61D7ADBECA17819EFEC7E3579BCB1E305B3927F095B766DC09E43BB70F4E411';
wwv_flow_imp.g_varchar2_table(238) := 'B45D68C3E0E0A0D9AD9F3065CCD59664E7BBB4F6A5074698CB71B1B59F9D6199ECE490B1A44380610A438002A030DC99AA4B084857B3EC25503D26086989CA83876473195976964B1363F1287A06BB70B6E304F69FD88DED0737E2ED5DAFE2E5ADCFE2D9';
wwv_flow_imp.g_varchar2_table(239) := '0DDFC7133FFF167EFCC6B7CC5E83EFE299B77E6079FCE48DEFE047AF7D133F7CED1B78C2F4FFF45BDFC7F3EFFC042F6FFE295EDFF602DE79F7756CDDBD113B0FEEC0C123FB71E2EC31B45E389FACE87369DFC8B885657543106327D7A2797A7D72858630';
wwv_flow_imp.g_varchar2_table(240) := '17F623FDF1330990406A04280052E345DF24A02450EEF742B697AD6FA94A4E1C944969D25B602843E5C6319E8861283A88FEA15ECB43DC454CC836BBB9C945EAB10A2B196A1176973886EA03E03EFDA9B32C8D10CC65A1085000148A3CD3753501A9F4A5';
wwv_flow_imp.g_varchar2_table(241) := '7B5A26A5C97C815A739840C6AC0D43AA37579B9EB6718661249FD628AC647F7E6127CC3C595A799176C61890045C4A8002C0A5054BB38A87808C5BCB644169CDCA6E83F22E730644208850289E9CE6372762BB54F0C242C6F32FB111568641A194DFD228';
wwv_flow_imp.g_varchar2_table(242) := '5C6A4CB9700428000AC79E296B48405AB352E9C99C01110275CD5590CF32A150BABDDD5CED896D62A374EDCBEE7C52E9D736872EDA1FF265F42C060D2F259A4C021913A000C81821232081F40818860199CC966C019B15A1EC3CD834AD1E220CE49C0805';
wwv_flow_imp.g_varchar2_table(243) := 'A930A5E24C2F85C285923C5F6AE1CBA44859AE37766A1DC446E9DA97DDF964A31EE91D295C2E9972E10930078524E02964E24C9B0448E04A02977A08A4D2948A52C440C3C49AA428A81D1B4A4E309416B48803A940CB7D5E4845EB31C7C9A532350C03C6';
wwv_flow_imp.g_varchar2_table(244) := '955166ED9B61189034242D4953D2963C485EA4429799FA92C74B796E98500D69E1CBA448DD873BC017091421014F11E689592201ED0998752DA4A29599EF972AD9608D1F238581EC4A3866520DE4BD7E5CB5D9955E69BA07106A0826F72590DDF1A46296';
wwv_flow_imp.g_varchar2_table(245) := 'E105A9A4FD8172485CB2ACAEDC140ED2BB20EF724E0EA9A4C59F8CC18BC890A3B2B6221997A45BD5104075632564D8422AF7CB69B754259FA22833F5258F1287C427F18B60D0BE3009C092001D0A4B8002A0B0FC993A096444C0300C486B5C8612A4F295';
wwv_flow_imp.g_varchar2_table(246) := 'A1036971272BEC31C164855DDB54096989D7991575FDF8EAE4F2C48609178583BCCB39392E8DC98B5F19A3AF317B1CAAC7549AA22298140112B78802110A52B91B8601BE4880044A97000540E9961D734E029604A46EFEF830202DF1CB870C178C3C3C57';
wwv_flow_imp.g_varchar2_table(247) := 'BA1B8601C39003E6FBC707F82281AC1260648526400150E81260FA2440022440022450000214000580CE2449800448407702B4BFF00428000A5F06CC0109900009900009E49D000540DE913341F984AD32000007F84944415412200112D09D00ED2F0602';
wwv_flow_imp.g_varchar2_table(248) := '1400C5500ACC0309900009900009E4990005409E81333912200112D09D00ED2F0E021400C5510ECC0509900009900009E4950005405E71333112200112D09D00ED2F16021400C55212CC0709900009900009E4910005401E61332912200112D09D00ED2F';
wwv_flow_imp.g_varchar2_table(249) := '1E021400C55316CC0909900009900009E48D000540DE50332112200112D09D00ED2F26021400C5541ACC0B09900009900009E4890005409E40331912200112D09D00ED2F2E021400C5551ECC0D09900009900009E4850005405E30331112200112D09D00';
wwv_flow_imp.g_varchar2_table(250) := 'ED2F36021400C55622CC0F09900009900009E4810005401E20330912200112D09D00ED2F3E021400C55726CC1109900009900009E49C000540CE11330112200112D09D00ED2F46021400C5582ACC1309900009900009E4980005408E01337A12200112D0';
wwv_flow_imp.g_varchar2_table(251) := '9D00ED2F4E021400C5592ECC1509900009900009E4940005404EF1327212200112D09D00ED2F56021400C55A32CC1709900009900009E4900005400EE1326A12200112D09D00ED2F5E021400C55B36CC1909900009900009E48C000540CED03262122001';
wwv_flow_imp.g_varchar2_table(252) := '12D09D00ED2F66021400C55C3ACC1B09900009900009E4880005408EC0325A12200112D09D00ED2F6E021400C55D3ECC1D09900009900009E4840005404EB0325212200112D09D00ED2F76021400C55E42CC1F09900009900009E4800005400EA0324A12';
wwv_flow_imp.g_varchar2_table(253) := '200112D09D00ED2F7E021400C55F46CC2109900009900009649D000540D691324212200112D09D00ED2F05021400A5504ACC230990000990000964990005409681323A12200112D09D00ED2F0D021400A5514ECC25099000099000096495000540567132';
wwv_flow_imp.g_varchar2_table(254) := '3212200112D09D00ED2F15021400A55252CC270990000990000964910005401661322A12200112D09D00ED2F1D021400A55356CC2909900009900009648D000540D650322212200112D09D00ED2F25021400A5545ACC2B09900009900009648900054096';
wwv_flow_imp.g_varchar2_table(255) := '40321A12200112D09D00ED2F2D021400A5555ECC2D0990000990000964850005405630321212200112D09D00ED2F35021400A55662CC2F0990000990000964810005401620320A12200112D09D00ED2F3D021400A55766CC3109900009900009644C8002';
wwv_flow_imp.g_varchar2_table(256) := '2063848C8004488004742740FB4B9100054029961AF34C022440022440021912A000C81020839300099080EE04687F6912A00028CD7263AE49800448800448202302140019E1636012200112D09D00ED2F55021400A55A72CC3709900009900009644080';
wwv_flow_imp.g_varchar2_table(257) := '022003780C4A02244002BA13A0FDA54B8002A074CB8E392701122001122081B4095000A48D8E0149800448407702B4BF940950009472E931EF244002244002249026010A8034C1311809900009E84E80F69736010A80D22E3FE69E04488004488004D222';
wwv_flow_imp.g_varchar2_table(258) := '4001901636062201122001DD09D0FE5227400150EA25C8FC93000990000990401A042800D280C62024400224A03B01DA5FFA0428004ABF0C690109900009900009A44C80022065640C4002244002BA13A0FD6E204001E08652A40D244002244002249022';
wwv_flow_imp.g_varchar2_table(259) := '010A801481D13B09900009E84E80F6BB830005803BCA915690000990000990404A04280052C245CF24400224A03B01DAEF160214006E2949DA41022440022440022910A000480116BD9200099080EE0468BF7B085000B8A72C6909099000099000093826';
wwv_flow_imp.g_varchar2_table(260) := '4001E018153D9200099080EE0468BF9B085000B8A934690B0990000990000938244001E01014BD9100099080EE0468BFBB085000B8AB3C690D0990000990000938224001E008133D9100099080EE0468BFDB085000B8AD44690F09900009900009382040';
wwv_flow_imp.g_varchar2_table(261) := '01E00012BD9000099080EE0468BFFB085000B8AF4C691109900009900009D812A000B045440F24400224A03B01DAEF460214006E2C55DA4402244002244002360428006C00D19904488004742740FBDD498002C09DE54AAB488004488004484049800240';
wwv_flow_imp.g_varchar2_table(262) := '89878E24400224A03B01DAEF560214006E2D59DA45022440022440020A0214000A38742201122001DD09D07EF712A000706FD9D23212200112200112B02440016089860E24400224A03B01DAEF660214006E2E5DDA4602244002244002160428002CC0F0';
wwv_flow_imp.g_varchar2_table(263) := '3409900009E84E80F6BB9B000580BBCB97D691000990000990C0A804280046C5C29324400224A03B01DAEF760214006E2F61DA4702244002244002A310A00018050A4F9100099080EE0468BFFB095000B8BF8C6921099000099000095C438002E01A243C';
wwv_flow_imp.g_varchar2_table(264) := '4102244002BA13A0FD3A10A000D0A1946923099000099000095C458002E02A20FC4A02244002BA13A0FD7A10A000D0A39C6925099000099000095C418002E00A1CFC4202244002BA13A0FDBA10A000D0A5A46927099000099000098C2040013002063F92';
wwv_flow_imp.g_varchar2_table(265) := '00099080EE0468BF3E042800F4296B5A4A02244002244002970950005C46C10F24400224A03B01DAAF13010A009D4A9BB692000990000990C0470428003E02C13712200112D09D00EDD78B0005805EE54D6B4980044880044820498002208981FF910009';
wwv_flow_imp.g_varchar2_table(266) := '9080EE0468BF6E042800742B71DA4B0224400224400226010A001302FF48800448407702B45F3F021400FA95392D26011220011220015000F0222001122001ED0910808E042800742C75DA4C0224400224A03D010A00ED2F0102200112D09D00EDD79300';
wwv_flow_imp.g_varchar2_table(267) := '05809EE54EAB49800448800434274001A0F90540F3498004742740FB75254001A06BC9D36E122001122001AD095000685DFC349E0448407702B45F5F021400FA963D2D270112200112D098000580C6854FD3498004742740FB75264001A073E9D3761220';
wwv_flow_imp.g_varchar2_table(268) := '011220016D095000685BF4349C0448407702B45F6F02FF3F000000FFFF7D4D095300000006494441540300E9A8ACF0757168FD0000000049454E44AE426082';
wwv_flow_imp_shared.create_app_static_file(
 p_id=>wwv_flow_imp.id(9035446541617674)
,p_file_name=>'icons/app-icon-512.png'
,p_mime_type=>'image/png'
,p_file_charset=>'utf-8'
,p_file_content=>wwv_flow_imp.varchar2_to_blob(wwv_flow_imp.g_varchar2_table)
,p_created_on=>wwv_flow_imp.dz('20261208085500Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085500Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/security/authorizations/administration_rights
begin
wwv_flow_imp_shared.create_security_scheme(
 p_id=>wwv_flow_imp.id(9036700850617678)
,p_name=>'Administration Rights'
,p_static_id=>'administration-rights'
,p_scheme_type=>'NATIVE_FUNCTION_BODY'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'plsql_function_body', 'return true;')).to_clob
,p_error_message=>'Insufficient privileges, user is not an Administrator'
,p_version_scn=>'SH256:K94FzTYWdjDQ6WIg6w48Or20nhyD_tWnqCuRh9rK4CU'
,p_caching=>'BY_USER_BY_PAGE_VIEW'
,p_created_on=>wwv_flow_imp.dz('20261208085500Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085500Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/navigation/navigation_bar
begin
null;
end;
/
prompt --application/shared_components/logic/application_settings
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/standard
begin
null;
end;
/
prompt --application/shared_components/navigation/tabs/parent
begin
null;
end;
/
prompt --application/shared_components/user_interface/lovs/boolean
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(9469066180619689)
,p_lov_name=>'BOOLEAN'
,p_static_id=>'boolean'
,p_lov_query=>'.'||wwv_flow_imp.id(9469066180619689)||'.'
,p_location=>'STATIC'
,p_version_scn=>'SH256:CnCBOq-zabcz-aPWKwU8C5KDeZy6YuyjvpJoTrTywfI'
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(9469727418619694)
,p_lov_disp_sequence=>2
,p_lov_disp_value=>'No'
,p_lov_return_value=>'FALSE'
,p_static_id=>'false'
);
wwv_flow_imp_shared.create_static_lov_data(
 p_id=>wwv_flow_imp.id(9469311223619690)
,p_lov_disp_sequence=>1
,p_lov_disp_value=>'Yes'
,p_lov_return_value=>'TRUE'
,p_static_id=>'true'
);
end;
/
prompt --application/shared_components/user_interface/lovs/xxdepartments_department_name
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(9343374244619289)
,p_lov_name=>'XXDEPARTMENTS.DEPARTMENT_NAME'
,p_static_id=>'xxdepartments-department-name'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'XXDEPARTMENTS'
,p_return_column_name=>'DEPARTMENT_ID'
,p_display_column_name=>'DEPARTMENT_NAME'
,p_default_sort_column_name=>'DEPARTMENT_NAME'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:unp5dKwumF6AE1nmfLIedWMGhktSeCh2kjiVsDxjts0'
,p_created_on=>wwv_flow_imp.dz('20261208085516Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085516Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/user_interface/lovs/xxemployees_employee_number
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(9072637835618263)
,p_lov_name=>'XXEMPLOYEES.EMPLOYEE_NUMBER'
,p_static_id=>'xxemployees-employee-number'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'XXEMPLOYEES'
,p_return_column_name=>'EMPLOYEE_ID'
,p_display_column_name=>'EMPLOYEE_NUMBER'
,p_default_sort_column_name=>'EMPLOYEE_NUMBER'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:sNOc-f4n10XKk2Ax7Id3GM6BYLZ8RSyDFtlpv3AdNSc'
,p_created_on=>wwv_flow_imp.dz('20261208085506Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085506Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/user_interface/lovs/xxinvoices_invoice_number
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(9183411207618693)
,p_lov_name=>'XXINVOICES.INVOICE_NUMBER'
,p_static_id=>'xxinvoices-invoice-number'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'XXINVOICES'
,p_return_column_name=>'INVOICE_ID'
,p_display_column_name=>'INVOICE_NUMBER'
,p_default_sort_column_name=>'INVOICE_NUMBER'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:b1twetgkaOdoftieXB3IyjuAOse_6lW5_k5UUEAh1Vk'
,p_created_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085510Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/user_interface/lovs/xxitems_item_code
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(9254755996618958)
,p_lov_name=>'XXITEMS.ITEM_CODE'
,p_static_id=>'xxitems-item-code'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'XXITEMS'
,p_return_column_name=>'ITEM_ID'
,p_display_column_name=>'ITEM_CODE'
,p_default_sort_column_name=>'ITEM_CODE'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:W__9Du1iY42HB1lNcRA0HC7drJueYBvjKH8a0hoERjY'
,p_created_on=>wwv_flow_imp.dz('20261208085513Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085513Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/user_interface/lovs/xxpo_lines_line_number
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(9291271350619094)
,p_lov_name=>'XXPO_LINES.LINE_NUMBER'
,p_static_id=>'xxpo-lines-line-number'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'XXPO_LINES'
,p_return_column_name=>'PO_LINE_ID'
,p_display_column_name=>'LINE_NUMBER'
,p_default_sort_column_name=>'LINE_NUMBER'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:Je7vPkQCScfmgEKJXgR9nkQfHFDRpBbE8UZJ_o4ra6w'
,p_created_on=>wwv_flow_imp.dz('20261208085514Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085514Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/user_interface/lovs/xxpurchase_order_po_number
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(9113327884618431)
,p_lov_name=>'XXPURCHASE_ORDER.PO_NUMBER'
,p_static_id=>'xxpurchase-order-po-number'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'XXPURCHASE_ORDER'
,p_return_column_name=>'PURCHASE_ORDER_ID'
,p_display_column_name=>'PO_NUMBER'
,p_default_sort_column_name=>'PO_NUMBER'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:rcUazPQPk2PLKssY4qHr_zv798LPnlTf0B3F99MZNKQ'
,p_created_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085508Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/user_interface/lovs/xxreceipts_receipt_number
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(9289986033619089)
,p_lov_name=>'XXRECEIPTS.RECEIPT_NUMBER'
,p_static_id=>'xxreceipts-receipt-number'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'XXRECEIPTS'
,p_return_column_name=>'RECEIPT_ID'
,p_display_column_name=>'RECEIPT_NUMBER'
,p_default_sort_column_name=>'RECEIPT_NUMBER'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:QWG4rhxH9GUa-mew6itMeSLH5rmSfl9zbewDo0Yj8bI'
,p_created_on=>wwv_flow_imp.dz('20261208085514Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085514Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/user_interface/lovs/xxrequisitions_requisition_number
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(9253457815618952)
,p_lov_name=>'XXREQUISITIONS.REQUISITION_NUMBER'
,p_static_id=>'xxrequisitions-requisition-number'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'XXREQUISITIONS'
,p_return_column_name=>'REQUISITION_ID'
,p_display_column_name=>'REQUISITION_NUMBER'
,p_default_sort_column_name=>'REQUISITION_NUMBER'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:YQ-bzZ6JjuPcGd1fZncv2_bM_a6imh6VT5Ilo5wqjR0'
,p_created_on=>wwv_flow_imp.dz('20261208085513Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085513Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/user_interface/lovs/xxsupplier_sites_site_code
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(9093102790618356)
,p_lov_name=>'XXSUPPLIER_SITES.SITE_CODE'
,p_static_id=>'xxsupplier-sites-site-code'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'XXSUPPLIER_SITES'
,p_return_column_name=>'SUPPLIER_SITE_ID'
,p_display_column_name=>'SITE_CODE'
,p_default_sort_column_name=>'SITE_CODE'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:u0qRF700fbaiuDQHkHvmAr9xpkiKHgg6oWitQyrRBaE'
,p_created_on=>wwv_flow_imp.dz('20261208085507Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085507Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/user_interface/lovs/xxsuppliers_supplier_number
begin
wwv_flow_imp_shared.create_list_of_values(
 p_id=>wwv_flow_imp.id(9091818982618351)
,p_lov_name=>'XXSUPPLIERS.SUPPLIER_NUMBER'
,p_static_id=>'xxsuppliers-supplier-number'
,p_source_type=>'TABLE'
,p_location=>'LOCAL'
,p_query_table=>'XXSUPPLIERS'
,p_return_column_name=>'SUPPLIER_ID'
,p_display_column_name=>'SUPPLIER_NUMBER'
,p_default_sort_column_name=>'SUPPLIER_NUMBER'
,p_default_sort_direction=>'ASC'
,p_version_scn=>'SH256:f5rouT-qazHwdYcSMo6biCMbD4-uSiwmfU28xWf5-PA'
,p_created_on=>wwv_flow_imp.dz('20261208085507Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085507Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_groups
begin
wwv_flow_imp_page.create_page_group(
 p_id=>wwv_flow_imp.id(9037065284617683)
,p_group_name=>'Administration'
,p_static_id=>'administration'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbs/breadcrumb
begin
wwv_flow_imp_shared.create_menu(
 p_id=>wwv_flow_imp.id(9031801066617548)
,p_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208090419Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9473753529673581)
,p_short_name=>'3-Way Match'
,p_static_id=>'3-way-match'
,p_link=>'f?p=&APP_ID.:18:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>18
,p_created_on=>wwv_flow_imp.dz('20261208090419Z')
,p_updated_on=>wwv_flow_imp.dz('20261208090419Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9211605508618799)
,p_short_name=>'Approval History'
,p_static_id=>'approval-history'
,p_link=>'f?p=&APP_ID.:9:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>9
,p_created_on=>wwv_flow_imp.dz('20261208085511Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085511Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9225583306618849)
,p_short_name=>'Audit History'
,p_static_id=>'audit-history'
,p_link=>'f?p=&APP_ID.:10:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>10
,p_created_on=>wwv_flow_imp.dz('20261208085512Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085512Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9333374294619252)
,p_short_name=>'Departments'
,p_static_id=>'departments'
,p_link=>'f?p=&APP_ID.:16:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>16
,p_created_on=>wwv_flow_imp.dz('20261208085516Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085516Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9352567261619321)
,p_short_name=>'Employees'
,p_static_id=>'employees'
,p_link=>'f?p=&APP_ID.:17:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>17
,p_created_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9032038371617552)
,p_short_name=>'Home'
,p_static_id=>'home'
,p_link=>'f?p=&APP_ID.:1:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>1
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085459Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9319396052619202)
,p_short_name=>'Invoice Lines'
,p_static_id=>'invoice-lines'
,p_link=>'f?p=&APP_ID.:15:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>15
,p_created_on=>wwv_flow_imp.dz('20261208085516Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085516Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9144534127618545)
,p_short_name=>'Invoices'
,p_static_id=>'invoices'
,p_link=>'f?p=&APP_ID.:5:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>5
,p_created_on=>wwv_flow_imp.dz('20261208085509Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085509Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9177462728618670)
,p_short_name=>'Items'
,p_static_id=>'items'
,p_link=>'f?p=&APP_ID.:7:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>7
,p_created_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085510Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9196658344618742)
,p_short_name=>'Payments'
,p_static_id=>'payments'
,p_link=>'f?p=&APP_ID.:8:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>8
,p_created_on=>wwv_flow_imp.dz('20261208085511Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085511Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9284982006619069)
,p_short_name=>'PO Lines'
,p_static_id=>'po-lines'
,p_link=>'f?p=&APP_ID.:13:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>13
,p_created_on=>wwv_flow_imp.dz('20261208085514Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085514Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9107370989618408)
,p_short_name=>'Purchase Orders'
,p_static_id=>'purchase-orders'
,p_link=>'f?p=&APP_ID.:3:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>3
,p_created_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085508Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9301401961619131)
,p_short_name=>'Receipt Lines'
,p_static_id=>'receipt-lines'
,p_link=>'f?p=&APP_ID.:14:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>14
,p_created_on=>wwv_flow_imp.dz('20261208085515Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085515Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9124655937618470)
,p_short_name=>'Receipts'
,p_static_id=>'receipts'
,p_link=>'f?p=&APP_ID.:4:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>4
,p_created_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085508Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9266033601618999)
,p_short_name=>'Requisition Lines'
,p_static_id=>'requisition-lines'
,p_link=>'f?p=&APP_ID.:12:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>12
,p_created_on=>wwv_flow_imp.dz('20261208085513Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085513Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9085876173618323)
,p_short_name=>'Requisitions'
,p_static_id=>'requisitions'
,p_link=>'f?p=&APP_ID.:2:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>2
,p_created_on=>wwv_flow_imp.dz('20261208085507Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085507Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9248466808618932)
,p_short_name=>'Supplier Sites'
,p_static_id=>'supplier-sites'
,p_link=>'f?p=&APP_ID.:11:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>11
,p_created_on=>wwv_flow_imp.dz('20261208085513Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085513Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_menu_option(
 p_id=>wwv_flow_imp.id(9160457938618607)
,p_short_name=>'Suppliers'
,p_static_id=>'suppliers'
,p_link=>'f?p=&APP_ID.:6:&APP_SESSION.::&DEBUG.:::'
,p_page_id=>6
,p_created_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085510Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/navigation/breadcrumbentry
begin
null;
end;
/
prompt --application/shared_components/user_interface/themes
begin
wwv_flow_imp_shared.create_theme(
 p_id=>wwv_flow_imp.id(9032702313617569)
,p_theme_id=>42
,p_static_id=>'universal-theme'
,p_theme_name=>'Universal Theme'
,p_theme_internal_name=>'UNIVERSAL_THEME'
,p_version_identifier=>'26.2'
,p_navigation_type=>'L'
,p_nav_bar_type=>'LIST'
,p_is_locked=>false
,p_current_theme_style_id=>4194319937007846
,p_default_page_template=>4075783602716660119
,p_default_dialog_template=>2103835248774687739
,p_error_template=>2104585595298951431
,p_printer_friendly_template=>4075783602716660119
,p_login_template=>2104585595298951431
,p_default_button_template=>4075790603270660137
,p_default_region_template=>4075786578761660127
,p_default_chart_template=>4075786578761660127
,p_default_form_template=>4075786578761660127
,p_default_reportr_template=>4075786578761660127
,p_default_wizard_template=>4075786578761660127
,p_default_menur_template=>2534890969069732905
,p_default_listr_template=>4075786578761660127
,p_default_irr_template=>2103954283454391425
,p_default_report_template=>2542081983073888486
,p_default_label_template=>1612549609962752680
,p_default_menu_template=>4075790987805660140
,p_default_list_template=>4075788786379660133
,p_default_top_nav_list_temp=>2530182346535839887
,p_default_side_nav_list_temp=>2471166859590295591
,p_default_nav_list_position=>'SIDE'
,p_default_dialogbtnr_template=>2129856781885180476
,p_default_dialogr_template=>4504868307683981366
,p_default_option_label=>1612549609962752680
,p_default_required_label=>1612549789555753698
,p_default_navbar_list_template=>2850970698196720012
,p_file_prefix=>nvl(wwv_flow_application_install.get_static_theme_file_prefix(42),'#APEX_FILES#themes/theme_42/26.2/')
,p_files_version=>64
,p_icon_library=>'FONTAPEX'
,p_javascript_file_urls=>wwv_flow_string.join(wwv_flow_t_varchar2(
'#APEX_FILES#libraries/apex/#MIN_DIRECTORY#widget.stickyWidget#MIN#.js?v=#APEX_VERSION#',
'#THEME_FILES#js/theme42#MIN#.js?v=#APEX_VERSION#'))
,p_css_file_urls=>'#THEME_FILES#css/Core#MIN#.css?v=#APEX_VERSION#'
,p_reference_id=>wwv_imp_util.get_subscription_id(4075791579648660165,2000,'universal-theme',8842.262)
,p_version_scn=>'SH256:_ZA2OCAT0oe8zXeYXS4pqku9eJXOHXBko77-CJUyv6E'
,p_version_scn_master=>'SH256:S3Fh7S4ZMPpy-ID1j0RgxJIrTUyM6ZXOJB4KD7haOtc'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085500Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/user_interface/theme_style
begin
null;
end;
/
prompt --application/shared_components/user_interface/theme_files
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_opt_groups
begin
null;
end;
/
prompt --application/shared_components/user_interface/template_options
begin
null;
end;
/
prompt --application/shared_components/globalization/language
begin
null;
end;
/
prompt --application/shared_components/globalization/translations
begin
null;
end;
/
prompt --application/shared_components/logic/build_options
begin
wwv_flow_imp_shared.create_build_option(
 p_id=>wwv_flow_imp.id(9031133925617531)
,p_build_option_name=>'Commented Out'
,p_static_id=>'commented-out'
,p_build_option_status=>'EXCLUDE'
,p_version_scn=>'SH256:1lQI3DW9n-0ZEGoDXUirkaB0JWCIATVWpJZCTCkODmI'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085459Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/shared_components/globalization/messages
begin
null;
end;
/
prompt --application/shared_components/globalization/dyntranslations
begin
null;
end;
/
prompt --application/shared_components/security/authentications/oracle_apex_accounts
begin
wwv_flow_imp_shared.create_authentication(
 p_id=>wwv_flow_imp.id(9031435582617541)
,p_name=>'Oracle APEX Accounts'
,p_static_id=>'oracle-apex-accounts'
,p_scheme_type=>'NATIVE_APEX_ACCOUNTS'
,p_invalid_session_type=>'LOGIN'
,p_use_secure_cookie_yn=>'N'
,p_ras_mode=>0
,p_version_scn=>'SH256:MwlwV9vQNyvTGV3nRFfTrp5n7mJ1Ugme2lUrlsOYuxw'
,p_created_on=>wwv_flow_imp.dz('20261208085459Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085459Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/user_interfaces/combined_files
begin
null;
end;
/
prompt --application/pages/page_00000
begin
wwv_flow_imp_page.create_page(
 p_id=>0
,p_name=>'Global Page'
,p_reload_on_submit=>null
,p_warn_on_unsaved_changes=>null
,p_autocomplete_on_off=>'OFF'
,p_protection_level=>'D'
,p_page_component_map=>'14'
,p_created_on=>wwv_flow_imp.dz('20261208085500Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085500Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00001
begin
wwv_flow_imp_page.create_page(
 p_id=>1
,p_name=>'Home'
,p_alias=>'HOME'
,p_step_title=>'PIM - Procure to Pay'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'13'
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9468606527619686)
,p_plug_name=>'Page Navigation'
,p_static_id=>'page-navigation'
,p_region_template_options=>'#DEFAULT#:t-Region--hideHeader js-addHiddenHeadingRoleDesc:t-Region--noUI:t-Region--scrollBody'
,p_component_template_options=>'#DEFAULT#:u-colors:t-Cards--featured t-Cards--block force-fa-lg:t-Cards--displayIcons:t-Cards--4cols:t-Cards--hideBody:t-Cards--animColorFill'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>30
,p_plug_item_display_point=>'ABOVE'
,p_list_id=>wwv_flow_imp.id(9460304960619660)
,p_plug_source_type=>'NATIVE_LIST'
,p_list_template_id=>2890197131116233323
,p_plug_query_num_rows=>15
,p_created_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9066521609617884)
,p_plug_name=>'PIM - Procure to Pay'
,p_static_id=>'pim-procure-to-pay'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>2677445476673898083
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_plug_query_num_rows=>15
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9900000000000010)
,p_plug_name=>'Dashboard'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_req NUMBER;',
'    v_po  NUMBER;',
'    v_inv NUMBER;',
'    v_exc NUMBER;',
'BEGIN',
'    SELECT COUNT(*) INTO v_req FROM xxrequisitions WHERE approval_status = ''PENDING'';',
'    SELECT COUNT(*) INTO v_po FROM xxpurchase_order po WHERE po.status IN (''APPROVED'',''OPEN'')',
'     AND EXISTS (SELECT 1 FROM xxpo_lines pol WHERE pol.purchase_order_id = po.purchase_order_id',
'                  AND pol.quantity > NVL((SELECT SUM(rl.accepted_quantity) FROM xxreceipt_lines rl',
'                                           JOIN xxreceipts r ON r.receipt_id = rl.receipt_id',
'                                          WHERE rl.po_line_id = pol.po_line_id AND r.status <> ''CANCELLED''),0));',
'    SELECT COUNT(*) INTO v_inv FROM xxinvoices WHERE status = ''OPEN'';',
'    SELECT COUNT(*) INTO v_exc FROM xxinvoices WHERE validation_status = ''EXCEPTION'';',
'',
'    htp.p(''<h2 style="margin:0 0 4px 0">Procure-to-Pay Control Tower</h2>'');',
'    htp.p(''<p style="margin:0 0 16px 0;color:#6b7280">Requisitions &rarr; Purchase Orders &rarr; Receipts &rarr; Invoices &rarr; 3-Way Match &rarr; Payments</p>'');',
'    htp.p(''<div style="display:flex;gap:14px;flex-wrap:wrap">'');',
'',
'    htp.p(''<div style="flex:1 1 180px;min-width:180px;border:1px solid #e5e7eb;border-radius:10px;padding:18px;background:#ffffff">'');',
'    htp.p(''  <div style="font-size:12px;text-transform:uppercase;letter-spacing:.04em;color:#6b7280">Open Requisitions</div>'');',
'    htp.p(''  <div style="font-size:32px;font-weight:600;color:#111827">'' || v_req || ''</div>'');',
'    htp.p(''  <div style="font-size:12px;color:#6b7280">awaiting approval</div>'');',
'    htp.p(''</div>'');',
'',
'    htp.p(''<div style="flex:1 1 180px;min-width:180px;border:1px solid #e5e7eb;border-radius:10px;padding:18px;background:#ffffff">'');',
'    htp.p(''  <div style="font-size:12px;text-transform:uppercase;letter-spacing:.04em;color:#6b7280">POs Awaiting Receipt</div>'');',
'    htp.p(''  <div style="font-size:32px;font-weight:600;color:#111827">'' || v_po || ''</div>'');',
'    htp.p(''  <div style="font-size:12px;color:#6b7280">ordered qty not fully received</div>'');',
'    htp.p(''</div>'');',
'',
'    htp.p(''<div style="flex:1 1 180px;min-width:180px;border:1px solid #e5e7eb;border-radius:10px;padding:18px;background:#ffffff">'');',
'    htp.p(''  <div style="font-size:12px;text-transform:uppercase;letter-spacing:.04em;color:#6b7280">Invoices Open</div>'');',
'    htp.p(''  <div style="font-size:32px;font-weight:600;color:#111827">'' || v_inv || ''</div>'');',
'    htp.p(''  <div style="font-size:12px;color:#6b7280">not yet approved or paid</div>'');',
'    htp.p(''</div>'');',
'',
'    htp.p(''<div style="flex:1 1 180px;min-width:180px;border:1px solid #e5e7eb;border-radius:10px;padding:18px;background:#ffffff">'');',
'    htp.p(''  <div style="font-size:12px;text-transform:uppercase;letter-spacing:.04em;color:#6b7280">Match Exceptions</div>'');',
'    htp.p(''  <div style="font-size:32px;font-weight:600;color:#b91c1c">'' || v_exc || ''</div>'');',
'    htp.p(''  <div style="font-size:12px;color:#6b7280">invoices flagged by 3-way match</div>'');',
'    htp.p(''</div>'');',
'',
'    htp.p(''</div>'');',
'END;'))
,p_plug_source_type=>'NATIVE_PLSQL'
,p_created_on=>wwv_flow_imp.dz('20261208092000Z')
,p_updated_on=>wwv_flow_imp.dz('20261208092000Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00002
begin
wwv_flow_imp_page.create_page(
 p_id=>2
,p_name=>'Requisitions'
,p_alias=>'REQUISITIONS'
,p_step_title=>'Requisitions'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>You can insert, update, and delete data directly within this interactive grid.<br>',
'  Insert a new row by clicking the Add Row button.<br>',
'  Double click into a cell, or click the <strong>Edit</strong> button to update data values, similar to editing data in a spreadsheet.</p>',
'',
'<p>Use the Row Actions menu ( <span class="fa fa-bars" aria-hidden="true"></span> ) at the top of the report to duplicate, delete, refresh or revert selected rows.<br> ',
'  Use the Row Actions menu on individual rows to also access the single row view or add a new row.</p>',
'',
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define an additi'
||'onal view of the data using the chart option.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive grid back to the default settings.</p>'))
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9085288833618318)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9031801066617548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261208085507Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085507Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9067894183618216)
,p_plug_name=>'Xxrequisitions'
,p_static_id=>'requisitions'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'XXREQUISITIONS'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261208085506Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9069611329618243)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261208085506Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9069192289618238)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261208085506Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9077976018618289)
,p_name=>'APPROVAL_STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'APPROVAL_STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Approval Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9078959771618293)
,p_name=>'APPROVED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'APPROVED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Approved By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_is_required=>false
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9072637835618263)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9079999879618296)
,p_name=>'APPROVED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'APPROVED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Approved Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9080873308618300)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Created By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>130
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9081875331618304)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>140
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9074948699618278)
,p_name=>'DESCRIPTION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DESCRIPTION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Description'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9072970247618269)
,p_name=>'REQUESTED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'REQUESTED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Requested By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9072637835618263)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9073913463618273)
,p_name=>'REQUISITION_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'REQUISITION_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Requisition Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9070672486618250)
,p_name=>'REQUISITION_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'REQUISITION_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Requisition ID'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9071653627618257)
,p_name=>'REQUISITION_NUMBER'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'REQUISITION_NUMBER'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Requisition Number'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9075954195618282)
,p_name=>'STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9076980659618285)
,p_name=>'TOTAL_AMOUNT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TOTAL_AMOUNT'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Total Amount'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>90
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9082892893618308)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Updated By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>150
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9083859176618311)
,p_name=>'UPDATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>160
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(9067912565618217)
,p_internal_uid=>9067912565618217
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085507Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(9068606480618230)
,p_interactive_grid_id=>wwv_flow_imp.id(9067912565618217)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085507Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(9068715966618232)
,p_report_id=>wwv_flow_imp.id(9068606480618230)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9070188630618248)
,p_view_id=>wwv_flow_imp.id(9068715966618232)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(9069611329618243)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9071169276618252)
,p_view_id=>wwv_flow_imp.id(9068715966618232)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(9070672486618250)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9072185524618260)
,p_view_id=>wwv_flow_imp.id(9068715966618232)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(9071653627618257)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9073440320618272)
,p_view_id=>wwv_flow_imp.id(9068715966618232)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(9072970247618269)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9074498631618276)
,p_view_id=>wwv_flow_imp.id(9068715966618232)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(9073913463618273)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9075464687618280)
,p_view_id=>wwv_flow_imp.id(9068715966618232)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(9074948699618278)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9076425693618284)
,p_view_id=>wwv_flow_imp.id(9068715966618232)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(9075954195618282)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9077434418618288)
,p_view_id=>wwv_flow_imp.id(9068715966618232)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(9076980659618285)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9078458037618292)
,p_view_id=>wwv_flow_imp.id(9068715966618232)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(9077976018618289)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9079480328618295)
,p_view_id=>wwv_flow_imp.id(9068715966618232)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(9078959771618293)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9080411905618299)
,p_view_id=>wwv_flow_imp.id(9068715966618232)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(9079999879618296)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9081359078618303)
,p_view_id=>wwv_flow_imp.id(9068715966618232)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(9080873308618300)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9082362698618306)
,p_view_id=>wwv_flow_imp.id(9068715966618232)
,p_display_seq=>12
,p_column_id=>wwv_flow_imp.id(9081875331618304)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9083311175618310)
,p_view_id=>wwv_flow_imp.id(9068715966618232)
,p_display_seq=>13
,p_column_id=>wwv_flow_imp.id(9082892893618308)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9084362486618314)
,p_view_id=>wwv_flow_imp.id(9068715966618232)
,p_display_seq=>14
,p_column_id=>wwv_flow_imp.id(9083859176618311)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9084802615618316)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(9067894183618216)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Requisitions - Save Interactive Grid Data'
,p_static_id=>'requisitions-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9084802615618316
,p_created_on=>wwv_flow_imp.dz('20261208085507Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085507Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00003
begin
wwv_flow_imp_page.create_page(
 p_id=>3
,p_name=>'Purchase Orders'
,p_alias=>'PURCHASE-ORDERS'
,p_step_title=>'Purchase Orders'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>You can insert, update, and delete data directly within this interactive grid.<br>',
'  Insert a new row by clicking the Add Row button.<br>',
'  Double click into a cell, or click the <strong>Edit</strong> button to update data values, similar to editing data in a spreadsheet.</p>',
'',
'<p>Use the Row Actions menu ( <span class="fa fa-bars" aria-hidden="true"></span> ) at the top of the report to duplicate, delete, refresh or revert selected rows.<br> ',
'  Use the Row Actions menu on individual rows to also access the single row view or add a new row.</p>',
'',
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define an additi'
||'onal view of the data using the chart option.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive grid back to the default settings.</p>'))
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261208085507Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9106729821618407)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9031801066617548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085508Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9086957159618329)
,p_plug_name=>'Xxpurchase Order'
,p_static_id=>'purchase-orders'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'XXPURCHASE_ORDER'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261208085507Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9088836572618339)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261208085507Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9088369489618337)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261208085507Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9099488689618380)
,p_name=>'APPROVAL_STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'APPROVAL_STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Approval Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9100435587618384)
,p_name=>'APPROVED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'APPROVED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Approved By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>130
,p_value_alignment=>'LEFT'
,p_is_required=>false
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9072637835618263)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9101495002618388)
,p_name=>'APPROVED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'APPROVED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Approved Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>140
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9095448342618365)
,p_name=>'BUYER_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'BUYER_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Buyer'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9072637835618263)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9102460190618391)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Created By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>150
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9103433489618395)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>160
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9096489283618368)
,p_name=>'CURRENCY_CODE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CURRENCY_CODE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Currency Code'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9094417133618361)
,p_name=>'PO_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PO_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Po Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9090801291618346)
,p_name=>'PO_NUMBER'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PO_NUMBER'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Po Number'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>250
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9089866769618343)
,p_name=>'PURCHASE_ORDER_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PURCHASE_ORDER_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Purchase Order ID'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9098482443618376)
,p_name=>'STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9092147280618352)
,p_name=>'SUPPLIER_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SUPPLIER_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Supplier'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9091818982618351)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9093491453618357)
,p_name=>'SUPPLIER_SITE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SUPPLIER_SITE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Supplier Site'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9093102790618356)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9097413566618372)
,p_name=>'TOTAL_AMOUNT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TOTAL_AMOUNT'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Total Amount'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>100
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9104464218618398)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Updated By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>170
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9105325252618402)
,p_name=>'UPDATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>180
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(9087070408618329)
,p_internal_uid=>9087070408618329
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(9087893958618334)
,p_interactive_grid_id=>wwv_flow_imp.id(9087070408618329)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(9087950372618334)
,p_report_id=>wwv_flow_imp.id(9087893958618334)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9089304401618342)
,p_view_id=>wwv_flow_imp.id(9087950372618334)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(9088836572618339)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9090312472618345)
,p_view_id=>wwv_flow_imp.id(9087950372618334)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(9089866769618343)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9091320897618349)
,p_view_id=>wwv_flow_imp.id(9087950372618334)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(9090801291618346)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9092639190618354)
,p_view_id=>wwv_flow_imp.id(9087950372618334)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(9092147280618352)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9093902148618360)
,p_view_id=>wwv_flow_imp.id(9087950372618334)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(9093491453618357)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9094947570618363)
,p_view_id=>wwv_flow_imp.id(9087950372618334)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(9094417133618361)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9095994416618367)
,p_view_id=>wwv_flow_imp.id(9087950372618334)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(9095448342618365)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9096958799618371)
,p_view_id=>wwv_flow_imp.id(9087950372618334)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(9096489283618368)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9097958280618375)
,p_view_id=>wwv_flow_imp.id(9087950372618334)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(9097413566618372)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9098921815618379)
,p_view_id=>wwv_flow_imp.id(9087950372618334)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(9098482443618376)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9099952214618383)
,p_view_id=>wwv_flow_imp.id(9087950372618334)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(9099488689618380)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9100928814618386)
,p_view_id=>wwv_flow_imp.id(9087950372618334)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(9100435587618384)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9101952124618390)
,p_view_id=>wwv_flow_imp.id(9087950372618334)
,p_display_seq=>12
,p_column_id=>wwv_flow_imp.id(9101495002618388)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9102935196618394)
,p_view_id=>wwv_flow_imp.id(9087950372618334)
,p_display_seq=>13
,p_column_id=>wwv_flow_imp.id(9102460190618391)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9103998764618397)
,p_view_id=>wwv_flow_imp.id(9087950372618334)
,p_display_seq=>14
,p_column_id=>wwv_flow_imp.id(9103433489618395)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9104823735618401)
,p_view_id=>wwv_flow_imp.id(9087950372618334)
,p_display_seq=>15
,p_column_id=>wwv_flow_imp.id(9104464218618398)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9105824014618404)
,p_view_id=>wwv_flow_imp.id(9087950372618334)
,p_display_seq=>16
,p_column_id=>wwv_flow_imp.id(9105325252618402)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9106335403618406)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(9086957159618329)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Purchase Orders - Save Interactive Grid Data'
,p_static_id=>'purchase-orders-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9106335403618406
,p_created_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085508Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00004
begin
wwv_flow_imp_page.create_page(
 p_id=>4
,p_name=>'Receipts'
,p_alias=>'RECEIPTS'
,p_step_title=>'Receipts'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>You can insert, update, and delete data directly within this interactive grid.<br>',
'  Insert a new row by clicking the Add Row button.<br>',
'  Double click into a cell, or click the <strong>Edit</strong> button to update data values, similar to editing data in a spreadsheet.</p>',
'',
'<p>Use the Row Actions menu ( <span class="fa fa-bars" aria-hidden="true"></span> ) at the top of the report to duplicate, delete, refresh or revert selected rows.<br> ',
'  Use the Row Actions menu on individual rows to also access the single row view or add a new row.</p>',
'',
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define an additi'
||'onal view of the data using the chart option.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive grid back to the default settings.</p>'))
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261208085508Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9124068284618469)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9031801066617548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085508Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9108409127618413)
,p_plug_name=>'Xxreceipts'
,p_static_id=>'receipts'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'XXRECEIPTS'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9110386161618421)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9109848967618419)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9119678377618453)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Created By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>110
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9120637667618457)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9118680098618450)
,p_name=>'DESCRIPTION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DESCRIPTION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Description'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9113640597618432)
,p_name=>'PURCHASE_ORDER_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PURCHASE_ORDER_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Purchase Order'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9113327884618431)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9115647233618439)
,p_name=>'RECEIPT_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RECEIPT_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Receipt Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9111306223618424)
,p_name=>'RECEIPT_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RECEIPT_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Receipt ID'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9112316268618427)
,p_name=>'RECEIPT_NUMBER'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RECEIPT_NUMBER'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Receipt Number'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9116620033618442)
,p_name=>'RECEIVED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RECEIVED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Received By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9072637835618263)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9117694751618446)
,p_name=>'STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9114637778618435)
,p_name=>'SUPPLIER_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SUPPLIER_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Supplier'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9091818982618351)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9121689517618460)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Updated By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>130
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9122696396618463)
,p_name=>'UPDATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>140
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(9108528457618414)
,p_internal_uid=>9108528457618414
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(9109341199618417)
,p_interactive_grid_id=>wwv_flow_imp.id(9108528457618414)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(9109468897618417)
,p_report_id=>wwv_flow_imp.id(9109341199618417)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9110829886618423)
,p_view_id=>wwv_flow_imp.id(9109468897618417)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(9110386161618421)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9111899459618426)
,p_view_id=>wwv_flow_imp.id(9109468897618417)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(9111306223618424)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9112898758618429)
,p_view_id=>wwv_flow_imp.id(9109468897618417)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(9112316268618427)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9114154504618434)
,p_view_id=>wwv_flow_imp.id(9109468897618417)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(9113640597618432)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9115184876618438)
,p_view_id=>wwv_flow_imp.id(9109468897618417)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(9114637778618435)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9116188547618441)
,p_view_id=>wwv_flow_imp.id(9109468897618417)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(9115647233618439)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9117106112618445)
,p_view_id=>wwv_flow_imp.id(9109468897618417)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(9116620033618442)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9118148448618448)
,p_view_id=>wwv_flow_imp.id(9109468897618417)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(9117694751618446)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9119172814618452)
,p_view_id=>wwv_flow_imp.id(9109468897618417)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(9118680098618450)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9120144455618455)
,p_view_id=>wwv_flow_imp.id(9109468897618417)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(9119678377618453)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9121178013618459)
,p_view_id=>wwv_flow_imp.id(9109468897618417)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(9120637667618457)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9122189985618462)
,p_view_id=>wwv_flow_imp.id(9109468897618417)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(9121689517618460)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9123174417618466)
,p_view_id=>wwv_flow_imp.id(9109468897618417)
,p_display_seq=>12
,p_column_id=>wwv_flow_imp.id(9122696396618463)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9123604494618468)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(9108409127618413)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Receipts - Save Interactive Grid Data'
,p_static_id=>'receipts-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9123604494618468
,p_created_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085508Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00005
begin
wwv_flow_imp_page.create_page(
 p_id=>5
,p_name=>'Invoices'
,p_alias=>'INVOICES'
,p_step_title=>'Invoices'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>You can insert, update, and delete data directly within this interactive grid.<br>',
'  Insert a new row by clicking the Add Row button.<br>',
'  Double click into a cell, or click the <strong>Edit</strong> button to update data values, similar to editing data in a spreadsheet.</p>',
'',
'<p>Use the Row Actions menu ( <span class="fa fa-bars" aria-hidden="true"></span> ) at the top of the report to duplicate, delete, refresh or revert selected rows.<br> ',
'  Use the Row Actions menu on individual rows to also access the single row view or add a new row.</p>',
'',
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define an additi'
||'onal view of the data using the chart option.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive grid back to the default settings.</p>'))
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261208085508Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9143983591618543)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9031801066617548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261208085509Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085509Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9125723658618475)
,p_plug_name=>'Xxinvoices'
,p_static_id=>'invoices'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'XXINVOICES'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9127643315618483)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9127153010618481)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261208085508Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9139580454618526)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Created By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>140
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9140580332618530)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>150
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9134574402618508)
,p_name=>'CURRENCY_CODE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CURRENCY_CODE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Currency Code'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9138585330618522)
,p_name=>'DUE_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DUE_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Due Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>130
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9135559930618511)
,p_name=>'INVOICE_AMOUNT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INVOICE_AMOUNT'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Invoice Amount'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>100
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9132538564618501)
,p_name=>'INVOICE_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INVOICE_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Invoice Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9128699347618486)
,p_name=>'INVOICE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INVOICE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Invoice ID'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9129610467618489)
,p_name=>'INVOICE_NUMBER'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INVOICE_NUMBER'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Invoice Number'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9133533696618504)
,p_name=>'INVOICE_TYPE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INVOICE_TYPE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Invoice Type'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>30
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9136506467618515)
,p_name=>'STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9130699593618493)
,p_name=>'SUPPLIER_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SUPPLIER_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Supplier'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9091818982618351)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9131600004618497)
,p_name=>'SUPPLIER_SITE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SUPPLIER_SITE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Supplier Site'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9093102790618356)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9141567999618534)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Updated By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>160
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9142581461618538)
,p_name=>'UPDATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>170
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9137533509618518)
,p_name=>'VALIDATION_STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'VALIDATION_STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Validation Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(9125843587618476)
,p_internal_uid=>9125843587618476
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085509Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(9126697928618479)
,p_interactive_grid_id=>wwv_flow_imp.id(9125843587618476)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085509Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(9126712071618479)
,p_report_id=>wwv_flow_imp.id(9126697928618479)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9128145224618485)
,p_view_id=>wwv_flow_imp.id(9126712071618479)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(9127643315618483)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9129150664618488)
,p_view_id=>wwv_flow_imp.id(9126712071618479)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(9128699347618486)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9130160827618492)
,p_view_id=>wwv_flow_imp.id(9126712071618479)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(9129610467618489)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9131177489618496)
,p_view_id=>wwv_flow_imp.id(9126712071618479)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(9130699593618493)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9132137024618499)
,p_view_id=>wwv_flow_imp.id(9126712071618479)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(9131600004618497)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9133048493618503)
,p_view_id=>wwv_flow_imp.id(9126712071618479)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(9132538564618501)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9134060357618507)
,p_view_id=>wwv_flow_imp.id(9126712071618479)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(9133533696618504)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9135038729618510)
,p_view_id=>wwv_flow_imp.id(9126712071618479)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(9134574402618508)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9136050250618514)
,p_view_id=>wwv_flow_imp.id(9126712071618479)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(9135559930618511)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9137087748618517)
,p_view_id=>wwv_flow_imp.id(9126712071618479)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(9136506467618515)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9138072967618521)
,p_view_id=>wwv_flow_imp.id(9126712071618479)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(9137533509618518)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9139000652618525)
,p_view_id=>wwv_flow_imp.id(9126712071618479)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(9138585330618522)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9140035543618529)
,p_view_id=>wwv_flow_imp.id(9126712071618479)
,p_display_seq=>12
,p_column_id=>wwv_flow_imp.id(9139580454618526)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9141033495618533)
,p_view_id=>wwv_flow_imp.id(9126712071618479)
,p_display_seq=>13
,p_column_id=>wwv_flow_imp.id(9140580332618530)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9142091583618537)
,p_view_id=>wwv_flow_imp.id(9126712071618479)
,p_display_seq=>14
,p_column_id=>wwv_flow_imp.id(9141567999618534)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9143093689618541)
,p_view_id=>wwv_flow_imp.id(9126712071618479)
,p_display_seq=>15
,p_column_id=>wwv_flow_imp.id(9142581461618538)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9143571651618542)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(9125723658618475)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Invoices - Save Interactive Grid Data'
,p_static_id=>'invoices-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9143571651618542
,p_created_on=>wwv_flow_imp.dz('20261208085509Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085509Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00006
begin
wwv_flow_imp_page.create_page(
 p_id=>6
,p_name=>'Suppliers'
,p_alias=>'SUPPLIERS'
,p_step_title=>'Suppliers'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>You can insert, update, and delete data directly within this interactive grid.<br>',
'  Insert a new row by clicking the Add Row button.<br>',
'  Double click into a cell, or click the <strong>Edit</strong> button to update data values, similar to editing data in a spreadsheet.</p>',
'',
'<p>Use the Row Actions menu ( <span class="fa fa-bars" aria-hidden="true"></span> ) at the top of the report to duplicate, delete, refresh or revert selected rows.<br> ',
'  Use the Row Actions menu on individual rows to also access the single row view or add a new row.</p>',
'',
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define an additi'
||'onal view of the data using the chart option.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive grid back to the default settings.</p>'))
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261208085509Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9159879941618606)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9031801066617548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085510Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9145643578618550)
,p_plug_name=>'Xxsuppliers'
,p_static_id=>'suppliers'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'XXSUPPLIERS'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261208085509Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9147545694618557)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261208085509Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9147047541618555)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261208085509Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9155574333618588)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Created By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>100
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9156531169618592)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9152524452618576)
,p_name=>'EMAIL'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'EMAIL'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Email'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>200
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9153567178618580)
,p_name=>'PHONE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PHONE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Phone'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9154568707618584)
,p_name=>'STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9148521500618560)
,p_name=>'SUPPLIER_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SUPPLIER_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Supplier ID'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9150511084618568)
,p_name=>'SUPPLIER_NAME'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SUPPLIER_NAME'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Supplier Name'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>250
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9149570082618564)
,p_name=>'SUPPLIER_NUMBER'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SUPPLIER_NUMBER'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Supplier Number'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9151507898618572)
,p_name=>'TAX_REGISTRATION_NUMBER'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TAX_REGISTRATION_NUMBER'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Tax Registration Number'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>250
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9157556423618596)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Updated By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>120
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9158498396618600)
,p_name=>'UPDATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>130
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(9145792246618550)
,p_internal_uid=>9145792246618550
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(9146546613618554)
,p_interactive_grid_id=>wwv_flow_imp.id(9145792246618550)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(9146694059618554)
,p_report_id=>wwv_flow_imp.id(9146546613618554)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9148035457618559)
,p_view_id=>wwv_flow_imp.id(9146694059618554)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(9147545694618557)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9149011089618563)
,p_view_id=>wwv_flow_imp.id(9146694059618554)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(9148521500618560)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9150035094618567)
,p_view_id=>wwv_flow_imp.id(9146694059618554)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(9149570082618564)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9151006673618571)
,p_view_id=>wwv_flow_imp.id(9146694059618554)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(9150511084618568)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9152059855618575)
,p_view_id=>wwv_flow_imp.id(9146694059618554)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(9151507898618572)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9153010899618579)
,p_view_id=>wwv_flow_imp.id(9146694059618554)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(9152524452618576)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9154037890618583)
,p_view_id=>wwv_flow_imp.id(9146694059618554)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(9153567178618580)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9155097019618587)
,p_view_id=>wwv_flow_imp.id(9146694059618554)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(9154568707618584)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9156027018618591)
,p_view_id=>wwv_flow_imp.id(9146694059618554)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(9155574333618588)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9157082805618595)
,p_view_id=>wwv_flow_imp.id(9146694059618554)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(9156531169618592)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9158032536618599)
,p_view_id=>wwv_flow_imp.id(9146694059618554)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(9157556423618596)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9158939030618603)
,p_view_id=>wwv_flow_imp.id(9146694059618554)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(9158498396618600)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9159459893618605)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(9145643578618550)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Suppliers - Save Interactive Grid Data'
,p_static_id=>'suppliers-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9159459893618605
,p_created_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085510Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00007
begin
wwv_flow_imp_page.create_page(
 p_id=>7
,p_name=>'Items'
,p_alias=>'ITEMS'
,p_step_title=>'Items'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>You can insert, update, and delete data directly within this interactive grid.<br>',
'  Insert a new row by clicking the Add Row button.<br>',
'  Double click into a cell, or click the <strong>Edit</strong> button to update data values, similar to editing data in a spreadsheet.</p>',
'',
'<p>Use the Row Actions menu ( <span class="fa fa-bars" aria-hidden="true"></span> ) at the top of the report to duplicate, delete, refresh or revert selected rows.<br> ',
'  Use the Row Actions menu on individual rows to also access the single row view or add a new row.</p>',
'',
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define an additi'
||'onal view of the data using the chart option.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive grid back to the default settings.</p>'))
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261208085510Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9176852082618668)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9031801066617548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085510Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9161552246618613)
,p_plug_name=>'Xxitems'
,p_static_id=>'items'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'XXITEMS'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9163493229618621)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9162952704618619)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9172499912618653)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Created By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>110
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9173426018618657)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9167415291618636)
,p_name=>'DESCRIPTION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DESCRIPTION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Description'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9168488375618639)
,p_name=>'ITEM_CATEGORY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ITEM_CATEGORY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Item Category'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>30
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9165475963618628)
,p_name=>'ITEM_CODE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ITEM_CODE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Item Code'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9164405576618625)
,p_name=>'ITEM_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ITEM_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Item ID'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9166440102618632)
,p_name=>'ITEM_NAME'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ITEM_NAME'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Item Name'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>100
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9170491926618646)
,p_name=>'STANDARD_PRICE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'STANDARD_PRICE'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Standard Price'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>90
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9171493152618650)
,p_name=>'STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9169479246618643)
,p_name=>'UNIT_OF_MEASURE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UNIT_OF_MEASURE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Unit of Measure'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9174452510618660)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Updated By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>130
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9175479762618664)
,p_name=>'UPDATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>140
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(9161625059618613)
,p_internal_uid=>9161625059618613
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(9162421918618617)
,p_interactive_grid_id=>wwv_flow_imp.id(9161625059618613)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(9162579878618617)
,p_report_id=>wwv_flow_imp.id(9162421918618617)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9163976132618623)
,p_view_id=>wwv_flow_imp.id(9162579878618617)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(9163493229618621)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9164902321618627)
,p_view_id=>wwv_flow_imp.id(9162579878618617)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(9164405576618625)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9165963856618631)
,p_view_id=>wwv_flow_imp.id(9162579878618617)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(9165475963618628)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9166905203618635)
,p_view_id=>wwv_flow_imp.id(9162579878618617)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(9166440102618632)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9167914795618638)
,p_view_id=>wwv_flow_imp.id(9162579878618617)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(9167415291618636)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9168986353618642)
,p_view_id=>wwv_flow_imp.id(9162579878618617)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(9168488375618639)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9169961248618645)
,p_view_id=>wwv_flow_imp.id(9162579878618617)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(9169479246618643)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9170941277618649)
,p_view_id=>wwv_flow_imp.id(9162579878618617)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(9170491926618646)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9171966949618652)
,p_view_id=>wwv_flow_imp.id(9162579878618617)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(9171493152618650)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9172987646618655)
,p_view_id=>wwv_flow_imp.id(9162579878618617)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(9172499912618653)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9173955883618659)
,p_view_id=>wwv_flow_imp.id(9162579878618617)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(9173426018618657)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9174912699618662)
,p_view_id=>wwv_flow_imp.id(9162579878618617)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(9174452510618660)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9175917384618666)
,p_view_id=>wwv_flow_imp.id(9162579878618617)
,p_display_seq=>12
,p_column_id=>wwv_flow_imp.id(9175479762618664)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9176402798618667)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(9161552246618613)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Items - Save Interactive Grid Data'
,p_static_id=>'items-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9176402798618667
,p_created_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085510Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00008
begin
wwv_flow_imp_page.create_page(
 p_id=>8
,p_name=>'Payments'
,p_alias=>'PAYMENTS'
,p_step_title=>'Payments'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>You can insert, update, and delete data directly within this interactive grid.<br>',
'  Insert a new row by clicking the Add Row button.<br>',
'  Double click into a cell, or click the <strong>Edit</strong> button to update data values, similar to editing data in a spreadsheet.</p>',
'',
'<p>Use the Row Actions menu ( <span class="fa fa-bars" aria-hidden="true"></span> ) at the top of the report to duplicate, delete, refresh or revert selected rows.<br> ',
'  Use the Row Actions menu on individual rows to also access the single row view or add a new row.</p>',
'',
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define an additi'
||'onal view of the data using the chart option.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive grid back to the default settings.</p>'))
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261208085510Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9196098946618740)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9031801066617548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261208085511Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085511Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9178543484618675)
,p_plug_name=>'Xxpayments'
,p_static_id=>'payments'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'XXPAYMENTS'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9180412473618682)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9179933973618680)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261208085510Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9191609055618723)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Created By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>130
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9192649435618727)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>140
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9188626979618712)
,p_name=>'CURRENCY_CODE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CURRENCY_CODE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Currency Code'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>30
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9183766123618694)
,p_name=>'INVOICE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INVOICE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Invoice'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9183411207618693)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9186625822618705)
,p_name=>'PAYMENT_AMOUNT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PAYMENT_AMOUNT'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Payment Amount'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>80
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9185686680618702)
,p_name=>'PAYMENT_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PAYMENT_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Payment Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9181484960618685)
,p_name=>'PAYMENT_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PAYMENT_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Payment ID'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9187689077618709)
,p_name=>'PAYMENT_METHOD'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PAYMENT_METHOD'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Payment Method'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>100
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9182484469618689)
,p_name=>'PAYMENT_NUMBER'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PAYMENT_NUMBER'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Payment Number'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9190690749618720)
,p_name=>'REFERENCE_NUMBER'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'REFERENCE_NUMBER'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Reference Number'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9189622997618716)
,p_name=>'STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9184720381618698)
,p_name=>'SUPPLIER_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SUPPLIER_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Supplier'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9091818982618351)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9193650449618732)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Updated By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>150
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9194631620618735)
,p_name=>'UPDATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>160
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(9178629493618675)
,p_internal_uid=>9178629493618675
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085511Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(9179454997618678)
,p_interactive_grid_id=>wwv_flow_imp.id(9178629493618675)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085511Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(9179503934618678)
,p_report_id=>wwv_flow_imp.id(9179454997618678)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9180992012618684)
,p_view_id=>wwv_flow_imp.id(9179503934618678)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(9180412473618682)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9181992469618688)
,p_view_id=>wwv_flow_imp.id(9179503934618678)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(9181484960618685)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9182954389618692)
,p_view_id=>wwv_flow_imp.id(9179503934618678)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(9182484469618689)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9184248454618697)
,p_view_id=>wwv_flow_imp.id(9179503934618678)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(9183766123618694)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9185158517618700)
,p_view_id=>wwv_flow_imp.id(9179503934618678)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(9184720381618698)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9186122433618704)
,p_view_id=>wwv_flow_imp.id(9179503934618678)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(9185686680618702)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9187143177618708)
,p_view_id=>wwv_flow_imp.id(9179503934618678)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(9186625822618705)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9188161695618711)
,p_view_id=>wwv_flow_imp.id(9179503934618678)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(9187689077618709)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9189187853618715)
,p_view_id=>wwv_flow_imp.id(9179503934618678)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(9188626979618712)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9190133220618718)
,p_view_id=>wwv_flow_imp.id(9179503934618678)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(9189622997618716)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9191136592618722)
,p_view_id=>wwv_flow_imp.id(9179503934618678)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(9190690749618720)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9192164095618726)
,p_view_id=>wwv_flow_imp.id(9179503934618678)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(9191609055618723)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9193116382618730)
,p_view_id=>wwv_flow_imp.id(9179503934618678)
,p_display_seq=>12
,p_column_id=>wwv_flow_imp.id(9192649435618727)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9194114688618734)
,p_view_id=>wwv_flow_imp.id(9179503934618678)
,p_display_seq=>13
,p_column_id=>wwv_flow_imp.id(9193650449618732)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9195124719618738)
,p_view_id=>wwv_flow_imp.id(9179503934618678)
,p_display_seq=>14
,p_column_id=>wwv_flow_imp.id(9194631620618735)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9195672537618739)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(9178543484618675)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Payments - Save Interactive Grid Data'
,p_static_id=>'payments-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9195672537618739
,p_created_on=>wwv_flow_imp.dz('20261208085511Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085511Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00009
begin
wwv_flow_imp_page.create_page(
 p_id=>9
,p_name=>'Approval History'
,p_alias=>'APPROVAL-HISTORY'
,p_step_title=>'Approval History'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>You can insert, update, and delete data directly within this interactive grid.<br>',
'  Insert a new row by clicking the Add Row button.<br>',
'  Double click into a cell, or click the <strong>Edit</strong> button to update data values, similar to editing data in a spreadsheet.</p>',
'',
'<p>Use the Row Actions menu ( <span class="fa fa-bars" aria-hidden="true"></span> ) at the top of the report to duplicate, delete, refresh or revert selected rows.<br> ',
'  Use the Row Actions menu on individual rows to also access the single row view or add a new row.</p>',
'',
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define an additi'
||'onal view of the data using the chart option.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive grid back to the default settings.</p>'))
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261208085511Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9197700059618747)
,p_plug_name=>'Xxapproval Histories'
,p_static_id=>'approval-history'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'XXAPPROVAL_HISTORY'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261208085511Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9199620014618756)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261208085511Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9199129596618753)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261208085511Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9206604355618782)
,p_name=>'APPROVAL_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'APPROVAL_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Approval Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9200692187618759)
,p_name=>'APPROVAL_HISTORY_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'APPROVAL_HISTORY_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Approval History ID'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9203666041618770)
,p_name=>'APPROVAL_LEVEL'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'APPROVAL_LEVEL'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Approval Level'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>60
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9205602284618778)
,p_name=>'APPROVAL_STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'APPROVAL_STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Approval Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9204671056618774)
,p_name=>'APPROVER_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'APPROVER_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Approver'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9072637835618263)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9207632149618785)
,p_name=>'COMMENTS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'COMMENTS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Comments'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9208679063618789)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Created By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>110
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9209601215618792)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9202653773618767)
,p_name=>'TRANSACTION_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TRANSACTION_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Transaction ID'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>50
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9201692166618763)
,p_name=>'TRANSACTION_TYPE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TRANSACTION_TYPE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Transaction Type'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>30
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(9197852400618748)
,p_internal_uid=>9197852400618748
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085511Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(9198686249618752)
,p_interactive_grid_id=>wwv_flow_imp.id(9197852400618748)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085511Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(9198740949618752)
,p_report_id=>wwv_flow_imp.id(9198686249618752)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9200122368618758)
,p_view_id=>wwv_flow_imp.id(9198740949618752)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(9199620014618756)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9201189551618761)
,p_view_id=>wwv_flow_imp.id(9198740949618752)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(9200692187618759)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9202134706618765)
,p_view_id=>wwv_flow_imp.id(9198740949618752)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(9201692166618763)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9203117569618769)
,p_view_id=>wwv_flow_imp.id(9198740949618752)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(9202653773618767)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9204186389618773)
,p_view_id=>wwv_flow_imp.id(9198740949618752)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(9203666041618770)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9205123400618776)
,p_view_id=>wwv_flow_imp.id(9198740949618752)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(9204671056618774)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9206163306618780)
,p_view_id=>wwv_flow_imp.id(9198740949618752)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(9205602284618778)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9207169690618784)
,p_view_id=>wwv_flow_imp.id(9198740949618752)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(9206604355618782)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9208100046618788)
,p_view_id=>wwv_flow_imp.id(9198740949618752)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(9207632149618785)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9209108995618791)
,p_view_id=>wwv_flow_imp.id(9198740949618752)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(9208679063618789)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9210155129618795)
,p_view_id=>wwv_flow_imp.id(9198740949618752)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(9209601215618792)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9211003865618797)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9031801066617548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261208085511Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085511Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9210670794618796)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(9197700059618747)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Approval History - Save Interactive Grid Data'
,p_static_id=>'approval-history-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9210670794618796
,p_created_on=>wwv_flow_imp.dz('20261208085511Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085511Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00010
begin
wwv_flow_imp_page.create_page(
 p_id=>10
,p_name=>'Audit History'
,p_alias=>'AUDIT-HISTORY'
,p_step_title=>'Audit History'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>You can insert, update, and delete data directly within this interactive grid.<br>',
'  Insert a new row by clicking the Add Row button.<br>',
'  Double click into a cell, or click the <strong>Edit</strong> button to update data values, similar to editing data in a spreadsheet.</p>',
'',
'<p>Use the Row Actions menu ( <span class="fa fa-bars" aria-hidden="true"></span> ) at the top of the report to duplicate, delete, refresh or revert selected rows.<br> ',
'  Use the Row Actions menu on individual rows to also access the single row view or add a new row.</p>',
'',
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define an additi'
||'onal view of the data using the chart option.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive grid back to the default settings.</p>'))
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261208085512Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9212603391618803)
,p_plug_name=>'Xxaudit Histories'
,p_static_id=>'audit-history'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'XXAUDIT_HISTORY'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261208085512Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9218588357618824)
,p_name=>'ACTION_TYPE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ACTION_TYPE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Action Type'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9214563668618811)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261208085512Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9214089332618809)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261208085512Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9215596203618814)
,p_name=>'AUDIT_HISTORY_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'AUDIT_HISTORY_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Audit History ID'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085518Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9221544626618835)
,p_name=>'CHANGED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CHANGED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Changed By'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9072637835618263)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9222510245618839)
,p_name=>'CHANGED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CHANGED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Changed Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9223507014618842)
,p_name=>'CHANGE_REASON'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CHANGE_REASON'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Change Reason'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9220540093618831)
,p_name=>'NEW_VALUE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'NEW_VALUE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'New Value'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>4000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9219555821618827)
,p_name=>'OLD_VALUE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'OLD_VALUE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Old Value'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>4000
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9217545163618821)
,p_name=>'RECORD_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RECORD_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Record ID'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>50
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9216570677618817)
,p_name=>'TABLE_NAME'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TABLE_NAME'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Table Name'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>128
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(9212724671618804)
,p_internal_uid=>9212724671618804
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085512Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(9213552367618807)
,p_interactive_grid_id=>wwv_flow_imp.id(9212724671618804)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085512Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(9213636416618807)
,p_report_id=>wwv_flow_imp.id(9213552367618807)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9215014795618813)
,p_view_id=>wwv_flow_imp.id(9213636416618807)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(9214563668618811)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9216033657618816)
,p_view_id=>wwv_flow_imp.id(9213636416618807)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(9215596203618814)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9217098920618820)
,p_view_id=>wwv_flow_imp.id(9213636416618807)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(9216570677618817)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9218071272618823)
,p_view_id=>wwv_flow_imp.id(9213636416618807)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(9217545163618821)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9219071078618826)
,p_view_id=>wwv_flow_imp.id(9213636416618807)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(9218588357618824)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9220051999618830)
,p_view_id=>wwv_flow_imp.id(9213636416618807)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(9219555821618827)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9221063363618834)
,p_view_id=>wwv_flow_imp.id(9213636416618807)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(9220540093618831)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9222090730618837)
,p_view_id=>wwv_flow_imp.id(9213636416618807)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(9221544626618835)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9223068729618841)
,p_view_id=>wwv_flow_imp.id(9213636416618807)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(9222510245618839)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9224072088618845)
,p_view_id=>wwv_flow_imp.id(9213636416618807)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(9223507014618842)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9224924527618847)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9031801066617548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261208085512Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085512Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9224579893618846)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(9212603391618803)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Audit History - Save Interactive Grid Data'
,p_static_id=>'audit-history-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9224579893618846
,p_created_on=>wwv_flow_imp.dz('20261208085512Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085512Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00011
begin
wwv_flow_imp_page.create_page(
 p_id=>11
,p_name=>'Supplier Sites'
,p_alias=>'SUPPLIER-SITES'
,p_step_title=>'Supplier Sites'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>You can insert, update, and delete data directly within this interactive grid.<br>',
'  Insert a new row by clicking the Add Row button.<br>',
'  Double click into a cell, or click the <strong>Edit</strong> button to update data values, similar to editing data in a spreadsheet.</p>',
'',
'<p>Use the Row Actions menu ( <span class="fa fa-bars" aria-hidden="true"></span> ) at the top of the report to duplicate, delete, refresh or revert selected rows.<br> ',
'  Use the Row Actions menu on individual rows to also access the single row view or add a new row.</p>',
'',
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define an additi'
||'onal view of the data using the chart option.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive grid back to the default settings.</p>'))
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261208085512Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9247800263618930)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9031801066617548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261208085513Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085513Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9226651048618854)
,p_plug_name=>'Xxsupplier Sites'
,p_static_id=>'supplier-sites'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'XXSUPPLIER_SITES'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261208085512Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9233582291618879)
,p_name=>'ADDRESS_LINE1'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ADDRESS_LINE1'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Address Line1'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>250
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9234546314618882)
,p_name=>'ADDRESS_LINE2'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ADDRESS_LINE2'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Address Line2'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>250
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9228518658618862)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261208085512Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9228018455618859)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261208085512Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9235590958618886)
,p_name=>'CITY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CITY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'City'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>100
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9241461649618908)
,p_name=>'CONTACT_EMAIL'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CONTACT_EMAIL'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Contact Email'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>150
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>200
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9239406589618901)
,p_name=>'CONTACT_NAME'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CONTACT_NAME'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Contact Name'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>130
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>200
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9240424927618904)
,p_name=>'CONTACT_PHONE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CONTACT_PHONE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Contact Phone'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>140
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9238532737618897)
,p_name=>'COUNTRY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'COUNTRY'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Country'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>200
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9243404958618915)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Created By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>170
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9244420643618919)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>180
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9237564042618893)
,p_name=>'POSTAL_CODE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'POSTAL_CODE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Postal Code'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9231563615618872)
,p_name=>'SITE_CODE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SITE_CODE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Site Code'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9232533601618875)
,p_name=>'SITE_NAME'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SITE_NAME'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Site Name'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>200
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9236502970618889)
,p_name=>'STATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'STATE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'State'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>100
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9242441208618912)
,p_name=>'STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>160
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9230584422618868)
,p_name=>'SUPPLIER_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SUPPLIER_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Supplier'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9091818982618351)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9229559301618865)
,p_name=>'SUPPLIER_SITE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SUPPLIER_SITE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Supplier Site ID'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9245464976618922)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Updated By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>190
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9246463276618926)
,p_name=>'UPDATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>200
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(9226785931618854)
,p_internal_uid=>9226785931618854
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085513Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(9227521928618858)
,p_interactive_grid_id=>wwv_flow_imp.id(9226785931618854)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085513Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(9227650038618858)
,p_report_id=>wwv_flow_imp.id(9227521928618858)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9229082021618864)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(9228518658618862)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9230015438618867)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(9229559301618865)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9231002848618870)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(9230584422618868)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9232021441618874)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(9231563615618872)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9233066242618877)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(9232533601618875)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9234072244618881)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(9233582291618879)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9235037716618885)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(9234546314618882)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9236066602618888)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(9235590958618886)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9237041557618892)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(9236502970618889)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9238060744618896)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(9237564042618893)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9239008620618900)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(9238532737618897)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9239985381618903)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(9239406589618901)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9240970619618907)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>12
,p_column_id=>wwv_flow_imp.id(9240424927618904)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9241997872618910)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>13
,p_column_id=>wwv_flow_imp.id(9241461649618908)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9242914975618914)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>14
,p_column_id=>wwv_flow_imp.id(9242441208618912)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9243984885618917)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>15
,p_column_id=>wwv_flow_imp.id(9243404958618915)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9244933504618921)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>16
,p_column_id=>wwv_flow_imp.id(9244420643618919)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9245957546618925)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>17
,p_column_id=>wwv_flow_imp.id(9245464976618922)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9246992615618928)
,p_view_id=>wwv_flow_imp.id(9227650038618858)
,p_display_seq=>18
,p_column_id=>wwv_flow_imp.id(9246463276618926)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9247449246618929)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(9226651048618854)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Supplier Sites - Save Interactive Grid Data'
,p_static_id=>'supplier-sites-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9247449246618929
,p_created_on=>wwv_flow_imp.dz('20261208085513Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085513Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00012
begin
wwv_flow_imp_page.create_page(
 p_id=>12
,p_name=>'Requisition Lines'
,p_alias=>'REQUISITION-LINES'
,p_step_title=>'Requisition Lines'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>You can insert, update, and delete data directly within this interactive grid.<br>',
'  Insert a new row by clicking the Add Row button.<br>',
'  Double click into a cell, or click the <strong>Edit</strong> button to update data values, similar to editing data in a spreadsheet.</p>',
'',
'<p>Use the Row Actions menu ( <span class="fa fa-bars" aria-hidden="true"></span> ) at the top of the report to duplicate, delete, refresh or revert selected rows.<br> ',
'  Use the Row Actions menu on individual rows to also access the single row view or add a new row.</p>',
'',
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define an additi'
||'onal view of the data using the chart option.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive grid back to the default settings.</p>'))
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261208085513Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9265407979618998)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9031801066617548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261208085513Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085513Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9249566200618937)
,p_plug_name=>'Xxrequisition Lines'
,p_static_id=>'requisition-lines'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'XXREQUISITION_LINES'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261208085513Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9251484032618944)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261208085513Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9250995518618942)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261208085513Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9261092255618982)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Created By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>110
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9262095705618986)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9257007057618967)
,p_name=>'ESTIMATED_PRICE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ESTIMATED_PRICE'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Estimated Price'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>70
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9255047748618959)
,p_name=>'ITEM_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ITEM_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Item'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9254755996618958)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9258029597618971)
,p_name=>'NEEDED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'NEEDED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Needed Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9256081336618963)
,p_name=>'QUANTITY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'QUANTITY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Quantity'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>60
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9253799249618953)
,p_name=>'REQUISITION_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'REQUISITION_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Requisition'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9253457815618952)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9252412589618948)
,p_name=>'REQUISITION_LINE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'REQUISITION_LINE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Requisition Line ID'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9259026676618975)
,p_name=>'SHORT_DESCRIPTION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SHORT_DESCRIPTION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Short Description'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>250
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9260023071618978)
,p_name=>'STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9263099064618990)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Updated By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>130
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9264001480618993)
,p_name=>'UPDATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>140
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(9249647687618937)
,p_internal_uid=>9249647687618937
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085513Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(9250499563618941)
,p_interactive_grid_id=>wwv_flow_imp.id(9249647687618937)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085513Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(9250511815618941)
,p_report_id=>wwv_flow_imp.id(9250499563618941)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9251980596618946)
,p_view_id=>wwv_flow_imp.id(9250511815618941)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(9251484032618944)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9252914858618950)
,p_view_id=>wwv_flow_imp.id(9250511815618941)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(9252412589618948)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9254286990618956)
,p_view_id=>wwv_flow_imp.id(9250511815618941)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(9253799249618953)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9255575572618962)
,p_view_id=>wwv_flow_imp.id(9250511815618941)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(9255047748618959)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9256552317618966)
,p_view_id=>wwv_flow_imp.id(9250511815618941)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(9256081336618963)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9257571570618969)
,p_view_id=>wwv_flow_imp.id(9250511815618941)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(9257007057618967)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9258547603618973)
,p_view_id=>wwv_flow_imp.id(9250511815618941)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(9258029597618971)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9259562697618977)
,p_view_id=>wwv_flow_imp.id(9250511815618941)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(9259026676618975)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9260582198618981)
,p_view_id=>wwv_flow_imp.id(9250511815618941)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(9260023071618978)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9261510028618985)
,p_view_id=>wwv_flow_imp.id(9250511815618941)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(9261092255618982)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9262541688618988)
,p_view_id=>wwv_flow_imp.id(9250511815618941)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(9262095705618986)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9263568131618992)
,p_view_id=>wwv_flow_imp.id(9250511815618941)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(9263099064618990)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9264566761618996)
,p_view_id=>wwv_flow_imp.id(9250511815618941)
,p_display_seq=>12
,p_column_id=>wwv_flow_imp.id(9264001480618993)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9265092382618997)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(9249566200618937)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Requisition Lines - Save Interactive Grid Data'
,p_static_id=>'requisition-lines-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9265092382618997
,p_created_on=>wwv_flow_imp.dz('20261208085513Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085513Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00013
begin
wwv_flow_imp_page.create_page(
 p_id=>13
,p_name=>'PO Lines'
,p_alias=>'PO-LINES'
,p_step_title=>'PO Lines'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>You can insert, update, and delete data directly within this interactive grid.<br>',
'  Insert a new row by clicking the Add Row button.<br>',
'  Double click into a cell, or click the <strong>Edit</strong> button to update data values, similar to editing data in a spreadsheet.</p>',
'',
'<p>Use the Row Actions menu ( <span class="fa fa-bars" aria-hidden="true"></span> ) at the top of the report to duplicate, delete, refresh or revert selected rows.<br> ',
'  Use the Row Actions menu on individual rows to also access the single row view or add a new row.</p>',
'',
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define an additi'
||'onal view of the data using the chart option.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive grid back to the default settings.</p>'))
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261208085514Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9284321050619067)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9031801066617548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261208085514Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085514Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9267060446619004)
,p_plug_name=>'Xxpo Lines'
,p_static_id=>'po-lines'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'XXPO_LINES'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261208085514Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9268935659619012)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261208085514Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9268444255619010)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261208085514Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9279933934619051)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Created By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>130
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9280982420619055)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>140
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9277934454619044)
,p_name=>'DESCRIPTION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DESCRIPTION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Description'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9272967294619027)
,p_name=>'ITEM_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ITEM_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Item'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9254755996618958)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9275904532619037)
,p_name=>'LINE_AMOUNT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'LINE_AMOUNT'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Line Amount'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>90
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9271977003619023)
,p_name=>'LINE_NUMBER'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'LINE_NUMBER'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Line Number'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9276936580619041)
,p_name=>'NEEDED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'NEEDED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Needed Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9269958612619015)
,p_name=>'PO_LINE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PO_LINE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Po Line ID'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9270958643619019)
,p_name=>'PURCHASE_ORDER_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PURCHASE_ORDER_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Purchase Order'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9113327884618431)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9273981807619030)
,p_name=>'QUANTITY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'QUANTITY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Quantity'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>70
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9278908748619048)
,p_name=>'STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9274909369619034)
,p_name=>'UNIT_PRICE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UNIT_PRICE'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Unit Price'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>80
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9281972800619058)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Updated By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>150
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9282924787619062)
,p_name=>'UPDATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>160
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(9267182362619004)
,p_internal_uid=>9267182362619004
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085514Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(9267969455619008)
,p_interactive_grid_id=>wwv_flow_imp.id(9267182362619004)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085514Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(9268010521619008)
,p_report_id=>wwv_flow_imp.id(9267969455619008)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9269459890619014)
,p_view_id=>wwv_flow_imp.id(9268010521619008)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(9268935659619012)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9270480624619017)
,p_view_id=>wwv_flow_imp.id(9268010521619008)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(9269958612619015)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9271476562619021)
,p_view_id=>wwv_flow_imp.id(9268010521619008)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(9270958643619019)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9272449284619025)
,p_view_id=>wwv_flow_imp.id(9268010521619008)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(9271977003619023)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9273449498619029)
,p_view_id=>wwv_flow_imp.id(9268010521619008)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(9272967294619027)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9274455331619033)
,p_view_id=>wwv_flow_imp.id(9268010521619008)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(9273981807619030)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9275407681619036)
,p_view_id=>wwv_flow_imp.id(9268010521619008)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(9274909369619034)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9276476977619039)
,p_view_id=>wwv_flow_imp.id(9268010521619008)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(9275904532619037)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9277423904619043)
,p_view_id=>wwv_flow_imp.id(9268010521619008)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(9276936580619041)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9278477447619047)
,p_view_id=>wwv_flow_imp.id(9268010521619008)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(9277934454619044)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9279402169619050)
,p_view_id=>wwv_flow_imp.id(9268010521619008)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(9278908748619048)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9280439768619054)
,p_view_id=>wwv_flow_imp.id(9268010521619008)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(9279933934619051)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9281433367619057)
,p_view_id=>wwv_flow_imp.id(9268010521619008)
,p_display_seq=>12
,p_column_id=>wwv_flow_imp.id(9280982420619055)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9282454136619061)
,p_view_id=>wwv_flow_imp.id(9268010521619008)
,p_display_seq=>13
,p_column_id=>wwv_flow_imp.id(9281972800619058)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9283469806619064)
,p_view_id=>wwv_flow_imp.id(9268010521619008)
,p_display_seq=>14
,p_column_id=>wwv_flow_imp.id(9282924787619062)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9283912526619066)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(9267060446619004)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'PO Lines - Save Interactive Grid Data'
,p_static_id=>'po-lines-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9283912526619066
,p_created_on=>wwv_flow_imp.dz('20261208085514Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085514Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00014
begin
wwv_flow_imp_page.create_page(
 p_id=>14
,p_name=>'Receipt Lines'
,p_alias=>'RECEIPT-LINES'
,p_step_title=>'Receipt Lines'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>You can insert, update, and delete data directly within this interactive grid.<br>',
'  Insert a new row by clicking the Add Row button.<br>',
'  Double click into a cell, or click the <strong>Edit</strong> button to update data values, similar to editing data in a spreadsheet.</p>',
'',
'<p>Use the Row Actions menu ( <span class="fa fa-bars" aria-hidden="true"></span> ) at the top of the report to duplicate, delete, refresh or revert selected rows.<br> ',
'  Use the Row Actions menu on individual rows to also access the single row view or add a new row.</p>',
'',
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define an additi'
||'onal view of the data using the chart option.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive grid back to the default settings.</p>'))
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261208085514Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9300879678619130)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9031801066617548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261208085515Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085515Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9286040485619074)
,p_plug_name=>'Xxreceipt Lines'
,p_static_id=>'receipt-lines'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'XXRECEIPT_LINES'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261208085514Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9293476900619103)
,p_name=>'ACCEPTED_QUANTITY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ACCEPTED_QUANTITY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Accepted Quantity'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>70
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9287979352619082)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261208085514Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9287409064619080)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261208085514Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9296413528619113)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Created By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>100
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9297409431619117)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9291525790619096)
,p_name=>'PO_LINE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PO_LINE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Po Line'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9291271350619094)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9290215947619090)
,p_name=>'RECEIPT_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RECEIPT_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Receipt'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9289986033619089)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9288992550619085)
,p_name=>'RECEIPT_LINE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RECEIPT_LINE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Receipt Line ID'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9295468079619110)
,p_name=>'RECEIPT_STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RECEIPT_STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Receipt Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9292511027619099)
,p_name=>'RECEIVED_QUANTITY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RECEIVED_QUANTITY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Received Quantity'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>60
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9294464153619106)
,p_name=>'REJECTED_QUANTITY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'REJECTED_QUANTITY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Rejected Quantity'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>80
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990D0'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9298484744619121)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Updated By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>120
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9299420461619125)
,p_name=>'UPDATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>130
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085519Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(9286125342619074)
,p_internal_uid=>9286125342619074
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085515Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(9286931142619078)
,p_interactive_grid_id=>wwv_flow_imp.id(9286125342619074)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085515Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(9287059544619078)
,p_report_id=>wwv_flow_imp.id(9286931142619078)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9288448571619084)
,p_view_id=>wwv_flow_imp.id(9287059544619078)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(9287979352619082)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9289401664619088)
,p_view_id=>wwv_flow_imp.id(9287059544619078)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(9288992550619085)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9290779898619093)
,p_view_id=>wwv_flow_imp.id(9287059544619078)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(9290215947619090)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9292015434619098)
,p_view_id=>wwv_flow_imp.id(9287059544619078)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(9291525790619096)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9292993535619102)
,p_view_id=>wwv_flow_imp.id(9287059544619078)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(9292511027619099)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9293956862619105)
,p_view_id=>wwv_flow_imp.id(9287059544619078)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(9293476900619103)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9294987777619109)
,p_view_id=>wwv_flow_imp.id(9287059544619078)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(9294464153619106)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9295981884619112)
,p_view_id=>wwv_flow_imp.id(9287059544619078)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(9295468079619110)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9296948384619116)
,p_view_id=>wwv_flow_imp.id(9287059544619078)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(9296413528619113)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9297993697619120)
,p_view_id=>wwv_flow_imp.id(9287059544619078)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(9297409431619117)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9298925469619124)
,p_view_id=>wwv_flow_imp.id(9287059544619078)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(9298484744619121)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9299927160619127)
,p_view_id=>wwv_flow_imp.id(9287059544619078)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(9299420461619125)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9300453320619129)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(9286040485619074)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Receipt Lines - Save Interactive Grid Data'
,p_static_id=>'receipt-lines-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9300453320619129
,p_created_on=>wwv_flow_imp.dz('20261208085515Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085515Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00015
begin
wwv_flow_imp_page.create_page(
 p_id=>15
,p_name=>'Invoice Lines'
,p_alias=>'INVOICE-LINES'
,p_step_title=>'Invoice Lines'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>You can insert, update, and delete data directly within this interactive grid.<br>',
'  Insert a new row by clicking the Add Row button.<br>',
'  Double click into a cell, or click the <strong>Edit</strong> button to update data values, similar to editing data in a spreadsheet.</p>',
'',
'<p>Use the Row Actions menu ( <span class="fa fa-bars" aria-hidden="true"></span> ) at the top of the report to duplicate, delete, refresh or revert selected rows.<br> ',
'  Use the Row Actions menu on individual rows to also access the single row view or add a new row.</p>',
'',
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define an additi'
||'onal view of the data using the chart option.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive grid back to the default settings.</p>'))
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261208085515Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9318771081619200)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9031801066617548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261208085516Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085516Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9302509021619136)
,p_plug_name=>'Xxinvoice Lines'
,p_static_id=>'invoice-lines'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'XXINVOICE_LINES'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261208085515Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9304440420619144)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261208085515Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9303942097619142)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261208085515Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9314485907619183)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Created By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>120
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9315494433619187)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>130
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9313478610619179)
,p_name=>'DESCRIPTION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DESCRIPTION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Description'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9306479190619152)
,p_name=>'INVOICE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INVOICE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Invoice'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9183411207618693)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9305450914619148)
,p_name=>'INVOICE_LINE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INVOICE_LINE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Invoice Line ID'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9308452480619160)
,p_name=>'ITEM_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ITEM_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Item'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9254755996618958)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9311419144619171)
,p_name=>'LINE_AMOUNT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'LINE_AMOUNT'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Line Amount'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>90
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9307422205619156)
,p_name=>'PO_LINE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PO_LINE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Po Line'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_is_required=>true
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9291271350619094)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9309495107619164)
,p_name=>'QUANTITY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'QUANTITY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Quantity'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>70
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9312438640619175)
,p_name=>'TAX_AMOUNT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'TAX_AMOUNT'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Tax Amount'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>100
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9310476926619167)
,p_name=>'UNIT_PRICE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UNIT_PRICE'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Unit Price'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>80
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9316411668619191)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Updated By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>140
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9317486931619195)
,p_name=>'UPDATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>150
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(9302613381619137)
,p_internal_uid=>9302613381619137
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085515Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(9303473639619140)
,p_interactive_grid_id=>wwv_flow_imp.id(9302613381619137)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085515Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(9303531704619141)
,p_report_id=>wwv_flow_imp.id(9303473639619140)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9304954569619146)
,p_view_id=>wwv_flow_imp.id(9303531704619141)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(9304440420619144)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9305939735619150)
,p_view_id=>wwv_flow_imp.id(9303531704619141)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(9305450914619148)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9306956080619154)
,p_view_id=>wwv_flow_imp.id(9303531704619141)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(9306479190619152)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9307977341619158)
,p_view_id=>wwv_flow_imp.id(9303531704619141)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(9307422205619156)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9308982224619162)
,p_view_id=>wwv_flow_imp.id(9303531704619141)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(9308452480619160)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9309914474619166)
,p_view_id=>wwv_flow_imp.id(9303531704619141)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(9309495107619164)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9310941133619170)
,p_view_id=>wwv_flow_imp.id(9303531704619141)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(9310476926619167)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9311916393619174)
,p_view_id=>wwv_flow_imp.id(9303531704619141)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(9311419144619171)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9312920853619177)
,p_view_id=>wwv_flow_imp.id(9303531704619141)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(9312438640619175)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9313968993619181)
,p_view_id=>wwv_flow_imp.id(9303531704619141)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(9313478610619179)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9314931720619185)
,p_view_id=>wwv_flow_imp.id(9303531704619141)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(9314485907619183)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9315938602619190)
,p_view_id=>wwv_flow_imp.id(9303531704619141)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(9315494433619187)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9316930265619194)
,p_view_id=>wwv_flow_imp.id(9303531704619141)
,p_display_seq=>12
,p_column_id=>wwv_flow_imp.id(9316411668619191)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9317900202619198)
,p_view_id=>wwv_flow_imp.id(9303531704619141)
,p_display_seq=>13
,p_column_id=>wwv_flow_imp.id(9317486931619195)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9318445788619199)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(9302509021619136)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Invoice Lines - Save Interactive Grid Data'
,p_static_id=>'invoice-lines-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9318445788619199
,p_created_on=>wwv_flow_imp.dz('20261208085515Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085515Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00016
begin
wwv_flow_imp_page.create_page(
 p_id=>16
,p_name=>'Departments'
,p_alias=>'DEPARTMENTS'
,p_step_title=>'Departments'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>You can insert, update, and delete data directly within this interactive grid.<br>',
'  Insert a new row by clicking the Add Row button.<br>',
'  Double click into a cell, or click the <strong>Edit</strong> button to update data values, similar to editing data in a spreadsheet.</p>',
'',
'<p>Use the Row Actions menu ( <span class="fa fa-bars" aria-hidden="true"></span> ) at the top of the report to duplicate, delete, refresh or revert selected rows.<br> ',
'  Use the Row Actions menu on individual rows to also access the single row view or add a new row.</p>',
'',
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define an additi'
||'onal view of the data using the chart option.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive grid back to the default settings.</p>'))
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261208085516Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9332710597619250)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9031801066617548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261208085516Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085516Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9320440368619206)
,p_plug_name=>'Xxdepartments'
,p_static_id=>'departments'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'XXDEPARTMENTS'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261208085516Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9322349712619214)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261208085516Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9321819360619212)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261208085516Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9328392689619235)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Created By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>80
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9329391555619239)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9323350850619217)
,p_name=>'DEPARTMENT_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DEPARTMENT_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Department ID'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9324386816619220)
,p_name=>'DEPARTMENT_NAME'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DEPARTMENT_NAME'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Department Name'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9326366540619228)
,p_name=>'DESCRIPTION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DESCRIPTION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXTAREA'
,p_heading=>'Description'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'auto_height', 'N',
  'character_counter', 'N',
  'resizable', 'Y',
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>500
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9325370383619224)
,p_name=>'LOCATION'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'LOCATION'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Location'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>100
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9327322441619231)
,p_name=>'STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9330354321619242)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Updated By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>100
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9331320261619246)
,p_name=>'UPDATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(9320570936619207)
,p_internal_uid=>9320570936619207
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085516Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(9321311423619210)
,p_interactive_grid_id=>wwv_flow_imp.id(9320570936619207)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085516Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(9321463957619210)
,p_report_id=>wwv_flow_imp.id(9321311423619210)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9322862813619216)
,p_view_id=>wwv_flow_imp.id(9321463957619210)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(9322349712619214)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9323892084619219)
,p_view_id=>wwv_flow_imp.id(9321463957619210)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(9323350850619217)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9324822834619222)
,p_view_id=>wwv_flow_imp.id(9321463957619210)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(9324386816619220)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9325846825619226)
,p_view_id=>wwv_flow_imp.id(9321463957619210)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(9325370383619224)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9326825900619230)
,p_view_id=>wwv_flow_imp.id(9321463957619210)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(9326366540619228)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9327816703619234)
,p_view_id=>wwv_flow_imp.id(9321463957619210)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(9327322441619231)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9328894216619238)
,p_view_id=>wwv_flow_imp.id(9321463957619210)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(9328392689619235)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9329882292619241)
,p_view_id=>wwv_flow_imp.id(9321463957619210)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(9329391555619239)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9330884639619245)
,p_view_id=>wwv_flow_imp.id(9321463957619210)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(9330354321619242)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9331841504619248)
,p_view_id=>wwv_flow_imp.id(9321463957619210)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(9331320261619246)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9332399147619249)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(9320440368619206)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Departments - Save Interactive Grid Data'
,p_static_id=>'departments-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9332399147619249
,p_created_on=>wwv_flow_imp.dz('20261208085516Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085516Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00017
begin
wwv_flow_imp_page.create_page(
 p_id=>17
,p_name=>'Employees'
,p_alias=>'EMPLOYEES'
,p_step_title=>'Employees'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_help_text=>wwv_flow_string.join(wwv_flow_t_varchar2(
'<p>You can insert, update, and delete data directly within this interactive grid.<br>',
'  Insert a new row by clicking the Add Row button.<br>',
'  Double click into a cell, or click the <strong>Edit</strong> button to update data values, similar to editing data in a spreadsheet.</p>',
'',
'<p>Use the Row Actions menu ( <span class="fa fa-bars" aria-hidden="true"></span> ) at the top of the report to duplicate, delete, refresh or revert selected rows.<br> ',
'  Use the Row Actions menu on individual rows to also access the single row view or add a new row.</p>',
'',
'<p>To find data enter a search term into the search dialog, or click on the column headings to limit the records returned.</p>',
'',
'<p>You can perform numerous functions by clicking the <strong>Actions</strong> button. This includes selecting the columns that are displayed / hidden and their display sequence, plus numerous data and format functions.  You can also define an additi'
||'onal view of the data using the chart option.</p>',
'',
'<p>If you want to save your customizations select report, or click download to unload the data.</p>',
'',
'<p>For additional information click Help at the bottom of the Actions menu.</p> ',
'',
'<p>Click the <strong>Reset</strong> button to reset the interactive grid back to the default settings.</p>'))
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261208085516Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9351998643619320)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>20
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9031801066617548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9334475037619257)
,p_plug_name=>'Xxemployees'
,p_static_id=>'employees'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'TABLE'
,p_query_table=>'XXEMPLOYEES'
,p_include_rowid_column=>false
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261208085516Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9336346849619265)
,p_name=>'APEX$ROW_ACTION'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_ACTION'
,p_display_sequence=>20
,p_updated_on=>wwv_flow_imp.dz('20261208085516Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9335869632619262)
,p_name=>'APEX$ROW_SELECTOR'
,p_session_state_data_type=>'VARCHAR2'
,p_item_type=>'NATIVE_ROW_SELECTOR'
,p_display_sequence=>10
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'enable_multi_select', 'Y',
  'hide_control', 'N',
  'show_select_all', 'Y')).to_clob
,p_updated_on=>wwv_flow_imp.dz('20261208085516Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9347511353619305)
,p_name=>'CREATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Created By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>130
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_format_mask=>'999G999G999G999G999G999G999G999G999G990'
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9348510693619308)
,p_name=>'CREATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'CREATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Created Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>140
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9343687122619290)
,p_name=>'DEPARTMENT_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'DEPARTMENT_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_SELECT_LIST'
,p_heading=>'Department'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>90
,p_value_alignment=>'LEFT'
,p_is_required=>false
,p_lov_type=>'SHARED'
,p_lov_id=>wwv_flow_imp.id(9343374244619289)
,p_lov_display_extra=>true
,p_lov_display_null=>true
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9341397897619282)
,p_name=>'EMAIL'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'EMAIL'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Email'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>70
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>200
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9337347426619268)
,p_name=>'EMPLOYEE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'EMPLOYEE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_HIDDEN'
,p_heading=>'Employee ID'
,p_display_sequence=>30
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'value_protected', 'Y')).to_clob
,p_use_as_row_header=>false
,p_is_primary_key=>true
,p_include_in_export=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9338384130619271)
,p_name=>'EMPLOYEE_NUMBER'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'EMPLOYEE_NUMBER'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Employee Number'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9339342577619275)
,p_name=>'FIRST_NAME'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'FIRST_NAME'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'First Name'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9345634616619297)
,p_name=>'HIRE_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'HIRE_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Hire Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>110
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9344684137619294)
,p_name=>'JOB_TITLE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'JOB_TITLE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Job Title'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>100
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>200
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9340387336619278)
,p_name=>'LAST_NAME'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'LAST_NAME'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Last Name'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9342327971619285)
,p_name=>'PHONE_NUMBER'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PHONE_NUMBER'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Phone Number'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>80
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9346592414619301)
,p_name=>'STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>120
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9349583094619312)
,p_name=>'UPDATED_BY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_BY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Updated By'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>150
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9350533269619315)
,p_name=>'UPDATED_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'UPDATED_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Updated Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>160
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085520Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(9334566725619257)
,p_internal_uid=>9334566725619257
,p_is_editable=>true
,p_edit_operations=>'i:u:d'
,p_lost_update_check_type=>'VALUES'
,p_add_row_if_empty=>true
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(9335355942619261)
,p_interactive_grid_id=>wwv_flow_imp.id(9334566725619257)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(9335473130619261)
,p_report_id=>wwv_flow_imp.id(9335355942619261)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9336838475619267)
,p_view_id=>wwv_flow_imp.id(9335473130619261)
,p_display_seq=>0
,p_column_id=>wwv_flow_imp.id(9336346849619265)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9337883711619270)
,p_view_id=>wwv_flow_imp.id(9335473130619261)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(9337347426619268)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9338826470619274)
,p_view_id=>wwv_flow_imp.id(9335473130619261)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(9338384130619271)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9339864683619277)
,p_view_id=>wwv_flow_imp.id(9335473130619261)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(9339342577619275)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9340837840619281)
,p_view_id=>wwv_flow_imp.id(9335473130619261)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(9340387336619278)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9341817717619284)
,p_view_id=>wwv_flow_imp.id(9335473130619261)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(9341397897619282)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9342891712619288)
,p_view_id=>wwv_flow_imp.id(9335473130619261)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(9342327971619285)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9344140455619292)
,p_view_id=>wwv_flow_imp.id(9335473130619261)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(9343687122619290)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9345190755619296)
,p_view_id=>wwv_flow_imp.id(9335473130619261)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(9344684137619294)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9346168892619300)
,p_view_id=>wwv_flow_imp.id(9335473130619261)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(9345634616619297)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9347084983619303)
,p_view_id=>wwv_flow_imp.id(9335473130619261)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(9346592414619301)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9348020749619307)
,p_view_id=>wwv_flow_imp.id(9335473130619261)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(9347511353619305)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9349018855619311)
,p_view_id=>wwv_flow_imp.id(9335473130619261)
,p_display_seq=>12
,p_column_id=>wwv_flow_imp.id(9348510693619308)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9350091095619314)
,p_view_id=>wwv_flow_imp.id(9335473130619261)
,p_display_seq=>13
,p_column_id=>wwv_flow_imp.id(9349583094619312)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9351031920619318)
,p_view_id=>wwv_flow_imp.id(9335473130619261)
,p_display_seq=>14
,p_column_id=>wwv_flow_imp.id(9350533269619315)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9351518862619319)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_region_id=>wwv_flow_imp.id(9334475037619257)
,p_process_type=>'NATIVE_IG_DML'
,p_process_name=>'Employees - Save Interactive Grid Data'
,p_static_id=>'employees-save-interactive-grid-data'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'lock_row', 'Y',
  'prevent_lost_updates', 'Y',
  'return_primary_keys_after_insert', 'Y',
  'target_type', 'REGION_SOURCE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9351518862619319
,p_created_on=>wwv_flow_imp.dz('20261208085517Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085517Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_00018
begin
wwv_flow_imp_page.create_page(
 p_id=>18
,p_name=>'3-Way Match'
,p_alias=>'3-WAY-MATCH'
,p_step_title=>'3-Way Match'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>4075783602716660119
,p_page_template_options=>'#DEFAULT#'
,p_protection_level=>'C'
,p_page_component_map=>'21'
,p_created_on=>wwv_flow_imp.dz('20261208090419Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208090423Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9473919084673855)
,p_plug_name=>'3-Way Match'
,p_static_id=>'3-way-match'
,p_region_template_options=>'#DEFAULT#:t-IRR-region--hideHeader js-addHiddenHeadingRoleDesc'
,p_plug_template=>2103954283454391425
,p_plug_display_sequence=>20
,p_plug_item_display_point=>'ABOVE'
,p_query_type=>'SQL'
,p_plug_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT invoice_id,',
'       invoice_number,',
'       invoice_date,',
'       supplier_name,',
'       item_code,',
'       item_name,',
'       invoiced_qty,',
'       received_qty,',
'       ordered_qty,',
'       invoice_price,',
'       po_price,',
'       price_variance_pct,',
'       line_match_status,',
'       invoice_status,',
'       validation_status,',
'       invoice_amount,',
'       invoice_line_id,',
'       po_line_id',
'  FROM xxv_invoice_match',
' WHERE (:P18_INVOICE_ID IS NULL OR invoice_id = :P18_INVOICE_ID)',
' ORDER BY invoice_id, invoice_line_id'))
,p_plug_source_type=>'NATIVE_IG'
,p_prn_units=>'INCHES'
,p_prn_paper_size=>'LETTER'
,p_prn_width=>11
,p_prn_height=>8.5
,p_prn_orientation=>'HORIZONTAL'
,p_prn_page_header_font_color=>'#000000'
,p_prn_page_header_font_family=>'Helvetica'
,p_prn_page_header_font_weight=>'normal'
,p_prn_page_header_font_size=>'12'
,p_prn_page_footer_font_color=>'#000000'
,p_prn_page_footer_font_family=>'Helvetica'
,p_prn_page_footer_font_weight=>'normal'
,p_prn_page_footer_font_size=>'12'
,p_prn_header_bg_color=>'#EEEEEE'
,p_prn_header_font_color=>'#000000'
,p_prn_header_font_family=>'Helvetica'
,p_prn_header_font_weight=>'bold'
,p_prn_header_font_size=>'10'
,p_prn_body_bg_color=>'#FFFFFF'
,p_prn_body_font_color=>'#000000'
,p_prn_body_font_family=>'Helvetica'
,p_prn_body_font_weight=>'normal'
,p_prn_body_font_size=>'10'
,p_prn_border_width=>.5
,p_prn_page_header_alignment=>'CENTER'
,p_prn_page_footer_alignment=>'CENTER'
,p_prn_border_color=>'#666666'
,p_created_on=>wwv_flow_imp.dz('20261208090422Z')
,p_updated_on=>wwv_flow_imp.dz('20261208090423Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9481229387673883)
,p_name=>'INVOICED_QTY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INVOICED_QTY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Invoiced Qty'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>70
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090422Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9490169192673913)
,p_name=>'INVOICE_AMOUNT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INVOICE_AMOUNT'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Invoice Amount'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>160
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090423Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9477206671673869)
,p_name=>'INVOICE_DATE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INVOICE_DATE'
,p_data_type=>'DATE'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_DATE_PICKER_APEX'
,p_heading=>'Invoice Date'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>30
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'display_as', 'POPUP',
  'max_date', 'NONE',
  'min_date', 'NONE',
  'multiple_months', 'N',
  'show_time', 'N',
  'use_defaults', 'Y')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_date_ranges=>'ALL'
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090422Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9475209971673862)
,p_name=>'INVOICE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INVOICE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Invoice Id'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>10
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090422Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9491157050673917)
,p_name=>'INVOICE_LINE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INVOICE_LINE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Invoice Line Id'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>170
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090423Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9476214887673865)
,p_name=>'INVOICE_NUMBER'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INVOICE_NUMBER'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Invoice Number'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>20
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090422Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9484234008673893)
,p_name=>'INVOICE_PRICE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INVOICE_PRICE'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Invoice Price'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>100
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090422Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9488152505673906)
,p_name=>'INVOICE_STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'INVOICE_STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Invoice Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>140
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090423Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9479241810673876)
,p_name=>'ITEM_CODE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ITEM_CODE'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Item Code'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>50
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>50
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090422Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9480259416673879)
,p_name=>'ITEM_NAME'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ITEM_NAME'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Item Name'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>60
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>100
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090422Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9487139915673903)
,p_name=>'LINE_MATCH_STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'LINE_MATCH_STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Line Match Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>130
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>false
,p_max_length=>19
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090423Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9483290677673889)
,p_name=>'ORDERED_QTY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'ORDERED_QTY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Ordered Qty'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>90
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090422Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9492115429673920)
,p_name=>'PO_LINE_ID'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PO_LINE_ID'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Po Line Id'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>180
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>true
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090423Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9485206059673896)
,p_name=>'PO_PRICE'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PO_PRICE'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Po Price'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>110
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090422Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9486220335673899)
,p_name=>'PRICE_VARIANCE_PCT'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'PRICE_VARIANCE_PCT'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Price Variance Pct'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>120
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090423Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9482279736673886)
,p_name=>'RECEIVED_QTY'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'RECEIVED_QTY'
,p_data_type=>'NUMBER'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_NUMBER_FIELD'
,p_heading=>'Received Qty'
,p_heading_alignment=>'RIGHT'
,p_display_sequence=>80
,p_value_alignment=>'RIGHT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'number_alignment', 'left',
  'virtual_keyboard', 'decimal')).to_clob
,p_is_required=>false
,p_enable_filter=>true
,p_filter_lov_type=>'NONE'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090422Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9478218584673873)
,p_name=>'SUPPLIER_NAME'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'SUPPLIER_NAME'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Supplier Name'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>40
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>250
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090422Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_region_column(
 p_id=>wwv_flow_imp.id(9489148485673910)
,p_name=>'VALIDATION_STATUS'
,p_source_type=>'DB_COLUMN'
,p_source_expression=>'VALIDATION_STATUS'
,p_data_type=>'VARCHAR2'
,p_session_state_data_type=>'VARCHAR2'
,p_is_query_only=>false
,p_item_type=>'NATIVE_TEXT_FIELD'
,p_heading=>'Validation Status'
,p_heading_alignment=>'LEFT'
,p_display_sequence=>150
,p_value_alignment=>'LEFT'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'trim_spaces', 'BOTH')).to_clob
,p_is_required=>true
,p_max_length=>20
,p_enable_filter=>true
,p_filter_operators=>'C:S:CASE_INSENSITIVE:REGEXP'
,p_filter_text_case=>'MIXED'
,p_filter_exact_match=>true
,p_filter_lov_type=>'DISTINCT'
,p_use_as_row_header=>false
,p_enable_sort_group=>true
,p_enable_control_break=>true
,p_enable_hide=>true
,p_is_primary_key=>false
,p_duplicate_value=>true
,p_include_in_export=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090423Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_interactive_grid(
 p_id=>wwv_flow_imp.id(9474076456673855)
,p_internal_uid=>9474076456673855
,p_is_editable=>false
,p_lazy_loading=>false
,p_requires_filter=>false
,p_select_first_row=>true
,p_fixed_row_height=>true
,p_pagination_type=>'SCROLL'
,p_show_total_row_count=>true
,p_show_toolbar=>true
,p_enable_save_public_report=>false
,p_enable_subscriptions=>true
,p_enable_flashback=>true
,p_define_chart_view=>true
,p_enable_download=>true
,p_download_formats=>'CSV:HTML:XLSX:PDF'
,p_enable_mail_download=>true
,p_fixed_header=>'PAGE'
,p_show_icon_view=>false
,p_show_detail_view=>false
,p_updated_on=>wwv_flow_imp.dz('20261208090423Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report(
 p_id=>wwv_flow_imp.id(9474750696673860)
,p_interactive_grid_id=>wwv_flow_imp.id(9474076456673855)
,p_static_id=>'primary'
,p_type=>'PRIMARY'
,p_default_view=>'GRID'
,p_show_row_number=>false
,p_settings_area_expanded=>true
,p_updated_on=>wwv_flow_imp.dz('20261208090423Z')
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_ig_report_view(
 p_id=>wwv_flow_imp.id(9474839721673861)
,p_report_id=>wwv_flow_imp.id(9474750696673860)
,p_view_type=>'GRID'
,p_stretch_columns=>true
,p_srv_exclude_null_values=>false
,p_srv_only_display_columns=>true
,p_edit_mode=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9475734471673864)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>1
,p_column_id=>wwv_flow_imp.id(9475209971673862)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9476731968673868)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>2
,p_column_id=>wwv_flow_imp.id(9476214887673865)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9477720416673871)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>3
,p_column_id=>wwv_flow_imp.id(9477206671673869)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9478732082673875)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>4
,p_column_id=>wwv_flow_imp.id(9478218584673873)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9479766516673878)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>5
,p_column_id=>wwv_flow_imp.id(9479241810673876)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9480784438673882)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>6
,p_column_id=>wwv_flow_imp.id(9480259416673879)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9481781260673885)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>7
,p_column_id=>wwv_flow_imp.id(9481229387673883)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9482739758673888)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>8
,p_column_id=>wwv_flow_imp.id(9482279736673886)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9483715703673892)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>9
,p_column_id=>wwv_flow_imp.id(9483290677673889)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9484737292673895)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>10
,p_column_id=>wwv_flow_imp.id(9484234008673893)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9485738254673898)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>11
,p_column_id=>wwv_flow_imp.id(9485206059673896)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9486629388673901)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>12
,p_column_id=>wwv_flow_imp.id(9486220335673899)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9487625396673905)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>13
,p_column_id=>wwv_flow_imp.id(9487139915673903)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9488642687673909)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>14
,p_column_id=>wwv_flow_imp.id(9488152505673906)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9489676444673912)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>15
,p_column_id=>wwv_flow_imp.id(9489148485673910)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9490605997673915)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>16
,p_column_id=>wwv_flow_imp.id(9490169192673913)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9491641331673919)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>17
,p_column_id=>wwv_flow_imp.id(9491157050673917)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_ig_report_column(
 p_id=>wwv_flow_imp.id(9492619922673922)
,p_view_id=>wwv_flow_imp.id(9474839721673861)
,p_display_seq=>18
,p_column_id=>wwv_flow_imp.id(9492115429673920)
,p_is_visible=>true
,p_is_frozen=>false
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9473105921673549)
,p_plug_name=>'Breadcrumb'
,p_static_id=>'breadcrumb'
,p_region_template_options=>'#DEFAULT#:t-BreadcrumbRegion--useBreadcrumbTitle'
,p_component_template_options=>'#DEFAULT#'
,p_plug_template=>2534890969069732905
,p_plug_display_sequence=>10
,p_plug_display_point=>'REGION_POSITION_01'
,p_plug_item_display_point=>'ABOVE'
,p_menu_id=>wwv_flow_imp.id(9031801066617548)
,p_plug_source_type=>'NATIVE_BREADCRUMB'
,p_menu_template_id=>4075790987805660140
,p_created_on=>wwv_flow_imp.dz('20261208090419Z')
,p_updated_on=>wwv_flow_imp.dz('20261208090419Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9900000000000001)
,p_plug_name=>'Invoice Filter'
,p_region_template_options=>'#DEFAULT#'
,p_escape_on_http_output=>'Y'
,p_plug_template=>4075786578761660127
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_created_on=>wwv_flow_imp.dz('20261208091000Z')
,p_updated_on=>wwv_flow_imp.dz('20261208091000Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9900000000000002)
,p_name=>'P18_INVOICE_ID'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(9900000000000001)
,p_prompt=>'Invoice'
,p_display_as=>'NATIVE_SELECT_LIST'
,p_lov=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT invoice_number || '' ('' || invoice_amount || '') - '' || status AS display_value,',
'       invoice_id AS return_value',
'  FROM xxinvoices',
' WHERE status IN (''ENTERED'',''HOLD'',''VALIDATED'',''APPROVED'',''OPEN'')',
' ORDER BY CASE WHEN EXISTS (SELECT 1 FROM xxv_invoice_match m WHERE m.invoice_id = xxinvoices.invoice_id AND m.line_match_status <> ''MATCHED'') THEN 0 ELSE 1 END, invoice_id'))
,p_lov_display_extra=>'NO'
,p_lov_display_null=>'NO'
,p_cSize=>60
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_source=>wwv_flow_string.join(wwv_flow_t_varchar2(
'SELECT invoice_id FROM (SELECT i.invoice_id FROM xxinvoices i WHERE i.status IN (''ENTERED'',''HOLD'',''VALIDATED'',''APPROVED'',''OPEN'') ORDER BY CASE WHEN EXISTS (SELECT 1 FROM xxv_invoice_match m WHERE m.invoice_id = i.invoice_id AND m.line_match_status <> ''MATCHED'') THEN 0 ELSE 1 END, i.invoice_id) WHERE ROWNUM = 1'))
,p_source_type=>'QUERY'
,p_created_on=>wwv_flow_imp.dz('20261208091000Z')
,p_updated_on=>wwv_flow_imp.dz('20261208091000Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9900000000000004)
,p_button_sequence=>10
,p_button_plug_id=>wwv_flow_imp.id(9900000000000001)
,p_button_name=>'VALIDATE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Validate Invoice'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261208091000Z')
,p_updated_on=>wwv_flow_imp.dz('20261208091000Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9900000000000005)
,p_button_sequence=>20
,p_button_plug_id=>wwv_flow_imp.id(9900000000000001)
,p_button_name=>'APPROVE'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Approve Invoice'
,p_button_position=>'NEXT'
,p_grid_new_row=>'N'
,p_created_on=>wwv_flow_imp.dz('20261208091000Z')
,p_updated_on=>wwv_flow_imp.dz('20261208091000Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9900000000000006)
,p_button_sequence=>30
,p_button_plug_id=>wwv_flow_imp.id(9900000000000001)
,p_button_name=>'PAY'
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_image_alt=>'Pay Invoice'
,p_button_position=>'NEXT'
,p_grid_new_row=>'N'
,p_created_on=>wwv_flow_imp.dz('20261208091000Z')
,p_updated_on=>wwv_flow_imp.dz('20261208091000Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9900000000000007)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Validate Invoice'
,p_static_id=>'validate-invoice'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_emp_id NUMBER := pim_invoice_pkg.get_employee_id(:APP_USER);',
'BEGIN',
'    IF v_emp_id IS NULL THEN',
'        SELECT MIN(employee_id) INTO v_emp_id FROM xxemployees;',
'    END IF;',
'    pim_invoice_pkg.validate_invoice(:P18_INVOICE_ID, v_emp_id);',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(9900000000000004)
,p_process_success_message=>'3-way match executed. Check VALIDATION STATUS for the result.'
,p_internal_uid=>9900000000000007
,p_created_on=>wwv_flow_imp.dz('20261208091000Z')
,p_updated_on=>wwv_flow_imp.dz('20261208091000Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9900000000000008)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Approve Invoice'
,p_static_id=>'approve-invoice'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_emp_id NUMBER := pim_invoice_pkg.get_employee_id(:APP_USER);',
'BEGIN',
'    IF v_emp_id IS NULL THEN',
'        SELECT MIN(employee_id) INTO v_emp_id FROM xxemployees;',
'    END IF;',
'    pim_invoice_pkg.approve_invoice(:P18_INVOICE_ID, v_emp_id, ''Approved from APEX 3-Way Match page'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(9900000000000005)
,p_process_success_message=>'Invoice approved.'
,p_internal_uid=>9900000000000008
,p_created_on=>wwv_flow_imp.dz('20261208091000Z')
,p_updated_on=>wwv_flow_imp.dz('20261208091000Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9900000000000009)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Pay Invoice'
,p_static_id=>'pay-invoice'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
'DECLARE',
'    v_emp_id NUMBER := pim_invoice_pkg.get_employee_id(:APP_USER);',
'BEGIN',
'    IF v_emp_id IS NULL THEN',
'        SELECT MIN(employee_id) INTO v_emp_id FROM xxemployees;',
'    END IF;',
'    pim_invoice_pkg.create_payment(:P18_INVOICE_ID, v_emp_id, ''BANK_TRANSFER'');',
'END;'))
,p_process_clob_language=>'PLSQL'
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_process_when_button_id=>wwv_flow_imp.id(9900000000000006)
,p_process_success_message=>'Payment created for the outstanding balance.'
,p_internal_uid=>9900000000000009
,p_created_on=>wwv_flow_imp.dz('20261208091000Z')
,p_updated_on=>wwv_flow_imp.dz('20261208091000Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/pages/page_09999
begin
wwv_flow_imp_page.create_page(
 p_id=>9999
,p_name=>'Login Page'
,p_alias=>'LOGIN'
,p_step_title=>'PIM - Procure to Pay - Log In'
,p_warn_on_unsaved_changes=>'N'
,p_first_item=>'AUTO_FIRST_ITEM'
,p_autocomplete_on_off=>'OFF'
,p_step_template=>2104585595298951431
,p_page_template_options=>'#DEFAULT#'
,p_page_is_public_y_n=>'Y'
,p_protection_level=>'C'
,p_page_component_map=>'12'
,p_created_on=>wwv_flow_imp.dz('20261208085501Z')
,p_last_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_last_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_plug(
 p_id=>wwv_flow_imp.id(9059687230617772)
,p_plug_name=>'PIM - Procure to Pay'
,p_static_id=>'pim-procure-to-pay'
,p_region_template_options=>'#DEFAULT#'
,p_plug_template=>2677585639786677191
,p_plug_display_sequence=>10
,p_plug_item_display_point=>'ABOVE'
,p_region_image=>'#APP_FILES#icons/app-icon-512.png'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'expand_shortcuts', 'N',
  'output_as', 'HTML')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_button(
 p_id=>wwv_flow_imp.id(9061116506617857)
,p_button_sequence=>40
,p_button_plug_id=>wwv_flow_imp.id(9059687230617772)
,p_button_name=>'LOGIN'
,p_static_id=>'login'
,p_show_as_disabled=>false
,p_button_action=>'SUBMIT'
,p_button_template_options=>'#DEFAULT#'
,p_button_template_id=>4075790603270660137
,p_button_is_hot=>'Y'
,p_button_image_alt=>'Sign In'
,p_button_position=>'NEXT'
,p_grid_new_row=>'Y'
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9060409693617850)
,p_name=>'P9999_PASSWORD'
,p_item_sequence=>20
,p_item_plug_id=>wwv_flow_imp.id(9059687230617772)
,p_prompt=>'Password'
,p_placeholder=>'Password'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_PASSWORD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="current-password"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-key'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'submit_when_enter_pressed', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9060876824617855)
,p_name=>'P9999_REMEMBER'
,p_item_sequence=>30
,p_item_plug_id=>wwv_flow_imp.id(9059687230617772)
,p_prompt=>'Remember username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_SINGLE_CHECKBOX'
,p_label_alignment=>'RIGHT'
,p_display_when=>'apex_authentication.persistent_cookies_enabled'
,p_display_when2=>'PLSQL'
,p_display_when_type=>'EXPRESSION'
,p_field_template=>2044213549383960320
,p_item_template_options=>'#DEFAULT#'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'use_defaults', 'Y')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_item(
 p_id=>wwv_flow_imp.id(9060008142617848)
,p_name=>'P9999_USERNAME'
,p_item_sequence=>10
,p_item_plug_id=>wwv_flow_imp.id(9059687230617772)
,p_prompt=>'Username'
,p_placeholder=>'Username'
,p_source_type=>'ALWAYS_NULL'
,p_display_as=>'NATIVE_TEXT_FIELD'
,p_cSize=>40
,p_cMaxlength=>100
,p_tag_attributes=>'autocomplete="username"'
,p_label_alignment=>'RIGHT'
,p_field_template=>2044213549383960320
,p_item_icon_css_classes=>'fa-user'
,p_item_template_options=>'#DEFAULT#'
,p_is_persistent=>'N'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'disabled', 'N',
  'submit_when_enter_pressed', 'N',
  'subtype', 'TEXT',
  'trim_spaces', 'BOTH')).to_clob
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9065272452617873)
,p_process_sequence=>30
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_SESSION_STATE'
,p_process_name=>'Clear Page(s) Cache'
,p_static_id=>'clear-page-s-cache'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'type', 'CLEAR_CACHE_CURRENT_PAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9065272452617873
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9064870603617872)
,p_process_sequence=>10
,p_process_point=>'BEFORE_HEADER'
,p_process_type=>'NATIVE_PLSQL'
,p_process_name=>'Get Username Cookie'
,p_static_id=>'get-username-cookie'
,p_process_sql_clob=>wwv_flow_string.join(wwv_flow_t_varchar2(
':P9999_USERNAME := apex_authentication.get_login_username_cookie;',
':P9999_REMEMBER := case when :P9999_USERNAME is not null then ''Y'' end;'))
,p_process_clob_language=>'PLSQL'
,p_internal_uid=>9064870603617872
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9061570686617860)
,p_process_sequence=>20
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Login'
,p_static_id=>'login'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'LOGIN',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9061570686617860
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(9062520921617866)
,p_page_process_id=>wwv_flow_imp.id(9061570686617860)
,p_page_id=>9999
,p_name=>'p_password'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_PASSWORD'
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(9063098013617867)
,p_page_process_id=>wwv_flow_imp.id(9061570686617860)
,p_page_id=>9999
,p_name=>'p_set_persistent_auth'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>true
,p_display_sequence=>3
,p_value_type=>'API_DEFAULT'
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(9062003538617864)
,p_page_process_id=>wwv_flow_imp.id(9061570686617860)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'ITEM'
,p_value=>'P9999_USERNAME'
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_page.create_page_process(
 p_id=>wwv_flow_imp.id(9063469242617868)
,p_process_sequence=>10
,p_process_point=>'AFTER_SUBMIT'
,p_process_type=>'NATIVE_INVOKE_API'
,p_process_name=>'Set Username Cookie'
,p_static_id=>'set-username-cookie'
,p_attributes=>wwv_flow_t_plugin_attributes(wwv_flow_t_varchar2(
  'package', 'APEX_AUTHENTICATION',
  'package_method', 'SEND_LOGIN_USERNAME_COOKIE',
  'type', 'PLSQL_PACKAGE')).to_clob
,p_error_display_location=>'INLINE_IN_NOTIFICATION'
,p_internal_uid=>9063469242617868
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(9064412716617871)
,p_page_process_id=>wwv_flow_imp.id(9063469242617868)
,p_page_id=>9999
,p_name=>'p_consent'
,p_direction=>'IN'
,p_data_type=>'BOOLEAN'
,p_has_default=>false
,p_display_sequence=>2
,p_value_type=>'ITEM'
,p_value=>'P9999_REMEMBER'
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
wwv_flow_imp_shared.create_invokeapi_comp_param(
 p_id=>wwv_flow_imp.id(9063947437617870)
,p_page_process_id=>wwv_flow_imp.id(9063469242617868)
,p_page_id=>9999
,p_name=>'p_username'
,p_direction=>'IN'
,p_data_type=>'VARCHAR2'
,p_has_default=>false
,p_display_sequence=>1
,p_value_type=>'EXPRESSION'
,p_value_language=>'PLSQL'
,p_value=>'lower( :P9999_USERNAME )'
,p_created_on=>wwv_flow_imp.dz('20261208085502Z')
,p_updated_on=>wwv_flow_imp.dz('20261208085502Z')
,p_created_by=>'BASKAR'
,p_updated_by=>'BASKAR'
);
end;
/
prompt --application/deployment/definition
begin
null;
end;
/
prompt --application/deployment/checks
begin
null;
end;
/
prompt --application/deployment/buildoptions
begin
null;
end;
/
prompt --application/end_environment
begin
wwv_flow_imp.import_end(p_auto_install_sup_obj => nvl(wwv_flow_application_install.get_auto_install_sup_obj, false)
);
commit;
end;
/
set verify on feedback on define on
prompt  ...done
