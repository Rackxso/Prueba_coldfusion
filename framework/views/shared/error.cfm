<!--- Buscamos el error donde FW/1 lo haya puesto --->
<cfif structKeyExists(rc, "exception")>
  <cfset err = rc.exception />
<cfelseif structKeyExists(rc, "fw1exception")>
  <cfset err = rc.fw1exception />
<cfelse>
  <!--- Fallback: mostramos todo el rc para investigar --->
  <cfdump var="#rc#" label="rc completo — buscando la excepción" />
  <cfabort />
</cfif>

<div class="min-h-screen bg-gray-950 flex items-center justify-center p-6">
  <div class="w-full max-w-2xl">

    <!--- Header --->
    <div class="flex items-center gap-3 mb-6">
      <span class="text-4xl">💥</span>
      <div>
        <h1 class="text-red-400 font-mono font-bold text-xl">Error de aplicación</h1>
        <p class="text-gray-500 font-mono text-sm">FW/1 atrapó una excepción no controlada</p>
      </div>
    </div>

    <!--- Cuerpo del error --->
    <div class="bg-red-950 border border-red-700 rounded-xl overflow-hidden shadow-2xl">

      <!--- Tipo + Mensaje --->
      <div class="bg-red-900/60 px-6 py-4 border-b border-red-800">
        <p class="text-red-300 font-mono text-xs uppercase tracking-widest mb-1">
          #encodeForHTML(err.type)#
        </p>
        <p class="text-white font-mono text-base font-semibold">
          #encodeForHTML(err.message)#
        </p>
      </div>

      <!--- Detail --->
      <cfif len(trim(err.detail))>
        <div class="px-6 py-4 border-b border-red-900">
          <p class="text-red-400 font-mono text-xs uppercase tracking-widest mb-1">Detail</p>
          <p class="text-red-200 font-mono text-sm">#encodeForHTML(err.detail)#</p>
        </div>
      </cfif>

      <!--- Stack trace colapsable --->
      <details class="group">
        <summary class="px-6 py-3 text-red-400 font-mono text-xs cursor-pointer hover:bg-red-900/40 flex items-center gap-2">
          <span>▶</span>
          <span>Stack Trace</span>
        </summary>
        <div class="px-6 py-4 bg-black/40 overflow-x-auto">
          <pre class="text-red-300 font-mono text-xs leading-relaxed whitespace-pre-wrap">#encodeForHTML(err.stackTrace)#</pre>
        </div>
      </details>

    </div>

    <!--- Botón volver --->
    <div class="mt-6 text-center">
      <a href="/" class="inline-block bg-red-800 hover:bg-red-700 text-white font-mono text-sm px-6 py-2 rounded-lg transition-colors">
        ← Volver al inicio
      </a>
    </div>

  </div>
</div>