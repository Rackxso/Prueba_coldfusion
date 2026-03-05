<cfinclude template="/views/lang/#session.lang#.cfm">

<style>
    @keyframes fadeUp {
        from { opacity: 0; transform: translateY(12px); }
        to   { opacity: 1; transform: translateY(0); }
    }
    .fade-up         { animation: fadeUp 0.4s ease both; }
    .fade-up-delayed { animation: fadeUp 0.4s ease 0.1s both; }
</style>

<cfoutput>
<div class="min-h-screen flex items-center justify-center bg-paper px-6">

    <div class="w-full max-w-sm fade-up">

        <!--- Logo / título --->
        <div class="text-center mb-8">
            <h1 class="font-display text-4xl font-bold text-ink leading-none mb-2">#lang.bandeja#</h1>
            <p class="text-sm text-ink-ghost">#lang.iniciarSesion#</p>
        </div>

        <!--- Error --->
        <cfif structKeyExists(rc, "error")>
            <div class="mb-4 px-4 py-3 rounded-lg bg-red-50 border border-red-200 text-sm text-red-700 fade-up">
                #rc.error#
            </div>
        </cfif>

        <!--- Formulario --->
        <div class="bg-white border border-line rounded-2xl px-8 py-8 fade-up-delayed">
            <form method="post" action="?action=main.login">
                <div class="mb-5">
                    <label class="block text-xs font-medium text-ink mb-1.5">#lang.usuario#</label>
                    <input type="text" name="usuario"
                           value="#structKeyExists(rc, 'usuario') ? rc.usuario : ''#"
                           class="w-full border border-line rounded-lg px-4 py-2.5 text-sm text-ink bg-paper outline-none transition-colors duration-200 focus:border-accent placeholder:text-ink-ghost"
                           placeholder="#lang.usuario#">
                </div>
                <div class="mb-6">
                    <label class="block text-xs font-medium text-ink mb-1.5">#lang.password#</label>
                    <input type="password" name="password"
                           class="w-full border border-line rounded-lg px-4 py-2.5 text-sm text-ink bg-paper outline-none transition-colors duration-200 focus:border-accent placeholder:text-ink-ghost"
                           placeholder="********">
                </div>
                <button type="submit"
                        class="w-full inline-flex items-center justify-center px-5 py-2.5 rounded-lg text-sm font-medium bg-[##a83a22] text-white transition-all duration-200 hover:-translate-y-px hover:shadow-lg">
                    #lang.iniciarSesion#
                </button>
            </form>
        </div>

        <!--- Toggle idioma --->
        <div class="text-center mt-6">
            <a href="?action=main.toggleLang"
               class="text-xs text-ink-ghost hover:text-ink transition-colors duration-200 no-underline">
                #lang.idioma#
            </a>
        </div>

    </div>
</div>
</cfoutput>