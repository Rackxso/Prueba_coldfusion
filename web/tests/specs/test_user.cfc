component extends="testbox.system.BaseSpec" {

    function run(){

        describe("Mostrar todos los usuarios", function(){

            var user = "";

            beforeEach(function(){
                user = new app.models.services.users();
            });

            it("Estructura de respuesta correcta", function(){
                
            });
        });

        describe("Iniciales", function(){

            var user = "";

            beforeEach(function(){
                user = new app.models.services.users();
            });

            it("Devuelve las iniciales de un usuario con varias palabras en su usuario", function(){
                var resultado = user.getInitials( "Maria Jose" );
                expect( resultado ).toBe("MJ");
            });

            it("Devuelve las iniciales de un usuario con una sola palabra en su usuario", function(){
                var resultado = user.getInitials( "Maria" );
                expect( resultado ).toBe("M");
            });

            it("Devuelve vacío si se le pasa un nombre vacío", function(){
                var resultado = user.getInitials( "" );
                expect( resultado ).toBe("");
            });
        });
    }
}