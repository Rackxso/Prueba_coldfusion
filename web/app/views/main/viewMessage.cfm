<cfinclude template="/app/views/lang/#session.lang#.cfm">
<cfparam name="rc.esSalida" default="false">
<cfparam name="rc.contacto" default="">
<cfparam name="rc.idChat"   default="">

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
    <div class="mb-6 fade-up">
        <a href="?action=#rc.esSalida ? 'main.bandejaSalida' : 'main.home'#"
           class="inline-flex items-center gap-2 text-sm text-ink-ghost dark:text-gray-400 hover:text-ink dark:hover:text-gray-200 transition-colors duration-200 no-underline mb-4">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <polyline points="15 18 9 12 15 6"/>
            </svg>
            #lang.volverBandeja#
        </a>
        <h1 class="font-display text-2xl font-bold text-ink dark:text-white">
            #rc.mensajes.recordCount GT 0 ? rc.mensajes.Subject[1] : ''#
        </h1>
        <p class="text-xs text-ink-ghost dark:text-gray-400 mt-1">
            #rc.mensajes.recordCount# #rc.mensajes.recordCount EQ 1 ? 'mensaje' : 'mensajes'#
        </p>
    </div>

    <!--- Hilo de mensajes --->
    <div class="flex flex-col gap-3 fade-up-delayed mb-4">
        <cfloop query="rc.mensajes">
            <cfset esMio = rc.mensajes.refSender EQ session.idUser>

            <div class="bg-white dark:bg-gray-800 border border-line dark:border-gray-700 rounded-2xl overflow-hidden">

                <!--- Cabecera del mensaje --->
                <div class="flex items-center justify-between px-6 py-4 cursor-pointer hover:bg-paper dark:hover:bg-gray-750 transition-colors"
                     onclick="toggleMessage(this)">
                    <div class="flex items-center gap-3 min-w-0">
                        <div class="w-8 h-8 rounded-full flex items-center justify-center text-xs font-medium flex-shrink-0 border
                                    #esMio ? 'bg-[##a83a22] text-white border-[##a83a22]' : 'bg-paper-warm dark:bg-gray-700 text-ink-soft dark:text-gray-400 border-line dark:border-gray-600'#">
                            Hola
                        </div>
                        <div class="min-w-0">
                            <span class="text-sm font-medium text-ink dark:text-white">
                                #esMio ? 'Tu' : "hola"#
                            </span>
                            <span class="text-xs text-ink-ghost dark:text-gray-500 ml-2 message-preview truncate">
                                #left(rc.mensajes.Body, 60)##len(rc.mensajes.Body) GT 60 ? '...' : ''#
                            </span>
                        </div>
                    </div>
                    <span class="text-xs text-ink-ghost dark:text-gray-500 flex-shrink-0 ml-4">
                        #dateTimeFormat(rc.mensajes.DateTime, "dd/MM/yyyy HH:mm")#
                    </span>
                </div>

                <!--- Cuerpo del mensaje (colapsado por defecto excepto el último) --->
                <div class="message-body px-6 pb-6 #rc.mensajes.currentRow EQ rc.mensajes.recordCount ? '' : 'hidden'#">
                    <div class="border-t border-line dark:border-gray-700 pt-4">
                        <p class="text-sm text-ink dark:text-gray-300 leading-relaxed whitespace-pre-wrap">#rc.mensajes.Body#</p>
                    </div>
                </div>

            </div>
        </cfloop>
    </div>

    <!--- Caja de respuesta --->
    <div class="bg-white dark:bg-gray-800 border border-line dark:border-gray-700 rounded-2xl overflow-hidden fade-up-delayed">
        <div class="px-6 py-4 border-b border-line dark:border-gray-700">
            <p class="text-sm text-ink-ghost dark:text-gray-400">
                #lang.responder# a <span class="font-medium text-ink dark:text-white">#rc.contacto#</span>
            </p>
        </div>
        <form method="post" action="?action=main.enviarMensaje" class="px-6 py-4 flex flex-col gap-3">
            <input type="hidden" name="idChat"    value="#rc.idChat#">
            <input type="hidden" name="recipient" value="#rc.mensajes.recordCount GT 0 ? (rc.mensajes.refSender[rc.mensajes.recordCount] EQ session.idUser ? rc.mensajes.refRecipient[rc.mensajes.recordCount] : rc.mensajes.refSender[rc.mensajes.recordCount]) : ''#">
            <input type="hidden" name="subject"   value="Re: #rc.mensajes.recordCount GT 0 ? rc.mensajes.Subject[1] : ''#">

            <textarea name="body" rows="4"
                      placeholder="#lang.escribeMensaje#"
                      class="w-full border border-line dark:border-gray-600 rounded-xl px-4 py-3 text-sm text-ink dark:text-white bg-paper dark:bg-gray-700 outline-none focus:border-accent placeholder:text-ink-ghost dark:placeholder:text-gray-500 transition resize-none"></textarea>

            <div class="flex justify-end">
                <button type="submit"
                        class="inline-flex items-center gap-2 px-5 py-2.5 rounded-lg text-sm font-medium bg-[##a83a22] text-white hover:opacity-80 transition-opacity">
                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <line x1="22" y1="2" x2="11" y2="13"/>
                        <polygon points="22 2 15 22 11 13 2 9 22 2"/>
                    </svg>
                    #lang.enviar#
                </button>
            </div>
        </form>
    </div>

</div>
</cfoutput>

<script>
    function toggleMessage(header) {
        const body    = header.nextElementSibling;
        const preview = header.querySelector('.message-preview');
        const isHidden = body.classList.contains('hidden');

        body.classList.toggle('hidden');
        if (preview) preview.classList.toggle('hidden', isHidden);
    }
</script>