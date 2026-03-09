component extends="testbox.system.BaseSpec" {

    private boolean function isString(any value){
        return isSimpleValue(value) && !isNumeric(value) && !isBoolean(value);
    }

    function run() {

        describe("Mostrar todos los contactos", function(){
            var contact = "";

            beforeEach(function(){
                contact = new app.models.services.contacts();
            });

            it("Estructura de respuesta correcta", function(){
                var resultado = contact.getAllContacts();
               
                expect(isStruct(resultado)).toBeTrue();

                expect(structKeyExists(resultado, "status")).toBeTrue();
                expect(IsNumeric(resultado.status)).toBeTrue();
                
                expect(structKeyExists(resultado, "data")).toBeTrue();
                expect(IsQuery(resultado.data)).toBeTrue();
                
                expect(structKeyExists(resultado.data, "IDUSer")).toBeTrue();
                expect(IsNumeric(resultado.data.IDUSer)).toBeTrue();
                
                expect(structKeyExists(resultado.data, "IDContact")).toBeTrue();
                expect(IsNumeric(resultado.data.IDCOntact)).toBeTrue();
            });

            it("Recibe todos los contactos de forma correcta", function(){
                var resultado = contact.getAllContacts();

                expect(resultado.data.recordCount).toBeGT(0);
                expect(resultado.status).toBe(200);
            });

            it("No hay contactos", function(){
                skip("Hay contactos en la bbdd");
                var resultado = contact.getAllContacts();

                expect(resultado.data.recordCount).toBe(0);
                expect(resultado.status).toBe(203);
            });
        });

        describe("Mostrar un contacto", function(){
            var contact = "";

            beforeEach(function(){
                contact = new app.models.services.contacts();
            });

            it("Estructura de respuesta correcta", function(){
                var resultado = contact.getContact(1);
               
                expect(isStruct(resultado)).toBeTrue();

                expect(structKeyExists(resultado, "status")).toBeTrue();
                expect(IsNumeric(resultado.status)).toBeTrue();
                
                expect(structKeyExists(resultado, "data")).toBeTrue();
                expect(IsQuery(resultado.data)).toBeTrue();
                
                expect(structKeyExists(resultado.data, "IDUser")).toBeTrue();
                expect(IsNumeric(resultado.data.IDUSer)).toBeTrue();
                
                expect(structKeyExists(resultado.data, "IDContact")).toBeTrue();
                expect(IsNumeric(resultado.data.IDCOntact)).toBeTrue();
            });

            it("Estructura de respuesta correcta con contacto incorrecto", function(){
                var resultado = contact.getContact(0);

                expect(isStruct(resultado)).toBeTrue();

                expect(structKeyExists(resultado, "status")).toBeTrue();
                expect(IsNumeric(resultado.status)).toBeTrue();
                
                expect(structKeyExists(resultado, "data")).toBeFalse();
            });

            it("Recibe un contacto especifico", function(){
                var resultado = contact.getContact(1);

                expect(resultado.data.recordCount).toBeGT(0);
                expect(resultado.status).toBe(200);
            });

            it("Recibe un contacto erroneo", function(){
                var resultado = contact.getContact(0);

                expect(resultado.status).toBe(203);
            });

        });

        describe("Mostrar todos los contactos del usuario", function(){
            var contact = "";

            beforeEach(function(){
                contact = new app.models.services.contacts();
                session.idUser = 1;
            });

            it("Estructura de respuesta correcta", function(){
                var resultado = contact.getAllContactsFromUser();
               
                expect(isStruct(resultado)).toBeTrue();

                expect(structKeyExists(resultado, "status")).toBeTrue();
                expect(IsNumeric(resultado.status)).toBeTrue();
                
                expect(structKeyExists(resultado, "data")).toBeTrue();
                expect(IsQuery(resultado.data)).toBeTrue();
                
                expect(structKeyExists(resultado.data, "IDUSer")).toBeTrue();
                expect(IsNumeric(resultado.data.IDUSer)).toBeTrue();
                
                expect(structKeyExists(resultado.data, "IDContact")).toBeTrue();
                expect(IsNumeric(resultado.data.IDCOntact)).toBeTrue();
            });

            it("Recibe todos los contactos de forma correcta", function(){
                var resultado = contact.getAllContactsFromUser();

                expect(resultado.data.recordCount).toBeGT(0);
                expect(resultado.status).toBe(200);
            });

            it("No hay contactos", function(){
                skip("Hay contactos en la bbdd");
                var resultado = contact.getAllContactsFromUser();

                expect(resultado.data.recordCount).toBe(0);
                expect(resultado.status).toBe(203);
            });
        });

        describe("Mostrar un contacto del usuario", function(){
            var contact = "";

            beforeEach(function(){
                contact = new app.models.services.contacts();
                session.idUser = 1;
            });

            it("Estructura de respuesta correcta", function(){
                var resultado = contact.getContactFromUser(2);
               
                expect(isStruct(resultado)).toBeTrue();

                expect(structKeyExists(resultado, "status")).toBeTrue();
                expect(IsNumeric(resultado.status)).toBeTrue();
                
                expect(structKeyExists(resultado, "data")).toBeTrue();
                expect(IsQuery(resultado.data)).toBeTrue();
                
                expect(structKeyExists(resultado.data, "IDUser")).toBeTrue();
                expect(IsNumeric(resultado.data.IDUSer)).toBeTrue();
                
                expect(structKeyExists(resultado.data, "IDContact")).toBeTrue();
                expect(IsNumeric(resultado.data.IDCOntact)).toBeTrue();
            });

            it("Estructura de respuesta correcta con contacto incorrecto", function(){
                var resultado = contact.getContactFromUser(0);

                expect(isStruct(resultado)).toBeTrue();

                expect(structKeyExists(resultado, "status")).toBeTrue();
                expect(IsNumeric(resultado.status)).toBeTrue();
                
                expect(structKeyExists(resultado, "data")).toBeFalse();
            });

            it("Recibe un contacto especifico", function(){
                var resultado = contact.getContactFromUser(2);

                expect(resultado.data.recordCount).toBeGT(0);
                expect(resultado.status).toBe(200);
            });

            it("Recibe un contacto erroneo", function(){
                var resultado = contact.getContactFromUser(0);

                expect(resultado.status).toBe(203);
            });

        });
        
        describe("Crear un nuevo contacto", function(){
            var contact = "";
            var rc = {};

            beforeEach(function(){
                session.idUser = 98;
                contact = new app.models.services.contacts();
                rc = {
                    "idContact": 99
                };
                transaction action = "begin";
                queryExecute(
                    "INSERT INTO user (IDUser, Nickname, Password, Email) VALUES
                    (98, 'test98', 'test', 'test98@test.com'),
                    (99, 'test99', 'test', 'test99@test.com')"
                );
            });

            afterEach(function(){
                transaction action = "rollback";
                queryExecute(
                    "DELETE FROM contact WHERE IDUser = 98 AND IDContact = 99" 
                );
                queryExecute("DELETE FROM user WHERE IDUser IN (98, 99)");
            });

            it("Estrucutra de respuesta correcta", function(){
                transaction{
                    var resultado = contact.createContact(rc);

                    expect(isStruct(resultado)).toBeTrue();

                    expect(structKeyExists( resultado, "status" )).toBeTrue();
                    expect(IsNumeric( resultado.status )).toBeTrue();
                }
            });

            it("Creacion correcta", function(){
                transaction{
                    var resultado = contact.createContact(rc);

                    expect(resultado.status).toBe(200);
                }
            });

            it("Ya existe el contacto", function(){
                transaction{
                    contact.createContact(rc);
                    var resultado = contact.createContact(rc);

                    expect(resultado.status).toBe(400);
                }
            });

            it("No existe el usuario que va a ser contacto", function(){
                transaction{
                    var rc1 = {
                        "idContact" : 0
                    }
                    var resultado = contact.createContact(rc1);

                    expect(resultado.status).toBe(404);
                }
            });

            it("No se envio id de contacto", function(){
                transaction{
                    var rc1 = {}    
                    var resultado = contact.createContact(rc1);

                    expect(resultado.status).toBe(404);
                }
            });
        });
        
        describe("Actualizar un contacto", function(){
            var contact = "";
            var rc = {};

            beforeEach(function(){
                session.idUser = 98;
                contact = new app.models.services.contacts();
                rc = {
                    "idContact": 99,
                    "newIdContact" : 100
                };
                transaction action = "begin";
                queryExecute(
                    "INSERT INTO user (IDUser, Nickname, Password, Email) VALUES
                    (98, 'test98', 'test', 'test98@test.com'),
                    (99, 'test99', 'test', 'test99@test.com'),
                    (100, 'test100', 'test', 'test100@test.com')"
                );
                queryExecute(
                    "INSERT INTO contact (IDUser, IDContact) VALUES (98, 99)"
                );
            });

            afterEach(function(){
                transaction action = "rollback";
                queryExecute(
                    "DELETE FROM contact WHERE IDUser = 98 AND (IDContact = 99 OR IDContact = 100)" 
                );
                queryExecute("DELETE FROM user WHERE IDUser IN (98, 99, 100)");
            });

            it("Estrucutra de respuesta correcta", function(){
                transaction{
                    var resultado = contact.updateContact(rc);
                    
                    expect(isStruct(resultado)).toBeTrue();

                    expect(structKeyExists( resultado, "status" )).toBeTrue();
                    expect(IsNumeric( resultado.status )).toBeTrue();
                }
            });

            it("Actualiza correctamente", function(){
                transaction{
                    var resultado = contact.updateContact(rc);
                    
                    expect(resultado.status).toBe(200);
                }
            });

            it("No existe el contacto", function(){
                transaction{
                    rc = {
                        "idContact" : 0,
                        "idnewContact" : 0
                    }
                    var resultado = contact.updateContact(rc);

                    expect(resultado.status).toBe(404);
                }
            });
            
            it("No existe el nuevo usuario", function(){
                transaction{
                    rc = {
                        "idContact" :99,
                        "idnewContact" : 0
                    }
                    var resultado = contact.updateContact(rc);

                    expect(resultado.status).toBe(404);
                }
            });
            
            it("Faltan campos", function(){
                transaction{
                    rc={
                        "idContact": 99
                    }
                    var resultado = contact.updateContact(rc);

                    expect(resultado.status).toBe(404);
                }
            });
        });
        
        describe("Borrar un contacto", function(){
            var contact = "";
            var rc = {};

            beforeEach(function(){
                session.idUser = 98;
                contact = new app.models.services.contacts();
                rc = {
                    "idContact": 99
                };
                transaction action = "begin";
                queryExecute(
                    "INSERT INTO user (IDUser, Nickname, Password, Email) VALUES
                    (98, 'test98', 'test', 'test98@test.com'),
                    (99, 'test99', 'test', 'test99@test.com')"
                );
                queryExecute(
                    "INSERT INTO contact (IDUser, IDContact) VALUES (98, 99)"
                );
            });

            afterEach(function(){
                transaction action = "rollback";
                queryExecute(
                    "DELETE FROM contact WHERE IDUser = 98 AND IDContact = 99" 
                );
                queryExecute("DELETE FROM user WHERE IDUser IN (98, 99)");
            });

            it("Estrucutra de respuesta correcta", function(){
                transaction{
                    var resultado = contact.deleteContact(rc);

                    expect(isStruct(resultado)).toBeTrue();

                    expect(structKeyExists( resultado, "status" )).toBeTrue();
                    expect(IsNumeric( resultado.status )).toBeTrue();
                }
            });

            it("Borrado correcto", function(){
                transaction{
                    var resultado = contact.deleteContact(rc);

                    expect(resultado.status).toBe(200);
                }
            });
            
            it("No existe el contacto", function(){
                transaction{
                    rc = {
                        "idContact": 0
                    }
                    var resultado = contact.deleteContact(rc);

                    expect(resultado.status).toBe(404);
                }
            });
            
            it("Faltan Campos", function(){
                transaction{
                    rc = {}
                    var resultado = contact.deleteContact(rc);

                    expect(resultado.status).toBe(404);
                }
            });
        });
    }
}