import OrderItem from './OrderItem';

function OrdersTable({ setOrders , orders, loading, error }) {
  return (
    <table className="w-full table-auto">
      <thead>
        <tr className="bg-muted text-center text-muted-foreground">
          <th className="px-4 py-3 text-center">ID #</th>
          <th className="px-4 py-3 text-center">الزبون</th>
          <th className="px-4 py-3 text-center">التاريخ</th>
          <th className="px-4 py-3 text-center">عدد العناصر</th>
          <th className="px-4 py-3 text-center">السعر</th>
          <th className="px-4 py-3 text-center">حالة الطلب</th>
          <th className="px-4 py-3 text-center">--</th>
        </tr>
      </thead>


      <tbody>

        {
          (!loading && !error) &&
          orders.map(item => (
            <OrderItem  key={item.id} setOrders={setOrders} order={item} />
          ))
        }

      </tbody>
    </table>
  )
}

export default OrdersTable