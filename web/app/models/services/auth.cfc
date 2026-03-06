component {
    function login(inputEmail, inputPassword) {
        var queryId = queryExecute("select IDUser from user where email = :email and password = :password", {email:inputEmail, password:inputPassword});
        if(queryId.recordCount == 0){
            return { estado:false, id:-1 };
        }
        else {
            return { estado:true, id:queryId.idUser };
        }
    }

    function logout() {
        sessionInvalidate();
        session.lang="en";
        session.theme="light";
        return "?action=main.login";
    }
}