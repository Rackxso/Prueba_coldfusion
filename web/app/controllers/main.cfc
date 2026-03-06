component {

    function login(struct rc) {
        if ( structKeyExists( rc, "usuario" ) ) {
            var auth = new app.models.services.auth();
            var loginValido = auth.login( rc.usuario, rc.password );
            if ( loginValido.estado ) {
                session.idUser  = loginValido.id;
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
        var messageService = new app.models.services.messages();
        rc.mensajes = messageService.getAllMessagesFromUser().data;
        rc.noLeidos = messageService.getUnreadCount().data;
        rc.messageService = messageService;

        var userService = new app.models.services.users();
        rc.userNickname = userService.getCurrentUserNickname().data.Nickname; 
        rc.userService = userService;
    }

    function viewMessage(struct rc) {
        var messageService = new app.models.services.messages();
        var resultado = messageService.getMessageFromUser( rc.id );
        rc.mensaje = resultado.data;
    }

    function test(struct rc) {
        var contactService = new app.models.services.contacts();
    }

    function error( struct rc ) {
        rc.exception = request.exception;
    }

}