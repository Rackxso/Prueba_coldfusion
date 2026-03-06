component {

    this.name = "PruebaMensajesTests";
    this.sessionManagement = true;

    this.mappings = {
        "/tests"   : expandPath( "./" ),
        "/app"     : expandPath( "../app" ),
        "/testbox" : expandPath( "../testbox" )
    };

}