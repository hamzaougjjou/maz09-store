import { useEffect, useState } from 'react';
import { Trash } from 'lucide-react';
import useAxiosFetch from '../../../utils/useFetch';
import Loading from '../../../components/Loading';
import DeletedOrderItem from './DeletedOrderItem';


function DeletedOrders() {

  const [deletedOrders, setDeletedOrders] = useState([]);
  const { data, loading, error } = useAxiosFetch('/archive/orders');

  useEffect(() => {
    if (data?.orders?.length > 0) {
      setDeletedOrders(data.orders)
    }
  }, [data])


  return (
    <div className="p-6 bg-gray-50 min-h-screen">
      <h2 className="flex items-center gap-2 text-2xl font-bold mb-6 text-gray-800 border-b py-4">
        <Trash />
        <span>
          الطلبيات المحذوفة
        </span>
      </h2>
      <div className="space-y-4">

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
              loading ?
                <div className='flex justify-center items-center py-4 w-full'>
                  <Loading color='blue-500' />
                </div>
                :
                deletedOrders.map(order => (
                  <DeletedOrderItem key={order.id} setDeletedOrders={setDeletedOrders} order={order} />
                ))
            }

          </tbody>
        </table>


      </div>
    </div>
  );
}

export default DeletedOrders;
