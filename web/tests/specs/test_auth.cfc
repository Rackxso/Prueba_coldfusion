component extends="testbox.system.BaseSpec" {

    function run() {

        // Credenciales correctas:
        // 7 | pedro     | pass4444 | pedro@email.com

        describe("Login", function() {
            var auth = new app.models.services.auth();

            it("Estructura de respuesta correcta", function(){
                var resultado = auth.login("prueba", "prueba");

                expect(isStruct(resultado)).toBeTrue();
                expect( structKeyExists(resultado, "estado")).toBeTrue();
                expect( IsBoolean(resultado.estado)).toBeTrue();
                expect( structKeyExists(resultado, "id")).toBeTrue();
                expect( IsNumeric(resultado.id)).toBeTrue();
            });

            it("Credenciales correctas", function() {
                var username = "pedro@email.com";
                var password = "pass4444";

                var resultado = auth.login(username, password);
                expect(resultado.estado).toBeTrue();
                expect(resultado.id).toBeGT(0);
            });

            it("Credenciales Incorrectas", function(){
                var username = "adminFalso";
                var password = "1234Falso";

                var resultado = auth.login(username, password);
                expect(resultado.estado).toBeFalse();
                expect(resultado.id).toBe(-1);
            })

            it("Credenciales Vacías", function(){
                var username = "";
                var password = "";

                var resultado = auth.login(username, password);
                expect(resultado.estado).toBeFalse();
                expect(resultado.id).toBe(-1);
            })
            
        });

        describe( "Logout", function() {

            var auth = new app.models.services.auth();
            
            it( "Debe invalidar la sesion y devolver la URL de login", function() {
                session.user = "admin";
                var urlFuncion = auth.logout();

                expect( structKeyExists( session, "user" ) ).toBeFalse();
                expect( urlFuncion ).toBe( "?action=main.login" );
            });

        });

    }

}