<cfif NOT Allowed>
    <cfexit>
</cfif>

<cfswitch expression = "#fusebox.fuseaction#">

    <cfcase value="main,list">
        <cfinclude template="dsp_admin_tabs.cfm" />
    </cfcase>

    <!--- import --->
    <cfcase value="import">
        <cfinclude template="./import/dsp_tree_import.cfm" />
    </cfcase>

    <cfcase value="importTree">
        <cfinclude template="./import/act_tree_import.cfm" />

        <cfif errorMessage.len() GT 0>
            <cfoutput>#errorMessage#</cfoutput>
        <cfelseif validationErrors.len() GT 0>
            <cfinclude template="./import/dsp_tree_export.cfm" />
        <cfelse>
            Importado com sucesso!
            <cfinclude template="./import/act_tree_upd_import.cfm" />
        </cfif>
    </cfcase>

    <!--- species --->
    <cfcase value="species">
        <cfinclude template="./species/dsp_species_list.cfm" />
    </cfcase>

    <cfcase value="getSpeciesList">
        <cfinclude template="../utils/act_species_list.cfm" />
        <cfoutput>#serializeJSON(QueryConvertForGrid(q_species_list, 1, q_species_list.recordCount))#</cfoutput>
    </cfcase>

    <cfcase value="updateSpecies">
        <cfinclude template="./species/act_species_upd.cfm" />
    </cfcase>

    <!--- conservation --->
    <cfcase value="conservation">
        <cfinclude template="./conservation/dsp_conservation_list.cfm" />
    </cfcase>

    <cfcase value="getConservationList">
        <cfinclude template="../utils/act_conservation_list.cfm" />
        <cfoutput>#serializeJSON(QueryConvertForGrid(q_conservation_list, 1, q_conservation_list.recordCount))#</cfoutput>
    </cfcase>

    <cfcase value="updateConservation">
        <cfinclude template="./conservation/act_conservation_upd.cfm" />
    </cfcase>

    <!--- conflict --->
    <cfcase value="conflict">
        <cfinclude template="./conflict/dsp_conflict_list.cfm" />
    </cfcase>

    <cfcase value="getConflictList">
        <cfinclude template="../utils/act_conflict_list.cfm" />
        <cfoutput>#serializeJSON(QueryConvertForGrid(q_conflict_list, 1, q_conflict_list.recordCount))#</cfoutput>
    </cfcase>

    <cfcase value="updateConflict">
        <cfinclude template="./conflict/act_conflict_upd.cfm" />
    </cfcase>

    <!--- injury --->
    <cfcase value="injury">
        <cfinclude template="./injury/dsp_injury_list.cfm" />
    </cfcase>

    <cfcase value="getInjuryList">
        <cfinclude template="../utils/act_injury_list.cfm" />
        <cfoutput>#serializeJSON(QueryConvertForGrid(q_injury_list, 1, q_injury_list.recordCount))#</cfoutput>
    </cfcase>

    <cfcase value="updateInjury">
        <cfinclude template="./injury/act_injury_upd.cfm" />
    </cfcase>

    <!--- pests --->
    <cfcase value="pests">
        <cfinclude template="./pests/dsp_pests_list.cfm" />
    </cfcase>

    <cfcase value="getPestsList">
        <cfinclude template="../utils/act_pests_list.cfm" />
        <cfoutput>#serializeJSON(QueryConvertForGrid(q_pests_list, 1, q_pests_list.recordCount))#</cfoutput>
    </cfcase>

    <cfcase value="updatePests">
        <cfinclude template="./pests/act_pests_upd.cfm" />
    </cfcase>

    <!--- height --->
    <cfcase value="height">
        <cfinclude template="./height/dsp_height_list.cfm" />
    </cfcase>

    <cfcase value="getHeightList">
        <cfinclude template="../utils/act_height_list.cfm" />
        <cfoutput>#serializeJSON(QueryConvertForGrid(q_height_list, 1, q_height_list.recordCount))#</cfoutput>
    </cfcase>

    <cfcase value="updateHeight">
        <cfinclude template="./height/act_height_upd.cfm" />
    </cfcase>

    <!--- urban_structure --->
    <cfcase value="urbanStructure">
        <cfinclude template="./urban_structure/dsp_urban_structure_list.cfm" />
    </cfcase>

    <cfcase value="getUrbanStructureList">
        <cfinclude template="../utils/act_urban_structure_list.cfm" />
        <cfoutput>#serializeJSON(QueryConvertForGrid(q_urban_structure_list, 1, q_urban_structure_list.recordCount))#</cfoutput>
    </cfcase>

    <cfcase value="updateUrbanStructure">
        <cfinclude template="./urban_structure/act_urban_structure_upd.cfm" />
    </cfcase>

    <!--- recomendedManagement --->
    <cfcase value="recomendedManagement">
        <cfinclude template="./recomended_management/dsp_recomended_management_list.cfm" />
    </cfcase>

    <cfcase value="getRecomendedManagementList">
        <cfinclude template="../utils/act_recomended_management_list.cfm" />
        <cfoutput>#serializeJSON(QueryConvertForGrid(q_recomended_management_list, 1, q_recomended_management_list.recordCount))#</cfoutput>
    </cfcase>

    <cfcase value="updateRecomendedManagement">
        <cfinclude template="./recomended_management/act_recomended_management_upd.cfm" />
    </cfcase>

    <!--- tabs user/profile --->
    <cfcase value="userControl">
        <cfinclude template="./user/dsp_user_tabs.cfm" />
    </cfcase>

    <!--- user --->
    <cfcase value="user">
        <cfinclude template="../utils/act_profile_list.cfm" />
        <cfinclude template="./user/dsp_user_list.cfm" />
    </cfcase>

    <cfcase value="getUserList">
        <cfinclude template="../utils/act_user_list.cfm" />
        <cfoutput>#serializeJSON(QueryConvertForGrid(q_user_list, 1, q_user_list.recordCount))#</cfoutput>
    </cfcase>

    <cfcase value="updateUser">
        <cfinclude template="./user/act_user_upd.cfm" />
    </cfcase>

    <!--- profile --->
    <cfcase value="profile">
        <cfinclude template="./user/dsp_profile_list.cfm" />
    </cfcase>

    <cfcase value="getProfileList">
        <cfinclude template="../utils/act_profile_list.cfm" />
        <cfoutput>#serializeJSON(QueryConvertForGrid(q_profile_list, 1, q_profile_list.recordCount))#</cfoutput>
    </cfcase>

    <cfcase value="updateProfile">
        <cfinclude template="./user/act_profile_upd.cfm" />
    </cfcase>

    <!--- login --->
    <cfcase value="login">
        <cfinclude template="./login/dsp_login.cfm">
    </cfcase>

    <cfcase value="login_action">
        <cfinclude template="./login/act_login.cfm">
    </cfcase>

    <cfcase value="logout">
        <cfinclude template="./login/logout.cfm">
    </cfcase>

    <cfcase value="firstAccess">
        <cfinclude template="./login/dsp_definitive_pwd.cfm">
    </cfcase>

    <!--- log --->
    <cfcase value="log">
        <cfinclude template="./log/dsp_log.cfm">
    </cfcase>

    <cfcase value="getLogList">
        <cfinclude template="./log/act_log.cfm">
        <cfoutput>#serializeJSON(QueryConvertForGrid(q_log_list, 1, q_log_list.recordCount))#</cfoutput>
    </cfcase>

    <!--- Nenhuma --->
    <cfcase value="fusebox.defaultfuseaction">
        <!---This will be the value returned if someone types in "circuitname.", omitting the actual fuseaction request--->
        <cflocation addtoken="false" url="index.cfm?fuseaction=home.main">
    </cfcase>

    <!--- Nao listada acima --->
    <cfdefaultcase>
        <!---This will just display an error message and is useful in catching typos of fuseaction names while developing--->
        <cfoutput>This is the cfdefaultcase tag. I received a fuseaction and I don't know what to do with it.</cfoutput>
    </cfdefaultcase>


</cfswitch>
