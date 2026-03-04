component {

    function login(struct rc) {
        try{
            // throw( type="PruebaDebug", message="El panel de debug funciona!", detail="Este es el detalle del error de prueba");
            rc.errors=[];
            if (structKeyExists(rc, "usuario")) {
                if (rc.usuario == "admin" && rc.password == "1234") {
                    session.logueado = true;
                    session.usuario = rc.usuario;
                    cflocation(url="?action=main.home2", addtoken=false);
                } else {
                    rc.error = "Usuario o contraseña incorrectos";
                }
            }
        } catch ( any error ) {
            rc.errors=[{
                type: error.type,
                message: error.message,
                detail: error.detail,
            }]
        }
    }

    function logout(struct rc) {
        sessionInvalidate();
        cflocation(url="?action=main.login", addtoken=false);
    }

    
function home(struct rc) {
    if (NOT structKeyExists(session, "usuario")) {
        variables.fw.redirect("main.login");
    }
}

}
