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

        describe("Busqueda de mensajes del usuario", function(){

            var msg = "";
            var termino = "BusquedaTestCF";

            beforeEach(function(){
                session.idUser = 1;
                msg = new app.models.services.messages();
                transaction action="begin";
                queryExecute(
                    "INSERT INTO message (refSender, refRecipient, Subject, Body) VALUES (:sender, :recipient, :subject, :body)",
                    { 
                        sender: 2, 
                        recipient: 1, 
                        subject: "Asunto #termino#", 
                        body: "Cuerpo que contiene #termino#" 
                    }
                );
            });

            afterEach(function(){
                transaction action="rollback";
                queryExecute(
                    "DELETE FROM message WHERE Subject LIKE :subject",
                    { subject: "%#termino#%" }
                );
            });

            it("Filtra correctamente por texto", function(){
                var resultado = msg.getAllMessagesFromUser( page = 1, pageSize = 10, search = termino );

                expect( isStruct( resultado ) ).toBeTrue();
                expect( resultado.status ).toBe( 200 );
                expect( structKeyExists( resultado, "data" ) ).toBeTrue();
                expect( resultado.data.recordCount ).toBeGT( 0 );

                for ( var i = 1; i <= resultado.data.recordCount; i++ ) {
                    var contenido = resultado.data.Subject[ i ] & " " & resultado.data.Body[ i ];
                    expect( findNoCase( termino, contenido ) ).toBeGT( 0 );
                }
            });

            it("Devuelve 203 cuando no hay coincidencias", function(){
                var resultado = msg.getAllMessagesFromUser( page = 1, pageSize = 10, search = "termino_que_no_existe_zzzz" );

                expect( isStruct( resultado ) ).toBeTrue();
                expect( resultado.status ).toBe( 203 );
                expect( structKeyExists( resultado, "data" ) ).toBeFalse();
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

        describe("Marcar mensaje del usuario como visto", function(){
        
            var msg = "";
            var testMsgId = 0;
            var rc = {};

            beforeEach(function(){
                session.idUser = 1;
                msg = new app.models.services.messages();
                transaction action = "begin";
                queryExecute(
                    "INSERT INTO message (refSender, refRecipient, Subject, Body, Seen) VALUES (2, 1, 'Test seen', 'Cuerpo test', 0)"
                );
                testMsgId = queryExecute("SELECT LAST_INSERT_ID() as lastId").lastId;
                rc = {
                    "id": testMsgId
                }
            });
        
            afterEach(function(){
                transaction action = "rollback";
                queryExecute("DELETE FROM message WHERE IDMessage = :id", { id: testMsgId })
            });
        
            it("Estructura de respuesta correcta", function(){
                transaction {
                    var resultado = msg.markAsSeen(rc);

                    expect( isStruct( resultado ) ).toBeTrue();

                    expect( structKeyExists( resultado, "status" ) ).toBeTrue();
                    expect( IsNumeric( resultado.status ) ).toBeTrue();
                }
            });
            
            it("Mensaje modificado con exito", function(){
                transaction {
                    var resultado = msg.markAsSeen(rc);

                    expect(resultado.status).toBe(200);
                }
            });
            
            it("No existe mensaje", function(){
                transaction {
                    rc = {
                        "id": 0
                    }
                    var resultado = msg.markAsSeen(rc);

                    expect(resultado.status).toBe(404);
                }
            });
        });

        describe("Marcar todos los mensajes del usuario como vistos", function(){
        
            var msg = "";

            beforeEach(function(){
                session.idUser = 1;
                msg = new app.models.services.messages();
                transaction action = "begin";
                queryExecute(
                    "INSERT INTO message (IDMessage, refSender, refRecipient, Subject, Body, Seen) VALUES 
                    (997, 2, 1, 'Test seen 1', 'Cuerpo test', 0),
                    (998, 3, 1, 'Test seen 2', 'Cuerpo test', 0),
                    (999, 4, 1, 'Test seen 3', 'Cuerpo test', 0);
                    "
                );
            });
        
            afterEach(function(){
                transaction action = "rollback";
                queryExecute("DELETE FROM message WHERE IDMessage in(997, 998, 999)");
            });
        
            it("Estructura de respuesta correcta", function(){
                transaction {
                    var resultado = msg.markAllAsSeen();

                    expect( isStruct( resultado ) ).toBeTrue();

                    expect( structKeyExists( resultado, "status" ) ).toBeTrue();
                    expect( IsNumeric( resultado.status ) ).toBeTrue();
                }
            });
            
            it("Mensajes modificados con exito", function(){
                transaction {
                    var resultado = msg.markAllAsSeen();
                    var comprobacion = queryExecute(
                        "SELECT COUNT(*) as total FROM message WHERE refRecipient = :id AND Seen = 0", 
                        { id: session.idUser }
                    ).total;
                    expect(resultado.status).toBe(200);
                    expect(comprobacion).toBe(0);
                }
            });
            
            it("No existe mensajes sin leer", function(){
                transaction {
                    queryExecute("UPDATE message SET Seen = 1 WHERE refRecipient = :id", { id: session.idUser });
                    var resultado = msg.markAllAsSeen();
                    
                    expect(resultado.status).toBe(203);
                }
            });
        });

        describe("Recoger la cantidad de mensajes sin leer", function(){
        
            var msg = "";

            beforeEach(function(){
                session.idUser = 1;
                msg = new app.models.services.messages();
                transaction action = "begin";
                queryExecute(
                    "INSERT INTO message (IDMessage, refSender, refRecipient, Subject, Body, Seen) VALUES 
                    (998, 2, 1, 'Test unread 1', 'Cuerpo test', 0),
                    (999, 3, 1, 'Test unread 2', 'Cuerpo test', 0);
                    "
                );
            });
        
            afterEach(function(){
                transaction action = "rollback";
                queryExecute("DELETE FROM message WHERE IDMessage in(998, 999)");
            });
        
            it("Estructura de respuesta correcta", function(){
                transaction {
                    var resultado = msg.getUnreadCount();

                    expect( isStruct( resultado ) ).toBeTrue();

                    expect( structKeyExists( resultado, "status" ) ).toBeTrue();
                    expect( IsNumeric( resultado.status ) ).toBeTrue();

                    expect( structKeyExists( resultado, "data" ) ).toBeTrue();
                    expect( IsNumeric( resultado.data ) ).toBeTrue();
                }
            });
        
            it("El numero es correcto", function(){
                transaction {
                    var comprobacion = queryExecute("SELECT COUNT(*) as total FROM message WHERE refRecipient = 1 AND Seen = 0").total;
                    var resultado = msg.getUnreadCount();

                    expect(resultado.status).toBe(200)
                    expect(resultado.data).toBe(comprobacion)
                }
            });
        });
        
        describe("Carga de mensajes segun chat", function(){
        
            var msg="";
            var rc = {
                    "idChat": 1,
                }

            beforeEach(function(){
                session.idUser = 1;
                msg = new app.models.services.messages();
                transaction action = "begin";
                queryExecute("
                    INSERT INTO message (idMessage, refSender, refRecipient, Subject, Body, iDChat) VALUES 
                    (998, 2, 1, 'Test chat 1', 'Cuerpo test', 999),
                    (999, 1, 2, 'Test chat 2', 'Cuerpo test', 999);
                    "
                );

            });
        
            afterEach(function(){
                transaction action = "rollback";
                queryExecute("DELETE FROM message WHERE IDMessage in(998, 999)");
            });
        
            it("Estructura de respuesta correcta", function(){
                var resultado = msg.getMessagesByChat(rc);

                expect(structKeyExists(resultado, "status")).tobeTrue();
                expect(IsNumeric(resultado.status)).tobeTrue();
                expect(structKeyExists(resultado, "data")).tobeTrue();
                expect(IsQuery(resultado.data)).tobeTrue();
            });

            it("Estructura de respuesta correcta con mensajes vacíos", function(){
                var resultado = msg.getMessagesByChat({idChat: 400});

                expect(structKeyExists(resultado, "status")).tobeTrue();
                expect(IsNumeric(resultado.status)).tobeTrue();
                expect(structKeyExists(resultado, "data")).toBeFalse();
            });
        
            it("Existen mensajes en el chat", function(){
                var resultado = msg.getMessagesByChat(rc);

                expect(resultado.status).toBe(200);
                expect(resultado.data.recordCount).toBeGT(0);
            });

            it("No existen mensajes en el chat", function(){
                var resultado = msg.getMessagesByChat({idChat: 400});

                expect(resultado.status).toBe(203);
            });

            it("No existe el chat", function(){
                var resultado = msg.getMessagesByChat({idChat: 400});

                expect(resultado.status).toBe(203);
            });
        });
    }
}