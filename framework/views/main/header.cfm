<cfoutput>
<header class="bg-white border-b border-line px-8 flex items-center justify-between h-16 sticky top-0 z-50">
    <div class="font-display text-2xl tracking-tight">
        correo<span class="text-accent">.</span>
    </div>
    <div class="flex items-center gap-3 text-sm text-ink-soft">
        <cfif structKeyExists(session, "usuario")>
            <span>#session.usuario#</span>
            <a href="?action=main.logout"
            class="text-ink-ghost text-xs px-3 py-1 border border-line rounded-full transition-colors duration-200 hover:border-accent hover:text-accent no-underline">
                Salir
            </a>
        </cfif>
    </div>
</header>
</cfoutput>