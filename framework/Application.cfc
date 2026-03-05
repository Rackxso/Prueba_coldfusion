component extends="one" {
    // Version: FW/1 4.3.0

    this.name = hash( getBaseTemplatePath() );
    this.sessionManagement = true;
    this.mappings["/models"] = expandPath("./models");
    this.mappings["/views"] = expandPath("./views");

    // this.javaSettings = {
    //     loadPaths : [ expandPath("/framework/db/") ],
    //     reloadOnChange : false
    // };

    // this.datasources["miAppDB"] = {
    //     type          : "other",
    //     class         : "org.sqlite.JDBC",
    //     connectionString : "jdbc:sqlite:" & expandPath("/framework/db/app.db")
    // };

    function _get_framework_one() {
        if ( !structKeyExists( request, '_framework_one' ) ) {
            request._framework_one = new one({
                base           : "/framework"
            });

            // you can specify FW/1 configuration as an argument:
            // request._framework_one = new framework.one({
            //     base : '/app',
            //     trace : true
            // });

            // if you need to override extension points, use
            // MyApplication.cfc for those and then do:
            // request._framework_one = new MyApplication({
            //     base : '/app',
            //     trace : true
            // });

        }
        return request._framework_one;
    }

    function setupRequest() {
        var fw = _get_framework_one();
        var accion = fw.getAction();

        if (!structKeyExists(session, "logueado") || !session.logueado) {
            if (accion != "main.login") {
                fw.redirect("main.login");
            }
        }
    }

    function onApplicationStart() {
        return _get_framework_one().onApplicationStart();
    }
    function onError( exception, event ) {
        var fw = _get_framework_one();

        request._debug_exception = {
            type       : arguments.exception.type,
            message    : arguments.exception.message,
            detail     : arguments.exception.detail ?: "",
            stackTrace : arguments.exception.stackTrace ?: "",
            event      : arguments.event ?: ""
        };

        return fw.onError( arguments.exception, arguments.event );
    }
    function onRequest( targetPath ) {
        return _get_framework_one().onRequest( targetPath );
    }
    function onRequestEnd() {
        return _get_framework_one().onRequestEnd();
    }
    function onRequestStart( targetPath ) {
    var fw = _get_framework_one();

    session.lang = session.lang ?: "en";
    session.theme = session.theme ?: "light";

    var accion = structKeyExists(url, "action") ? url.action : "main.home";

    var accionesPublicas = ["main.login", "main.toggleLang", "main.toggleTheme"];

    if (!structKeyExists(session, "logueado") || !session.logueado) {
        if (!arrayFindNoCase(accionesPublicas, accion)) {
            location(url="?action=main.login", addToken=false);
            return;
        }
    }

    return _get_framework_one().onRequestStart( targetPath );
}
    function onSessionStart() {
        session.lang = "en";
        return _get_framework_one().onSessionStart();
    }
}