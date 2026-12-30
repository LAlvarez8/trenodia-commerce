public with sharing class CartItemInventoryReleaseHandler {
    public static void release(List<CartItem__c> deletedItems) {
        Map<Id, Decimal> releaseByVariant = new Map<Id, Decimal>();
        for (CartItem__c item : deletedItems) {
            if (item.ProductVariant__c == null || item.Quantity__c == null) continue;
            Decimal current = releaseByVariant.containsKey(item.ProductVariant__c) ? releaseByVariant.get(item.ProductVariant__c) : 0;
            releaseByVariant.put(item.ProductVariant__c, current + item.Quantity__c);
        }
        if (releaseByVariant.isEmpty()) return;
        List<Inventory__c> inventories = [SELECT Id, ProductVariant__c, ReservedQuantity__c FROM Inventory__c WHERE ProductVariant__c IN :releaseByVariant.keySet() FOR UPDATE];
        for (Inventory__c inventory : inventories) {
            Decimal reserved = inventory.ReservedQuantity__c == null ? 0 : inventory.ReservedQuantity__c;
            inventory.ReservedQuantity__c = Math.max(reserved - releaseByVariant.get(inventory.ProductVariant__c), 0);
        }
        if (!inventories.isEmpty()) update inventories;
    }
}
