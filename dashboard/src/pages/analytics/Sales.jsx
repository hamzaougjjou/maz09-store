import React, { useEffect, useState } from 'react'
import { useRef } from 'react';
import {
    AreaChart,
    Area,
    XAxis,
    YAxis,
    Tooltip,
} from "recharts";
import useAxiosFetch from '../../utils/useFetch';
import Loading from './Loading';
import { useSelector } from 'react-redux';

function Sales({ start_date = null, end_date = null }) {
    const params = (start_date && end_date) ? `?start_date=${start_date}&end_date=${end_date}` : '';
    let { data: result, loading, error } = useAxiosFetch(`/anlytics/sales${params}`);
   
    const [data, setData] = useState([]);
    const { store } = useSelector(state => state.Store)


    useEffect(() => {
        if (!loading && !error) {
            setData(result.sales)
        }
    }, [result , loading ])

 
    const ref = useRef(null);
    const [width, setWidth] = useState(0);

    useEffect(() => {
        // when the component gets mounted
        setWidth(ref.current.offsetWidth);
        // to handle page resize
        const getwidth = () => {
            setWidth(ref.current.offsetWidth);
        };
        window.addEventListener("resize", getwidth);
        // remove the event listener before the component gets unmounted
        return () => window.removeEventListener("resize", getwidth);
    }, []);

   if (error) return <p className="text-center text-red-500">حدث خطأ أثناء جلب البيانات!</p>;

    return (
        <div className='h-full' ref={ref}>
            <h3 className="text-xl text-muted-foreground p-2 font-bold flex items-center gap-2">
                <span>
                    المبيعات :
                </span>
                {
                    loading ?
                        <span className="inline-block w-[60px] h-6 bg-gray-300 rounded-sm animate-pulse" ></span>
                        :
                        " " + data?.reduce((sum, item) => sum + item.total_sales, 0) || 0
                }
                <span>{store?.store?.currency}</span>
            </h3>
            {
                loading ?
                    <Loading />
                    :
                    <section className='w-full text-cente'>
                        <AreaChart
                            width={width}
                            height={400}
                            data={data}
                            margin={{
                                top: 0,
                                right: 30,
                                left: -30,
                                bottom: 0,
                            }}
                            syncId="sdfSDsdf"
                            id='sdklljJKjkAl'
                        >


                            <XAxis dataKey="created_date" />
                            <YAxis
                                allowDecimals={false}
                                tickCount={1} // Adjust this number as needed
                            />
                            <Tooltip />

                            <defs>
                                <linearGradient id="pkjskgsdg" x1="0" y1="0" x2="0" y2="1">
                                    <stop offset="0%" stopColor="#121212" stopOpacity={1} />
                                    <stop offset="100%" stopColor="#00ff00" stopOpacity={0.4} />
                                </linearGradient>
                            </defs>
                            <Area type="monotone"
                                name="اجمالي المبيعات"
                                dataKey="total_sales" stroke="#0F4C5C"
                                fill="url(#pkjskgsdg)" // Apply the gradient here
                            // fill="#9A031E"
                            >

                            </Area>
                        </AreaChart>
                    </section>
            }

        </div>
    )
}

export default Sales