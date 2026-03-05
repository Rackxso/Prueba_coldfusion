component {
    variables.fw = "";
    property name="message"; 
    function login(struct rc) {
        if (structKeyExists(rc, "usuario")) {
            if (validarCredenciales(rc.usuario, rc.password)) {
                session.logueado = true;
                session.usuario = rc.usuario;
                location(url="?action=main.home", addToken=false);
            } else {
                rc.error = "Usuario o contraseña incorrectos";
            }
        }
    }

    function validarCredenciales(usuario, password) {
        return usuario == "admin" && password == "1234";
    }

    function logout(struct rc) {
        sessionInvalidate();
        cflocation(url="?action=main.login", addtoken=false);
    }
    
    function toggleLang(rc) {
        session.lang = (session.lang == "es") ? "en" : "es";
        var returnAction = structKeyExists(rc, "returnAction") ? rc.returnAction : "main.home";
        location(url="?action=#returnAction#", addToken=false);
    }

    function toggleTheme(rc) {
        session.theme = (session.theme == "light") ? "dark" : "light";
        var returnAction = structKeyExists(rc, "returnAction") ? rc.returnAction : "main.home";
        location(url="?action=#returnAction#", addToken=false);
    }
    function testdb(rc) {
    // vacía, FW/1 solo necesita que exista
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