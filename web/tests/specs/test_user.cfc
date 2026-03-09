component extends="testbox.system.BaseSpec" {

    function run(){

        // Credenciales correctas:
        // 7 | pedro     | pass4444 | pedro@email.com

        describe("Mostrar todos los usuarios", function(){

            var user = "";

            beforeEach(function(){
                user = new app.models.services.users();
            });

            it("Estructura de respuesta correcta", function(){
                var resultado = user.getAllUsers();

                expect(isStruct(resultado)).toBeTrue();
                expect(structKeyExists(resultado, "status")).toBeTrue();
                expect(IsNumeric(resultado.status)).toBeTrue();
                expect(structKeyExists(resultado, "data")).toBeTrue();
                expect(isStruct(resultado)).toBeTrue();
                expect(structKeyExists(resultado, "status")).toBeTrue();
                expect(IsNumeric(resultado.status)).toBeTrue();
                expect(structKeyExists(resultado, "data")).toBeTrue();
                expect(IsQuery(resultado.data)).toBeTrue();
                expect(structKeyExists(resultado.data, "nickname")).toBeTrue();
                expect(isSimpleValue( resultado.data.nickname ) && !isNumeric( resultado.data.nickname ) && !isBoolean( resultado.data.nickname )).toBeTrue();
                expect(structKeyExists(resultado.data, "email")).toBeTrue();
                expect(isSimpleValue( resultado.data.email ) && !isNumeric( resultado.data.email ) && !isBoolean( resultado.data.email )).toBeTrue();
            });

            it("Recibe todos los usuario de forma correcta", function(){
                var resultado = user.getAllUsers();

                expect(resultado.data.recordCount).toBeGT(0);
                expect(resultado.status).toBe(200);
            });

            it("No hay usuarios", function(){
                skip("Hay usuarios en la bbdd");
                var resultado = user.getAllUsers();

                expect(resultado.data.recordCount).toBe(0);
                expect(resultado.status).toBe(203);
            });
        });

        describe("Muestra un unico usuario", function(){
            
            var user = "";

            beforeEach(function(){
                user = new app.models.services.users();
            });

            it("Estructura de respuesta correcta", function(){
                var resultado = user.getUser(7);

                expect(isStruct(resultado)).toBeTrue();
                expect(structKeyExists(resultado, "status")).toBeTrue();
                expect(IsNumeric(resultado.status)).toBeTrue();
                expect(structKeyExists(resultado, "data")).toBeTrue();
                expect(IsQuery(resultado.data)).toBeTrue();
                expect(structKeyExists(resultado.data, "nickname")).toBeTrue();
                expect(isSimpleValue( resultado.data.nickname ) && !isNumeric( resultado.data.nickname ) && !isBoolean( resultado.data.nickname )).toBeTrue();
                expect(structKeyExists(resultado.data, "email")).toBeTrue();
                expect(isSimpleValue( resultado.data.email ) && !isNumeric( resultado.data.email ) && !isBoolean( resultado.data.email )).toBeTrue();
            });

            it("Estructura de respuesta correcta con usuario incorrecto", function(){
                var resultado = user.getUser(100);

                expect(isStruct(resultado)).toBeTrue();
                expect(structKeyExists(resultado, "status")).toBeTrue();
                expect(IsNumeric(resultado.status)).toBeTrue();
                expect(structKeyExists(resultado, "data")).toBeFalse();
            });

            it("Recibe un usuario especifico", function(){
                var resultado = user.getUser(7);

                expect(resultado.data.nickname).toBe("pedro");
                expect(resultado.data.email).toBe("pedro@email.com");
                expect(resultado.status).toBe(200);
            });

            it("Recibe un usuario erróneo", function(){
                var resultado = user.getUser(1000);

                expect(resultado.status).toBe(404);
            });
        });

        describe("Mostrar al usuario actual", function(){
            
            var user = "";

            beforeEach(function(){
                user = new app.models.services.users();
            });

            it("Estructura de respuesta correcta", function(){

                session.idUser = 7;
                var resultado = user.getCurrentUserNickname();

                expect(isStruct(resultado)).toBeTrue();
                expect(structKeyExists(resultado, "status")).toBeTrue();
                expect(IsNumeric(resultado.status)).toBeTrue();
                expect(structKeyExists(resultado, "data")).toBeTrue();
                expect(IsQuery(resultado.data)).toBeTrue();
                expect(structKeyExists(resultado.data, "nickname")).toBeTrue();
                expect(isSimpleValue( resultado.data.nickname ) && !isNumeric( resultado.data.nickname ) && !isBoolean( resultado.data.nickname )).toBeTrue();
            });

            it("Recibe los datos correctamente", function(){

                session.idUser = 7;
                var resultado = user.getCurrentUserNickname();
                
                expect(resultado.data.nickname).toBe("pedro");
                expect(resultado.status).toBe(200);
            });

            it("No encuentra el usuario", function(){
                
                session.idUser = 100;
                var resultado = user.getCurrentUserNickname();
                
                expect(resultado.status).toBe(404);
            });
        });

        describe("Creación de usuarios", function(){

            var user = "";
            var rc = {
                    "nickname"  : "Paco",
                    "password"  : "Fiestas",
                    "email"     : "prueba2@email.com"
                };
            beforeEach(function(){
                user = new app.models.services.users();
                transaction action = "begin";
            });

            afterEach(function(){
                transaction action="rollback";
                queryExecute(
                    "DELETE FROM user WHERE Email = :email",
                    { email: rc.email }
                );
            });

            it("Estructura de la respuesta correcta", function(){
                var resultado = user.createUser( rc );

                expect( isStruct( resultado ) ).toBeTrue();
                expect( structKeyExists( resultado, "status" ) ).toBeTrue();
                expect( IsNumeric( resultado.status ) ).toBeTrue();
            });

            it("Creacion correcta del usuario", function(){
                var resultado = user.createUser(rc);

                expect(resultado.status).toBe(200);
            });

            it("Ya esta ese email registrado", function(){
                var rc = {
                    "nickname"  : "Paco",
                    "password"  : "Fiestas",
                    "email"     : "pedro@email.com"
                }
                var resultado = user.createUser(rc);

                expect(resultado.status).toBe(409);
            });
        });

        describe("Actualizar Usuario", function(){
            
            beforeEach(function(){
                transaction action = "begin";
                user = new app.models.services.users();
            })

            afterEach(function(){
                transaction action="rollback";
            });

            it("Estructura de respuesta correcta", function(){
                var resultado = user.updateUser( rc );

                expect( isStruct( resultado ) ).toBeTrue();
                expect( structKeyExists( resultado, "status" ) ).toBeTrue();
                expect( IsNumeric( resultado.status ) ).toBeTrue();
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