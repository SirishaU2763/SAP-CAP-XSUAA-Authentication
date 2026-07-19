using my.salesorder as my from '../db/order-data-model';

service SalesOrderService @(
  path :'/SalesOrderService',
  requires: 'authenticated-user'
){
  @(restrict:[
    {
      grant:'READ',
      to:'SalesOrderViewer'
    },
    {
      grant:[
        'READ',
        'CREATE',
        'UPDATE',
        'DELETE'
      ],
      to:'SalesOrderAdmin',
      where:'salesOrg=$user.SalesOrgAttribute'
    }
  ])

  entity SalesOrders as projection on my.SalesOrder;
  entity SalesOrderItems as projection on my.SalesOrderItem;
  entity Customers as projection on my.Customer;
  entity Addresses as projection on my.Address;
}