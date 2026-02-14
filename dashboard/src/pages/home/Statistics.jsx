import useAxiosFetch from '../../utils/useFetch'
import SkeletoLoading from '../../components/SkeletoLoading';
import { useSelector } from 'react-redux';


function Statistics({ start_date = null, end_date = null }) {
    const params = (start_date && end_date) ? `?start_date=${start_date}&end_date=${end_date}` : '';
    let { loading, data, error } = useAxiosFetch(`/home/info${params}`);
    const { store } = useSelector(state => state.Store);

    if (error) return null;

    return (
        <div className="bg-gray-100 py-4 px-2  mt-2 grid grid-cols-1 md:grid-cols-2 z-0 lg:grid-cols-4 xl:grid-cols-5 justify-between gap-4">

            <div className="bg-white rounded-lg shadow-md p-2">
                <h5 className="text-md font-semibold mb-2">إجمالي المبيعات</h5>
                <section className=" text-2xl font-bold text-green-600">
                    {
                        loading ?
                            <SkeletoLoading height={6} />
                            :
                            (data?.data?.total_sales ?? '?') + " " + store?.store?.currency
                    }
                </section>
            </div>

            <div className="bg-white rounded-lg shadow-md p-2">
                <h5 className="text-md font-semibold mb-2">عدد المنتجات</h5>
                <section className="text-2xl font-bold text-green-600">
                    {
                        loading ?
                            <SkeletoLoading height={6} />
                            :
                            data?.data?.products_count ?? '?'
                    }
                </section>
            </div>

            <div className="bg-white rounded-lg shadow-md p-2">
                <h5 className="text-md font-semibold mb-2">
                    عدد الطلبيات
                </h5>
                <section className="text-2xl font-bold text-green-600">
                    {
                        loading ?
                            <SkeletoLoading height={6} />
                            :
                            data?.data?.orders_count ?? '?'
                    }
                </section>
            </div>

            <div className="bg-white rounded-lg shadow-md p-2">
                <h5 className="text-md font-semibold mb-2">
                    عدد  الزوار
                </h5>
                <section className="text-2xl font-bold text-green-600">
                    {
                        loading ?
                            <SkeletoLoading height={6} />
                            :
                            data?.data?.visitors ?? '?'
                    }
                </section>
            </div>

            <div className="bg-white rounded-lg shadow-md p-2">
                <h5 className="text-md font-semibold mb-2">
                    عدد الزيارات للصفحات
                </h5>
                <section className="text-2xl font-bold text-green-600">
                    {
                        loading ?
                            <SkeletoLoading height={6} />
                            :
                            data?.data?.visits ?? '?'
                    }
                </section>
            </div>

        </div>
    )
}

export default Statistics