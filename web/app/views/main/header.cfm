<cfinclude template="/app/views/lang/#session.lang#.cfm">
<cfoutput>
<header class="bg-white dark:bg-gray-800 border-b border-line dark:border-gray-700 px-8 flex items-center justify-between h-16 sticky top-0 z-50">
    <div class="font-display text-2xl tracking-tight text-ink dark:text-white">
        correo<span class="text-accent">.</span>
    </div>

    <!--- Navegación bandeja entrada / salida --->
    <cfif structKeyExists(session, "idUser")>
        <nav class="flex items-center gap-1">
            <cfset esEntrada = CGI.QUERY_STRING does not contain "bandejaSalida">
            <cfset esSalidaNav = CGI.QUERY_STRING contains "bandejaSalida">

            <a href="?action=main.home"
               class="inline-flex items-center gap-2 px-4 py-2 rounded-lg text-xs font-medium transition-colors duration-200 no-underline
                      #esEntrada ? 'bg-accent text-white' : 'text-ink-soft dark:text-gray-400 hover:bg-paper dark:hover:bg-gray-700'#">
                <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/>
                    <polyline points="22,6 12,13 2,6"/>
                </svg>
                #lang.bandeja#
            </a>

            <a href="?action=main.bandejaSalida"
               class="inline-flex items-center gap-2 px-4 py-2 rounded-lg text-xs font-medium transition-colors duration-200 no-underline
                      #esSalidaNav ? 'bg-accent text-white' : 'text-ink-soft dark:text-gray-400 hover:bg-paper dark:hover:bg-gray-700'#">
                <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <line x1="22" y1="2" x2="11" y2="13"/>
                    <polygon points="22 2 15 22 11 13 2 9 22 2"/>
                </svg>
                #lang.bandejaSalida#
            </a>
        </nav>
    </cfif>

    <div class="flex items-center gap-3 text-sm text-ink-soft dark:text-gray-400">
        <cfif structKeyExists(session, "idUser")>
            <cfif structKeyExists(rc, "userNickname")>
                <span class="text-ink dark:text-gray-300">#rc.userNickname#</span>
            </cfif>

            <!--- Menú ajustes --->
            <div class="relative" id="settingsMenu">
                <button onclick="toggleSettings()"
                        class="text-ink-ghost dark:text-gray-400 p-1.5 rounded-full border border-line dark:border-gray-600 transition-colors duration-200 hover:border-accent hover:text-accent flex items-center justify-center">
                    <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="3"/>
                        <path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-4 0v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83-2.83l.06-.06A1.65 1.65 0 0 0 4.68 15a1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1 0-4h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 2.83-2.83l.06.06A1.65 1.65 0 0 0 9 4.68a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 4 0v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 2.83l-.06.06A1.65 1.65 0 0 0 19.4 9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z"/>
                    </svg>
                </button>

                <!--- Dropdown --->
                <div id="settingsDropdown"
                     class="hidden absolute right-0 mt-2 w-44 bg-white dark:bg-gray-800 border border-line dark:border-gray-700 rounded-xl shadow-lg overflow-hidden z-50">

                    <!--- Idioma --->
                    <a href="?action=main.toggleLang"
                       class="flex items-center gap-2.5 px-4 py-2.5 text-xs text-ink dark:text-gray-300 hover:bg-paper dark:hover:bg-gray-700 transition-colors duration-150 no-underline">
                        <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="12" cy="12" r="10"/>
                            <line x1="2" y1="12" x2="22" y2="12"/>
                            <path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/>
                        </svg>
                        #lang.idioma#
                    </a>

                    <!--- Tema --->
                    <a href="?action=main.toggleTheme"
                       class="flex items-center gap-2.5 px-4 py-2.5 text-xs text-ink dark:text-gray-300 hover:bg-paper dark:hover:bg-gray-700 transition-colors duration-150 no-underline">
                        <cfif session.theme == "dark">
                            <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="12" cy="12" r="5"/>
                                <line x1="12" y1="1" x2="12" y2="3"/>
                                <line x1="12" y1="21" x2="12" y2="23"/>
                                <line x1="4.22" y1="4.22" x2="5.64" y2="5.64"/>
                                <line x1="18.36" y1="18.36" x2="19.78" y2="19.78"/>
                                <line x1="1" y1="12" x2="3" y2="12"/>
                                <line x1="21" y1="12" x2="23" y2="12"/>
                                <line x1="4.22" y1="19.78" x2="5.64" y2="18.36"/>
                                <line x1="18.36" y1="5.64" x2="19.78" y2="4.22"/>
                            </svg>
                            #lang.temaClaro#
                        <cfelse>
                            <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z"/>
                            </svg>
                            #lang.temaOscuro#
                        </cfif>
                    </a>

                    <div class="border-t border-line dark:border-gray-700"></div>

                    <!--- Cerrar sesión --->
                    <a href="?action=main.logout"
                       class="flex items-center gap-2.5 px-4 py-2.5 text-xs text-red-500 hover:bg-red-50 dark:hover:bg-red-900/20 transition-colors duration-150 no-underline">
                        <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/>
                            <polyline points="16 17 21 12 16 7"/>
                            <line x1="21" y1="12" x2="9" y2="12"/>
                        </svg>
                        #lang.cerrarSesion#
                    </a>
                </div>
            </div>
        </cfif>
    </div>
</header>

<script>
    function toggleSettings() {
        const dropdown = document.getElementById('settingsDropdown');
        dropdown.classList.toggle('hidden');
    }

    document.addEventListener('click', function(e) {
        const menu = document.getElementById('settingsMenu');
        if (!menu.contains(e.target)) {
            document.getElementById('settingsDropdown').classList.add('hidden');
        }
    });
</script>
</cfoutput>