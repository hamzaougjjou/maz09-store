import React, { useEffect, useState } from 'react';
import { Ban, Check, Mail, UserCheck, UserMinus, Users } from 'lucide-react';
import useAxiosFetch from '../../utils/useFetch';
import Error500 from '../../components/Errors/Error500';
import NewsletterEmptyWarning from './NewsletterEmptyWarning';

const Newsletters = () => {

    let { data, loading, error } = useAxiosFetch(`/newsletters`);

    const [headerData, setHeaderData] = useState(
        {
            total_subscribers: 0,
            active_subscribers: 0,
            unsubscribed_count: 0
        }
    )

    useEffect(() => {
        if (!loading && !error)
            setHeaderData({
                total_subscribers: data.stats.total_subscribers,
                active_subscribers: data.stats.active_subscribers,
                unsubscribed_count: data.stats.unsubscribed_count
            })
    }, [data]);



    if (error) {
        return <Error500 />
    }
    return (
        <div className="container mx-auto p-4 font-sans" dir="rtl">
            <h1 className="text-3xl font-bold mb-6 text-right">النشرة الإخبارية</h1>

            {/* Stats Cards */}
            <div className="grid grid-cols-1 md:grid-cols-3 gap-4 mb-6">
                {loading ?
                    <>
                        <StatCardSkeleton />
                        <StatCardSkeleton />
                        <StatCardSkeleton />
                    </>
                    :
                    <>
                        <StatCard title="إجمالي المشتركين" value={headerData.total_subscribers} icon={<Users className="h-8 w-8" />} color="bg-blue-100 text-blue-800" />
                        <StatCard title="المشتركون النشطون" value={headerData.active_subscribers} icon={<UserCheck className="h-8 w-8" />} color="bg-green-100 text-green-800" />
                        <StatCard title="غير المشتركين" value={headerData.unsubscribed_count} icon={<UserMinus className="h-8 w-8" />} color="bg-red-100 text-red-800" />

                    </>
                }
            </div>

            <div className="bg-white rounded-lg overflow-hidden">
                <div className="px-4 py-3 my-2">
                    <h2 className="text-2xl font-semibold text-blue-800">المشتركون</h2>
                </div>

                <ul>
                    {
                        (loading || data?.data?.length != 0 ) &&
                        <li className="flex items-center justify-between px-4 py-3 bg-gray-100">
                            <div className="flex items-center space-x-4 w-[300px] overflow-hidden space-x-reverse">
                                <Mail className="h-5 w-5 text-gray-400" />
                                <span className="text-gray-800 block">
                                    البريد الالكتروني
                                </span>
                            </div>

                            <div>
                                <span className="text-sm text-gray-500 block">
                                    تاريخ الاشتراك
                                </span>
                            </div>

                            <div className="flex items-center space-x-4 space-x-reverse">
                                <span className='px-2 inline-flex text-xs leading-5 font-semibold rounded-full'>
                                    Status
                                </span>
                            </div>
                        </li>
                    }
                    {
                        loading ?
                            <>
                                <SubscriberSkeleton />
                                <SubscriberSkeleton />
                                <SubscriberSkeleton />
                                <SubscriberSkeleton />
                                <SubscriberSkeleton />
                            </>

                            :

                            data.data.length === 0
                                ?
                                <NewsletterEmptyWarning />
                                :
                                data.data.map((subscriber) => (
                                    <li key={subscriber.id} className="flex items-center justify-between px-4 py-3 hover:bg-gray-50">
                                        <div className="flex items-center space-x-4 space-x-reverse w-[300px] overflow-hidden">
                                            <Check className="h-5 w-5 text-green-500 " />
                                            <Ban className="h-5 w-5 text-red-500 " />
                                            <span className="text-gray-800 block">{subscriber.email}</span>
                                        </div>

                                        <div>
                                            <span className="text-sm text-gray-500 block text-center">
                                                {formatDate(subscriber.created_at)}
                                            </span>
                                        </div>

                                        <div className="flex items-center space-x-4 space-x-reverse">
                                            <span className={`px-2 inline-flex text-xs leading-5 font-semibold rounded-full ${subscriber.status === 'unsubscribed' ? 'bg-red-100 text-red-800' : 'bg-green-100 text-green-800'
                                                }`}>
                                                {subscriber.status === 'unsubscribed' ? 'غير مشترك' : 'مشترك'}
                                            </span>
                                        </div>
                                    </li>
                                ))
                    }

                </ul>
            </div>

        </div>
    );
};

// Stat Card Component
const StatCard = ({ title, value, icon, color }) => (
    <div className={`p-4 rounded-lg shadow ${color}`}>
        <div className="flex items-center justify-between">
            <div>
                <p className="text-sm font-medium">{title}</p>
                <p className="text-2xl font-semibold">{value < 10 ? '0' + value : value}</p>
            </div>
            {icon}
        </div>
    </div>
);


// Subscriber Skeleton Component
const SubscriberSkeleton = () => (
    <li className="flex items-center justify-between px-4 py-3">
        <div className="flex items-center space-x-4 space-x-reverse w-[300px] overflow-hidden">
            <div className="h-5 w-5 bg-gray-300 rounded-full animate-pulse"></div>
            <div>
                <div className="h-4 w-48 bg-gray-300 rounded animate-pulse mb-2"></div>
            </div>
        </div>
        <div className="flex items-center space-x-4 space-x-reverse">
            <div className="h-6 w-16 bg-gray-300 rounded animate-pulse"></div>
        </div>

        <div className="flex items-center space-x-4 space-x-reverse">
            <div className="h-6 w-16 bg-gray-300 rounded animate-pulse"></div>
        </div>
    </li>
);

const StatCardSkeleton = () => (
    <div className="p-4 rounded-lg shadow bg-gray-100">
        <div className="flex items-center justify-between">
            <div>
                <div className="h-4 bg-gray-300 rounded w-32 mb-2 animate-pulse"></div>
                <div className="h-6 bg-gray-300 rounded w-16 animate-pulse"></div>
            </div>
            <div className="h-8 w-8 bg-gray-300 rounded-full animate-pulse"></div>
        </div>
    </div>
);


const formatDate = (isoDate) => {
    const date = new Date(isoDate);
    return new Intl.DateTimeFormat('en-au', {
        day: 'numeric',
        month: 'numeric',
        year: 'numeric'
    }).format(date);
};

export default Newsletters;