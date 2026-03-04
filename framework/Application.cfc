component extends="one" {
    // Version: FW/1 4.3.0

    // copy this to your application root to use as your Application.cfc
    // or incorporate the logic below into your existing Application.cfc

    // you can provide a specific application name if you want:
    this.name = hash( getBaseTemplatePath() );

    // any other application settings:
    this.sessionManagement = true;

    // set up per-application mappings as needed:
    // this.mappings[ '/framework' ] = expandPath( '../path/to/framework' );
    // this.mappings[ '/app' ] expandPath( '../path/to/app' );
    this.mappings["/models"] = expandPath("./models");

    this.javaSettings = {
        loadPaths : [ expandPath("/framework/db/") ],
        reloadOnChange : false
    };

    this.datasources["miAppDB"] = {
        type          : "other",
        class         : "org.sqlite.JDBC",
        connectionString : "jdbc:sqlite:" & expandPath("/framework/db/app.db")
    };

    function _get_framework_one() {
        if ( !structKeyExists( request, '_framework_one' ) ) {

            // create your FW/1 application:
            request._framework_one = new one({
                base           : "/framework",
                unhandledPaths : "/framework/setup.cfm"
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

    // delegation of lifecycle methods to FW/1:
    function onApplicationStart() {
        return _get_framework_one().onApplicationStart();
    }
    function onError( exception, event ) {
        var fw = _get_framework_one();

        // Guardamos el error en el request scope (disponible en toda la petición)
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
        return _get_framework_one().onRequestStart( targetPath );
    }
    function onSessionStart() {
        return _get_framework_one().onSessionStart();
    }
}
