<cfoutput>
    <div class="min-h-screen flex items-center justify-center">
        <div class="w-[70%] bg-white rounded-2xl shadow-lg p-10">

            <h3 class="text-2xl font-bold text-gray-800 mb-8 text-center">Iniciar Sesión</h3>

            <cfif structKeyExists(rc, "error")>
                <div class="bg-red-100 text-red-600 text-sm rounded-lg p-3 mb-6 text-center">
                    #rc.error#
                </div>
            </cfif>

            <form method="post" action="?action=main.login">
                <div class="flex flex-col gap-1">
                    <label class="text-sm font-medium text-gray-600">Usuario</label>
                    <input
                        type="text"
                        name="usuario"
                        placeholder="Introduce tu usuario"
                        class="border border-gray-300 rounded-lg px-4 py-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-400 focus:border-transparent"
                    />
                </div>

                <div class="flex flex-col gap-1">
                    <label class="text-sm font-medium text-gray-600">Contraseña</label>
                    <input
                        type="password"
                        name="password"
                        placeholder="Introduce tu contraseña"
                        class="border border-gray-300 rounded-lg px-4 py-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-400 focus:border-transparent"
                    />
                </div>

                <button
                    type="submit"
                    class="mt-2 bg-blue-600 hover:bg-blue-700 text-white font-semibold py-3 rounded-lg transition duration-200"
                >
                    Entrar
                </button>
            </form>

        </div>
    </div>
</cfoutput>