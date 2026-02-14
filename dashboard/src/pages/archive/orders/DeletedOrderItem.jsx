import axios from 'axios';
import { useSelector } from 'react-redux';
import { Link } from 'react-router-dom'
import TextDirection from '../../../utils/TextDirection';
import { orders_status_obj } from '../../../utils/Vars';

const DeletedOrderItem = ({ order, setDeletedOrders }) => {

  const { token } = useSelector(state => state.Auth);
  const { store } = useSelector(state => state.Store);


  const recover = async () => {
    const confimDelete = confirm("هل متأكد من رغبتك باسترجاع الطلب من الارشيف ؟");
    if (!confimDelete) return false;

    await axios.post(import.meta.env.VITE_API_URL + '/archive/orders/restore/' + order.id, null, {
      headers: {
        'Content-Type': 'multipart/form-data',
        'Authorization': "Bearer " + token,
      },
    }).then(res => {
      // Handle success
      setDeletedOrders((prev) => prev.filter(item => item.id !== order.id));
    }).catch(err => {
      alert('❌ Failed to restore the order');
    }).finally(() => {

      // setLoading(false);

    });
  };

  return (


    <>


      <tr className="border-b text-center bg-red-50 border border-red-200 rounded-xl p-4 shadow-sm hover:shadow-md transition">
        <td className="px-4 py-3 font-medium"
          key={order?.id}
        >
          <Link className="hover:underline"
            to={"/orders/" + order?.id + "/details"}>
            # {order?.id}
          </Link>
        </td>
        <td className="px-4 py-3">
          <TextDirection text={order?.name}
            len="5"
          />
        </td>
        <td className="px-4 py-3">
          {
            !order?.date ?
              "-"
              :
              order?.date
          }
        </td>
        <td className="px-4 py-3 text-center">
          {order.order_items_count}
        </td>
        <td className="px-4 py-3 text-center">

          {order?.amount + ' ' + store.store.abr_currency}

        </td>
        <td className="px-4 py-3">
          <div
            className={`inline-flex gap-2 w-fit items-center whitespace-nowrap
                                             rounded-full border px-2.5 py-0.5 text-xs font-semibold transition-colors
                                              focus:outline-none focus:ring-2 focus:ring-ring focus:ring-offset-2 text-foreground
                                ${order?.order_status === "completed"
                ?
                "fill-green-600 text-green-600"
                :
                order?.order_status === "failed" ?
                  "fill-orange-600 text-orange-600"
                  :
                  order?.order_status === "canceled" || order?.order_status === "returned" ?
                    "fill-red-800 text-red-800"
                    :
                    order?.order_status === "confirmed" ?
                      "fill-blue-600 text-blue-600"
                      :
                      "fill-yellow-600 text-yellow-600"}
                                               `}
          >
            <svg
              xmlns="http://www.w3.org/2000/svg"
              width="24"
              height="24"
              viewBox="0 0 24 24"
              fill="none"
              stroke="currentColor"
              strokeWidth="2"
              strokeLinecap="round"
              strokeLinejoin="round"
              className={`h-3 w-3 -translate-x-1 animate-pulse 
                                    ${order?.order_status === "completed"
                  ?
                  "fill-green-600"
                  :
                  order?.order_status === "failed" ?
                    "fill-orange-600 "
                    :
                    order?.order_status === "canceled" || order?.order_status === "returned" ?
                      "fill-red-800 "
                      :
                      order?.order_status === "confirmed" ?
                        "fill-blue-600"
                        :
                        "fill-yellow-600"
                }
                                    `}
            >
              <circle cx="12" cy="12" r="10"></circle>
            </svg>
            {orders_status_obj[order?.order_status] ?? '?'}
          </div>
        </td>
        <td className="px-4 py-3">
          <div className='flex gap-3 items-center justify-center'>
            <button
              onClick={() => recover(order.id)}
              className="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 transition"
            >
              استرجاع
            </button>
          </div>
        </td>
      </tr>
      <br />
    </>
  );
};


export default DeletedOrderItem;
