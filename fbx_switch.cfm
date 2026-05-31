<cfif NOT Allowed>
    <cfexit>
</cfif>

<cfswitch expression = "#fusebox.fuseAction#">

    <cfcase value="main,list">
        <cfinclude template="./utils/act_species_list.cfm">
        <cfinclude template="./utils/act_height_list.cfm">
        <cfinclude template="./utils/act_conservation_list.cfm">
        <cfinclude template="./utils/act_pests_list.cfm">
        <cfinclude template="./utils/act_conflict_list.cfm">
        <cfinclude template="./utils/act_urban_structure_list.cfm">
        <cfinclude template="./utils/act_injury_list.cfm">
        <cfif isDefined("attributes.arvore") AND isDefined("attributes.arvore")>
            <cfinclude template="act_tree_list.cfm">
            <cfinclude template="dsp_details.cfm">
        <cfelse>
            <cfinclude template="dsp_side_panel.cfm">
            <cfinclude template="dsp_map.cfm">
        </cfif>
    </cfcase>

    <cfcase value="getlist">
        <cfinclude template="act_tree_listGrid.cfm">
        <cfoutput>#serializeJSON(QueryConvertForGrid(q, 1, q.recordCount))#</cfoutput>
    </cfcase>

    <cfcase value="getTrees">
        <cfinclude template="act_tree_list.cfm">
    </cfcase>

    <cfcase value="heatmap">
        <cfinclude template="heatmap.html">
    </cfcase>

    <!--- Nenhuma --->
    <cfcase value="fusebox.defaultfuseAction">
        <!---This will be the value returned if someone types in "circuitname.", omitting the actual fuseAction request--->
        <cf_location addtoken="no" url="index.cfm?fuseAction=home.main">
    </cfcase>

    <!--- Nao listada acima --->
    <cfdefaultcase>
        <!---This will just display an error message and is useful in catching typos of fuseAction names while developing--->
        <cfoutput>This is the cfdefaultcase tag. I received a fuseAction and I don't know what to do with it.</cfoutput>
    </cfdefaultcase>

</cfswitch>
