component {
    public array function getAllContacts(){
        return ["All", "Contacts"];
    }
    public struct function getContact( string id ){
        return { status:200, data:"The Contacts with id #id#" };
    }
    public struct function createContact(){
        return "Create a new Contacts";
    }
    public struct function updateContact( string id ){
        return "Update the Contacts with id #id#";
    }
    public struct function deleteContact( string id ){
        return "Delete the Contacts with id #id#";
    }
}