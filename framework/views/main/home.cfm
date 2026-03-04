<cfif NOT structKeyExists(session, "usuario")>
    <cflocation url="?action=main.login" addtoken="false">
</cfif>

<cfoutput>
    <div class="min-h-screen bg-gray-100 flex items-center justify-center">
        <div class="bg-white rounded-2xl shadow-lg p-10 text-center">
            <h2 class="text-2xl font-bold text-gray-800 mb-4">Bienvenido, #session.usuario#</h2>
            <a href="?action=main.logout" 
               class="bg-red-500 hover:bg-red-600 text-white font-semibold px-4 py-2 rounded-lg transition duration-200">
                Cerrar sesión
            </a>
        </div>
    </div>
</cfoutput>