<!--- layout.cfm --->
<!DOCTYPE html>
<cfoutput>
<html lang="es" class="#session.theme == 'dark' ? 'dark' : ''#">
</cfoutput>
<head>
    <script src="https://cdn.tailwindcss.com"></script>
    <script>
    tailwind.config = {
        darkMode: 'class',
        theme: {
            extend: {
                colors: {
                    'paper': '#f5f2ee',
                    'ink':   '#1a1a1a',
                    'ink-ghost': '#9c9c9c',
                    'line':  '#e5e2de',
                    'accent': '#a83a22'
                }
            }
        }
    }
    </script>
</head>

<body class="bg-paper dark:bg-gray-900 font-sans min-h-screen">
    <cfinclude template="../views/main/header.cfm">
    <cfoutput>#view("shared/debug")#</cfoutput>
    <main>
        <cfoutput>#body#</cfoutput>
    </main>
</body>
</html>