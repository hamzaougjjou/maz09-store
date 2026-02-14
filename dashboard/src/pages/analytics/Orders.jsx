import { BarChart, Bar, XAxis, YAxis, CartesianGrid, Tooltip, Legend, ResponsiveContainer, Cell } from 'recharts';
import useAxiosFetch from '../../utils/useFetch';
import { useEffect, useState } from 'react';
import { order_statuses, orders_status_obj } from '../../utils/Vars';
import Loading from './Loading';


const CustomTooltip = ({ active, payload, label }) => {
    if (active && payload && payload.length) {
        return (
            <div className="custom-tooltip bg-yellow-200 rounded-md p-3" >
                <p className="label">{`${orders_status_obj[label]} : ${payload[0].value}`}</p>
                <p className="desc">
                    عدد الطلبيات    في حالة
                    '{orders_status_obj[label]}'
                </p>
            </div>
        );
    }
    return null;
};

function Orders({ start_date=null, end_date=null }) {
    const params = (start_date && end_date) ? `?start_date=${start_date}&end_date=${end_date}`: '';
    const [orders, setOrders] = useState([]);
    let { data, loading, error } = useAxiosFetch(`/anlytics/orders${params}`);

    // تحديث البيانات عند استرجاعها
    useEffect(() => {
        if (data) {
            setOrders(
                Object.entries(data.orders || {}).map(([key, value]) => ({
                    name: key,
                    count: value,
                    color: order_statuses[key]['color'] ?? "gray" // يمكنك تخصيص اللون هنا لكل عنصر
                }))
            );
        }
    }, [data]);



    if (error) return <p className="text-center text-red-500">حدث خطأ أثناء جلب البيانات!</p>;


    return (
        <div className='w-full h-full max-h-[500px]'>
            <p className="text-xl text-muted-foreground p-2 font-bold">
                مجموع الطلبيات :
                <span>
                    {orders.reduce((sum, order) => sum + order.count, 0)}
                </span>
            </p>

            <div className='w-full h-full max-h-[440px]'>
                {
                    loading ?
                        <Loading />
                        :
                        <ResponsiveContainer width="100%" height="100%">
                            <BarChart
                                data={orders}
                                margin={{
                                    top: 10,
                                    right: 0,
                                    left: -20,
                                    bottom: 5,
                                }}
                            >
                                <XAxis
                                    dataKey="name"
                                    tickFormatter={(status) => orders_status_obj[status] || status}
                                    tick={{ fontSize: 10, fill: "#333", fontWeight: "bold" }}
                                />

                                <Tooltip content={<CustomTooltip />} cursor={{ fill: "transparent" }} />
                                <Bar
                                    dataKey="count"
                                    barSize={10}
                                    fill="#ff00ff"
                                    background={{ fill: '#EDF2F4' }}
                                >
                                    {orders.map((entry, index) => (
                                        <Cell key={`cell-${index}`} fill={entry.color} />
                                    ))}
                                </Bar>
                            </BarChart>
                        </ResponsiveContainer>
                }

            </div>
        </div>
    )
}

export default Orders