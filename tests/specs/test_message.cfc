component extends="testbox.system.BaseSpec" {

    function run(){

        describe("Carga de mensajes", function(){

            var msg = new framework.models.services.message();

            it("Carga de los mensajes", function(){
                var resultado = msg.getAllMessagesArr();
                expect( isArray( resultado ) ).toBeTrue();
            });
        });
    }
}
