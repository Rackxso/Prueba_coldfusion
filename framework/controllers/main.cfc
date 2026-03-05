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
    }

    function toggleTheme(rc) {
        var toggle = new models.services.settings();
        session.theme = toggle.toggleTheme(session.theme);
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

    function test(rc) {
        var contactService = new models.services.contacts();
        rc.contacts = contactService.getAllContacts();
        rc.contact = contactService.getContact(1);
    }
}