component extends="testbox.system.BaseSpec" {

    function run() {

        describe("Login", function() {
            var auth = new framework.models.services.auth();
            it("Credenciales correctas", function() {
                var username = "admin";
                var password = "1234";

                var resultado = auth.validarCredenciales(username, password);
                expect(resultado).toBeTrue();
            });

            it("Credenciales Incorrectas", function(){
                var username = "adminFalso";
                var password = "1234Falso";

                var resultado = auth.validarCredenciales(username, password);
                expect(resultado).toBeFalse();
            })

            it("Credenciales Vacías", function(){
                var username = "";
                var password = "";

                var resultado = auth.validarCredenciales(username, password);
                expect(resultado).toBeFalse();
            })
            
        });

    }

}
