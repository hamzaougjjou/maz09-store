import React, { useEffect, useState } from 'react'
import { Link } from 'react-router-dom';
import OrdersTable from '../../components/OrdersTable';
import useAxiosFetch from '../../utils/useFetch';
import SkeletoLoading from '../../components/SkeletoLoading';

function Orders() {

    const [orders, setOrders] = useState([]);

    let { data, loading, error } = useAxiosFetch("/home/orders");

    useEffect(() => {
        if (!loading && !error)
            setOrders(data.orders);
    }, [data])


    if (error) {
        return null;
    }


    return (
        <div className="w-full mx-auto py-8 bg-white mt-[40px] 
        rounded
        ">
            <header className="mb-6 px-2 flex items-center justify-between">
                <h1 className="text-2xl font-bold">
                    اخر الطلبات
                </h1>
                {
                    loading ?
                        <SkeletoLoading width={36} height={10} />
                        :
                        (orders.length === 0)
                            ?
                            <span></span>
                            :
                            <Link
                                to="/orders"
                                className="inline-flex items-center justify-center 
                                    rounded-md bg-green-600 px-4 py-2 text-sm 
                                    text-primary-foreground shadow transition-colors hover:bg-primary/90
                                    focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring
                                    disabled:pointer-events-none disabled:opacity-50 text-white font-extrabold"
                            >
                                عرض جميع الطلبات
                            </Link>
                }
            </header>
            <div className="overflow-x-auto">
                <OrdersTable setOrders={setOrders} orders={orders} error={error} loading={loading} />
                {
                    (!loading && orders.length === 0) &&
                    <div className="text-sm text-gray-900 px-4 font-bold
                    rounded-lg bg-yellow-50 leading-[65px] text-center
                    h-[65px]" role="alert">
                        المعدرة . لا توجد اي طلبيات جديدة حاليا
                    </div>
                }
                {
                    error &&
                    <div className="text-sm text-red-800 px-4
                    rounded-lg bg-red-50 leading-[65px]
                    h-[65px]" role="alert">
                        Change a few things up and try submitting again.
                    </div>
                }

                {
                    loading &&
                    <>
                        <LoadingItem />
                        <LoadingItem />
                        <LoadingItem />
                        <LoadingItem />
                        <LoadingItem />
                        <LoadingItem />
                    </>
                }

            </div>
        </div>
    )
}

export default Orders


const LoadingItem = () => {
    return (
        <div className="border-b w-full animate-pulse h-[65px] bg-gray-200 mt-[2px]"></div>
    )
}