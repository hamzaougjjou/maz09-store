import { useEffect, useState } from 'react';
import { useNavigate, useParams } from 'react-router-dom';
import Error404 from '../../components/errors/Error404';
import Loading from '../../components/Loading';
import useAxiosFetch from '../../utils/useFetch';
import { orders_status_obj } from '../../utils/Vars';
// import { pdf } from '@react-pdf/renderer';
// import Invoice from './invoice/Invoice';
import { useSelector } from 'react-redux';
import OrderStatusChanger from './OrderStatusChanger ';

function OrdersDeails() {

    const { id } = useParams();
    const navigate = useNavigate();
    const { data, loading, error } = useAxiosFetch("/orders/" + id);
    const [orderStatus, setOrderStatus] = useState(null);

    useEffect(() => {
        if (!loading && !error) {
            setOrderStatus(data?.data?.order_status);
        }
    }, [loading, error, data]);

    const Store = useSelector(state => state.Store);

    if (loading) {
        return (
            <div className="h-screen flex items-center justify-center">
                <Loading className="-mt-16" />
            </div>
        );
    }

    if (error && !loading) {
        return <Error404 />;
    }

    // const randomNumberInRange = (min, max) => {
    //     return Math.floor(Math.random() * (max - min + 1)) + min;
    // };

    // const generatePdf = async () => {
    //     const blob = await pdf(<Invoice data={data} />).toBlob();
    //     const url = URL.createObjectURL(blob);
    //     const link = document.createElement('a');
    //     link.href = url;
    //     link.download = `N_${id}_invoice_${randomNumberInRange(1, 909220)}.pdf`;
    //     link.target = "_blink";
    //     link.click();
    //     URL.revokeObjectURL(url);
    // };

    return (
        <div className="bg-white w-full mx-auto my-6 p-5 rounded-lg">
            <div className="flex justify-between items-center py-4">
                <button
                    onClick={() => navigate(-1)}
                    className="bg-blue-600 text-white px-4 py-2 rounded-md hover:bg-blue-700 transition"
                >
                    <span className="inline-block rotate-45 transform -mt-1 mr-2 border-t-2 border-r-2 border-white w-3 h-3"></span>
                    العودة
                </button>
                <div>
                    الحالة: <span className="font-bold text-blue-600 underline text-lg">
                        {
                            orders_status_obj[orderStatus]
                        }</span>
                </div>
            </div>

            <div>
                <h1 className="text-center text-2xl font-bold mb-4">تفاصيل الطلب</h1>
                <div className="mb-6">
                    <h2 className="text-xl font-semibold mb-3">معلومات الطلب</h2>
                    <table className="w-full bg-gray-200 rounded-lg">
                        <tbody>
                            <tr className="border-b">
                                <th className="p-3 bg-gray-400">رقم الطلب</th>
                                <td className="p-3">{data?.data?.id}</td>
                            </tr>
                            <tr className="border-b">
                                <th className="p-3 bg-gray-400">حالة الطلب</th>
                                <td className="p-3">
                                    {
                                        orders_status_obj[orderStatus]
                                    }
                                </td>
                            </tr>
                            <tr className="border-b">
                                <th className="p-3 bg-gray-400">ملاحظات العميل</th>
                                <td className="p-3">{data?.data?.remarks ?? <span className='italic text-sm text-yellow-600'>لا توجد ملاحظات</span>}</td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <div className="mb-6">
                    <h2 className="text-xl font-semibold mb-3">المنتجات</h2>
                <div className="overflow-x-auto scrollbar-custom">
                    <table className="w-full bg-gray-200 rounded-lg min-w-[900px]">
                        <thead className="bg-gray-400">
                            <tr>
                                <th className="p-3 text-center">رقم المنتج</th>
                                <th className="p-3 text-center">الاسم</th>
                                <th className="p-3 text-center">الكمية</th>
                                <th className="p-3 text-center">السعر</th>

                                <th className="p-3 text-center">اللون</th>
                                <th className="p-3 text-center">القياس</th>

                                <th className="p-3 text-center">الإجمالي</th>
                            </tr>
                        </thead>
                        <tbody>
                            {data.data.order_items.map((item) => (
                                <tr key={item.id} className="even:bg-gray-100 border-b">
                                    <td className="p-3 text-center">
                                        <p
                                            target="_blank"
                                            to={import.meta.env.VITE_BACKEND_URL + "/products/" + item.product_id}
                                            className="font-semibold"
                                        >
                                            #{item.id}
                                        </p>
                                    </td>
                                    <td className="p-3 text-center">
                                        <p
                                            target="_blank"
                                            to={import.meta.env.VITE_BACKEND_URL + "/products/" + item.product_id}
                                            className="font-semibold"
                                        >
                                            {item.product.name ?? "اسم المنتج"}
                                        </p>
                                    </td>
                                    <td className="p-3 text-center">{item.quantity}</td>
                                    <td className="p-3 text-center">{item.price}</td>

                                    <td className="p-3 text-center flex items-center justify-center gap-2">
                                        {
                                            item.color
                                                ?
                                                <>
                                                    <p class="w-[30px] h-[30px] rounded-full"
                                                        style={{
                                                            backgroundColor: JSON.parse(item.color).hex_code
                                                        }
                                                        }
                                                    >
                                                    </p>
                                                    <span>
                                                        {
                                                            JSON.parse(item.color).name
                                                        }
                                                    </span>
                                                </>
                                                :
                                                <span className='italic text-sm text-yellow-600'>غير متوفر</span>
                                        }
                                    </td>
                                    <td className="p-3 text-center">
                                        {item.size ? JSON.parse(item.size).name :  <span className='italic text-sm text-yellow-600'>غير متوفر</span>}
                                    </td>

                                    <td className="p-3 text-center">{item.price * item.quantity}</td>
                                </tr>
                            ))}

                            <tr className="border-t bg-gray-300 font-semibold">
                                <td colSpan="2" className="p-3 text-right">
                                    الإجمالي الفرعي
                                </td>

                                <td className="p-3 text-center">
                                    {data.data.order_items.reduce((total, item) => total + item.quantity, 0)}
                                </td>
                                <td className="p-3 text-center">
                                    {data.data.order_items.reduce((total, item) => total + parseFloat(item.price), 0)}
                                </td>
                                <td colSpan="2" className="p-3 text-center"></td>
                                <td className="p-3 text-center">
                                    {data.data.amount} {Store?.store?.store?.currency}
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                </div>

                <div>
                    <h2 className="text-xl font-semibold mb-3">معلومات العميل</h2>
                    <table className="w-full bg-gray-200 rounded-lg">
                        <tbody>
                            <tr className="border-b">
                                <th className="p-3 bg-gray-400">الاسم</th>
                                <td className="p-3">{data?.data?.name}</td>
                            </tr>
                            <tr className="border-b">
                                <th className="p-3 bg-gray-400">الهاتف</th>
                                <td className="p-3">{data?.data?.phone}</td>
                            </tr>
                            <tr className="border-b">
                                <th className="p-3 bg-gray-400">المدينة</th>
                                <td className="p-3">{data?.data?.city}</td>
                            </tr>
                            <tr className="border-b">
                                <th className="p-3 bg-gray-400">العنوان</th>
                                <td className="p-3">{data?.data?.address}</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <div className='flex justify-between gap-5 flex-wrap'>

                <section className='w-full max-w-md min-h-40 bg-slate-300 rounded-md p-3 my-4'>
                    <h2 className="text-xl font-semibold mb-3">
                        ملخص الطلب :
                    </h2>
                    <div className='flex gap-4 '>
                        <h3>
                            عدد المنتجات :
                        </h3>
                        <p>
                            {data?.data?.order_items.length ?? 0}
                        </p>
                    </div>

                    <div className='flex gap-4 '>
                        <h3>
                            المجموع
                            الفرعي
                            :
                        </h3>
                        <p>
                            {data?.data?.amount ?? 0}
                            {Store?.store?.store?.currency}
                        </p>
                    </div>
                    <div className='flex gap-4 '>
                        <h3>
                            التوصيل :
                        </h3>
                        <p>
                            {Store?.store?.shipping?.price ?? 0}
                            {Store?.store?.store?.currency}
                        </p>
                    </div>

                    <div className='flex gap-4 '>
                        <h3>
                            المجموع :
                        </h3>
                        <p className='text-blue-500 font-bold'>
                            {
                                parseFloat((Store?.store?.shipping?.price ?? 0))
                                +
                                parseFloat((data?.data?.amount ?? 0))
                            }
                            {Store?.store?.store?.currency}
                        </p>
                    </div>

                </section>

                <OrderStatusChanger setOrderStatus={setOrderStatus} order_id={data?.data?.id} />
            </div>
        </div >
    );
}

export default OrdersDeails;
