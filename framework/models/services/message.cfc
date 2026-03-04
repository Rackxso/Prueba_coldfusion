component {
    mensajes = [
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
    function getAllMessagesArr(){
        return mensajes;
    }
    function getMessageArr( string id ){
        return mensajes[id];
    }
    function getAllMessages(){
        var dbPath = expandPath("/db/miAppDB.db");
        var resultado = "";

        queryExecute(
            "SELECT 
                m.id,
                m.chat_id,
                m.remitente,
                m.asunto,
                m.preview,
                m.fecha,
                m.leido,
                m.avatar
            FROM mensajes m
            ORDER BY m.fecha DESC",
            [],
            {
                datasource = {
                    class = "org.sqlite.JDBC",
                    connectionString = "jdbc:sqlite:" & dbPath
                }
            }
        );
        
        return resultado;
    }
    function getMessage( string id ){
        return mensajes[id];
    }
    function createMessage(){
        return "Create a new message";
    }
    function updateMessage( string id ){
        return "Update the message with id #id#";
    }
    function getMessage( string id ){
        return "Delete the message with id #id#";
    }
}