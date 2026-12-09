public with sharing class HelloService {
    @AuraEnabled(cacheable=true)
    public static String greet(String name) {
        String who = String.isBlank(name) ? 'world' : name.trim();
        return 'Hello, ' + who + '!';
    }

    @AuraEnabled(cacheable=true)
    public static List<Account> recentAccounts() {
        return [
            SELECT Id, Name, Industry
            FROM Account
            WITH USER_MODE
            ORDER BY CreatedDate DESC
            LIMIT 5
        ];
    }
}
