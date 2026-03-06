component extends="testbox.system.BaseSpec" {

    function run() {

        describe("Idioma", function(){

            var setting = "";

            beforeEach(function(){
                setting = new app.models.services.settings();
            });

            it("Cambia de idioma entre español e inglés", function(){
                var resultado = setting.toggleLang("es");
                expect( resultado ).toBe("en");
            });

            it("Cambia de idioma entre inglés y español", function(){
                var resultado = setting.toggleLang("en");
                expect( resultado ).toBe("es");
            });
        });

        describe("Tema", function(){

            var setting = "";

            beforeEach(function(){
                setting = new app.models.services.settings();
            });

            it("Cambia el tema de claro a oscuro", function(){
                var resultado = setting.toggleTheme("light");
                expect( resultado ).toBe("dark");
            });

            it("Cambia el tema de oscuro a claro", function(){
                var resultado = setting.toggleTheme("dark");
                expect( resultado ).toBe("light");
            });
        });
    }
}