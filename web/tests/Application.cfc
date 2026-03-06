component {

    this.name = "PruebaMensajesTests";
    this.sessionManagement = true;

    this.datasources = {
        "app": {
            "type"     : "mysql",
            "host"     : "127.0.0.1",
            "port"     : 3306,
            "username" : "root",
            "password" : "",
            "database" : "mensajesdb"
        }
    };

    this.datasource = "app";

    this.mappings = {
        "/tests"   : expandPath( "./" ),
        "/app"     : expandPath( "../app" ),
        "/testbox" : expandPath( "../testbox" )
    };

    function onSessionStart() {
        session.lang  = "es";
        session.theme = "light";
    }
}