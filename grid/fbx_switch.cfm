<cfif NOT Allowed>
    <cfexit>
</cfif>

<cfswitch expression = "#fusebox.fuseaction#">

    <cfcase value="main,list">
        <cfinclude template="../utils/act_species_list.cfm">
        <cfinclude template="../utils/act_height_list.cfm">
        <cfinclude template="../utils/act_conservation_list.cfm">
        <cfinclude template="../utils/act_pests_list.cfm">
        <cfinclude template="../utils/act_conflict_list.cfm">
        <cfinclude template="../utils/act_urban_structure_list.cfm">
        <cfinclude template="../utils/act_injury_list.cfm">
        <cfinclude template="dsp_table.cfm">
    </cfcase>

    <cfcase value="getlist">
        <cfinclude template="act_tree_list.cfm" />
        <cfoutput>#serializeJSON(QueryConvertForGrid(q, 1, q.recordCount))#</cfoutput>
    </cfcase>

    <cfcase value="export">
        <cfinclude template="act_tree_list.cfm" />
        <cfinclude template="dsp_tree_export.cfm" />
    </cfcase>

    <cfcase value="template">
        <cfinclude template="dsp_import_template.cfm" />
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
