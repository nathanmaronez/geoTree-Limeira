<!--- Se nao for passada nenhuma fuseaction, eu vou para a fuseaction default. --->
<cfparam name="attributes.fuseaction" default="home.main">

<cfparam name="self" default="index.cfm">

<!--- Removes fuseaction from CGI.query_string, resulting variables.query_string --->
<cf_set_query_string
	Query_String="#CGI.query_string#"
	AttrList="Fuseaction">

<!--- should fusebox silently suppress its own error messages? default is FALSE --->
<cfset fusebox.suppresserrors = false>

<!--- should fusebox suppress layouts? default is FALSE --->
<cfset fusebox.suppressLayout = false>

<cfset request.dsn = 'geotree'>

<cfset allowed = true>
<cfset isAdmin = session.isAdmin ?: false>
<cfset isReadonly = session.isReadonly ?: false>
<cfset isEditor = session.isEditor ?: false>

<cfif isReadonly>
    <cfset selectMode = "Browser">
<cfelse>
    <cfset selectMode = "Edit">
</cfif>

<cfset variables.preventCache = createUUID()>

<cfset reqData = getHTTPRequestData()>
<cfif structKeyExists(reqData.headers,"X-Requested-With") AND reqData.headers["X-Requested-With"] EQ "XMLHttpRequest">
    <cfset request.isAjax = true />
    <!--- Ajax request : retiro o layout e o debug --->
	<cfset fusebox.suppressLayout = true>
	<cfsetting showdebugoutput="No">
<cfelse>
    <cfset request.isAjax = false />
</cfif>
