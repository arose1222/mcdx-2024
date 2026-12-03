/**
 * Applies Account defaults in memory. Blank fields are filled and existing values are left unchanged.
 * List methods perform no SOQL and no DML.
 */
public with sharing class AccountAutomations {
    private static final String DEFAULT_DESCRIPTION = 'Default description';
    private static final String DEFAULT_SITE = 'Single location';
    private static final String DEFAULT_SHIPPING_STREET = '10330 N Meridian Rd';
    private static final String DEFAULT_SHIPPING_CITY = 'Fortville';
    private static final String DEFAULT_SHIPPING_STATE = 'Indiana';
    private static final String DEFAULT_SHIPPING_POSTAL_CODE = '46040';
    private static final String DEFAULT_PHONE = '3174162277';
    private static final String DEFAULT_WEBSITE = 'www.copado.com';
    private static final String DEFAULT_BILLING_STREET = 'Basauri, 6';
    private static final String DEFAULT_BILLING_STATE = 'Madrid';
    private static final String DEFAULT_BILLING_POSTAL_CODE = '28023';

    /**
     * Prevents instantiation. Call the static methods.
     */
    private AccountAutomations() {
    }

    /**
     * Fills blank description, site, shipping, phone, and website values.
     * @param accounts Accounts to update. A null list returns an empty list.
     * @return The same list, or an empty list when the input is null.
     */
    public static List<Account> setDefaults(List<Account> accounts) {
        if (accounts == null) {
            return new List<Account>();
        }
        setDefaultDescription(accounts);
        setDefaultSite(accounts);
        setDefaultShippingAddress(accounts);
        setDefaultPhone(accounts);
        setDefaultURL(accounts);
        return accounts;
    }

    /**
     * Sets Description when it is null or whitespace.
     * @param accounts Accounts to update. A null list returns an empty list.
     * @return The same list, or an empty list when the input is null.
     */
    public static List<Account> setDefaultDescription(List<Account> accounts) {
        if (accounts == null) {
            return new List<Account>();
        }
        for (Account account : accounts) {
            if (account == null) {
                continue;
            }
            if (String.isBlank(account.Description)) {
                account.Description = DEFAULT_DESCRIPTION;
            }
        }
        return accounts;
    }

    /**
     * Sets Site when it is null or whitespace.
     * @param accounts Accounts to update. A null list returns an empty list.
     * @return The same list, or an empty list when the input is null.
     */
    public static List<Account> setDefaultSite(List<Account> accounts) {
        if (accounts == null) {
            return new List<Account>();
        }
        for (Account account : accounts) {
            if (account == null) {
                continue;
            }
            if (String.isBlank(account.Site)) {
                account.Site = DEFAULT_SITE;
            }
        }
        return accounts;
    }

    /**
     * Sets each blank shipping field. Populated street, city, state, and postal code are kept.
     * @param accounts Accounts to update. A null list returns an empty list.
     * @return The same list, or an empty list when the input is null.
     */
    public static List<Account> setDefaultShippingAddress(List<Account> accounts) {
        if (accounts == null) {
            return new List<Account>();
        }
        for (Account account : accounts) {
            if (account == null) {
                continue;
            }
            if (String.isBlank(account.ShippingStreet)) {
                account.ShippingStreet = DEFAULT_SHIPPING_STREET;
            }
            if (String.isBlank(account.ShippingCity)) {
                account.ShippingCity = DEFAULT_SHIPPING_CITY;
            }
            if (String.isBlank(account.ShippingState)) {
                account.ShippingState = DEFAULT_SHIPPING_STATE;
            }
            if (String.isBlank(account.ShippingPostalCode)) {
                account.ShippingPostalCode = DEFAULT_SHIPPING_POSTAL_CODE;
            }
        }
        return accounts;
    }

    /**
     * Sets Phone when it is null or whitespace.
     * @param accounts Accounts to update. A null list returns an empty list.
     * @return The same list, or an empty list when the input is null.
     */
    public static List<Account> setDefaultPhone(List<Account> accounts) {
        if (accounts == null) {
            return new List<Account>();
        }
        for (Account account : accounts) {
            if (account == null) {
                continue;
            }
            if (String.isBlank(account.Phone)) {
                account.Phone = DEFAULT_PHONE;
            }
        }
        return accounts;
    }

    /**
     * Sets Website when it is null or whitespace.
     * @param accounts Accounts to update. A null list returns an empty list.
     * @return The same list, or an empty list when the input is null.
     */
    public static List<Account> setDefaultURL(List<Account> accounts) {
        if (accounts == null) {
            return new List<Account>();
        }
        for (Account account : accounts) {
            if (account == null) {
                continue;
            }
            if (String.isBlank(account.Website)) {
                account.Website = DEFAULT_WEBSITE;
            }
        }
        return accounts;
    }

    /**
     * Sets Description on one Account when it is null or whitespace.
     * @param account Account to update.
     * @return The same Account, or null when the input is null.
     */
    public static Account setDefaultDescription(Account account) {
        if (account == null) {
            return null;
        }
        setDefaultDescription(new List<Account>{ account });
        return account;
    }

    /**
     * Sets Site on one Account when it is null or whitespace.
     * @param account Account to update.
     * @return The same Account, or null when the input is null.
     */
    public static Account setDefaultSite(Account account) {
        if (account == null) {
            return null;
        }
        setDefaultSite(new List<Account>{ account });
        return account;
    }

    /**
     * Sets blank shipping fields on one Account.
     * @param account Account to update.
     * @return The same Account, or null when the input is null.
     */
    public static Account setDefaultShippingAddress(Account account) {
        if (account == null) {
            return null;
        }
        setDefaultShippingAddress(new List<Account>{ account });
        return account;
    }

    /**
     * Sets Phone on one Account when it is null or whitespace.
     * @param account Account to update.
     * @return The same Account, or null when the input is null.
     */
    public static Account setDefaultPhone(Account account) {
        if (account == null) {
            return null;
        }
        setDefaultPhone(new List<Account>{ account });
        return account;
    }

    /**
     * Sets Website on one Account when it is null or whitespace.
     * @param account Account to update.
     * @return The same Account, or null when the input is null.
     */
    public static Account setDefaultURL(Account account) {
        if (account == null) {
            return null;
        }
        setDefaultURL(new List<Account>{ account });
        return account;
    }

    /**
     * Sets the billing street, state, and postal code. Existing billing values are replaced.
     * @param account Account to update.
     * @return The same Account, or null when the input is null.
     */
    public static Account setDefaultBillingAddress(Account account) {
        if (account == null) {
            return null;
        }
        account.BillingStreet = DEFAULT_BILLING_STREET;
        account.BillingState = DEFAULT_BILLING_STATE;
        account.BillingPostalCode = DEFAULT_BILLING_POSTAL_CODE;
        return account;
    }
}
