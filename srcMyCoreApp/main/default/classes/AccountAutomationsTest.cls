/**
 * Tests for AccountAutomations. In-memory methods are asserted with no SOQL or DML.
 * The bulk test inserts 200 accounts, which is the size named in US-0000515.
 */
@IsTest
private class AccountAutomationsTest {
    private static final String KEPT_DESCRIPTION = 'Kept description';
    private static final String KEPT_SITE = 'Kept site';
    private static final String KEPT_STREET = '1 Kept St';
    private static final String KEPT_CITY = 'Kept City';
    private static final String KEPT_STATE = 'Ohio';
    private static final String KEPT_POSTAL_CODE = '44101';
    private static final String KEPT_PHONE = '5555550100';
    private static final String KEPT_WEBSITE = 'www.kept.example';

    @IsTest
    static void setDefaults_NullList_ReturnsEmptyList() {
        Test.startTest();
        List<Account> result = AccountAutomations.setDefaults(null);
        Test.stopTest();

        Assert.isNotNull(result, 'A null list returns a list');
        Assert.areEqual(0, result.size(), 'A null list returns an empty list');
    }

    @IsTest
    static void setDefaults_NullAccount_SkipsNullElement() {
        List<Account> accounts = new List<Account>{ null, new Account() };

        Test.startTest();
        List<Account> result = AccountAutomations.setDefaults(accounts);
        Test.stopTest();

        Assert.areEqual(2, result.size(), 'Null elements stay in the list');
        Assert.isNull(result[0], 'A null Account is skipped');
        Assert.areEqual('Default description', result[1].Description, 'The remaining Account still receives defaults');
    }

    @IsTest
    static void setDefaultDescription_Blank_SetsDefault() {
        Account account = new Account(Description = '   ');

        Test.startTest();
        AccountAutomations.setDefaultDescription(new List<Account>{ account });
        Test.stopTest();

        Assert.areEqual('Default description', account.Description, 'Whitespace description is replaced');
    }

    @IsTest
    static void setDefaultDescription_Existing_PreservesValue() {
        Account account = new Account(Description = KEPT_DESCRIPTION);

        Test.startTest();
        AccountAutomations.setDefaultDescription(account);
        Test.stopTest();

        Assert.areEqual(KEPT_DESCRIPTION, account.Description, 'An existing description is preserved');
    }

    @IsTest
    static void setDefaultSite_Blank_SetsDefault() {
        Account account = new Account(Site = ' ');

        Test.startTest();
        AccountAutomations.setDefaultSite(new List<Account>{ account });
        Test.stopTest();

        Assert.areEqual('Single location', account.Site, 'Whitespace site is replaced');
    }

    @IsTest
    static void setDefaultSite_Existing_PreservesValue() {
        Account account = new Account(Site = KEPT_SITE);

        Test.startTest();
        AccountAutomations.setDefaultSite(account);
        Test.stopTest();

        Assert.areEqual(KEPT_SITE, account.Site, 'An existing site is preserved');
    }

    @IsTest
    static void setDefaultPhone_Blank_SetsDefault() {
        Account account = new Account();

        Test.startTest();
        AccountAutomations.setDefaultPhone(new List<Account>{ account });
        Test.stopTest();

        Assert.areEqual('3174162277', account.Phone, 'A blank phone is replaced');
    }

    @IsTest
    static void setDefaultPhone_Existing_PreservesValue() {
        Account account = new Account(Phone = KEPT_PHONE);

        Test.startTest();
        AccountAutomations.setDefaultPhone(account);
        Test.stopTest();

        Assert.areEqual(KEPT_PHONE, account.Phone, 'An existing phone is preserved');
    }

    @IsTest
    static void setDefaultURL_Blank_SetsDefault() {
        Account account = new Account(Website = '\t');

        Test.startTest();
        AccountAutomations.setDefaultURL(new List<Account>{ account });
        Test.stopTest();

        Assert.areEqual('www.copado.com', account.Website, 'Whitespace website is replaced');
    }

    @IsTest
    static void setDefaultURL_Existing_PreservesValue() {
        Account account = new Account(Website = KEPT_WEBSITE);

        Test.startTest();
        AccountAutomations.setDefaultURL(account);
        Test.stopTest();

        Assert.areEqual(KEPT_WEBSITE, account.Website, 'An existing website is preserved');
    }

    @IsTest
    static void setDefaultShippingAddress_Blank_SetsDefault() {
        Account account = new Account();

        Test.startTest();
        AccountAutomations.setDefaultShippingAddress(new List<Account>{ account });
        Test.stopTest();

        Assert.areEqual('10330 N Meridian Rd', account.ShippingStreet, 'Blank shipping street is replaced');
        Assert.areEqual('Fortville', account.ShippingCity, 'Blank shipping city is replaced');
        Assert.areEqual('Indiana', account.ShippingState, 'Blank shipping state is replaced');
        Assert.areEqual('46040', account.ShippingPostalCode, 'Blank shipping postal code is replaced');
    }

    @IsTest
    static void setDefaultShippingAddress_Partial_FillsOnlyBlankFields() {
        Account account = new Account(ShippingStreet = KEPT_STREET, ShippingCity = KEPT_CITY);

        Test.startTest();
        AccountAutomations.setDefaultShippingAddress(account);
        Test.stopTest();

        Assert.areEqual(KEPT_STREET, account.ShippingStreet, 'A populated shipping street is preserved');
        Assert.areEqual(KEPT_CITY, account.ShippingCity, 'A populated shipping city is preserved');
        Assert.areEqual('Indiana', account.ShippingState, 'A blank shipping state is replaced');
        Assert.areEqual('46040', account.ShippingPostalCode, 'A blank shipping postal code is replaced');
    }

    @IsTest
    static void setDefaultShippingAddress_Existing_PreservesValue() {
        Account account = populatedAccount();

        Test.startTest();
        AccountAutomations.setDefaultShippingAddress(new List<Account>{ account });
        Test.stopTest();

        Assert.areEqual(KEPT_STREET, account.ShippingStreet, 'An existing shipping street is preserved');
        Assert.areEqual(KEPT_CITY, account.ShippingCity, 'An existing shipping city is preserved');
        Assert.areEqual(KEPT_STATE, account.ShippingState, 'An existing shipping state is preserved');
        Assert.areEqual(KEPT_POSTAL_CODE, account.ShippingPostalCode, 'An existing shipping postal code is preserved');
    }

    @IsTest
    static void setDefaults_BlankAccount_MatchesIndividualSetters() {
        Account throughDefaults = new Account();
        Account throughSetters = new Account();

        Test.startTest();
        AccountAutomations.setDefaults(new List<Account>{ throughDefaults });
        AccountAutomations.setDefaultDescription(new List<Account>{ throughSetters });
        AccountAutomations.setDefaultSite(new List<Account>{ throughSetters });
        AccountAutomations.setDefaultShippingAddress(new List<Account>{ throughSetters });
        AccountAutomations.setDefaultPhone(new List<Account>{ throughSetters });
        AccountAutomations.setDefaultURL(new List<Account>{ throughSetters });
        Test.stopTest();

        Assert.areEqual(throughSetters.Description, throughDefaults.Description, 'Description matches the individual setter');
        Assert.areEqual(throughSetters.Site, throughDefaults.Site, 'Site matches the individual setter');
        Assert.areEqual(throughSetters.ShippingStreet, throughDefaults.ShippingStreet, 'Shipping street matches the individual setter');
        Assert.areEqual(throughSetters.ShippingCity, throughDefaults.ShippingCity, 'Shipping city matches the individual setter');
        Assert.areEqual(throughSetters.ShippingState, throughDefaults.ShippingState, 'Shipping state matches the individual setter');
        Assert.areEqual(throughSetters.ShippingPostalCode, throughDefaults.ShippingPostalCode, 'Shipping postal code matches the individual setter');
        Assert.areEqual(throughSetters.Phone, throughDefaults.Phone, 'Phone matches the individual setter');
        Assert.areEqual(throughSetters.Website, throughDefaults.Website, 'Website matches the individual setter');
    }

    @IsTest
    static void setDefaults_InMemory_PerformsNoSoqlOrDml() {
        List<Account> accounts = new List<Account>{ null, new Account(Description = '   ') };

        Test.startTest();
        Integer queriesBefore = Limits.getQueries();
        Integer dmlBefore = Limits.getDmlStatements();
        AccountAutomations.setDefaults(accounts);
        Assert.areEqual(queriesBefore, Limits.getQueries(), 'In-memory defaults run no SOQL');
        Assert.areEqual(dmlBefore, Limits.getDmlStatements(), 'In-memory defaults run no DML');
        Test.stopTest();
        Assert.areEqual('Default description', accounts[1].Description, 'Blank description is still filled');
    }

    @IsTest
    static void setDefaults_Bulk200_PreservesPopulatedAccount() {
        List<Account> accounts = new List<Account>();
        for (Integer index = 0; index < 199; index++) {
            accounts.add(new Account(Name = 'Bulk ' + index));
        }
        Account populated = populatedAccount();
        populated.Name = 'Populated';
        accounts.add(populated);
        insert accounts;

        Test.startTest();
        AccountAutomations.setDefaults(accounts);
        Test.stopTest();

        Assert.areEqual(200, accounts.size(), 'The bulk path receives 200 accounts');
        Assert.areEqual(KEPT_DESCRIPTION, populated.Description, 'A populated description is preserved in bulk');
        Assert.areEqual(KEPT_SITE, populated.Site, 'A populated site is preserved in bulk');
        Assert.areEqual(KEPT_STREET, populated.ShippingStreet, 'A populated shipping street is preserved in bulk');
        Assert.areEqual(KEPT_CITY, populated.ShippingCity, 'A populated shipping city is preserved in bulk');
        Assert.areEqual(KEPT_STATE, populated.ShippingState, 'A populated shipping state is preserved in bulk');
        Assert.areEqual(KEPT_POSTAL_CODE, populated.ShippingPostalCode, 'A populated shipping postal code is preserved in bulk');
        Assert.areEqual(KEPT_PHONE, populated.Phone, 'A populated phone is preserved in bulk');
        Assert.areEqual(KEPT_WEBSITE, populated.Website, 'A populated website is preserved in bulk');
        Assert.areEqual('Default description', accounts[0].Description, 'A blank bulk account still receives defaults');
    }

    @IsTest
    static void setDefaultBillingAddress_SetsBillingFields() {
        Account account = new Account();

        Test.startTest();
        AccountAutomations.setDefaultBillingAddress(account);
        Test.stopTest();

        Assert.areEqual('Basauri, 6', account.BillingStreet, 'Default billing street is unchanged');
        Assert.areEqual('Madrid', account.BillingState, 'Default billing state is unchanged');
        Assert.areEqual('28023', account.BillingPostalCode, 'Default billing postal code is unchanged');
    }

    private static Account populatedAccount() {
        return new Account(
            Description = KEPT_DESCRIPTION,
            Site = KEPT_SITE,
            ShippingStreet = KEPT_STREET,
            ShippingCity = KEPT_CITY,
            ShippingState = KEPT_STATE,
            ShippingPostalCode = KEPT_POSTAL_CODE,
            Phone = KEPT_PHONE,
            Website = KEPT_WEBSITE
        );
    }
}
