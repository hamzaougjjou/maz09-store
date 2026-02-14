import { Link } from 'react-router-dom'
import TextDirection from '../utils/TextDirection'
import { currency_abr, orders_status_obj } from '../utils/Vars'
import DeleteOrder from '../pages/orders/DeleteOrder'

function OrderItem({ setOrders, order }) {
    return (
        <>
            <tr className="border-b text-center">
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

                    {order?.amount + ' ' + currency_abr}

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
                        <Link
                            to={`/orders/${order.id}/details`}
                            className="inline-flex items-center justify-center whitespace-nowrap text-sm font-medium ring-offset-background transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 border border-input bg-background hover:bg-accent hover:text-accent-foreground h-9 rounded-md px-3">
                            عرض التفاصيل
                        </Link>
                        <DeleteOrder id={order.id} setOrders={setOrders} />
                    </div>
                </td>
            </tr>
        </>
    )
}

export default OrderItem