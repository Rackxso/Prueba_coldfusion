component {

    this.name = "PruebaMensajesTests";
    this.sessionManagement = true;
    this.sessionTimeout = createTimeSpan(0, 0, 30, 0);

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