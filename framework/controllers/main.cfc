component accessors=true {
    property greetingService;
    function default( struct rc ) {
        param name="rc.name" default="Oscar";
        rc.name = variables.greetingService.greet( rc.name );
    }
}