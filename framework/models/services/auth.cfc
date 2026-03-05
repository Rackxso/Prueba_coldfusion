component {
    function validarCredenciales(usuario, password) {
        return usuario == "admin" && password == "1234";
    }

    function logout() {
        sessionInvalidate();
        return "?action=main.login";
    }
}