<cfquery name="getUsers" datasource="app">
    SELECT * FROM user
</cfquery>
<cfoutput>
    <table>
        <cfloop query="getUsers">
            <tr>
                <td>#getUsers.IDUser#</td>
                <td>#getUsers.Nickname#</td>
                <td>#getUsers.Password#</td>
                <td>#getUsers.Email#</td>
            </tr>
        </cfloop>
    </table>
</cfoutput>
<cfoutput>
    <cfloop array="#rc.contacts#" item="contact">
        #contact#
    </cfloop>
    <div>
        #SerializeJSON(rc.contact)#
        #rc.contact.data#
        #rc.contact.status#
    </div>
</cfoutput>