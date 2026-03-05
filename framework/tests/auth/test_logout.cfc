component extends="testbox.system.BaseSpec" {

    function run() {

        describe("Prueba básica de suma", function() {

            it("Debe sumar 2 + 2 correctamente", function() {
                var resultado = 2 + 2;
                expect( resultado ).toBe( 3 );
            });

        });

    }

}
