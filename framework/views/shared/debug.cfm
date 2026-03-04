<cfif structKeyExists(rc, "errors") AND arrayLen(rc.errors) GT 0>
    <div class="fixed bottom-4 right-4 w-[480px] z-50">
        <div class="bg-red-200 border border-red-600 text-red-600 rounded-xl shadow-2xl overflow-hidden">
            <!--- Header --->
            <div class="flex items-center gap-2 px-4 py-3">
                <span class="font-mono font-bold text-sm">
                <cfoutput>
                    [DEBUG] #arrayLen(rc.errors)# error(s) encontrado(s)
                </cfoutput>
                </span>
            </div>
            <!--- Lista de errores --->
            <div class="p-4 space-y-3 max-h-72 overflow-y-auto">
                <cfloop array="#rc.errors#" item="err">
                <div class="bg-red-300 border border-red-600 rounded-lg p-3 font-mono text-xs">
                    <cfoutput>
                        <p class="font-bold">#encodeForHTML(err.type)#</p>
                        <p class="mt-1">#encodeForHTML(err.message)#</p>
                        <cfif len(trim(err.detail))>
                        <p class="mt-1 text-[11px]">#encodeForHTML(err.detail)#</p>
                        </cfif>
                    </cfoutput>
                </div>
                </cfloop>
            </div>
            <!--- rc dump colapsable --->
            <details class="border-t border-red-600">
                <summary class="px-4 py-2 font-mono text-xs cursor-pointer bg-red-300 hover:bg-red-200">
                Ver rc completo
                </summary>
                <div class="p-4 bg-red-200">
                <cfdump var="#rc#" label="Request Context (rc)" expand="false">
                </div>
            </details>
        </div>
    </div>
</cfif>