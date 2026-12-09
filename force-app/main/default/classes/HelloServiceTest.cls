@IsTest
private class HelloServiceTest {
    @IsTest
    static void greetsByName() {
        System.assertEquals('Hello, Bhaskar!', HelloService.greet('Bhaskar'));
    }

    @IsTest
    static void greetsWorldWhenBlank() {
        System.assertEquals('Hello, world!', HelloService.greet(''));
        System.assertEquals('Hello, world!', HelloService.greet(null));
    }

    @IsTest
    static void returnsRecentAccounts() {
        insert new Account(Name = 'Test Account');
        List<Account> result = HelloService.recentAccounts();
        System.assertEquals(1, result.size());
    }
}
