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

function Visitors({ start_date=null, end_date=null }) {
    const params = (start_date && end_date) ? `?start_date=${start_date}&end_date=${end_date}`: '';
    let { data: result, loading, error } = useAxiosFetch(`/anlytics/users${params}`);
    
    const [data, setData] = useState([]);

    const ref = useRef(null);
    const [width, setWidth] = useState(0);
    useEffect(() => {
        // when the component gets mounted
        setWidth(ref?.current?.offsetWidth);
        // to handle page resize
        const getwidth = () => {
            setWidth(ref?.current?.offsetWidth);
        };
        window.addEventListener("resize", getwidth);
        // remove the event listener before the component gets unmounted
        return () => window.removeEventListener("resize", getwidth);
    }, [ref]);


    useEffect(() => {
        if (!loading && !error) {
            setData([...result.users_by_days])
        }
    }, [result])

    if (error) {
        return (
            <h1></h1>
        )
    }

    return (
        <div className='h-full' ref={ref}>
            <h3 className="whitespace-nowrap gap-2 p-2 text-2xl flex items-center font-semibold leading-none tracking-tight">
                <span>
                    الزوار
                </span>
                {
                    loading ?
                        <div className="w-[60px] h-6 bg-gray-300 rounded-sm animate-pulse" />
                        :
                        result.total_visitors || 0
                }
            </h3>

            <div >
                <div>
                    <div>
                        <div className="recharts-wrapper">

                            {
                                loading ?
                                   <Loading />
                                    :


                                    <AreaChart
                                        className='w-full'
                                        width={width - 20}
                                        height={400}
                                        data={data}
                                        id="sdsdsdsd"
                                        syncId="sddd"
                                        margin={{
                                            top: 0,
                                            right: 30,
                                            left: -30,
                                            bottom: 0,
                                        }}
                                    >


                                        <XAxis dataKey="created_day" />
                                        <YAxis
                                            allowDecimals={false}
                                            tickCount={1} // Adjust this number as needed
                                        />
                                        <Tooltip />

                                        <defs>
                                            <linearGradient id="colorUsers" x1="0" y1="0" x2="0" y2="1">
                                                <stop offset="0%" stopColor="#9A031E" stopOpacity={1} />
                                                <stop offset="100%" stopColor="#0F4C5C" stopOpacity={0.4} />
                                            </linearGradient>
                                        </defs>
                                        <Area type="monotone"
                                            name="عدد الزوار"
                                            dataKey="user_count" stroke="#0F4C5C"
                                            fill="url(#colorUsers)" // Apply the gradient here
                                        // fill="#9A031E"
                                        >

                                        </Area>
                                    </AreaChart>
                            }

                        </div>
                    </div>
                </div>
            </div>
        </div>
    )
}

export default Visitors