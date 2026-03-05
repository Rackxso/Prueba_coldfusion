<cfquery name="test" datasource="miapp">
    SELECT id, chat_id, remitente, asunto, preview, fecha, leido, avatar
    FROM mensajes
</cfquery>
<cfdump var="#test#">