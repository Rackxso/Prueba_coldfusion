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
        var messages = queryExecute("SELECT * FROM message");
        if(messages.recordCount == 0){
            return { status: 203 };
        }
        return { status: 200, data: messages };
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

    public struct function getAllMessagesFromUser( numeric page = 1, numeric pageSize = 3, string search = "" ){
        var offset = ( arguments.page - 1 ) * arguments.pageSize;

        var baseParams = { id: session.idUser };
        var baseWhere  = " WHERE m.refRecipient = :id";

        if ( len( trim( arguments.search ) ) ) {
            baseParams.search = "%" & arguments.search & "%";
            baseWhere &= " AND ( m.Subject LIKE :search OR m.Body LIKE :search OR u.Nickname LIKE :search )";
        }

        var messages = queryExecute(
            "SELECT m.*, u.Nickname
            FROM message m
            JOIN user u ON m.refSender = u.IDUser
            #baseWhere#
            ORDER BY m.DateTime DESC
            LIMIT #arguments.pageSize# OFFSET #offset#",
            baseParams
        );

        var totalWhere  = " WHERE refRecipient = :id";
        var totalParams = { id: session.idUser };

        if ( len( trim( arguments.search ) ) ) {
            totalParams.search = "%" & arguments.search & "%";
            totalWhere &= " AND ( Subject LIKE :search OR Body LIKE :search )";
        }

        var total = queryExecute(
            "SELECT COUNT(*) as total FROM message #totalWhere#",
            totalParams
        );

        if( messages.recordCount == 0 ){
            return { status: 203 };
        }
        return {
            status   : 200,
            data     : messages,
            total    : total.total,
            page     : arguments.page,
            pageSize : arguments.pageSize,
            totalPages: ceiling( total.total / arguments.pageSize )
        };
    }

    public struct function getAllMessagesSentFromUser(){
        
        var messages = queryExecute(
            "SELECT m.*, u.Nickname
            FROM message m
            JOIN user u ON m.refSender = u.IDUser
            WHERE m.refSender = :id
            ORDER BY m.DateTime DESC",
            { id: session.idUser }
        );
        if(messages.recordCount == 0){
            return { status: 203 };
        }
        return { status: 200, data: messages };
    }

    public struct function getMessageFromUser(string id) {
    
        var message = queryExecute(
            "SELECT m.*, u.Nickname
            FROM message m
            JOIN user u ON m.refSender = u.IDUser
            WHERE m.IDMessage = :id AND m.refRecipient = :idUser",
            { id: arguments.id, idUser: session.idUser }
        );
        
        if (message.recordCount == 0) {
            return { status: 203 };
        }
        return { status: 200, data: message };
    }

    public struct function getSentMessageFromUser(string id) {
        
        var message = queryExecute(
            "SELECT m.*, u.Nickname
            FROM message m
            JOIN user u ON m.refRecipient = u.IDUser
            WHERE m.IDMessage = :id AND m.refSender = :idUser",
            { id: id, idUser: session.idUser }
        );
        if (message.recordCount == 0) {
            return { status: 203 };
        }
        return { status: 200, data: message };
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
        if( structKeyExists(rc, "idChat") AND len(trim(rc.idChat)) ) {
            var chatId = rc.idChat;
        } else {
            var nextChat = queryExecute(
                "SELECT COALESCE(MAX(iDChat), 0) + 1 AS nextId FROM message"
            );
            var chatId = nextChat.nextId;
        }

        queryExecute(
            "INSERT INTO message (refSender, refRecipient, Subject, Body, iDChat) VALUES (:sender, :recipient, :subject, :body, :idChat)",
            { sender: session.idUser, recipient: rc.recipient, subject: rc.subject, body: rc.body, idChat: chatId }
        );
        return { status: 200};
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
        return { status: 200 };
    }

    public struct function markAllAsSeen(){
        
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
        return { status: 200 };
    }

    public struct function getUnreadCount(){
        
        var result = queryExecute(
            "SELECT COUNT(*) as total FROM message WHERE refRecipient = :idUser AND Seen = 0",
            { idUser: session.idUser }
        );
        return { status: 200, data: result.total };
    }    

    public struct function getMessagesByChat(struct rc){
        
        var messages = queryExecute(
            "SELECT * FROM message
            WHERE iDChat = :idChat
            AND (refSender = :idUser OR refRecipient = :idUser)
            ORDER BY DateTime ASC",
            { idChat: rc.idChat, idUser: session.idUser }
        );
        if(messages.recordCount == 0){
            return { status: 203 };
        }
        return { status: 200, data: messages };
    }
}