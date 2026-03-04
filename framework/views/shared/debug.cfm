<cfif structKeyExists(rc, "errors") AND arrayLen(rc.errors) GT 0>
    <div class="fixed bottom-4 right-4 w-[480px] z-50">
        <div class="bg-red-950 border border-red-500 rounded-xl shadow-2xl overflow-hidden">

        <!--- Header --->
        <div class="flex items-center gap-2 bg-red-900 px-4 py-3">
            <span class="text-red-400 text-lg">⚠</span>
            <span class="text-red-100 font-mono font-bold text-sm">
            <cfoutput>
                [DEBUG] #arrayLen(rc.errors)# error(s) encontrado(s)
            </cfoutput>
            </span>
        </div>

        <!--- Lista de errores --->
        <div class="p-4 space-y-3 max-h-72 overflow-y-auto">
            <cfloop array="#rc.errors#" item="err">
            <div class="bg-red-900/40 border border-red-700 rounded-lg p-3 font-mono text-xs">
                <cfoutput>
                    <p class="text-red-300 font-bold">#encodeForHTML(err.type)#</p>
                    <p class="text-red-100 mt-1">#encodeForHTML(err.message)#</p>
                    <cfif len(trim(err.detail))>
                    <p class="text-red-400 mt-1 text-[11px]">#encodeForHTML(err.detail)#</p>
                    </cfif>
                </cfoutput>
            </div>
            </cfloop>
        </div>

        <!--- rc dump colapsable --->
        <details class="border-t border-red-800">
            <summary class="px-4 py-2 text-red-400 font-mono text-xs cursor-pointer hover:bg-red-900/50">
            Ver rc completo
            </summary>
            <div class="p-4 bg-black/30">
            <cfdump var="#rc#" label="Request Context (rc)" expand="false">
            </div>
        </details>

        </div>
    </div>
</cfif>