namespace my.salesorder;

entity SalesOrder {
  key ID: Integer;
  Customer: String;
  Amount: Decimal(10,2);
  Status: String;
}

entity SalesOrderItem {
  key ID: Integer;
  SalesOrderID: Integer;
  Product: String;
  Quantity: Integer;
  Price: Decimal(10,2);
}

entity Customer {
  key ID: Integer;
  Name: String;
  Email: String;
  Phone: String;
}

entity Address {
  key ID: Integer;
  CustomerID: Integer;
  Street: String;
  City: String;
  State: String;
  ZipCode: String;
}