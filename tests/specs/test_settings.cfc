component extends="testbox.system.BaseSpec" {

    function run () {
        var setting = new framework.models.services.settings();
        describe("Idioma", function(){
            
            it("Cambia de idioma entre espaniol e ingles", function(){
                var resultado = setting.toggleLang("es");
                expect(resultado).toBe("en");
            });

            it("Cambia de idioma entre ingles y espaniol ", function(){
                var resultado = setting.toggleLang("en");
                expect(resultado).toBe("es");
            });
        });

        describe("Tema", function(){
            it("Cambia el tema de claro a oscuro", function(){
                var resultado = setting.toggleTheme("light");
                expect(resultado).toBe("dark");
            });
            it("Cambia el tema de oscuro a claro", function(){
                var resultado = setting.toggleTheme("dark");
                expect(resultado).toBe("light");
            });
        })
    }
}
