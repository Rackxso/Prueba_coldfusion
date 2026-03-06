component {
    variables.mensajes = [
        {
            id: 1, 
            remitente: "Carlos Méndez", 
            asunto: "Reunión de equipo",
            mensaje: "Hola, quería confirmar la reunión del viernes a las 10am. Sé que todos tenemos agendas muy apretadas esta semana, pero creo que es importante que nos juntemos para revisar el avance del proyecto y coordinar los próximos pasos. El orden del día incluye una revisión del estado actual de las tareas, una puesta en común sobre los bloqueos que ha encontrado cada miembro del equipo y una planificación detallada de los entregables de la próxima quincena. Si alguien no puede asistir en ese horario, por favor que me lo haga saber antes del jueves para intentar buscar una alternativa. También quería comentar que el cliente ha pedido una demo preliminar para finales de mes, así que necesitamos asegurarnos de que la parte visual esté presentable. Por favor, revisad vuestras tareas asignadas y venid con un resumen del estado. Gracias a todos por el esfuerzo.",
            fecha: now(), 
            leido: false, 
            avatar: "CM", 
            chat: 1},
        {id: 2, remitente: "Ana Torres", asunto: "Informe mensual adjunto", 
        mensaje: "Te envío el informe correspondiente al mes de febrero para tu revisión. En él encontrarás un resumen ejecutivo con los principales indicadores de rendimiento, el desglose por departamentos y una comparativa respecto al mes anterior. Los resultados generales han sido positivos, especialmente en el área de ventas, donde hemos superado el objetivo en un doce por ciento. Sin embargo, el área de soporte muestra una ligera bajada en la satisfacción del cliente que conviene analizar. He incluido también una sección de recomendaciones con tres acciones concretas que el equipo directivo podría considerar para el próximo trimestre. Si tienes alguna pregunta sobre la metodología utilizada o quieres que amplíe algún punto en concreto, no dudes en decírmelo. Quedo a tu disposición para una reunión de seguimiento cuando lo consideres oportuno. Un saludo.",
        fecha: dateAdd("n", -86, now()), leido: false, avatar: "AT", chat: 2},
        {id: 3, remitente: "Luis Paredes", asunto: "Actualización del sistema", 
        mensaje: "El equipo de TI ha programado un mantenimiento para el domingo a partir de las 22:00 horas. Durante este tiempo, los sistemas de gestión interna, el correo corporativo y la plataforma de archivos compartidos estarán temporalmente fuera de servicio. Estimamos que el corte durará entre cuatro y seis horas, aunque en condiciones óptimas podría concluir antes. El objetivo de esta actualización es aplicar los parches de seguridad pendientes, migrar la base de datos a la nueva versión y mejorar el rendimiento general del servidor. Os pedimos que, antes del sábado a mediodía, guardéis localmente cualquier documento en el que estéis trabajando para evitar pérdidas de información. Si tenéis alguna duda o necesitáis acceso urgente durante ese periodo, podéis contactar con el equipo de guardia a través del número de emergencias que está publicado en la intranet. Gracias por vuestra comprensión y paciencia.",
        fecha: dateAdd("d", -1, now()), leido: true, avatar: "LP", chat: 1},
        {id: 4, remitente: "Sofía Ruiz", asunto: "Re: Propuesta de diseño", 
        mensaje: "Me parece excelente la propuesta. Solo tengo un par de comentarios que espero sean de utilidad. En primer lugar, creo que la paleta de colores principal encaja muy bien con la identidad de marca, aunque quizás valdría la pena explorar una variante más oscura para los elementos de fondo en modo noche. En segundo lugar, la tipografía elegida para los títulos me parece acertada, pero en cuerpo de texto me resulta algo difícil de leer en tamaños pequeños; os propongo valorar una alternativa con mejor rendimiento en pantalla. Por lo demás, el flujo de navegación está muy bien pensado y la arquitectura de la información es clara e intuitiva. El cliente quedará satisfecho con este enfoque. Si queréis, podemos hacer una revisión conjunta el martes por la tarde y así cerramos los últimos flecos antes de enviar la versión definitiva. Quedamos en contacto.",
        fecha: dateAdd("d", -2, now()), leido: true, avatar: "SR", chat: 2},
        {id: 5, remitente: "Martín Flores", asunto: "Solicitud de vacaciones", 
        mensaje: "Quería solicitar formalmente los días del 15 al 22 de abril como días de descanso. He revisado el calendario del equipo y no coincide con ninguna entrega crítica ni con la ausencia de otro compañero, por lo que creo que no debería suponer ningún problema para la operativa habitual. En caso de ser aprobada la solicitud, me comprometo a dejar todas mis tareas al día antes de marcharme y a documentar el estado de los proyectos en curso para que cualquier compañero pueda retomar el trabajo sin dificultad. También estaré disponible por correo electrónico en caso de urgencia, aunque intentaré desconectar en la medida de lo posible. Si necesitáis que aplace algún día o que modifique el periodo, no hay ningún problema en hablarlo. Quedo a la espera de vuestra confirmación. Muchas gracias de antemano.",
        fecha: dateAdd("d", -3, now()), leido: true, avatar: "MF", chat: 1}
    ];  

    function truncate(string texto) {
        if (len(texto) <= 60) return texto;
        var corte = 60;
        while (corte > 50 && mid(texto, corte, 1) != " ") {
            corte--;
        }
        return left(texto, corte) & "...";
    }

    function getAllMessagesArr() {
        var result = [];
        for (var m in variables.mensajes) {
            var item = duplicate(m);
            item.preview = truncate(m.mensaje);
            arrayAppend(result, item);
        }
        return { "status": 200, "data": result };
    }

    function getMessageArr(numeric id) {
        return variables.mensajes[id];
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
    function deleteMessage( string id ){
    return "Delete the message with id #id#";
}
}