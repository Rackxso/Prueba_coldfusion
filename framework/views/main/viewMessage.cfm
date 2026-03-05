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
        <a href="?action=main.home"
           class="inline-flex items-center gap-2 text-sm text-ink-ghost hover:text-ink transition-colors duration-200 no-underline">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <polyline points="15 18 9 12 15 6"/>
            </svg>
            Volver a la bandeja
        </a>
        <div class="flex gap-3">
            <button class="inline-flex items-center gap-2 px-5 py-2.5 rounded-lg text-sm font-medium bg-white text-ink border border-line transition-all duration-200 hover:border-ink hover:bg-paper-warm">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <polyline points="3 6 5 6 21 6"/>
                    <path d="M19 6l-1 14H6L5 6"/>
                    <path d="M10 11v6M14 11v6"/>
                    <path d="M9 6V4h6v2"/>
                </svg>
                Eliminar
            </button>
            <a href="?action=mensaje.nuevo"
               class="inline-flex items-center gap-2 px-5 py-2.5 rounded-lg text-sm font-medium bg-[##a83a22] text-white transition-all duration-200 hover:bg-[##a83a22] hover:-translate-y-px hover:shadow-lg no-underline">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M3 10l9-7 9 7v10a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/>
                    <polyline points="9 22 9 12 15 12 15 22"/>
                </svg>
                Responder
            </a>
        </div>
    </div>

    <!--- Tarjeta del mensaje --->
    <div class="bg-white border border-line rounded-2xl overflow-hidden fade-up-delayed">

        <!--- Asunto --->
        <div class="px-8 pt-8 pb-6 border-b border-line">
            <h1 class="font-display text-2xl font-bold text-ink leading-snug mb-5">
                #rc.mensaje.asunto#
            </h1>

            <!--- Info del remitente --->
            <div class="flex items-center justify-between flex-wrap gap-3">
                <div class="flex items-center gap-3">
                    <div class="w-10 h-10 rounded-full flex items-center justify-center text-xs font-medium tracking-wide flex-shrink-0 border
                        #IIF(NOT rc.mensaje.leido, DE('bg-accent-soft text-accent border-transparent'), DE('bg-paper-warm text-ink-soft border-line'))#">
                        #rc.mensaje.avatar#
                    </div>
                    <div>
                        <div class="text-sm font-semibold text-ink">#rc.mensaje.remitente#</div>
                        <div class="text-xs text-ink-ghost">Para: mí</div>
                    </div>
                </div>
                <div class="flex items-center gap-3">
                    <cfif NOT rc.mensaje.leido>
                        <span class="inline-flex items-center gap-1.5 text-xs font-medium text-accent bg-accent-soft px-2.5 py-1 rounded-full">
                            <div class="w-1.5 h-1.5 rounded-full bg-accent"></div>
                            Sin leer
                        </span>
                    </cfif>
                    <span class="text-xs text-ink-ghost">#dateTimeFormat(rc.mensaje.fecha, "dd/MM/yyyy HH:mm")#</span>
                </div>
            </div>
        </div>

        <!--- Cuerpo del mensaje --->
        <div class="px-8 py-8">
            <p class="text-sm text-ink leading-relaxed">#rc.mensaje.mensaje#</p>
        </div>

    </div>

</div>
</cfoutput>