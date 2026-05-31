<cfif Allowed>
    <cfif NOT fusebox.suppressLayout>
        <cfset fusebox.layoutFile = "dsp_layout.cfm">
        <cfset fusebox.layoutDir = "">
    <cfelse>
        <cfset fusebox.layoutFile = "">
        <cfset fusebox.layoutDir = "">
    </cfif>
<cfelse>
    <cfset fusebox.layoutFile = "dsp_login.cfm">
    <cfset fusebox.layoutDir = "./login/">
</cfif>
