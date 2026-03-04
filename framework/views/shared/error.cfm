<cfif not structKeyExists(request, "_debug_exception")>
  <p class="text-red-300 font-mono p-4">No hay información de error disponible.</p>
  <cfreturn />
</cfif>

<cfset err = request._debug_exception />

<cfoutput>
    <div class="min-h-screen bg-gray-950 flex items-center justify-center p-6">
    <div class="w-full max-w-2xl">

        <div class="flex items-center gap-3 mb-6">
        <div>
            <h1 class="text-red-400 font-mono font-bold text-xl">Error de aplicacion</h1>
            <p class="text-gray-500 font-mono text-sm">
                <cfif len(err.event)>
                    Accion: #encodeForHTML(err.event)#
                <cfelse>
                    FW/1 no estaba inicializado
                </cfif>
            </p>
        </div>
        </div>

        <div class="bg-red-950 border border-red-700 rounded-xl overflow-hidden shadow-2xl">

        <div class="bg-red-900/60 px-6 py-4 border-b border-red-800">
            <p class="text-red-300 font-mono text-xs uppercase tracking-widest mb-1">#encodeForHTML(err.type)#</p>
            <p class="text-white font-mono text-base font-semibold">#encodeForHTML(err.message)#</p>
        </div>

        <cfif len(trim(err.detail))>
            <div class="px-6 py-4 border-b border-red-900">
            <p class="text-red-400 font-mono text-xs uppercase tracking-widest mb-1">Detail</p>
            <p class="text-red-200 font-mono text-sm">#encodeForHTML(err.detail)#</p>
            </div>
        </cfif>

        <details>
            <summary class="px-6 py-3 text-red-400 font-mono text-xs cursor-pointer hover:bg-red-900/40">
            Stack Trace
            </summary>
            <div class="px-6 py-4 bg-black/40 overflow-x-auto">
            <pre class="text-red-300 font-mono text-xs leading-relaxed whitespace-pre-wrap">#encodeForHTML(err.stackTrace)#</pre>
            </div>
        </details>

        </div>

        <div class="mt-6 text-center">
        <a href="?action=main.login" class="inline-block bg-red-800 hover:bg-red-700 text-white font-mono text-sm px-6 py-2 rounded-lg transition-colors">
            Volver al inicio
        </a>
        </div>

    </div>
    </div>
</cfoutput>