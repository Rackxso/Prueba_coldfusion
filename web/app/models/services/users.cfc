component {
    function getAllUsers(){
        return "All Users";
    }
    function getUser( string id ){
        return "The User with id #id#";
    }
    function createUser(){
        return "Create a new User";
    }
    function updateUser( string id ){
        return "Update the User with id #id#";
    }
    function deleteUser( string id ){
        return "Delete the User with id #id#";
    }

    function getInitials(string nombre){
        var partes = ListToArray(nombre.trim()," ");

        if(ArrayLen(partes)== 0){
            return "";
        }

        var iniciales = UCase(left(partes[1],1));

        if ( arrayLen( partes ) > 1 ) {
            iniciales &= uCase( left( partes[2], 1 ) );
        }
        
        return iniciales;
    }

}