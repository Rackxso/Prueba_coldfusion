component {
    public struct function getAllUsers(){
        var statusCode = 200;
        var users = queryExecute("SELECT IDUser, Nickname, Email FROM user");
        if(users.recordCount == 0){
            statusCode = 203;
        }
        return { status: statusCode, data: users };
    }

    public struct function getUser( string id ){
        var statusCode = 200;
        var user = queryExecute(
            "SELECT IDUser, Nickname, Email FROM user WHERE IDUser = :id",
            { id: id }
        );
        if(user.recordCount == 0){
            return { status: 404};
        }
        return { status: statusCode, data: user };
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
        var statusCode = 200;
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
        return { status: statusCode};
    }

    public struct function updateUser( string nickname, string email ){
        var statusCode = 200;
        var idUser = session.idUser;
        var exists = queryExecute(
            "SELECT * FROM user WHERE IDUser = :id",
            { id: idUser }
        );
        if(exists.recordCount == 0){
            return { status: 404};
        }
        queryExecute(
            "UPDATE user SET Nickname = :nickname, Email = :email WHERE IDUser = :id",
            { nickname: nickname, email: email, id: idUser }
        );
        return { status: statusCode};
    }

    public struct function updatePassword( string currentPassword, string newPassword ){
        var statusCode = 200;
        var idUser = session.idUser;
        var user = queryExecute(
            "SELECT * FROM user WHERE IDUser = :id AND Password = :password",
            { id: idUser, password: currentPassword }
        );
        if(user.recordCount == 0){
            return { status: 404};
        }
        queryExecute(
            "UPDATE user SET Password = :newPassword WHERE IDUser = :id",
            { newPassword: newPassword, id: idUser }
        );
        return { status: statusCode};
    }

    public struct function deleteUser(){
        var statusCode = 200;
        var idUser = session.idUser;
        var exists = queryExecute(
            "SELECT * FROM user WHERE IDUser = :id",
            { id: idUser }
        );
        if(exists.recordCount == 0){
            return { status: 404};
        }
        queryExecute(
            "DELETE FROM user WHERE IDUser = :id",
            { id: idUser }
        );
        return { status: statusCode};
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
}