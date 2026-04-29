<cftry>
    <cfinclude template="/app/views/lang/#session.lang#.cfm">
    <cfcatch>
        <cfdump var="#cfcatch#">
    </cfcatch>
</cftry>

<cfinclude template="/app/views/lang/#session.lang#.cfm">

<style>
    @keyframes fadeUp {
        from { opacity: 0; transform: translateY(12px); }
        to   { opacity: 1; transform: translateY(0); }
    }
    .fade-up         { animation: fadeUp 0.4s ease both; }
    .fade-up-delayed { animation: fadeUp 0.4s ease 0.1s both; }
    .message-row { position: relative; }
    .message-row.unread::before {
        content: '';
        position: absolute;
        left: 0; top: 0; bottom: 0;
        width: 3px;
        background: ##c84b31;
        border-radius: 0 2px 2px 0;
    }
</style>

<cfoutput>
<div class="max-w-4xl mx-auto px-6 py-10">

    <!--- Título + botones --->
    <div class="flex items-end justify-between flex-wrap gap-4 mb-8 fade-up">
        <div>
            <h1 class="font-display text-4xl font-bold leading-none text-ink dark:text-white">
                #structKeyExists(rc, 'esSalida') ? lang.bandejaSalida : lang.bandeja#
            </h1>
            <p class="text-xs text-ink-ghost dark:text-gray-400 font-light mt-1.5">
                #rc.mensajes.recordCount# #lang.mensajes#
                #structKeyExists(rc, 'esSalida') ? '' : '&mdash; ' & rc.noLeidos & ' ' & lang.sinLeer#
            </p>
        </div>
        <div class="flex gap-3">
            <a href="?action=main.listaContactos"
               class="inline-flex items-center gap-2 px-5 py-2.5 rounded-lg text-sm font-medium bg-white dark:bg-gray-800 text-ink dark:text-gray-300 border border-line dark:border-gray-700 transition-all duration-200 hover:border-ink dark:hover:border-gray-400 hover:bg-paper-warm dark:hover:bg-gray-700 no-underline">
                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/>
                    <circle cx="9" cy="7" r="4"/>
                    <path d="M23 21v-2a4 4 0 0 0-3-3.87"/>
                    <path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                </svg>
                #lang.verContactos#
            </a>
            <a href="?action=main.nuevoMensaje"
               class="inline-flex items-center gap-2 px-5 py-2.5 rounded-lg text-sm font-medium bg-[##a83a22] text-white transition-all duration-200 hover:bg-[##a83a22] hover:-translate-y-px hover:shadow-lg no-underline">
                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <line x1="12" y1="5" x2="12" y2="19"/>
                    <line x1="5" y1="12" x2="19" y2="12"/>
                </svg>
                #lang.nuevoMensaje#
            </a>
        </div>
    </div>

    <!--- Panel de mensajes --->
    <div class="bg-white dark:bg-gray-800 border border-line dark:border-gray-700 rounded-2xl overflow-hidden fade-up-delayed">

        <!--- Toolbar --->
        <div class="flex items-center justify-between px-6 py-3.5 border-b border-line dark:border-gray-700">
            <cfif NOT structKeyExists(rc, 'esSalida') AND rc.noLeidos GT 0>
                <a href="?action=main.marcarTodosLeidos"
                   class="inline-flex items-center gap-1.5 text-xs text-ink-ghost dark:text-gray-400 hover:text-ink dark:hover:text-gray-200 transition-colors duration-200 no-underline">
                    <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="20 6 9 17 4 12"/>
                    </svg>
                    #lang.marcarTodosLeidos#
                </a>
            <cfelse>
                <span></span>
            </cfif>
            
            <form method="get" action="" class="flex items-center gap-2">
                <input type="hidden" name="action" value="main.home">
                <input 
                    type="text" 
                    name="search"
                    placeholder="#lang.buscar#"
                    value="#structKeyExists(rc, 'search') ? rc.search : ''#"
                    class="border border-line dark:border-gray-600 rounded-md px-3 py-1.5 text-xs text-ink dark:text-white bg-paper dark:bg-gray-700 w-48 outline-none transition-colors duration-200 focus:border-accent placeholder:text-ink-ghost dark:placeholder:text-gray-500">
            </form>
        </div>

        <cfif rc.mensajes.recordCount EQ 0>
            <div class="text-center py-16 px-8 text-ink-ghost dark:text-gray-500">
                <svg class="mx-auto mb-3 opacity-30" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                    <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/>
                    <polyline points="22,6 12,13 2,6"/>
                </svg>
                <p class="text-sm">#lang.noMensajes#</p>
            </div>
        <cfelse>
            <cfloop query="rc.mensajes">
                <a href="?action=main.viewMessage&id=#rc.mensajes.IDMessage#&from=#rc.mensajes.refSender EQ session.idUser ? 'salida' : ''#"
                    class="message-row #structKeyExists(rc, 'esSalida') ? '' : IIF(NOT rc.mensajes.Seen, DE('unread'), DE(''))# grid items-center gap-4 px-6 py-4 border-b border-line dark:border-gray-700 last:border-b-0 transition-colors duration-150 hover:bg-paper dark:hover:bg-gray-700 no-underline text-inherit"
                    style="grid-template-columns: 44px 1fr auto;">

                    <div class="w-11 h-11 rounded-full flex items-center justify-center text-xs font-medium tracking-wide flex-shrink-0 border
                        #structKeyExists(rc, 'esSalida') ? 'bg-paper-warm text-ink-soft border-line dark:border-gray-600 dark:bg-gray-700 dark:text-gray-400' : IIF(NOT rc.mensajes.Seen, DE('bg-accent-soft text-accent border-transparent'), DE('bg-paper-warm text-ink-soft border-line dark:border-gray-600 dark:bg-gray-700 dark:text-gray-400'))#">
                        #rc.userService.getInitials(rc.mensajes.Nickname)#
                    </div>

                    <div class="min-w-0">
                        <div class="text-sm mb-0.5 #structKeyExists(rc, 'esSalida') ? 'font-medium text-ink-soft dark:text-gray-300' : IIF(NOT rc.mensajes.Seen, DE('font-semibold text-ink dark:text-white'), DE('font-medium text-ink-soft dark:text-gray-300'))#">
                            #rc.mensajes.Nickname#
                        </div>
                        <div class="text-xs mb-0.5 truncate #structKeyExists(rc, 'esSalida') ? 'text-ink-soft dark:text-gray-300' : IIF(NOT rc.mensajes.Seen, DE('text-ink dark:text-gray-200 font-medium'), DE('text-ink-soft dark:text-gray-300'))#">
                            #rc.mensajes.Subject#
                        </div>
                        <div class="text-xs text-ink-ghost dark:text-gray-500 truncate">#rc.messageService.truncate(rc.mensajes.Body)#</div>
                    </div>

                    <div class="flex flex-col items-end gap-1.5 flex-shrink-0">
                        <span class="text-xs whitespace-nowrap #structKeyExists(rc, 'esSalida') ? 'text-ink-ghost dark:text-gray-500' : IIF(NOT rc.mensajes.Seen, DE('text-accent font-medium'), DE('text-ink-ghost dark:text-gray-500'))#">
                            #dateTimeFormat(rc.mensajes.DateTime, "dd/MM/yyyy HH:mm")#
                        </span>
                        <cfif NOT structKeyExists(rc, 'esSalida') AND NOT rc.mensajes.Seen>
                            <div class="w-2 h-2 rounded-full bg-accent"></div>
                        </cfif>
                    </div>

                </a>
            </cfloop>
        </cfif>
        <cfif structKeyExists(rc, 'totalPages') AND rc.totalPages GT 1>
            <cfset rangoInicio = max(1, rc.page - 2)>
            <cfset rangoFin    = min(rc.totalPages, rc.page + 2)>

            <div class="flex items-center justify-between px-6 py-4 border-t border-line dark:border-gray-700">

                <!--- Flecha izquierda --->
                <cfif rc.page GT 1>
                    <a href="?action=main.home&page=#rc.page - 1#"
                    class="inline-flex items-center justify-center w-8 h-8 rounded-lg border border-line dark:border-gray-700 text-sm text-ink-ghost dark:text-gray-400 hover:border-ink dark:hover:border-gray-400 transition no-underline">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <polyline points="15 18 9 12 15 6"/>
                        </svg>
                    </a>
                <cfelse>
                    <div class="w-8 h-8"></div>
                </cfif>

                <!--- Números centrados --->
                <div class="flex items-center gap-2">
                    <cfloop from="#rangoInicio#" to="#rangoFin#" index="i">
                        <a href="?action=main.home&page=#i#"
                        class="inline-flex items-center justify-center w-8 h-8 rounded-lg text-sm transition no-underline
                                #i EQ rc.page ? 'bg-[##a83a22] text-white' : 'border border-line dark:border-gray-700 text-ink-ghost dark:text-gray-400 hover:border-ink dark:hover:border-gray-400'#">
                            #i#
                        </a>
                    </cfloop>
                </div>

                <!--- Flecha derecha --->
                <cfif rc.page LT rc.totalPages>
                    <a href="?action=main.home&page=#rc.page + 1#"
                    class="inline-flex items-center justify-center w-8 h-8 rounded-lg border border-line dark:border-gray-700 text-sm text-ink-ghost dark:text-gray-400 hover:border-ink dark:hover:border-gray-400 transition no-underline">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <polyline points="9 18 15 12 9 6"/>
                        </svg>
                    </a>
                <cfelse>
                    <div class="w-8 h-8"></div>
                </cfif>

            </div>
        </cfif>
    </div>
</div>
</cfoutput>