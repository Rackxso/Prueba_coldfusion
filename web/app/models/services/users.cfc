component {
    public struct function getAllUsers(){
        var statusCode = 200;
        var users = queryExecute("SELECT * FROM user");
        if(users.recordCount == 0){
            statusCode = 203;
        }
        return { status: statusCode, data: users };
    }

    public struct function getUser( string id ){
        var statusCode = 200;
        var user = queryExecute(
            "SELECT * FROM user WHERE IDUser = :id",
            { id: id }
        );
        if(user.recordCount == 0){
            return { status: 404, data: "El usuario no existe" };
        }
        return { status: statusCode, data: user };
    }

    public struct function getCurrentUser(){
        var statusCode = 200;
        var idUser = session.idUser;
        var user = queryExecute(
            "SELECT * FROM user WHERE IDUser = :id",
            { id: idUser }
        );
        if(user.recordCount == 0){
            return { status: 404, data: "El usuario no existe" };
        }
        return { status: statusCode, data: user };
    }

    public struct function createUser( string nickname, string password, string email ){
        var statusCode = 200;
        var exists = queryExecute(
            "SELECT * FROM user WHERE Email = :email",
            { email: email }
        );
        if(exists.recordCount > 0){
            return { status: 409, data: "El email ya está en uso" };
        }
        queryExecute(
            "INSERT INTO user (Nickname, Password, Email) VALUES (:nickname, :password, :email)",
            { nickname: nickname, password: password, email: email }
        );
        return { status: statusCode, data: "Usuario creado correctamente" };
    }

    public struct function updateUser( string nickname, string email ){
        var statusCode = 200;
        var idUser = session.idUser;
        var exists = queryExecute(
            "SELECT * FROM user WHERE IDUser = :id",
            { id: idUser }
        );
        if(exists.recordCount == 0){
            return { status: 404, data: "El usuario no existe" };
        }
        queryExecute(
            "UPDATE user SET Nickname = :nickname, Email = :email WHERE IDUser = :id",
            { nickname: nickname, email: email, id: idUser }
        );
        return { status: statusCode, data: "Usuario actualizado correctamente" };
    }

    public struct function updatePassword( string currentPassword, string newPassword ){
        var statusCode = 200;
        var idUser = session.idUser;
        var user = queryExecute(
            "SELECT * FROM user WHERE IDUser = :id AND Password = :password",
            { id: idUser, password: currentPassword }
        );
        if(user.recordCount == 0){
            return { status: 401, data: "Contraseña actual incorrecta" };
        }
        queryExecute(
            "UPDATE user SET Password = :newPassword WHERE IDUser = :id",
            { newPassword: newPassword, id: idUser }
        );
        return { status: statusCode, data: "Contraseña actualizada correctamente" };
    }

    public struct function deleteUser(){
        var statusCode = 200;
        var idUser = session.idUser;
        var exists = queryExecute(
            "SELECT * FROM user WHERE IDUser = :id",
            { id: idUser }
        );
        if(exists.recordCount == 0){
            return { status: 404, data: "El usuario no existe" };
        }
        queryExecute(
            "DELETE FROM user WHERE IDUser = :id",
            { id: idUser }
        );
        return { status: statusCode, data: "Usuario eliminado correctamente" };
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