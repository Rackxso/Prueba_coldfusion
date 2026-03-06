<cfinclude template="/app/views/lang/#session.lang#.cfm">
<cfoutput>
    <div class="error">
        <h2>Error</h2>
        <p>#rc.exception.message#</p>
    </div>
</cfoutput>