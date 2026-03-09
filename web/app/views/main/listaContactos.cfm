<cfinclude template="/app/views/lang/#session.lang#.cfm">

<style>
    @keyframes fadeUp {
        from { opacity: 0; transform: translateY(12px); }
        to   { opacity: 1; transform: translateY(0); }
    }
    .fade-up         { animation: fadeUp 0.4s ease both; }
    .fade-up-delayed { animation: fadeUp 0.4s ease 0.1s both; }
</style>

<cfoutput>
<div class="max-w-4xl mx-auto px-6 py-10">

    <!--- Título --->
    <div class="mb-8 fade-up">
        <h1 class="font-display text-4xl font-bold leading-none text-ink dark:text-white">Contactos</h1>
        <p class="text-xs text-ink-ghost dark:text-gray-400 font-light mt-1.5">
            #arrayLen(rc.contactos)# contactos
        </p>
    </div>

    <!--- Volver --->
    <div class="mb-3 fade-up">
        <a href="?action=main.home"
           class="inline-flex items-center gap-2 text-sm text-ink-ghost dark:text-gray-400 hover:text-ink dark:hover:text-gray-200 transition-colors duration-200 no-underline">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <polyline points="15 18 9 12 15 6"/>
            </svg>
            #lang.volverBandeja#
        </a>
    </div>

    <!--- Lista de contactos --->
    <div class="bg-white dark:bg-gray-800 border border-line dark:border-gray-700 rounded-2xl overflow-hidden fade-up-delayed">

        <cfif arrayLen(rc.contactos) EQ 0>
            <div class="text-center py-16 px-8 text-ink-ghost dark:text-gray-500">
                <svg class="mx-auto mb-3 opacity-30" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                    <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/>
                    <circle cx="9" cy="7" r="4"/>
                </svg>
                <p class="text-sm">No tienes contactos</p>
            </div>
        <cfelse>
            <cfloop array="#rc.contactos#" index="contacto">
                <cfset user = contacto>
                <a href="?action=main.nuevoMensaje&idTo=#user.IDUser[1]#"
                   class="grid items-center gap-4 px-6 py-4 border-b border-line dark:border-gray-700 last:border-b-0 transition-colors duration-150 hover:bg-paper dark:hover:bg-gray-700 no-underline text-inherit"
                   style="grid-template-columns: 44px 1fr auto;">

                    <div class="w-11 h-11 rounded-full flex items-center justify-center text-xs font-medium tracking-wide flex-shrink-0 border bg-paper-warm text-ink-soft border-line dark:border-gray-600 dark:bg-gray-700 dark:text-gray-400">
                        <div class="w-11 h-11 rounded-full flex items-center justify-center text-xs font-medium tracking-wide flex-shrink-0 border bg-paper-warm text-ink-soft border-line dark:border-gray-600 dark:bg-gray-700 dark:text-gray-400">
                            #rc.userService.getInitials(user.Nickname[1])#
                        </div>
                    </div>

                    <div class="min-w-0">
                        <div class="text-sm font-medium text-ink dark:text-white mb-0.5">
                            #user.Nickname[1]#
                        </div>
                        <div class="text-xs text-ink-ghost dark:text-gray-500 truncate">
                            #user.Email[1]#
                        </div>
                    </div>

                    <div class="flex items-center">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="text-ink-ghost dark:text-gray-500">
                            <line x1="12" y1="5" x2="12" y2="19"/>
                            <line x1="5" y1="12" x2="19" y2="12"/>
                        </svg>
                    </div>

                </a>
            </cfloop>
        </cfif>

    </div>


</div>
</cfoutput>