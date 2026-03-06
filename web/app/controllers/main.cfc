component {

    function login(struct rc) {
        if ( structKeyExists( rc, "usuario" ) ) {
            var auth = new app.models.services.auth();
            if ( auth.validarCredenciales( rc.usuario, rc.password ) ) {
                session.logueado = true;
                session.usuario  = rc.usuario;
                location( url="?action=main.home", addToken=false );
            } else {
                rc.error = "Usuario o contraseña incorrectos";
            }
        }
    }

    function logout(struct rc) {
        var auth = new app.models.services.auth();
        var redirectUrl = auth.logout();
        location( url=redirectUrl, addToken=false );
    }

    function toggleLang(struct rc) {
    var toggle = new app.models.services.settings();
    session.lang = toggle.toggleLang( session.lang );
    var returnTo = structKeyExists( rc, "returnAction" ) ? rc.returnAction : "main.home";
    location( url="?action=#returnTo#", addToken=false );
}

function toggleTheme(struct rc) {
    var toggle = new app.models.services.settings();
    session.theme = toggle.toggleTheme( session.theme );
    var returnTo = structKeyExists( rc, "returnAction" ) ? rc.returnAction : "main.home";
    location( url="?action=#returnTo#", addToken=false );
}

    function home(struct rc) {
        var messageService = new app.models.services.message();
        var resultado = messageService.getAllMessagesArr();
        rc.mensajes = resultado.data;

        rc.noLeidos = 0;
        for (var m in rc.mensajes) {
            if ( !m.leido ) rc.noLeidos++;
        }
    }

    function viewMessage(struct rc) {
        var messageService = new app.models.services.message();
        var resultado = messageService.getMessageArr( rc.id );
        rc.mensaje = resultado.data;
    }

    function test(struct rc) {
        var contactService = new app.models.services.contacts();
        rc.contacts = contactService.getAllContacts();
        rc.contact  = contactService.getContact( 1 );
    }

    function error( struct rc ) {
        rc.exception = request.exception;
    }

}