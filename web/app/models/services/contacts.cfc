component {
    private struct function findMissingKeys(struct rc, array requiredKeys){
        for(var key in requiredKeys){
            if(!structKeyExists(rc, key)){
                return { found: true, message: "Falta el campo requerido: #key#" };
            }
        }
        return { found: false };
    }
    
    public struct function getAllContacts(){
        var contacts = queryExecute("SELECT * FROM contact"); 
        if(contacts.recordCount == 0){
            return { status: 203 };
        }
        return { status: 200, data: contacts };
    }

    public struct function getContact( string id ){
        var contact = queryExecute(
            "SELECT * FROM contact WHERE idContact = :id", 
            { id: arguments.id }
        );
        if(contact.recordCount == 0){
            return { status: 203 };
        }
        return { status: 200, data: contact };
    }

    public struct function getAllContactsFromUser(){
        var contacts = queryExecute(
            "SELECT * FROM contact WHERE idUser = :id", 
            { id: session.idUser }
        ); 
        if(contacts.recordCount == 0){
            return { status: 203 };
        }
        return { status: 200, data: contacts };
    }

    public struct function getContactFromUser( string id ){
        var statusCode = 200;
        var contact = queryExecute(
            "SELECT * FROM contact WHERE idUser = :idUser AND idContact = :idContact", 
            { idUser: session.idUser, idContact: id }
        );
        if(contact.recordCount == 0){
            return { status: 203 };
        }
        return { status: 200, data: contact };
    }

    public struct function createContact( struct rc ){
        var areThereMissingKeys = findMissingKeys(rc, ["idContact"]);
        if(areThereMissingKeys.found){
            return { status: 404 };
        }
        var existsUser = queryExecute(
            "SELECT * FROM user WHERE IDuser = :id",
            { id: rc.idContact }
        );
        if( existsUser.recordCount == 0 ){
            return { status: 404 };
        }
        var existsContact = queryExecute(
            "SELECT * FROM contact WHERE idUser = :idUser AND idContact = :idContact",
            { idUser: session.idUser, idContact: rc.idContact }
        );
        if( existsContact.recordCount != 0 ){
            return { status: 400 };
        }
        queryExecute(
            "INSERT INTO contact (idUser, idContact) VALUES (:idUser, :idContact)",
            { idUser: session.idUser, idContact: rc.idContact }
        );
        return { status: 200 };
    }

    public struct function updateContact( struct rc ){
        var areThereMissingKeys = findMissingKeys(rc, ["idContact", "newIdContact"]);
        if(areThereMissingKeys.found){
            return { status: 404 };
        }
        var exists = queryExecute(
            "SELECT * FROM contact WHERE idUser = :idUser AND idContact = :idContact",
            { idUser: session.idUser, idContact: rc.idContact }
        );
        if( exists.recordCount == 0 ){
            return { status: 404 };
        }
        var existsUser = queryExecute(
            "SELECT * FROM user WHERE IDuser = :id",
            { id: rc.newIdContact }
        );
        if(existsUser.recordCount == 0){
            return { status: 404 };
        }
        queryExecute(
            "UPDATE contact SET idContact = :newIdContact WHERE idUser = :idUser AND idContact = :idContact",
            { idUser: session.idUser, idContact: rc.idContact, newIdContact: rc.newIdContact }
        );
        return { status: 200};
    }

    public struct function deleteContact( struct rc ){
        var areThereMissingKeys = findMissingKeys(rc, ["idContact"]);
        if(areThereMissingKeys.found){
            return { status: 404 };
        }
        var exists = queryExecute(
            "SELECT * FROM contact WHERE idUser = :idUser AND idContact = :idContact",
            { idUser: session.idUser, idContact: rc.idContact }
        );
        if( exists.recordCount == 0 ){
            return { status: 404};
        }
        queryExecute(
            "DELETE FROM contact WHERE idUser = :idUser AND idContact = :idContact",
            { idUser: session.idUser, idContact: rc.idContact }
        );
        return { status: 200};
    }
}