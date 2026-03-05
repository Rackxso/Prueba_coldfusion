component {
    variables.fw = "";
    property name="message"; 
    function login(struct rc) {
        if (structKeyExists(rc, "usuario")) {
            var auth = new models.services.auth();
            if (auth.validarCredenciales(rc.usuario, rc.password)) {
                session.logueado = true;
                session.usuario = rc.usuario;
                location(url="?action=main.home", addToken=false);
            } else {
                rc.error = "Usuario o contraseña incorrectos";
            }
        }
    }

    

    function logout( rc ) {
        var auth = new framework.models.services.auth();
        var url = auth.logout();
        cflocation( url=url, addtoken=false );
    }
    
    function toggleLang(rc) {
        var toggle = new models.services.settings();
        session.lang = toggle.toggleLang(session.lang);
        var returnAction = structKeyExists(rc, "returnAction") ? rc.returnAction : "main.home";
        location(url="?action=#returnAction#", addToken=false);
    }

    function toggleTheme(rc) {
        var toggle = new models.services.settings();
        session.theme = toggle.toggleTheme(session.theme);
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

    function test(rc) {
        var contactService = new models.services.contacts();
        rc.contacts = contactService.getAllContacts();
        rc.contact = contactService.getContact(1);
    }
}