<cfquery name="getUsers" datasource="app">
    SELECT * FROM users
</cfquery>
<cfoutput>
    <ul>
        <cfloop query="getUsers">
            <li>#getUsers.nombre#</li>
        </cfloop>
    </ul>
</cfoutput>