component extends="framework.one" {

    this.name = "PruebaMensajes";
    this.sessionManagement = true;
    this.sessionTimeout = createTimeSpan(0, 1, 0, 0);

    this.datasources = {
        "app": {
            "type": "mysql",
            "host": "127.0.0.1",
            "port": 3306,
            "username": "root",
            "password": "",
            "database": "mensajesdb"
        }
    }

    this.datasource = "app";

    this.mappings = {
        "/app"       : expandPath( "./app" ),
        "/framework" : expandPath( "./framework" )
    };

    variables.framework = {
        action            : "action",
        defaultSection    : "main",
        defaultItem       : "login",
        controllersFolder : "app/controllers",
        layoutsFolder     : "app/layouts",
        viewsFolder       : "app/views",
        baseURL           : "rewrite",
        preflightOptions  : false
    };

    function setupRequest() {
        var accionActual     = structKeyExists( url, 'action' ) ? url.action : 'main.login';
        var accionesPublicas = [ 'main.login', 'main.toggleLang', 'main.toggleTheme' ];

        if ( NOT structKeyExists( session, 'idUser' ) AND NOT arrayContains( accionesPublicas, accionActual ) ) {
            location( url="?action=main.login", addToken=false );
        }
    }

    function onSessionStart() {
        session.lang  = "es";
        session.theme = "light";
    }

    function onError( exception, eventName ) {
        if ( structKeyExists( exception, 'type' ) AND exception.type EQ 'FW1.viewNotFound' ) {
            return view( 'shared/error' );
        }
        writeDump( exception );
        abort;
    }

    public any function onMissingView( struct rc ) {
        return view( 'shared/error' );
    }

}