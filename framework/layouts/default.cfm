<!--- layout.cfm --->
<!DOCTYPE html>
<html lang="es">
<head>
    <script src="https://cdn.tailwindcss.com"></script>
    <!--- tailwind.config, fonts, etc. --->
</head>

<body class="bg-paper font-sans min-h-screen">
    <cfinclude template="../views/shared/header.cfm">
    <cfoutput>#view("shared/debug")#</cfoutput>
    <main>
        <cfoutput>#body#</cfoutput>
    </main>
</body>
</html>