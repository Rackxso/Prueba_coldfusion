component {
    variables.fw = "";
    property name="message"; 
    function login(struct rc) {
        try{
            rc.errors=[];
            if (structKeyExists(rc, "usuario")) {
                if (rc.usuario == "admin" && rc.password == "1234") {
                    session.logueado = true;
                    session.usuario = rc.usuario;
                    cflocation(url="?action=main.home", addtoken=false);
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
    
    function toggleLang(rc) {
        session.lang = (session.lang == "es") ? "en" : "es";
        var returnAction = structKeyExists(rc, "returnAction") ? rc.returnAction : "main.home";
        variables.fw.redirect(returnAction);
    }

    function home(rc) {
        var messageService = new models.services.message();
        rc.mensajes = messageService.getAllMessagesArr();

        rc.noLeidos = 0;
        for (var m in rc.mensajes) {
            if (!m.leido) rc.noLeidos++;
        }
    }
    function viewMessage(rc) {
        var messageService = new models.services.message();
        rc.mensaje = messageService.getMessageArr(id);
    }
    // function viewMessage(rc) {
    //     rc.mensaje = {id: 1, remitente: "prueba"};
    // }
}