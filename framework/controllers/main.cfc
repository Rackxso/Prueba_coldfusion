component {

    function login(struct rc) {
        try{
            // throw( type="PruebaDebug", message="El panel de debug funciona!", detail="Este es el detalle del error de prueba");
            // rc.errors=[];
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

    
function home(struct rc) {
    if (NOT structKeyExists(session, "usuario")) {
        variables.fw.redirect("main.login");
    }
    function home(rc) {
        rc.mensajes = [
            {id: 1, remitente: "Carlos Méndez", asunto: "Reunión de equipo", 
             preview: "Hola, quería confirmar la reunión del viernes a las 10am...", 
             fecha: "Hoy, 09:41", leido: false, avatar: "CM"},
            {id: 2, remitente: "Ana Torres", asunto: "Informe mensual adjunto", 
             preview: "Te envío el informe correspondiente al mes de febrero para tu revisión.", 
             fecha: "Hoy, 08:15", leido: false, avatar: "AT"},
            {id: 3, remitente: "Luis Paredes", asunto: "Actualización del sistema", 
             preview: "El equipo de TI ha programado mantenimiento para el domingo.", 
             fecha: "Ayer", leido: true, avatar: "LP"},
            {id: 4, remitente: "Sofía Ruiz", asunto: "Re: Propuesta de diseño", 
             preview: "Me parece excelente la propuesta. Solo tengo un par de comentarios.", 
             fecha: "Lun 02", leido: true, avatar: "SR"},
            {id: 5, remitente: "Martín Flores", asunto: "Solicitud de vacaciones", 
             preview: "Quería solicitar los días del 15 al 22 de abril como días de descanso.", 
             fecha: "Dom 01", leido: true, avatar: "MF"}
        ];

        rc.noLeidos = 0;
        for (var m in rc.mensajes) {
            if (!m.leido) rc.noLeidos++;
        }
    }
}

}
