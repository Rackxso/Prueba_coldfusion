component extends="testbox.system.BaseSpec" {

    private boolean function isString(any value){
        return isSimpleValue(value) && !isNumeric(value) && !isBoolean(value);
    }

    function run(){

        describe("Carga de mensajes", function(){

            var msg = "";

            beforeEach(function(){
                msg = new app.models.services.messages();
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
                skip("Hay mensajes en la bbdd");
                var resultado = msg.getAllMessages();

                expect( resultado.status ).toBe( 203 );
                expect( resultado.data.recordCount ).toBe( 0 );
            });
        });

        describe("Carga de un unico mensaje", function(){

            var msg = "";

            beforeEach(function(){
                msg = new app.models.services.messages();
            });

            it("Estructura de respuesta correcta", function(){
                var resultado = msg.getMessage(1);

                expect( isStruct( resultado ) ).toBeTrue();
                expect( structKeyExists( resultado, "status" ) ).toBeTrue();
                expect( IsNumeric( resultado.status ) ).toBeTrue();
                expect( structKeyExists( resultado, "data" ) ).toBeTrue();
                expect( IsQuery( resultado.data ) ).toBeTrue();
            });

            it("Estructura de respuesta correcta con mensaje no encontrado", function(){
                var resultado = msg.getMessage();

                expect( isStruct( resultado ) ).toBeTrue();
                expect( structKeyExists( resultado, "status" ) ).toBeTrue();
                expect( IsNumeric( resultado.status ) ).toBeTrue();
                expect( structKeyExists( resultado, "data" ) ).toBeFalse();
            });

            it("Existe el mensaje", function(){
                var resultado = msg.getMessage( 1 );

                expect( resultado.status ).toBe( 200 );
                expect( resultado.data.recordCount ).toBe( 1 );
            });

            it("No existe el mensaje", function(){
                var resultado = msg.getMessage( 1000 );

                expect( resultado.status ).toBe( 203 );
            });
        });

        describe("Escritura de mensajes", function(){

            var msg = "";
            var rc = {};

            beforeEach(function(){
                session.idUser = 1;
                rc = {
                    "recipient" : 2,
                    "subject"   : "Prueba",
                    "body"      : "Prueba body"
                };
                msg = new app.models.services.messages();
            });

            afterEach(function(){
                transaction action="rollback";
            });

            it("Estructura de respuesta correcta", function(){
                transaction {
                    var resultado = msg.createMessage( rc );

                    expect( isStruct( resultado ) ).toBeTrue();
                    expect( structKeyExists( resultado, "status" ) ).toBeTrue();
                    expect( IsNumeric( resultado.status ) ).toBeTrue();
                }
            });

            it("Mensaje mandado correctamente", function(){
                transaction {
                    var resultado = msg.createMessage( rc );

                    expect( resultado.status ).toBe( 200 );
                }
            });

            it("Mensaje con campos vacíos", function(){
                transaction {
                    var rc = {
                        "sender"    : "User1",
                        "date"      : now(),
                        "subject"   : "Prueba",
                        "body"      : "Prueba body"
                    };

                    var resultado = msg.createMessage( rc );

                    expect( resultado.status ).toBe( 404 );
                }
            });
            
            it("Mensaje con mismo remitente y destinatario", function(){
                transaction{
                    var rc ={
                        "recipient" : session.idUser,
                        "subject"   : "Prueba",
                        "body"      : "Prueba body"
                    }

                    var resultado = msg.createMessage( rc );

                    expect( resultado.status ).toBe( 400 );
                }
            });
        });

        describe("Borrado de mensajes", function(){

            var msg = "";

            beforeEach(function(){
                msg = new app.models.services.messages();
            });

            afterEach(function(){
                transaction action="rollback";
            });

            it("Estructura de la respuesta correcta", function(){
                transaction {
                    var resultado = msg.deleteMessage( 0 );

                    expect( isStruct( resultado ) ).toBeTrue();
                    expect( structKeyExists( resultado, "status" ) ).toBeTrue();
                    expect( IsNumeric( resultado.status ) ).toBeTrue();
                }
            });

            it("Borrado correcto del mensaje", function(){
                transaction {
                    session.idUser = 1;
                    var rc ={
                        "recipient" : 2,
                        "subject"   : "Prueba",
                        "body"      : "Prueba body"
                    }
                    msg.createMessage( rc );

                    var lastMsg = queryExecute(
                        "SELECT MAX(IDMessage) as lastId FROM message WHERE refSender = :idUser",
                        { idUser: session.idUser }
                    );

                    var resultado = msg.deleteMessage( lastMsg.lastId );

                    expect(resultado.status).toBe(200);
                }
            });

            it("Mensaje no encontrado", function(){
                transaction {
                    var resultado = msg.deleteMessage( 300 );
                    
                    expect(resultado.status).toBe(404);
                }
            });
        });
    }
}