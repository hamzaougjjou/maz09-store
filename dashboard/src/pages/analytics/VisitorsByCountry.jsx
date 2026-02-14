import React from 'react'
import { useEffect } from 'react';
import { useRef } from 'react';
import { useState } from 'react';
import { BarChart, Bar, XAxis, YAxis, Tooltip } from 'recharts';
import useAxiosFetch from '../../utils/useFetch';

function VisitorsByCountry({ start_date = null, end_date = null }) {
    const params = (start_date != null && end_date != null) ? `?start_date=${start_date}&end_date=${end_date}` : '';
    const [data, setData] = useState([]);
    const ref = useRef(null);
    const [width, setWidth] = useState(0);

    let { data: result, loading, error } = useAxiosFetch(`/anlytics/visitors-by-country${params}`);


    useEffect(() => {
        if (!loading && !error) {
            const updatedVisitors = result.visitors.map(visitor => ({
                ...visitor,
                country: visitor.country === null ? "others" : visitor.country
            }));
            setData(updatedVisitors);
        }
    }, [result, loading])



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

            <p className="text-xl text-muted-foreground p-2 text-center font-bold">
                الزيارات حسب الدول
            </p>
            <div className="w-full h-full mx-auto" >
                {
                    loading ?
                        <div className="flex
                                    items-center 
                                    justify-center
                                    h-full">
                            <span className=" animated-icon"></span>
                        </div>
                        :
                        <BarChart
                            width={width - 20}
                            height={480}
                            data={data}
                            margin={{
                                top: 20,
                                right: 30,
                                left: -30,
                                bottom: 30,
                            }}
                            barSize={20}
                        >
                            <XAxis
                                dataKey="country"
                                scale="point"
                                padding={{ left: 20, right: 20 }} />
                            <YAxis />
                            <Tooltip />
                            <Bar
                                name="عدد الزيارات"
                                dataKey="visitors_count" fill="#E84855"
                                background={{ fill: '#EDF2F4' }} />
                        </BarChart>
                }
            </div>
        </div>
    )
}

export default VisitorsByCountry