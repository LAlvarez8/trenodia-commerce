@IsTest
private class CartItemInventoryReleaseHandlerTest {
    @IsTest
    static void deletingCartItemReleasesReservation() {
        ProductVariant__c variant = new ProductVariant__c(Name = 'Test Variant');
        insert variant;
        Inventory__c inventory = new Inventory__c(ProductVariant__c = variant.Id, QuantityOnHand__c = 10, ReservedQuantity__c = 2);
        insert inventory;
        Cart__c cart = new Cart__c(Status__c = 'Open');
        insert cart;
        CartItem__c item = new CartItem__c(Cart__c = cart.Id, ProductVariant__c = variant.Id, Quantity__c = 2, UnitPrice__c = 100);
        insert item;
        Test.startTest();
        delete item;
        Test.stopTest();
        Inventory__c result = [SELECT ReservedQuantity__c FROM Inventory__c WHERE Id = :inventory.Id];
        System.assertEquals(0, result.ReservedQuantity__c);
    }
}
