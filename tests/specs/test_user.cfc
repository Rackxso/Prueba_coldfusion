component extends="testbox.system.BaseSpec" {

    function run(){

        describe("Iniciales", function(){
            var user = new framework.models.services.users();
            it("Devuelve las iniciales de un usuario con varias palabras en su usuario", function(){
                var usuario = "Maria Jose";
                var resultado = user.getInitials(usuario);

                expect(resultado).toBe("MJ");
            });
            it("Devuelve las iniciales de un usuario una sola palabra en su usuario", function(){
                var usuario = "Maria";
                var resultado = user.getInitials(usuario);

                expect(resultado).toBe("M");
            });
            it("Devuelve vacío si se le pasa y un nombre vacio", function(){
                var usuario = "";
                var resultado = user.getInitials(usuario);

                expect(resultado).toBe("");
            })
        })
    }
}
