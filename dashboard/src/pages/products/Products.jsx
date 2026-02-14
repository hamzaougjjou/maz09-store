import React, { useEffect, useState } from 'react'
import Error500 from '../../components/Errors/Error500'
import Pagination from './Pagination'
import useAxiosFetch from "./../../utils/useFetch";
import Search from './Search';
import ProductsTable from '../home/ProductsTable';
import SkeletoLoading from '../../components/SkeletoLoading';
import { AlertCircle } from 'lucide-react';

function Products() {


    let [urlParams, setUrlParams] = useState("");
    let [page, setPage] = useState(1);

    let [products, setProducts] = useState([]);

    let { data, loading, error } = useAxiosFetch(`/products?page=${page}&${urlParams}`);


    useEffect(() => {
        if (!error && !loading) {
            if (page === 1) {
                setProducts([...data.products.data]);
            } else {
                setProducts([...products, ...data.products.data]);
            }
        }

    }, [data]);

    useEffect(() => {
        setProducts([]);
    }, [urlParams]);




    return (
        <main className='max-w-full'>
            <div className="grid lg:grid-cols-[300px_1fr] gap-8 p-4 md:p-8">


                <Search setUrlParams={setUrlParams} setPage={setPage} />

                {
                    error ?
                        <Error500 />

                        :

                        <section className='w-full overflow-x-auto mb-4' >
                            {
                                (products.length > 0) ?
                                    <ProductsTable setProducts={setProducts} loading={false} products={products} />
                                    :
                                    <ProductsTable setProducts={setProducts} loading={loading} products={products} />
                            }
                            {
                                (loading && products.length > 0) &&
                                [...Array(6)].map((_, index) => (
                                    <div key={index} className='flex gap-4 items-center p-3 bg-white'>
                                        <SkeletoLoading />
                                        <SkeletoLoading className="flex-1" height={4} width='auto' />
                                        <SkeletoLoading height={4} width={16} />
                                        <SkeletoLoading height={8} width={16} />
                                    </div>
                                ))

                            }
                            {

                                (!loading && products.length === 0) &&
                                <section className='py-8 flex justify-center gap-2'>
                                    <AlertCircle className='text-red-600' />
                                    <p className='text-center font-semibold text-red-600 italic'>
                                        لم يتم العثورعلى اي منتجات
                                    </p>
                                </section>
                            }

                        </section>
                }
            </div>


            {

                !(loading || error || data.products.next_page_url === null) &&
                <Pagination
                    page={page}
                    setPage={setPage}
                    next_page_url={data.products.next_page_url}
                    current_page={data.products.current_page}
                />

            }
        </main>
    )
}






export default Products
