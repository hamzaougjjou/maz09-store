import React, { useEffect, useState } from 'react'
import { useMemo } from 'react';
import { Link } from 'react-router-dom'
import Loading from '../../components/Loading';
import useAxiosFetch from '../../utils/useFetch';
import CategoryItem from './CategoryItem'
import { AlertCircle } from 'lucide-react';

function Categories() {


    const [categories, setCategories] = useState([]);
    let { data, loading, error } = useAxiosFetch("/categories");

    useEffect(() => {
        if (!loading)
            setCategories(memoizedData.categories)
    }, [data])


    // Memoize the data to prevent unnecessary recalculations
    const memoizedData = useMemo(() => {
        // Only recompute when `data` changes
        return data ? data : null;
    }, [data]);


    return (
        <div className="flex flex-col gapx-6 md:px-6 p-1 py-5">
            <div className="flex items-center justify-between">
                <h1 className="text-2xl font-bold">التصنيفات</h1>
                <Link
                    to="/categories/add"
                    className="inline-flex items-center justify-center
                 whitespace-nowrap rounded-md text-sm font-medium 
                 ring-offset-background transition-colors focus-visible:outline-none 
                 focus-visible:ring-2 focus-visible:ring-ring 
                 focus-visible:ring-offset-2 disabled:pointer-events-none
                  disabled:opacity-50 bg-green-600 text-white
                   hover:bg-green-600/90 h-10 px-4 py-2">
                    اضافة تصنيف جديد
                </Link>
            </div>
            <div className="border rounded-lg mt-4">
                <div className="relative w-full overflow-auto">
                    <table className="w-full caption-bottom text-sm">
                        <thead className="[&amp;_tr]:border-b">
                            <tr className="border-b transition-colors hover:bg-muted/50 data-[state=selected]:bg-muted">
                                <th className="h-12 px-4 text-center font-medium">
                                    الصورة
                                </th>
                                <th className="h-12 px-4 text-center font-medium">
                                    الاسم
                                </th>
                                <th className="h-12 px-4 text-center font-medium">
                                    عدد العناصر
                                </th>
                                <th className="h-12 px-4 text-center font-medium">
                                    --
                                </th>
                            </tr>
                        </thead>
                        <tbody className="bg-white text-center">

                            {
                                !loading && categories.map((category_item) => (
                                    <CategoryItem setCategories={setCategories} categories={categories} category={category_item} key={category_item.id} />
                                ))

                            }
                        </tbody>
                    </table>

                    {
                        loading &&
                        <div className='text-center p-5'>
                            <Loading />
                        </div>
                    }
                    {

                        (!loading && categories.length === 0) &&
                        <section className='py-8 flex justify-center gap-2'>
                            <AlertCircle className='text-red-600' />
                            <p className='text-center font-semibold text-red-600 italic'>
                                لم يتم العثورعلى اي تصنيف
                            </p>
                        </section>
                    }

                </div>
            </div>
        </div>
    )
}

export default Categories
