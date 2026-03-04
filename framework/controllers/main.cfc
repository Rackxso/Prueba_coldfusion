component {

    function login(struct rc) {
    if (structKeyExists(rc, "usuario")) {
        if (rc.usuario == "admin" && rc.password == "1234") {
            session.logueado = true;
            session.usuario = rc.usuario;
            cflocation(url="?action=main.home", addtoken=false);
        } else {
            rc.error = "Usuario o contraseña incorrectos";
        }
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
