component {
    private struct function findMissingKeys(struct rc, array requiredKeys){
        for(var key in requiredKeys){
            if(!structKeyExists(rc, key)){
                return { found: true, message: "Falta el campo requerido: #key#" };
            }
        }
        return { found: false };
    }
    
    public string function getInitials( string nombre ){
        var partes = ListToArray(nombre.trim(), " ");
        if(ArrayLen(partes) == 0){
            return "";
        }
        var iniciales = UCase(left(partes[1], 1));
        if(arrayLen(partes) > 1){
            iniciales &= uCase(left(partes[2], 1));
        }
        return iniciales;
    }

    public struct function getAllUsers(){
        var users = queryExecute("SELECT IDUser, Nickname, Email FROM user");
        if(users.recordCount == 0){
            statusCode = 203;
        }
        return { status: 200, data: users };
    }

    public struct function getUser( string id ){
        var user = queryExecute(
            "SELECT IDUser, Nickname, Email FROM user WHERE IDUser = :id",
            { id: arguments.id }
        );
        if(user.recordCount == 0){
            return { status: 203};
        }
        return { status: 200, data: user };
    }

    public struct function getUserByEmail( string email ) {
        var result = queryExecute(
            "SELECT IDUser, Nickname, Email FROM user WHERE Email = :email",
            { email: arguments.email }
        );

        if ( result.recordCount EQ 0 ) {
            return { status: 404 };
        }

        return { status: 200, data: result };
    }

    

    public struct function getCurrentUserNickname(){
        var statusCode = 200;
        var idUser = session.idUser;
        var user = queryExecute(
            "SELECT Nickname FROM user WHERE IDUser = :id",
            { id: idUser }
        );
        if(user.recordCount == 0){
            return { status: 404};
        }
        return { status: statusCode, data: user };
    }

    public struct function createUser( struct rc ){
        var areThereMissingKeys = findMissingKeys(rc, ["nickname", "password", "email"]);
        if(areThereMissingKeys.found){
            return { status: 404 };
        }
        var exists = queryExecute(
            "SELECT * FROM user WHERE Email = :email",
            { email: rc.email }
        );
        if(exists.recordCount > 0){
            return { status: 409};
        }
        queryExecute(
            "INSERT INTO user (Nickname, Password, Email) VALUES (:nickname, :password, :email)",
            { nickname: rc.nickname, password: rc.password, email: rc.email }
        );
        return { status: 200};
    }

    public struct function updateUser( struct rc ){
        var areThereMissingKeys = findMissingKeys(rc, ["nickname", "email"]);
        if(areThereMissingKeys.found){
            return { status: 404 };
        }
        var exists = queryExecute(
            "SELECT * FROM user WHERE IDUser = :id",
            { id: session.idUser }
        );
        if(exists.recordCount == 0){
            return { status: 404 };
        }
        var updatedUser = queryExecute(
            "UPDATE user SET Nickname = :nickname, Email = :email WHERE IDUser = :id",
            { nickname: rc.nickname, email: rc.email, id: session.idUser }
        );
        return { status: 200, data: updatedUser };
    }

    public struct function updatePassword( struct rc ){
        var areThereMissingKeys = findMissingKeys(rc, ["nickname", "password", "newPassword"]);
        if(areThereMissingKeys.found){
            return { status: 404 };
        }
        var user = queryExecute(
            "SELECT * FROM user WHERE IDUser = :id AND Password = :password",
            { id: session.idUser, password: rc.password }
        );
        if(user.recordCount == 0){
            return { status: 404};
        }
        queryExecute(
            "UPDATE user SET Password = :newPassword WHERE IDUser = :id",
            { newPassword: rc.newPassword, id: session.idUser }
        );
        return { status: 200};
    }

    public struct function deleteUser(){
        var exists = queryExecute(
            "SELECT * FROM user WHERE IDUser = :id",
            { id: session.idUser }
        );
        if(exists.recordCount == 0){
            return { status: 404};
        }
        queryExecute(
            "DELETE FROM user WHERE IDUser = :id",
            { id: session.idUser }
        );
        return { status: 200};
    }
}