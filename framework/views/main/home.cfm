<cfinclude template="/views/lang/#session.lang#.cfm">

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
<div class="max-w-3xl mx-auto px-6 py-10">

    <!--- Título + botones --->
    <div class="flex items-end justify-between flex-wrap gap-4 mb-8 fade-up">
        <div>
            <h1 class="font-display text-4xl font-bold leading-none">#lang.bandeja#</h1>
            <p class="text-xs text-ink-ghost font-light mt-1.5">
                #arrayLen(rc.mensajes)# #lang.mensajes# &mdash; #rc.noLeidos# #lang.sinLeer#
            </p>
        </div>
        <div class="flex gap-3">
            <a href="?action=main.toggleLang"
               class="inline-flex items-center gap-2 px-5 py-2.5 rounded-lg text-sm font-medium bg-white text-ink border border-line transition-all duration-200 hover:border-ink hover:bg-paper-warm no-underline">
                #lang.idioma#
            </a>
            <a href="?action=contactos.lista"
               class="inline-flex items-center gap-2 px-5 py-2.5 rounded-lg text-sm font-medium bg-white text-ink border border-line transition-all duration-200 hover:border-ink hover:bg-paper-warm no-underline">
                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/>
                    <circle cx="9" cy="7" r="4"/>
                    <path d="M23 21v-2a4 4 0 0 0-3-3.87"/>
                    <path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                </svg>
                #lang.verContactos#
            </a>
            <a href="?action=mensaje.nuevo"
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
    <div class="bg-white border border-line rounded-2xl overflow-hidden fade-up-delayed">

        <!--- Toolbar --->
        <div class="flex items-center justify-between px-6 py-3.5 border-b border-line">
            <span class="text-xs text-ink-ghost">
                <strong class="text-accent font-medium">#rc.noLeidos#</strong> #lang.sinLeer# de #arrayLen(rc.mensajes)#
            </span>
            <input type="text" placeholder="#lang.buscar#"
                   class="border border-line rounded-md px-3 py-1.5 text-xs text-ink bg-paper w-48 outline-none transition-colors duration-200 focus:border-accent placeholder:text-ink-ghost">
        </div>

        <cfif arrayLen(rc.mensajes) EQ 0>
            <div class="text-center py-16 px-8 text-ink-ghost">
                <svg class="mx-auto mb-3 opacity-30" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                    <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/>
                    <polyline points="22,6 12,13 2,6"/>
                </svg>
                <p class="text-sm">#lang.noMensajes#</p>
            </div>
        <cfelse>
            <cfloop array="#rc.mensajes#" item="msg">
                <a href="?action=main.viewMessage&id=#msg.id#"
                   class="message-row #IIF(NOT msg.leido, DE('unread'), DE(''))# grid items-center gap-4 px-6 py-4 border-b border-line last:border-b-0 transition-colors duration-150 hover:bg-paper no-underline text-inherit"
                   style="grid-template-columns: 44px 1fr auto;">

                    <div class="w-11 h-11 rounded-full flex items-center justify-center text-xs font-medium tracking-wide flex-shrink-0 border
                        #IIF(NOT msg.leido, DE('bg-accent-soft text-accent border-transparent'), DE('bg-paper-warm text-ink-soft border-line'))#">
                        #msg.avatar#
                    </div>

                    <div class="min-w-0">
                        <div class="text-sm mb-0.5 #IIF(NOT msg.leido, DE('font-semibold text-ink'), DE('font-medium text-ink-soft'))#">
                            #msg.remitente#
                        </div>
                        <div class="text-xs mb-0.5 truncate #IIF(NOT msg.leido, DE('text-ink font-medium'), DE('text-ink-soft'))#">
                            #msg.asunto#
                        </div>
                        <div class="text-xs text-ink-ghost truncate">#msg.preview#</div>
                    </div>

                    <div class="flex flex-col items-end gap-1.5 flex-shrink-0">
                        <span class="text-xs whitespace-nowrap #IIF(NOT msg.leido, DE('text-accent font-medium'), DE('text-ink-ghost'))#">
                            #dateTimeFormat(msg.fecha, "dd/MM/yyyy HH:mm")#
                        </span>
                        <cfif NOT msg.leido>
                            <div class="w-2 h-2 rounded-full bg-accent"></div>
                        </cfif>
                    </div>

                </a>
            </cfloop>
        </cfif>

    </div>
</div>
</cfoutput>