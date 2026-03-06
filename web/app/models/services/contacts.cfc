component {
    public struct function getAllContacts(){
        var statusCode = 200;
        var contacts = queryExecute("SELECT * FROM contact"); 
        if(contacts.recordCount === 0){
            statusCode = 203;
        }
        return { status: statusCode, data: contacts };
    }
    public struct function getContact( string id ){
        var statusCode = 200;
        var contact = queryExecute(
            "SELECT * FROM contact WHERE idContact = :id", 
            {id:id}
        );
        return { status: statusCode, data: contact };
    }
    public struct function getAllContactsFromUser(){
        var statusCode = 200;
        var idUser = session.idUser;
        var contacts = queryExecute(
            "SELECT * FROM contact WHERE idUser = :id", 
            {id:idUser}
        ); 
        if(contacts.recordCount === 0){
            statusCode = 203;
        }
        return { status: statusCode, data: contacts };
    }
    public struct function getContactFromUser( string id ){
        var statusCode = 200;
        var idUser = session.idUser;
        var contact = queryExecute(
            "SELECT * FROM contact WHERE idUser = :idUser AND idContact = :idContact", 
            {idUser:idUser, idContact:id}
        );
        return { status: statusCode, data: contact };
    }
    public struct function createContact( string idContact ){
        var statusCode = 200;
        var idUser = session.idUser;
        var exists = queryExecute(
            "SELECT * FROM contact WHERE idUser = :idUser AND idContact = :idContact",
            { idUser: idUser, idContact: idContact }
        );
        if( exists.recordCount > 0 ){
            return { status: 409, data: "El contacto ya existe" };
        }
        queryExecute(
            "INSERT INTO contact (idUser, idContact) VALUES (:idUser, :idContact)",
            { idUser: idUser, idContact: idContact }
        );
        return { status: statusCode, data: "Contacto creado correctamente" };
    }
    public struct function updateContact( string idContact, string newIdContact ){
        var statusCode = 200;
        var idUser = session.idUser;
        var exists = queryExecute(
            "SELECT * FROM contact WHERE idUser = :idUser AND idContact = :idContact",
            { idUser: idUser, idContact: idContact }
        );
        if( exists.recordCount === 0 ){
            return { status: 404, data: "El contacto no existe" };
        }
        queryExecute(
            "UPDATE contact SET idContact = :newIdContact WHERE idUser = :idUser AND idContact = :idContact",
            { idUser: idUser, idContact: idContact, newIdContact: newIdContact }
        );
        return { status: statusCode, data: "Contacto actualizado correctamente" };
    }
    public struct function deleteContact( string idContact ){
        var statusCode = 200;
        var idUser = session.idUser;
        var exists = queryExecute(
            "SELECT * FROM contact WHERE idUser = :idUser AND idContact = :idContact",
            { idUser: idUser, idContact: arguments.idContact }
        );
        if( exists.recordCount === 0 ){
            return { status: 404, data: "El contacto no existe" };
        }
        queryExecute(
            "DELETE FROM contact WHERE idUser = :idUser AND idContact = :idContact",
            { idUser: idUser, idContact: arguments.idContact }
        );
        return { status: statusCode, data: "Contacto eliminado correctamente" };
    }
}