<cfinclude template="/app/views/lang/#session.lang#.cfm">
<cfset esDesdeSalida = structKeyExists(rc, "from") AND rc.from EQ "salida">

<style>
    @keyframes fadeUp {
        from { opacity: 0; transform: translateY(12px); }
        to   { opacity: 1; transform: translateY(0); }
    }
    .fade-up         { animation: fadeUp 0.4s ease both; }
    .fade-up-delayed { animation: fadeUp 0.4s ease 0.1s both; }
</style>

<cfoutput>
<div class="max-w-3xl mx-auto px-6 py-10">

    <!--- Cabecera --->
    <div class="flex items-center justify-between flex-wrap gap-4 mb-8 fade-up">
        <a href="?action=#esDesdeSalida ? 'main.bandejaSalida' : 'main.home'#"
           class="inline-flex items-center gap-2 text-sm text-ink-ghost dark:text-gray-400 hover:text-ink dark:hover:text-gray-200 transition-colors duration-200 no-underline">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <polyline points="15 18 9 12 15 6"/>
            </svg>
            #esDesdeSalida ? lang.volverBandeja : lang.volverBandeja#
        </a>
        <div class="flex gap-3">
            <cfif NOT esDesdeSalida>
                <a href="?action=main.nuevoMensaje&idTo=#rc.mensaje.refSender#"
                   class="inline-flex items-center gap-2 px-5 py-2.5 rounded-lg text-sm font-medium bg-[##a83a22] text-white transition-all duration-200 hover:bg-[##a83a22] hover:-translate-y-px hover:shadow-lg no-underline">
                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="9 17 4 12 9 7"/>
                        <path d="M20 18v-2a4 4 0 0 0-4-4H4"/>
                    </svg>
                    #lang.responder#
                </a>
            </cfif>
        </div>
    </div>

    <!--- Tarjeta del mensaje --->
    <div class="bg-white dark:bg-gray-800 border border-line dark:border-gray-700 rounded-2xl overflow-hidden fade-up-delayed">

        <!--- Asunto --->
        <div class="px-8 pt-8 pb-6 border-b border-line dark:border-gray-700">
            <h1 class="font-display text-2xl font-bold text-ink dark:text-white leading-snug mb-5">
                #rc.mensaje.Subject#
            </h1>

            <!--- Info remitente/destinatario --->
            <div class="flex items-center justify-between flex-wrap gap-3">
                <div class="flex items-center gap-3">
                    <div class="w-10 h-10 rounded-full flex items-center justify-center text-xs font-medium tracking-wide flex-shrink-0 border bg-paper-warm dark:bg-gray-700 text-ink-soft dark:text-gray-400 border-line dark:border-gray-600">
                        #rc.mensaje.Nickname#
                    </div>
                    <div>
                        <div class="text-sm font-semibold text-ink dark:text-white">#rc.mensaje.Nickname#</div>
                        <div class="text-xs text-ink-ghost dark:text-gray-400">
                            #esDesdeSalida ? lang.para : lang.de#
                        </div>
                    </div>
                </div>
                <span class="text-xs text-ink-ghost dark:text-gray-400">
                    #dateTimeFormat(rc.mensaje.DateTime, "dd/MM/yyyy HH:mm")#
                </span>
            </div>
        </div>

        <!--- Cuerpo --->
        <div class="px-8 py-8">
            <p class="text-sm text-ink dark:text-gray-300 leading-relaxed">#rc.mensaje.Body#</p>
        </div>

    </div>

</div>
</cfoutput>