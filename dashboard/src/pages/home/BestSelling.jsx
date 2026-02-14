import React from 'react';
import useAxiosFetch from '../../utils/useFetch';
import ProductsTable from './ProductsTable';
import BestSellingNotFound from './BestSellingNotFound';

function BestSelling() {
    let { data, loading, error } = useAxiosFetch('/home/best-selling');
    return (
        <div className="bg-white mt-4">
            <div className="rounded-lg border  shadow-sm">
                <div className="flex-col p-1 flex items-center justify-between pb-4 my-2 border-b border-green-400">
                    <h3 className="whitespace-nowrap tracking-tight text-lg font-bold text-green-600">
                        المنتجات الاكثر مبيعا
                    </h3>

                    {/* <div className="flex justify-between flex-wrap md:gap-8 gap-1 w-full pt-4 ">

                        {
                            (!loading && data?.products.length === 0) ?
                                <span></span>
                                :
                                <Link
                                    to="/products"
                                    className="inline-flex items-center justify-center whitespace-nowrap text-white text-sm font-medium transition-colors focus-visible:outline-none outline-none disabled:opacity-50 bg-blue-600 hover:bg-blue-700 h-9 rounded-md px-3"
                                >
                                    عرض كل المنتجات
                                </Link>
                        }

                        <Link
                            to="/products/add"
                            className="rounded-md text-sm inline-block text-center transition-colors font-bold 
                            focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2
                             disabled:pointer-events-none disabled:opacity-50 hover:bg-green-500 h-10 px-4 py-2 bg-green-600 text-white"
                        >
                            اضافة منتج جديد
                        </Link>
                    </div> */}
                </div>
                <div>
                    {
                        error ?
                            <div className="text-sm text-gray-900 font-bold
                            rounded-lg bg-red-100 text-center py-4 m-2" role="error">
                                Ooops .
                                حدث خطأ ما
                            </div>
                            :
                            (!loading && data?.products.length === 0)
                                ?
                                <BestSellingNotFound />
                                :
                                <ProductsTable loading={loading} products={data?.products} />
                    }
                </div>
            </div>
        </div>
    );
}

export default BestSelling;
