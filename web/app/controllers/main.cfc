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

    function home( struct rc ) {
        var messageService = new app.models.services.messages();
        var page = structKeyExists( rc, 'page' ) ? rc.page : 1;
        var search = structKeyExists( rc, 'search' ) ? trim( rc.search ) : "";

        var resultado = messageService.getAllMessagesFromUser( page = page, search = search );
        var noLeidos  = messageService.getUnreadCount();

        if ( resultado.status EQ 200 ) {
            rc.mensajes    = resultado.data;
            rc.page        = resultado.page;
            rc.totalPages  = resultado.totalPages;
        } else {
            rc.mensajes    = queryNew("");
            rc.page        = 1;
            rc.totalPages  = 1;
        }
        rc.noLeidos = noLeidos.data;
        rc.userService = new app.models.services.users();
        rc.messageService = messageService;
        rc.search = search;
    }

    function bandejaSalida(struct rc) {
        var messageService = new app.models.services.messages();
        rc.mensajes = messageService.getAllMessagesSentFromUser().data;
        rc.noLeidos = 0;
        rc.messageService = messageService;
        rc.esSalida = true;

        var userService = new app.models.services.users();
        rc.userService = userService;
    }

    function viewMessage(struct rc) {
        var messageService = new app.models.services.messages();
        var esSalida = structKeyExists(rc, "from") AND rc.from EQ "salida";
        
        if (esSalida) {
            var resultado = messageService.getSentMessageFromUser(rc.id);
        } else {
            var resultado = messageService.getMessageFromUser(rc.id);
            if (resultado.status EQ 200) {
                messageService.markAsSeen(rc);
            }
        }

        if (resultado.status NEQ 200) {
            location(url="?action=main.home", addToken=false);
            return;
        }
    

        rc.mensajes = messageService.getMessagesByChat( { idChat: resultado.data.idChat } ).data;    
        rc.esSalida = esSalida;
        rc.contacto = resultado.data.Nickname;
        rc.idChat   = resultado.data.idChat;
    }

    function marcarTodosLeidos(struct rc) {
       var messageService = new app.models.services.messages();
        messageService.markAllAsSeen();
        location(url="?action=main.home", addToken=false);
    }

    function listaContactos(struct rc){
        var contactService = new app.models.services.contacts();
        var userService = new app.models.services.users();
        rc.userService = userService; 
        var idContactos = contactService.getAllContactsFromUser().data;
        var usuarios = [];

        for (var contacto in idContactos) {
            arrayAppend(usuarios, userService.getUser(contacto.IDContact).data);
        }

        rc.contactos = usuarios;
    }


    function nuevoMensaje(struct rc){
        var contactService = new app.models.services.contacts();
        var userService = new app.models.services.users();
        var idContactos = contactService.getAllContactsFromUser().data;
        var usuarios = [];
        for(var contacto in idContactos){
            arrayAppend(usuarios, userService.getUser(contacto.IDContact).data);
        }
        rc.contactos = usuarios;
        if(!structKeyExists(rc, "idTo")){
            rc.idTo = "";
        }
    }

    function enviarMensaje(rc) {
        if (structKeyExists(rc, "idTo")) {
            rc.recipient = rc.idTo;
        }

        var messageService = new app.models.services.messages();
        var result = messageService.createMessage(rc);

        if (result.status == 404) {
            rc.error = "Faltan campos obligatorios o el destinatario no existe.";
            rc.view = "main.nuevoMensaje";
            return;
        }

        if (result.status == 400) {
            rc.error = "No puedes enviarte un mensaje a ti mismo.";
            rc.view = "main.nuevoMensaje";
            return;
        }

        if (result.status == 200) {
            location("?action=main.home");
            return;
        }

        rc.error = "Ha ocurrido un error inesperado.";
        rc.view = "main.nuevoMensaje";
    }

    function before(struct rc) {
        if(structKeyExists(session, "idUser")) {
            var userService = new app.models.services.users();
            var userData = userService.getUser(session.idUser);
            rc.userNickname = userData.data.Nickname;
        }
    }

    function test(struct rc) {
        var contactService = new app.models.services.contacts();
    }

    function error( struct rc ) {
        rc.exception = request.exception;
    }

    function agregarContacto( struct rc ) {
        if ( structKeyExists( rc, "email" ) AND len( trim( rc.email ) ) ) {
            var userService  = new app.models.services.users();
            var contactService = new app.models.services.contacts();

            var usuario = userService.getUserByEmail( rc.email );

            if ( usuario.status EQ 200 ) {
                contactService.createContact( { idContact: usuario.data.IDUser[1] } );
            }
        }

        location( url="?action=main.listaContactos", addToken=false );
    }

    function eliminarContacto( struct rc ) {
        if ( structKeyExists( rc, "id" ) ) {
            var contactService = new app.models.services.contacts();
            contactService.deleteContact( { idContact: rc.id } );
        }

        location( url="?action=main.listaContactos", addToken=false );
    }
}