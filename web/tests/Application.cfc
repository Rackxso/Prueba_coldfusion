component {

    this.name = "PruebaMensajesTests";
    this.sessionManagement = false;

    this.mappings = {
    "/tests"    : expandPath( "./" ),
    "/app"      : expandPath( "../app" ),
    "/testbox"  : expandPath( "../testbox" )
};

}