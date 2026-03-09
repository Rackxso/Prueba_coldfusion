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
<div class="max-w-3xl mx-auto px-6 py-10">

    <!--- Cabecera --->
    <div class="flex items-center justify-between flex-wrap gap-4 mb-8 fade-up">
        <a href="?action=main.home"
           class="inline-flex items-center gap-2 text-sm text-ink-ghost dark:text-gray-400 hover:text-ink dark:hover:text-gray-200 transition-colors duration-200 no-underline">
            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <polyline points="15 18 9 12 15 6"/>
            </svg>
            #lang.volverBandeja#
        </a>
    </div>

    <!--- Tarjeta del formulario --->
    <div class="bg-white dark:bg-gray-800 border border-line dark:border-gray-700 rounded-2xl overflow-hidden fade-up-delayed">

        <div class="px-8 pt-8 pb-6 border-b border-line dark:border-gray-700">
            <h1 class="font-display text-2xl font-bold text-ink dark:text-white">#lang.nuevoMensaje#</h1>
        </div>

        <form method="post" action="?action=main.enviarMensaje" class="px-8 py-8 flex flex-col gap-5">

            <!--- Para --->
            <div class="flex flex-col gap-1.5">
                <label class="text-xs font-medium text-ink-ghost dark:text-gray-400 uppercase tracking-wide">#lang.para#</label>
                <div class="relative">
                    <select name="recipient"
                        class="w-full border border-line dark:border-gray-600 rounded-lg px-4 py-2.5 text-sm text-ink dark:text-white bg-paper dark:bg-gray-700 outline-none transition-colors duration-200 focus:border-accent appearance-none">
                        <cfloop array="#rc.contactos#" index="contacto">
                            <cfset user = contacto>
                            <option value="#user.IDUser[1]#"
                                #IIF(rc.idTo EQ user.IDUser[1], DE('selected'), DE(''))#>
                                #user.Nickname[1]#
                            </option>
                        </cfloop>
                    </select>
                    <div class="pointer-events-none absolute inset-y-0 right-3 flex items-center text-ink-ghost dark:text-gray-400">
                        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <polyline points="6 9 12 15 18 9"/>
                        </svg>
                    </div>
                </div>
            </div>

            <!--- Asunto --->
            <div class="flex flex-col gap-1.5">
                <label class="text-xs font-medium text-ink-ghost dark:text-gray-400 uppercase tracking-wide">#lang.asunto#</label>
                <input type="text" name="subject"
                    value="#structKeyExists(rc, 'subject') ? rc.subject : ''#"
                    placeholder="#lang.asunto#"
                    class="border border-line dark:border-gray-600 rounded-lg px-4 py-2.5 text-sm text-ink dark:text-white bg-paper dark:bg-gray-700 outline-none transition-colors duration-200 focus:border-accent placeholder:text-ink-ghost dark:placeholder:text-gray-500">
            </div>

            <!--- Cuerpo --->
            <div class="flex flex-col gap-1.5">
                <label class="text-xs font-medium text-ink-ghost dark:text-gray-400 uppercase tracking-wide">#lang.mensaje#</label>
                <textarea name="body" rows="8"
                    placeholder="#lang.escribeMensaje#"
                    class="border border-line dark:border-gray-600 rounded-lg px-4 py-3 text-sm text-ink dark:text-white bg-paper dark:bg-gray-700 outline-none transition-colors duration-200 focus:border-accent placeholder:text-ink-ghost dark:placeholder:text-gray-500 resize-none">#structKeyExists(rc, 'body') ? rc.body : ''#</textarea>
            </div>

            <!--- Botones --->
            <div class="flex justify-end gap-3 pt-2">
                <a href="?action=main.home"
                   class="inline-flex items-center gap-2 px-5 py-2.5 rounded-lg text-sm font-medium bg-white dark:bg-gray-800 text-ink dark:text-gray-300 border border-line dark:border-gray-700 transition-all duration-200 hover:border-ink dark:hover:border-gray-400 hover:bg-paper-warm dark:hover:bg-gray-700 no-underline">
                    #lang.cancelar#
                </a>
                <button type="submit"
                    class="inline-flex items-center gap-2 px-5 py-2.5 rounded-lg text-sm font-medium bg-[##a83a22] text-white transition-all duration-200 hover:bg-[##a83a22] hover:-translate-y-px hover:shadow-lg">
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