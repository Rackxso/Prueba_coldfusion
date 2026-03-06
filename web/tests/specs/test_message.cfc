component extends="testbox.system.BaseSpec" {

    function run(){

        describe("Carga de mensajes", function(){

            var msg = "";

            beforeEach(function(){
                msg = new app.models.services.message();
            });

            it("Estructura de respuesta correcta", function(){
                var resultado = msg.getAllMessages();

                expect( isStruct( resultado ) ).toBeTrue();
                expect( structKeyExists( resultado, "status" ) ).toBeTrue();
                expect( IsNumeric( resultado.status ) ).toBeTrue();
                expect( structKeyExists( resultado, "data" ) ).toBeTrue();
                expect( IsQuery( resultado.data ) ).toBeTrue();
            });

            it("Existen mensajes", function(){
                var resultado = msg.getAllMessages();

                expect( resultado.status ).toBe( 200 );
                expect( resultado.data.recordCount ).toBeGT( 0 );
            });

            it("No existen mensajes", function(){
                var resultado = msg.getAllMessages();

                expect( resultado.status ).toBe( 203 );
                expect( resultado.data.recordCount ).toBe( 0 );
            });
        });

        describe("Carga de un único mensaje", function(){

            var msg = "";

            beforeEach(function(){
                msg = new app.models.services.message();
            });

            it("Estructura de respuesta correcta", function(){
                var resultado = msg.getAllMessages();

                expect( isStruct( resultado ) ).toBeTrue();
                expect( structKeyExists( resultado, "status" ) ).toBeTrue();
                expect( IsNumeric( resultado.status ) ).toBeTrue();
                expect( structKeyExists( resultado, "data" ) ).toBeTrue();
                expect( isArray( resultado.data ) ).toBeTrue();
            });

            it("Existe el mensaje", function(){
                var resultado = msg.getMessage();

                expect( resultado.status ).toBe( 200 );
                expect( resultado.data.recordCount ).toBe( 1 );
            });

            it("No existe el mensaje", function(){
                var resultado = msg.getMessage( 1000 );

                expect( resultado.status ).toBe( 203 );
                expect( resultado.data.recordCount ).toBe( 0 );
            });
        });

        describe("Escritura de mensajes", function(){

            var msg = "";

            beforeEach(function(){
                msg = new app.models.services.message();
            });

            it("Estructura de respuesta correcta", function(){
                

                expect( isStruct( resultado ) ).toBeTrue();
                expect( structKeyExists( resultado, "status" ) ).toBeTrue();
                expect( IsNumeric( resultado.status ) ).toBeTrue();
                expect( structKeyExists( resultado, "data" ) ).toBeTrue();
                expect( isArray( resultado.data ) ).toBeTrue();
            });
        });
    }
}