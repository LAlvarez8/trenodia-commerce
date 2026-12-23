# Trenodia Commerce — Data Model (Fase 1)

## Objetos custom (9)

| Objeto | Descripción |
|---|---|
| `ProductVariant__c` | Variante vendible de Product2 (SKU, talla, color, diseño, precio, costo, margen, estado) |
| `Inventory__c` | Stock por variante (OnHand, Reserved, ReorderPoint, AvailableStock fórmula, IsOutOfStock, IsLowStock) |
| `Cart__c` | Carrito de compra del cliente |
| `CartItem__c` | Línea del carrito (Master-Detail de Cart) |
| `Payment__c` | Transacción de pago por Order |
| `Shipment__c` | Envío por Order |
| `Return__c` | Devolución vinculada a Order + OrderItem + Case |
| `Promotion__c` | Promoción/campaña con descuento % y vigencia |
| `Coupon__c` | Cupón único vinculado a Promotion |

## ERD

```mermaid
erDiagram
  Product2 ||--o{ ProductVariant__c : "has variants"
  ProductVariant__c ||--o{ Inventory__c : "has stock"
  Contact ||--o{ Cart__c : "owns"
  Cart__c ||--o{ CartItem__c : "contains"
  CartItem__c }o--|| ProductVariant__c : "references"
  Contact ||--o{ Order : "places"
  Order ||--o{ OrderItem : "contains"
  Order ||--o{ Payment__c : "paid by"
  Order ||--o{ Shipment__c : "shipped via"
  Order ||--o{ Return__c : "may have"
  OrderItem ||--o{ Return__c : "item returned"
  Case ||--o{ Return__c : "support ticket"
  Promotion__c ||--o{ Coupon__c : "generates"

  ProductVariant__c {
    string SKU__c
    picklist Size__c
    string Color__c
    picklist Design__c
    currency Price__c
    currency Cost__c
    formula Margin__c
    picklist Status__c
  }
  Inventory__c {
    number QuantityOnHand__c
    number ReservedQuantity__c
    number ReorderPoint__c
    formula AvailableStock__c
    formula IsOutOfStock__c
    formula IsLowStock__c
  }
  Cart__c {
    lookup Customer__c
    picklist Status__c
    rollup TotalAmount__c
    rollup TotalItems__c
    datetime ExpiresAt__c
  }
  CartItem__c {
    masterdetail Cart__c
    lookup ProductVariant__c
    number Quantity__c
    currency UnitPrice__c
    formula Subtotal__c
    datetime AddedAt__c
  }
  Payment__c {
    lookup Order__c
    picklist Provider__c
    text ExternalId__c
    picklist Status__c
    currency Amount__c
    datetime PaidAt__c
    textarea RawResponse__c
  }
  Shipment__c {
    lookup Order__c
    text Carrier__c
    text TrackingNumber__c
    picklist Status__c
    datetime ShippedDate__c
    datetime DeliveredDate__c
    currency ShippingCost__c
  }
  Return__c {
    lookup Order__c
    lookup OrderItem__c
    lookup Case__c
    picklist Reason__c
    picklist Status__c
    number Quantity__c
    currency RefundAmount__c
    datetime RequestedAt__c
  }
  Promotion__c {
    percent DiscountPercent__c
    datetime StartDate__c
    datetime EndDate__c
    checkbox IsActive__c
    textarea Description__c
  }
  Coupon__c {
    text Code__c
    lookup Promotion__c
    number UsageLimit__c
    number UsageCount__c
    datetime ExpiresAt__c
    checkbox IsActive__c
  }
```
