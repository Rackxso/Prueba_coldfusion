-- =============================================
-- mensajesdb - Script de creacion e inicializacion
-- =============================================

CREATE DATABASE IF NOT EXISTS mensajesdb;
USE mensajesdb;

CREATE TABLE IF NOT EXISTS User (
    IDUser   INT          NOT NULL AUTO_INCREMENT,
    Nickname VARCHAR(100) NOT NULL,
    Password VARCHAR(255) NOT NULL,
    Email    VARCHAR(150) NOT NULL,
    PRIMARY KEY (IDUser),
    UNIQUE KEY (Email)
);

CREATE TABLE IF NOT EXISTS Contact (
    IDUser    INT NOT NULL,
    IDContact INT NOT NULL,
    PRIMARY KEY (IDUser, IDContact),
    FOREIGN KEY (IDUser)    REFERENCES User(IDUser),
    FOREIGN KEY (IDContact) REFERENCES User(IDUser)
);

CREATE TABLE IF NOT EXISTS Message (
    IDMessage    INT          NOT NULL AUTO_INCREMENT,
    refSender    INT          NOT NULL,
    refRecipient INT          NOT NULL,
    DateTime     DATETIME     DEFAULT CURRENT_TIMESTAMP,
    Subject      VARCHAR(255),
    Body         TEXT,
    Seen         TINYINT(1)   DEFAULT 0,
    iDChat       INT,
    PRIMARY KEY (IDMessage),
    FOREIGN KEY (refSender)    REFERENCES User(IDUser),
    FOREIGN KEY (refRecipient) REFERENCES User(IDUser)
);

-- =============================================
-- USUARIOS
-- =============================================

INSERT INTO User (Nickname, Password, Email) VALUES
('abel',      'pass1234', 'abel@email.com'),
('ana',       'pass5678', 'ana@email.com'),
('luis',      'passabcd', 'luis@email.com'),
('maria',     'pass1111', 'maria@email.com'),
('carlos',    'pass2222', 'carlos@email.com'),
('sofia',     'pass3333', 'sofia@email.com'),
('pedro',     'pass4444', 'pedro@email.com'),
('laura',     'pass5555', 'laura@email.com'),
('jorge',     'pass6666', 'jorge@email.com'),
('elena',     'pass7777', 'elena@email.com'),
('miguel',    'pass8888', 'miguel@email.com'),
('paula',     'pass9999', 'paula@email.com'),
('david',     'passaaaa', 'david@email.com'),
('sara',      'passbbbb', 'sara@email.com'),
('antonio',   'passcccc', 'antonio@email.com'),
('lucia',     'passdddd', 'lucia@email.com'),
('manuel',    'passeeee', 'manuel@email.com'),
('carmen',    'passffff', 'carmen@email.com'),
('jose',      'passgggg', 'jose@email.com'),
('isabel',    'passhhhh', 'isabel@email.com'),
('francisco', 'passiiii', 'francisco@email.com'),
('pilar',     'passjjjj', 'pilar@email.com'),
('rafael',    'passkkkk', 'rafael@email.com'),
('teresa',    'passllll', 'teresa@email.com'),
('roberto',   'passmmmm', 'roberto@email.com');

-- =============================================
-- CONTACTOS
-- =============================================

INSERT INTO Contact (IDUser, IDContact) VALUES
(1, 2), (1, 3), (1, 4), (1, 5),
(2, 1), (2, 3), (2, 6), (2, 7),
(3, 1), (3, 2), (3, 8), (3, 9),
(4, 1), (4, 5), (4, 10),(4, 11),
(5, 1), (5, 4), (5, 12),(5, 13),
(6, 2), (6, 7), (6, 14),(6, 15),
(7, 2), (7, 6), (7, 16),(7, 17),
(8, 3), (8, 9), (8, 18),(8, 19),
(9, 3), (9, 8), (9, 20),(9, 21),
(10,4), (10,11),(10,22),(10,23),
(11,4), (11,10),(11,24),(11,25),
(12,5), (12,13),(12,24),(12,25),
(13,5), (13,12),(13,23),(13,24);

-- =============================================
-- MENSAJES
-- =============================================

INSERT INTO Message (refSender, refRecipient, Subject, Body, Seen, iDChat) VALUES
(1, 2,  'Hola Ana',          'Hola Ana, te escribo para ver como estas. Hace tiempo que no hablamos y queria saber si todo va bien por tu lado.',                                                                   1, 1),
(2, 1,  'Re: Hola Ana',      'Hola Abel! Todo muy bien por aqui, gracias por preguntar. He estado muy ocupada con el trabajo pero encontrando tiempo para descansar. Y tu como estas?',                             1, 1),
(1, 3,  'Reunion',           'Luis, te aviso que tenemos reunion el lunes a las 10 de la manana. Por favor confirma asistencia y prepara el informe de seguimiento del ultimo trimestre.',                          1, 2),
(3, 1,  'Re: Reunion',       'Perfecto Abel, ahi estare sin falta. Ya tengo casi listo el informe, solo me falta revisar los datos del mes de febrero. Lo tendre todo listo antes del lunes.',                      1, 2),
(4, 5,  'Proyecto',          'Maria, queria preguntarte como va el proyecto. Llevamos ya dos semanas desde la ultima actualizacion y el cliente esta empezando a pedir novedades sobre el estado actual.',          0, 3),
(5, 4,  'Re: Proyecto',      'Carlos, el proyecto esta casi terminado, solo nos falta completar el informe final y hacer las ultimas pruebas de calidad. Calculo que en dos dias lo tenemos listo.',                0, 3),
(2, 6,  'Evento',            'Sofia, te recuerdo que el evento del viernes empieza a las 19:00 en el salon principal. No olvides traer la documentacion que te pedi y confirmar tu asistencia antes del jueves.',   1, 4),
(6, 2,  'Re: Evento',        'Ana, ya lo tengo todo apuntado en el calendario. Tengo preparada la documentacion y llegare un poco antes para ayudar con la organizacion si hace falta.',                            1, 4),
(3, 8,  'Documentos',        'Laura, te mando esta tarde los documentos que necesitas para la presentacion. Son tres archivos en total, revisalos con calma y dime si falta algo o necesitas mas informacion.',     0, 5),
(8, 3,  'Re: Documentos',    'Gracias Luis, los estare esperando. Si puedes mandarmelos antes de las 18:00 me vendria genial para poder revisarlos esta noche y tenerlos listos para manana por la manana.',        0, 5),
(7, 16, 'Consulta',          'Hola Lucia, tienes un momento para hablar sobre el presupuesto del proximo mes? Hay algunos puntos que me gustaria aclarar contigo antes de mandarlo a direccion.',                   1, 6),
(16,7,  'Re: Consulta',      'Claro Pedro, llamame cuando quieras, estoy disponible toda la tarde. Si prefieres lo hablamos por videollamada para que sea mas comodo y podamos compartir pantalla.',                1, 6),
(9, 20, 'Recordatorio',      'Jorge, te mando este recordatorio para avisarte de que el plazo de entrega del informe es hoy a las 17:00. Por favor asegurate de subirlo al sistema antes de esa hora.',             0, 7),
(10,22, 'Saludo',            'Hola Pilar, cuanto tiempo sin saber nada la una de la otra! Como te va todo? Estuve pensando en ti el otro dia cuando pase por el barrio donde viviamos antes.',                      1, 8),
(22,10, 'Re: Saludo',        'Elena, que alegria tan grande saber de ti! Todo va muy bien por aqui, con mucho trabajo pero contenta. Tenemos que quedar un dia de estos para ponernos al dia tranquilamente.',      1, 8),
(11,24, 'Pregunta',          'Hola Teresa, sabes a que hora empieza la clase del martes? No encuentro el horario por ningun lado y necesito organizarme bien la manana para llegar puntual.',                       0, 9),
(12,25, 'Aviso',             'Roberto, te aviso con antelacion de que manana no voy a poder asistir a la reunion de las 11. Tengo una cita medica que no pude cambiar. Podemos reagendarlo para el miercoles?',     1, 10),
(25,12, 'Re: Aviso',         'Paula, sin ningun problema. Te mandamos el resumen completo de todo lo que se hable en la reunion para que estes al tanto. El miercoles a las mismas horas nos viene bien.',          1, 10),
(13,23, 'Felicitacion',      'Rafael, queria escribirte para desearte un feliz cumpleanos. Espero que lo estes pasando genial rodeado de la gente que mas quieres. Que este ano te traiga todo lo mejor.',          1, 11),
(23,13, 'Re: Felicitacion',  'Jose, muchisimas gracias por acordarte! Me has alegrado el dia con este mensaje tan bonito. Estoy celebrandolo en familia y la verdad es que lo estamos pasando fenomenal.',          1, 11),
(14,15, 'Tarea',             'Sara, ya termine la tarea que me mandaste la semana pasada. La voy a revisar manana por la manana con calma para asegurarme de que esta todo correcto antes de mandartela.',          0, 12),
(15,14, 'Re: Tarea',         'Antonio, perfecto, tomateel tiempo que necesites para revisarla bien. Cuando la tengas lista mandamela por aqui y le echo un vistazo antes de entregarla al profesor.',               0, 12),
(17,18, 'Noticia',           'Manuel, has visto las noticias de hoy? Ha pasado algo bastante importante que creo que te puede interesar. Llevan todo el dia hablando de ello en todos los canales.',                1, 13),
(18,17, 'Re: Noticia',       'Carmen, si lo he visto y la verdad es que no me lo puedo creer. Es una situacion muy sorprendente. Habria que esperar a ver como evoluciona todo en los proximos dias.',              1, 13),
(19,20, 'Plan',              'Isabel, estaba pensando en quedar el sabado para comer todos juntos como haciamos antes. Conozco un restaurante nuevo que acaban de abrir y tiene muy buena pinta. Te apuntas?',      0, 14),
