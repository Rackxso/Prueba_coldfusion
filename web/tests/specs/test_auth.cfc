component extends="testbox.system.BaseSpec" {

    function run() {

        describe("Login", function() {
            var auth = new app.models.services.auth();

            it("Estructura de respuesta correcta", function(){
                var resultado = auth.validarCredenciales("prueba", "prueba");

                expect(isStruct(resultado)).toBeTrue();
                expect( structKeyExists(resultado, "estado")).toBeTrue();
                expect( IsBoolean(resultado.estado)).toBeTrue();
                expect( structKeyExists(resultado, "id")).toBeTrue();
                expect( IsNumeric(resultado.id)).toBeTrue();
            });

            it("Credenciales correctas", function() {
                var username = "admin";
                var password = "1234";

                var resultado = auth.validarCredenciales(username, password);
                expect(resultado.estado).toBeTrue();
                expect(resultado.id).toBe(1);
            });

            it("Credenciales Incorrectas", function(){
                var username = "adminFalso";
                var password = "1234Falso";

                var resultado = auth.validarCredenciales(username, password);
                expect(resultado.estado).toBeFalse();
                expect(resultado.id).toBe(-1);
            })

            it("Credenciales Vacías", function(){
                var username = "";
                var password = "";

                var resultado = auth.validarCredenciales(username, password);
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