trigger CartItemInventoryRelease on CartItem__c (after delete) {
    CartItemInventoryReleaseHandler.release(Trigger.old);
}
