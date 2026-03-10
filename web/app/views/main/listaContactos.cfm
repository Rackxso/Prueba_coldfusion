<cfinclude template="/app/views/lang/#session.lang#.cfm">

<style>
    @keyframes fadeUp {
        from { opacity: 0; transform: translateY(12px); }
        to   { opacity: 1; transform: translateY(0); }
    }
    @keyframes fadeIn {
        from { opacity: 0; }
        to   { opacity: 1; }
    }
    @keyframes slideUp {
        from { opacity: 0; transform: translateY(20px) scale(0.98); }
        to   { opacity: 1; transform: translateY(0) scale(1); }
    }
    .fade-up         { animation: fadeUp 0.4s ease both; }
    .fade-up-delayed { animation: fadeUp 0.4s ease 0.1s both; }

    #contactModal {
        display: none;
        position: fixed;
        inset: 0;
        z-index: 50;
        align-items: center;
        justify-content: center;
    }
    #contactModal.open { display: flex; }

    .modal-backdrop {
        position: absolute;
        inset: 0;
        background: rgba(0,0,0,0.45);
        animation: fadeIn 0.2s ease both;
    }
    .modal-box {
        position: relative;
        z-index: 10;
        animation: slideUp 0.25s ease both;
    }
    .btn-action {
        display: inline-flex;
        align-items: center;
        justify-content: center;
        width: 30px;
        height: 30px;
        border-radius: 8px;
        transition: background 0.15s, color 0.15s;
        cursor: pointer;
        border: none;
        background: transparent;
    }
    .btn-delete:hover { background: #fef2f2; color: #ef4444; }
</style>

<cfoutput>
<div class="max-w-4xl mx-auto px-6 py-10">

    <!--- Título + botón agregar --->
    <div class="mb-8 fade-up flex items-start justify-between gap-4">
        <div>
            <h1 class="font-display text-4xl font-bold leading-none text-ink dark:text-white">Contactos</h1>
            <p class="text-xs text-ink-ghost dark:text-gray-400 font-light mt-1.5">
                #arrayLen(rc.contactos)# contactos
            </p>
        </div>
        <button onclick="openModal()"
                class="inline-flex items-center gap-2 px-4 py-2 rounded-xl bg-ink dark:bg-white text-white dark:text-gray-900 text-sm font-medium transition-opacity hover:opacity-80 flex-shrink-0">
            <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                <line x1="12" y1="5" x2="12" y2="19"/><line x1="5" y1="12" x2="19" y2="12"/>
            </svg>
            Agregar contacto
        </button>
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
                <div class="grid items-center gap-4 px-6 py-4 border-b border-line dark:border-gray-700 last:border-b-0"
                     style="grid-template-columns: 44px 1fr auto;">

                    <!--- Avatar --->
                    <div class="w-11 h-11 rounded-full flex items-center justify-center text-xs font-medium tracking-wide flex-shrink-0 border bg-paper-warm text-ink-soft border-line dark:border-gray-600 dark:bg-gray-700 dark:text-gray-400">
                        #rc.userService.getInitials(user.Nickname[1])#
                    </div>

                    <!--- Info --->
                    <a href="?action=main.nuevoMensaje&idTo=#user.IDUser[1]#"
                       class="min-w-0 no-underline text-inherit transition-opacity hover:opacity-70">
                        <div class="text-sm font-medium text-ink dark:text-white mb-0.5">
                            #user.Nickname[1]#
                        </div>
                        <div class="text-xs text-ink-ghost dark:text-gray-500 truncate">
                            #user.Email[1]#
                        </div>
                    </a>

                    <!--- Borrar --->
                    <a href="?action=main.eliminarContacto&id=#user.IDUser[1]#"
                       class="btn-action btn-delete text-ink-ghost dark:text-gray-500 no-underline"
                       title="Eliminar contacto">
                        <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <polyline points="3 6 5 6 21 6"/>
                            <path d="M19 6l-1 14a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2L5 6"/>
                            <path d="M10 11v6M14 11v6"/>
                            <path d="M9 6V4a1 1 0 0 1 1-1h4a1 1 0 0 1 1 1v2"/>
                        </svg>
                    </a>

                </div>
            </cfloop>
        </cfif>

    </div>
</div>

<!--- ══════════════════════════════════════
      MODAL: Agregar contacto
      ══════════════════════════════════════ --->
<div id="contactModal" role="dialog" aria-modal="true" aria-labelledby="modalTitle">
    <div class="modal-backdrop" onclick="closeModal()"></div>
    <div class="modal-box w-full max-w-md mx-4">
        <div class="bg-white dark:bg-gray-800 rounded-2xl shadow-xl border border-line dark:border-gray-700 overflow-hidden">

            <div class="flex items-center justify-between px-6 py-5 border-b border-line dark:border-gray-700">
                <h2 id="modalTitle" class="text-base font-semibold text-ink dark:text-white">
                    Agregar contacto
                </h2>
                <button onclick="closeModal()" class="btn-action text-ink-ghost dark:text-gray-500 hover:bg-paper dark:hover:bg-gray-700">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <line x1="18" y1="6" x2="6" y2="18"/><line x1="6" y1="6" x2="18" y2="18"/>
                    </svg>
                </button>
            </div>

            <form method="post" action="?action=main.agregarContacto">
                <div class="px-6 py-5">
                    <label for="contactEmail" class="text-xs font-medium text-ink-ghost dark:text-gray-400 uppercase tracking-wide">
                        Email
                    </label>
                    <input type="email" id="contactEmail" name="email" required
                           placeholder="ej. juan@ejemplo.com"
                           class="mt-1.5 w-full px-3.5 py-2.5 rounded-xl text-sm bg-paper dark:bg-gray-700 border border-line dark:border-gray-600 text-ink dark:text-white placeholder-ink-ghost dark:placeholder-gray-500 focus:outline-none focus:ring-2 focus:ring-ink/20 dark:focus:ring-white/20 transition">
                </div>

                <div class="px-6 py-4 border-t border-line dark:border-gray-700 flex items-center justify-end gap-3">
                    <button type="button" onclick="closeModal()"
                            class="px-4 py-2 rounded-xl text-sm text-ink-ghost dark:text-gray-400 hover:bg-paper dark:hover:bg-gray-700 transition">
                        Cancelar
                    </button>
                    <button type="submit"
                            class="px-5 py-2 rounded-xl bg-ink dark:bg-white text-white dark:text-gray-900 text-sm font-medium hover:opacity-80 transition-opacity">
                        Agregar
                    </button>
                </div>
            </form>

        </div>
    </div>
</div>

</cfoutput>

<script>
    function openModal() {
        const modal = document.getElementById('contactModal');
        modal.classList.add('open');
        setTimeout(() => document.getElementById('contactEmail').focus(), 100);
    }

    function closeModal() {
        document.getElementById('contactModal').classList.remove('open');
        document.getElementById('contactEmail').value = '';
    }

    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') closeModal();
    });
</script>