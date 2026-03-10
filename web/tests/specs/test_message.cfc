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
                var resultado = msg.getMessage( 0 );

                expect( resultado.status ).toBe( 203 );
            });
        });

        describe("Carga de mensajes del usuario", function(){

            var msg = "";

            beforeEach(function(){
                session.idUser = 1;
                msg = new app.models.services.messages();
            });

            it("Estructura de respuesta correcta", function(){
                var resultado = msg.getAllMessagesFromUser();

                expect( isStruct( resultado ) ).toBeTrue();

                expect( structKeyExists( resultado, "status" ) ).toBeTrue();
                expect( IsNumeric( resultado.status ) ).toBeTrue();
                
                expect( structKeyExists( resultado, "data" ) ).toBeTrue();
                expect( IsQuery( resultado.data ) ).toBeTrue();
            });

            it("Existen mensajes", function(){
                var resultado = msg.getAllMessagesFromUser();

                expect( resultado.status ).toBe( 200 );
                expect( resultado.data.recordCount ).toBeGT( 0 );
            });

            it("No existen mensajes", function(){
                skip("Hay mensajes en la bbdd");
                var resultado = msg.getAllMessagesFromUser();

                expect( resultado.status ).toBe( 203 );
                expect( resultado.data.recordCount ).toBe( 0 );
            });
        });

        describe("Carga de un unico mensaje del usuario", function(){

            var msg = "";
            var testMsgId = 0;

            beforeEach(function(){
                session.idUser = 1;
                msg = new app.models.services.messages();

                transaction action="begin";
                transaction{
                    var test = queryExecute(
                        "INSERT INTO message (refSender, refRecipient, Subject, Body, idChat) VALUES (:sender, :recipient, :subject, :body, :chat)",
                        { 
                            sender: 2, recipient: 1, subject: "Mensaje test", 
                            body: "Cuerpo del mensaje de prueba para tests", chat: 1 
                        }
                    );
                    
                    var lastMsg = queryExecute("SELECT LAST_INSERT_ID() as lastId");
                    testMsgId = lastMsg.lastId;
                }   
            });

            afterEach(function(){
                queryExecute(
                    "DELETE FROM message WHERE IDMessage = :id",
                    { id: testMsgId }
                );
            });

            it("Estructura de respuesta correcta", function(){
                var resultado = msg.getMessageFromUser( testMsgId );

                expect( isStruct( resultado ) ).toBeTrue();

                expect( structKeyExists( resultado, "status" ) ).toBeTrue();
                expect( IsNumeric( resultado.status ) ).toBeTrue();

                expect( structKeyExists( resultado, "data" ) ).toBeTrue();
                expect( IsQuery( resultado.data ) ).toBeTrue();
            });

            it("Estructura de respuesta correcta con mensaje no encontrado", function(){
                var resultado = msg.getMessageFromUser( 0 );

                expect( isStruct( resultado ) ).toBeTrue();
                
                expect( structKeyExists( resultado, "status" ) ).toBeTrue();
                expect( IsNumeric( resultado.status ) ).toBeTrue();

                expect( structKeyExists( resultado, "data" ) ).toBeFalse();
            });

            it("Existe el mensaje", function(){
                var resultado = msg.getMessageFromUser( testMsgId );
                
                expect( resultado.status ).toBe( 200 );
                expect( resultado.data.recordCount ).toBeGT( 0 );
            });

            it("No existe el mensaje", function(){
                var resultado = msg.getMessageFromUser( 0 );

                expect( resultado.status ).toBe( 203 );
            });
        });

        describe("Escritura de mensajes", function(){

            var msg = "";
            var rc = {};

            beforeEach(function(){
                session.idUser = 1;
                msg = new app.models.services.messages();

                transaction action="begin";
                rc = {
                    "recipient" : 2,
                    "subject"   : "Prueba",
                    "body"      : "Prueba body"
                };
            });

            afterEach(function(){
                queryExecute(
                    "DELETE FROM message WHERE subject = 'Prueba'"
                );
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

            it("Mensaje con destinatario inexistente", function(){
                transaction{
                    var rc = {
                        "recipient" : 0,
                        "subject"   : "Prueba",
                        "body"      : "Prueba body"
                    }

                    var resultado = msg.createMessage( rc );

                    expect( resultado.status ).toBe( 404 );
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
                    var resultado = msg.deleteMessage( 0 );
                    
                    expect(resultado.status).toBe(404);
                }
            });
        });
    }
}

/*

    updateMessage
        Estructura de respuesta correcta
        Actualización correcta
        Mensaje no existe o no es del usuario (devuelve 404)
        Campos requeridos ausentes

    markAsSeen
        Estructura de respuesta correcta
        Marca correctamente como leído
        Mensaje no existe o no eres destinatario (devuelve 404)

    markAllAsSeen
        Marca todos como leídos correctamente
        Sin mensajes sin leer devuelve 203
        Hay un bug en la función — usa idUser en el UPDATE en lugar de session.idUser

    markAllAsSeenFromContact
        Marca como leídos los mensajes de un contacto específico
        Sin mensajes sin leer de ese contacto devuelve 203

    getConversation
        Estructura de respuesta correcta
        Devuelve mensajes en orden ASC
        Sin conversación devuelve 203

    getUnreadMessages
        Estructura de respuesta correcta
        Devuelve solo mensajes no leídos del usuario
        Sin mensajes no leídos devuelve 203

    getUnreadCount
        Estructura de respuesta correcta
        El contador es numérico
        Devuelve el número correcto de no leídos

    getMessagesByChat
        Estructura de respuesta correcta
        Devuelve mensajes del chat correcto
        Chat sin mensajes devuelve 203

    getSenderNick
        Estructura de respuesta correcta
        Devuelve el nickname correcto
        Mensaje inexistente devuelve 404
*/