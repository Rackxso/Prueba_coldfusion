component {
    function truncate(string texto) {
        if (len(texto) <= 60) return texto;
        var corte = 60;
        while (corte > 50 && mid(texto, corte, 1) != " ") {
            corte--;
        }
        return left(texto, corte) & "...";
    }

    public struct function getAllMessages(){
        var statusCode = 200;
        var messages = queryExecute("SELECT * FROM message");
        if(messages.recordCount == 0){
            statusCode = 203;
        }
        return { status: statusCode, data: messages };
    }

    public struct function getMessage( string id ){
        var statusCode = 200;
        var message = queryExecute(
            "SELECT * FROM message WHERE IDMessage = :id",
            { id: arguments.id }
        );
        if(message.recordCount == 0){
            return { status: 404};
        }
        return { status: statusCode, data: message };
    }

    public struct function getAllMessagesFromUser(){
        var statusCode = 200;
        var idUser = session.idUser;
        var messages = queryExecute(
            "SELECT m.*, u.Nickname
            FROM message m
            JOIN user u ON m.refSender = u.IDUser
            WHERE m.refSender = :id OR m.refRecipient = :id
            ORDER BY m.DateTime DESC",
            { id: idUser }
        );
        if(messages.recordCount == 0){
            statusCode = 203;
        }
        return { status: statusCode, data: messages };
    }

    public struct function getMessageFromUser( string id ){
        var statusCode = 200;
        var idUser = session.idUser;
        var message = queryExecute(
            "SELECT * FROM message WHERE IDMessage = :id AND (refSender = :idUser OR refRecipient = :idUser)",
            { id: arguments.id, idUser: idUser }
        );
        if(message.recordCount == 0){
            return { status: 404};
        }
        return { status: statusCode, data: message };
    }

    public struct function createMessage( string refRecipient, string subject, string body ){
        var statusCode = 200;
        var idUser = session.idUser;
        if(arguments.refRecipient == idUser){
            return { status: 400};
        }
        var recipientExists = queryExecute(
            "SELECT * FROM user WHERE IDUser = :id",
            { id: arguments.refRecipient }
        );
        if(recipientExists.recordCount == 0){
            return { status: 404};
        }
        queryExecute(
            "INSERT INTO message (refSender, refRecipient, Subject, Body) VALUES (:sender, :recipient, :subject, :body)",
            { sender: idUser, recipient: arguments.refRecipient, subject: arguments.subject, body: arguments.body }
        );
        return { status: statusCode};
    }

    public struct function updateMessage( string id, string subject, string body ){
        var statusCode = 200;
        var idUser = session.idUser;
        var exists = queryExecute(
            "SELECT * FROM message WHERE IDMessage = :id AND refSender = :idUser",
            { id: arguments.id, idUser: idUser }
        );
        if(exists.recordCount == 0){
            return { status: 404};
        }
        queryExecute(
            "UPDATE message SET Subject = :subject, Body = :body WHERE IDMessage = :id",
            { subject: arguments.subject, body: arguments.body, id: arguments.id }
        );
        return { status: statusCode};
    }

    public struct function deleteMessage( string id ){
        var statusCode = 200;
        var idUser = session.idUser;
        var exists = queryExecute(
            "SELECT * FROM message WHERE IDMessage = :id AND (refSender = :idUser OR refRecipient = :idUser)",
            { id: arguments.id, idUser: idUser }
        );
        if(exists.recordCount == 0){
            return { status: 404};
        }
        queryExecute(
            "DELETE FROM message WHERE IDMessage = :id",
            { id: arguments.id }
        );
        return { status: statusCode};
    }

    public struct function markAsSeen( string id ){
        var statusCode = 200;
        var idUser = session.idUser;
        var exists = queryExecute(
            "SELECT * FROM message WHERE IDMessage = :id AND refRecipient = :idUser",
            { id: arguments.id, idUser: idUser }
        );
        if(exists.recordCount == 0){
            return { status: 404};
        }
        queryExecute(
            "UPDATE message SET Seen = 1 WHERE IDMessage = :id",
            { id: arguments.id }
        );
        return { status: statusCode};
    }

    public struct function markAllAsSeen(){
        var statusCode = 200;
        var idUser = session.idUser;
        var exists = queryExecute(
            "SELECT * FROM message WHERE refRecipient = :idUser AND Seen = 0",
            { idUser: idUser }
        );
        if(exists.recordCount == 0){
            return { status: 203};
        }
        queryExecute(
            "UPDATE message SET Seen = 1 WHERE refRecipient = :idUser",
            { idUser: idUser }
        );
        return { status: statusCode};
    }

    public struct function markAllAsSeenFromContact( string idContact ){
        var statusCode = 200;
        var idUser = session.idUser;
        var exists = queryExecute(
            "SELECT * FROM message WHERE refSender = :idContact AND refRecipient = :idUser AND Seen = 0",
            { idContact: arguments.idContact, idUser: idUser }
        );
        if(exists.recordCount == 0){
            return { status: 203};
        }
        queryExecute(
            "UPDATE message SET Seen = 1 WHERE refSender = :idContact AND refRecipient = :idUser",
            { idContact: arguments.idContact, idUser: idUser }
        );
        return { status: statusCode};
    }

    public struct function getConversation( string idContact ){
        var statusCode = 200;
        var idUser = session.idUser;
        var messages = queryExecute(
            "SELECT * FROM message
            WHERE (refSender = :idUser AND refRecipient = :idContact)
            OR (refSender = :idContact AND refRecipient = :idUser)
            ORDER BY DateTime ASC",
            { idUser: idUser, idContact: arguments.idContact }
        );
        if(messages.recordCount == 0){
            statusCode = 203;
        }
        return { status: statusCode, data: messages };
    }

    public struct function getUnreadMessages(){
        var statusCode = 200;
        var idUser = session.idUser;
        var messages = queryExecute(
            "SELECT * FROM message WHERE refRecipient = :idUser AND Seen = 0",
            { idUser: idUser }
        );
        if(messages.recordCount == 0){
            statusCode = 203;
        }
        return { status: statusCode, data: messages };
    }

    public struct function getUnreadCount(){
        var statusCode = 200;
        var idUser = session.idUser;
        var result = queryExecute(
            "SELECT COUNT(*) as total FROM message WHERE refRecipient = :idUser AND Seen = 0",
            { idUser: idUser }
        );
        return { status: statusCode, data: result.total };
    }    

    public struct function getMessagesByChat( string idChat ){
        var statusCode = 200;
        var idUser = session.idUser;
        var messages = queryExecute(
            "SELECT * FROM message
            WHERE iDChat = :idChat
            AND (refSender = :idUser OR refRecipient = :idUser)
            ORDER BY DateTime ASC",
            { idChat: arguments.idChat, idUser: idUser }
        );
        if(messages.recordCount == 0){
            statusCode = 203;
        }
        return { status: statusCode, data: messages };
    }

    public struct function getSenderNick( string idMessage ){
        var statusCode = 200;
        var result = queryExecute(
            "SELECT u.Nickname
            FROM message m
            JOIN user u ON m.refSender = u.IDUser
            WHERE m.IDMessage = :id",
            { id: arguments.idMessage }
        );
        if(result.recordCount == 0){
            return { status: 404};
        }
        return { status: statusCode, data: result.Nickname };
    }
}