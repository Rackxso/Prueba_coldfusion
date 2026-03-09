component {
    private struct function findMissingKeys(struct rc, array requiredKeys){
        for(var key in requiredKeys){
            if(!structKeyExists(rc, key)){
                return { found: true, message: "Falta el campo requerido: #key#" };
            }
        }
        return { found: false };
    }

    public function truncate(string texto) {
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

    public struct function getMessage(string id){
        var message = queryExecute(
            "SELECT * FROM message WHERE IDMessage = :id",
            { id: arguments.id }
        ); 
        if(message.recordCount == 0){
            return { status: 203 };
        }
        return { status: 200, data: message };
    }

    public struct function getAllMessagesFromUser(){
        var statusCode = 200;
        var messages = queryExecute(
            "SELECT m.*, u.Nickname
            FROM message m
            JOIN user u ON m.refSender = u.IDUser
            WHERE m.refRecipient = :id
            ORDER BY m.DateTime DESC",
            { id: session.idUser }
        );
        if(messages.recordCount == 0){
            statusCode = 203;
        }
        return { status: statusCode, data: messages };
    }

    public struct function getAllMessagesSentFromUser(){
        var statusCode = 200;
        var messages = queryExecute(
            "SELECT m.*, u.Nickname
            FROM message m
            JOIN user u ON m.refSender = u.IDUser
            WHERE m.refSender = :id
            ORDER BY m.DateTime DESC",
            { id: session.idUser }
        );
        if(messages.recordCount == 0){
            statusCode = 203;
        }
        return { status: statusCode, data: messages };
    }

    public struct function getMessageFromUser(required id) {
    var statusCode = 200;
    var message = queryExecute(
        "SELECT m.*, u.Nickname
        FROM message m
        JOIN user u ON m.refSender = u.IDUser
        WHERE m.IDMessage = :id AND m.refRecipient = :idUser",
        { id: arguments.id, idUser: session.idUser }
    );

    if (message.recordCount == 0) {
        return { status: 404 };
    }
    return { status: statusCode, data: message };
}

    public struct function getSentMessageFromUser(required id) {
        var statusCode = 200;
        var message = queryExecute(
            "SELECT m.*, u.Nickname
            FROM message m
            JOIN user u ON m.refRecipient = u.IDUser
            WHERE m.IDMessage = :id AND m.refSender = :idUser",
            { id: id, idUser: session.idUser }
        );
        if (message.recordCount == 0) {
            return { status: 404 };
        }
        return { status: statusCode, data: message };
    }

    public struct function createMessage(struct rc){
        var areThereMissingKeys = findMissingKeys(rc, ["recipient", "subject", "body"]);
        if(areThereMissingKeys.found){
            return { status: 404 };
        }
        if(rc.recipient == session.idUser){
            return { status: 400};
        }
        var recipientExists = queryExecute(
            "SELECT * FROM user WHERE IDUser = :id",
            { id: rc.recipient }
        );
        if(recipientExists.recordCount == 0){
            return { status: 404};
        }
        queryExecute(
            "INSERT INTO message (refSender, refRecipient, Subject, Body) VALUES (:sender, :recipient, :subject, :body)",
            { sender: session.idUser, recipient: rc.recipient, subject: rc.subject, body: rc.body }
        );
        return { status: 200};
    }

    public struct function updateMessage(struct rc){
        var statusCode = 200;
        var exists = queryExecute(
            "SELECT * FROM message WHERE IDMessage = :id AND refSender = :idUser",
            { id: rc.id, idUser: session.idUser }
        );
        if(exists.recordCount == 0){
            return { status: 404};
        }
        queryExecute(
            "UPDATE message SET Subject = :subject, Body = :body WHERE IDMessage = :id",
            { subject: rc.subject, body: rc.body, id: rc.id }
        );
        return { status: statusCode};
    }

    public struct function deleteMessage(string id){
        var exists = queryExecute(
            "SELECT * FROM message WHERE IDMessage = :id AND (refSender = :idUser OR refRecipient = :idUser)",
            { id: arguments.id, idUser: session.idUser }
        );
        if(exists.recordCount == 0){
            return { status: 404};
        }
        queryExecute(
            "DELETE FROM message WHERE IDMessage = :id",
            { id: arguments.id }
        );
        return { status: 200};
    }

    public struct function markAsSeen(struct rc){
        var statusCode = 200;
        var exists = queryExecute(
            "SELECT * FROM message WHERE IDMessage = :id AND refRecipient = :idUser",
            { id: rc.id, idUser: session.idUser }
        );
        if(exists.recordCount == 0){
            return { status: 404};
        }
        queryExecute(
            "UPDATE message SET Seen = 1 WHERE IDMessage = :id",
            { id: rc.id }
        );
        return { status: statusCode};
    }

    public struct function markAllAsSeen(){
        var statusCode = 200;
        var exists = queryExecute(
            "SELECT * FROM message WHERE refRecipient = :idUser AND Seen = 0",
            { idUser: session.idUser }
        );
        if(exists.recordCount == 0){
            return { status: 203};
        }
        queryExecute(
            "UPDATE message SET Seen = 1 WHERE refRecipient = :idUser",
            { idUser: session.idUser }
        );
        return { status: statusCode};
    }

    public struct function markAllAsSeenFromContact(struct rc){
        var statusCode = 200;
        var exists = queryExecute(
            "SELECT * FROM message WHERE refSender = :idContact AND refRecipient = :idUser AND Seen = 0",
            { idContact: rc.idContact, idUser: session.idUser }
        );
        if(exists.recordCount == 0){
            return { status: 203};
        }
        queryExecute(
            "UPDATE message SET Seen = 1 WHERE refSender = :idContact AND refRecipient = :idUser",
            { idContact: rc.idContact, idUser: session.idUser }
        );
        return { status: statusCode};
    }

    public struct function getConversation(struct rc){
        var statusCode = 200;
        var messages = queryExecute(
            "SELECT * FROM message
            WHERE (refSender = :idUser AND refRecipient = :idContact)
            OR (refSender = :idContact AND refRecipient = :idUser)
            ORDER BY DateTime ASC",
            { idUser: session.idUser, idContact: rc.idContact }
        );
        if(messages.recordCount == 0){
            statusCode = 203;
        }
        return { status: statusCode, data: messages };
    }

    public struct function getUnreadMessages(){
        var statusCode = 200;
        var messages = queryExecute(
            "SELECT * FROM message WHERE refRecipient = :idUser AND Seen = 0",
            { idUser: session.idUser }
        );
        if(messages.recordCount == 0){
            statusCode = 203;
        }
        return { status: statusCode, data: messages };
    }

    public struct function getUnreadCount(){
        var statusCode = 200;
        var result = queryExecute(
            "SELECT COUNT(*) as total FROM message WHERE refRecipient = :idUser AND Seen = 0",
            { idUser: session.idUser }
        );
        return { status: statusCode, data: result.total };
    }    

    public struct function getMessagesByChat(struct rc){
        var statusCode = 200;
        var messages = queryExecute(
            "SELECT * FROM message
            WHERE iDChat = :idChat
            AND (refSender = :idUser OR refRecipient = :idUser)
            ORDER BY DateTime ASC",
            { idChat: rc.idChat, idUser: session.idUser }
        );
        if(messages.recordCount == 0){
            statusCode = 203;
        }
        return { status: statusCode, data: messages };
    }

    public struct function getSenderNick(struct rc){
        var statusCode = 200;
        var result = queryExecute(
            "SELECT u.Nickname
            FROM message m
            JOIN user u ON m.refSender = u.IDUser
            WHERE m.IDMessage = :id",
            { id: rc.idMessage }
        );
        if(result.recordCount == 0){
            return { status: 404};
        }
        return { status: statusCode, data: result.Nickname };
    }
}