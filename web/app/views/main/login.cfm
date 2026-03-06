<cfinclude template="/app/views/lang/#session.lang#.cfm">

<cfif structKeyExists(rc, "usuario")>
    <cfset usuarioValue = rc.usuario>
<cfelse>
    <cfset usuarioValue = "">
</cfif>

<style>
    @keyframes fadeUp {
        from { opacity: 0; transform: translateY(12px); }
        to   { opacity: 1; transform: translateY(0); }
    }
    .fade-up         { animation: fadeUp 0.4s ease both; }
    .fade-up-delayed { animation: fadeUp 0.4s ease 0.1s both; }
</style>

<cfoutput>
<div class="min-h-screen flex items-center justify-center bg-paper dark:bg-gray-900 px-6">

    <div class="w-full max-w-sm fade-up">

        <!--- Logo / título --->
        <div class="text-center mb-8">
            <h1 class="font-display text-4xl font-bold text-ink dark:text-white leading-none mb-2">#lang.bandeja#</h1>
            <p class="text-sm text-ink-ghost dark:text-gray-400">#lang.iniciarSesion#</p>
        </div>

        <!--- Error --->
        <cfif structKeyExists(rc, "error")>
            <div class="mb-4 px-4 py-3 rounded-lg bg-red-50 dark:bg-red-900/30 border border-red-200 dark:border-red-800 text-sm text-red-700 dark:text-red-400 fade-up">
                #rc.error#
            </div>
        </cfif>

        <!--- Formulario --->
        <div class="bg-white dark:bg-gray-800 border border-line dark:border-gray-700 rounded-2xl px-8 py-8 fade-up-delayed">
            <form method="post" action="?action=main.login">
                <div class="mb-5">
                    <label class="block text-xs font-medium text-ink dark:text-gray-300 mb-1.5">#lang.usuario#</label>
                    <input type="text" name="usuario"
                           value="#usuarioValue#"
                           class="w-full border border-line dark:border-gray-600 rounded-lg px-4 py-2.5 text-sm text-ink dark:text-white bg-paper dark:bg-gray-700 outline-none transition-colors duration-200 focus:border-accent placeholder:text-ink-ghost dark:placeholder:text-gray-500"
                           placeholder="#lang.usuario#">
                </div>
                <div class="mb-6">
                    <label class="block text-xs font-medium text-ink dark:text-gray-300 mb-1.5">#lang.password#</label>
                    <input type="password" name="password"
                           class="w-full border border-line dark:border-gray-600 rounded-lg px-4 py-2.5 text-sm text-ink dark:text-white bg-paper dark:bg-gray-700 outline-none transition-colors duration-200 focus:border-accent placeholder:text-ink-ghost dark:placeholder:text-gray-500"
                           placeholder="********">
                </div>
                <button type="submit"
                        class="w-full inline-flex items-center justify-center px-5 py-2.5 rounded-lg text-sm font-medium bg-[##a83a22] text-white transition-all duration-200 hover:-translate-y-px hover:shadow-lg">
                    #lang.iniciarSesion#
                </button>
            </form>
        </div>

        <!--- Toggle idioma y tema --->
        <div class="text-center mt-6 flex items-center justify-center gap-4">
            <a href="?action=main.toggleLang"
               class="text-xs text-ink-ghost dark:text-gray-500 hover:text-ink dark:hover:text-gray-300 transition-colors duration-200 no-underline">
                #lang.idioma#
            </a>
            <a href="?action=main.toggleTheme&returnAction=main.login"
               class="text-xs text-ink-ghost dark:text-gray-500 hover:text-ink dark:hover:text-gray-300 transition-colors duration-200 no-underline">
                <cfif session.theme == "dark">#lang.temaClaro#<cfelse>#lang.temaOscuro#</cfif>
            </a>
        </div>

    </div>
</div>
</cfoutput>