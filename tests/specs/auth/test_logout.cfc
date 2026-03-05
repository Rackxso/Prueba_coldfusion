component extends="testbox.system.BaseSpec" {

    function run() {

        describe( "Logout desde el servicio", function() {
            var auth = new framework.models.services.auth();
            
            it( "Debe invalidar la sesion y devolver la URL de login", function() {
                session.user = "admin";
                var urlFuncion = auth.logout();

                expect( structKeyExists( session, "user" ) ).toBeFalse();
                expect( urlFuncion ).toBe( "?action=main.login" );
            });

        });

    }

}
