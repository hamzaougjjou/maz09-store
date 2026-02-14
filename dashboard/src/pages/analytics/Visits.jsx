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

function Visits({ start_date=null, end_date=null }) {
    const params = (start_date && end_date) ? `?start_date=${start_date}&end_date=${end_date}`: '';
    let { data: result, loading, error } = useAxiosFetch(`/anlytics/visitors${params}`);
    const [data, setData] = useState([]);

    useEffect(() => {
        if (!loading) {
            setData(result.visitors)
        }
    }, [result])

    if (error) {
        return (
            <h1></h1>
        )
    }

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

    return (
        <div className='h-full' ref={ref}>
            <h3 className="whitespace-nowrap gap-2  p-2 text-2xl flex items-center font-semibold leading-none tracking-tight">
                <span>
                    اجمالي الزيارات
                </span>
                {
                    loading ?
                        <div className="w-[60px] h-6 bg-gray-300 rounded-sm animate-pulse" />
                        :
                        " " + result.visitors.reduce((sum, visitor) => sum + visitor.visitors_count, 0)
                }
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
                            <linearGradient id="gsdlkfgmspo" x1="0" y1="0" x2="0" y2="1">
                                <stop offset="0%" stopColor="#F6AE2D" stopOpacity={1} />
                                <stop offset="100%" stopColor="#33658A" stopOpacity={0.4} />
                            </linearGradient>
                        </defs>
                        <Area type="monotone"
                            name="عدد الزيارات"
                            dataKey="visitors_count" stroke="#0F4C5C"
                            fill="url(#gsdlkfgmspo)" // Apply the gradient here
                        // fill="#9A031E"
                        >

                        </Area>
                    </AreaChart>
                    </section>
            }

        </div>
    )
}

export default Visits