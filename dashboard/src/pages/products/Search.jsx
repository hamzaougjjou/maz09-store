import { Link } from 'react-router-dom';
import useAxiosFetch from '../../utils/useFetch';
import SkeletoLoading from '../../components/SkeletoLoading';
import { useEffect, useRef, useState } from 'react';

function Search({ setUrlParams, setPage }) {

    let { data, loading, error } = useAxiosFetch("/categories");
    const inpt = useRef(null);
    const [q, setQ] = useState('')

    const handelCategory = (e) => {
        if (e.target.value === null || e.target.value === "null") {
            setUrlParams("");
            setPage(1);
        } else {
            setUrlParams("category=" + e.target.value);
            setPage(1);
        }
        setQ('');
    }

    useEffect(() => {
        if (q != '') {
            setUrlParams("q=" + q);
            setPage(1)
        }

    }, [q])

    return (
        <div className="rounded-lg shadow-sm p-2 md:p-4 lg:p-6">

            <Link
                to='/products/add'
                className="
        rounded-md text-sm mb-6 inline-block text-center
        font-medium transition-colors
        focus-visible:outline-none
        disabled:pointer-events-none disabled:opacity-50
        hover:bg-blue-500 px-4 py-2 bg-blue-600 text-white">
                اضافةمنتج جديد
            </Link>

            <h2 className="text-lg font-semibold mb-4">Filters</h2>

            <div className="flex items-center mb-4 gap-4 max-w-full">
                <input
                    className="flex h-10 w-full rounded-md border border-input bg-background px-3 py-2 text-sm ring-offset-background file:border-0 file:bg-transparent file:text-sm file:font-medium placeholder:text-muted-foreground focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:cursor-not-allowed disabled:opacity-50 flex-1"
                    placeholder="Find your CG..."
                    type="search"
                    ref={inpt}
                />
                <button
                    onClick={()=>setQ(inpt.current.target.value.trim())}
                    className="inline-flex items-center 
                                justify-center whitespace-nowrap rounded-md text-sm 
                                font-medium ring-offset-background transition-colors 
                                focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring 
                                focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50
                            hover:bg-green-500 h-10 px-4 py-2 bg-green-600 text-white">
                    بحث
                </button>
            </div>
            {
                error ?
                    null
                    :

                    <div className="border-b flex justify-between py-3 mt-4">
                        <h3 data-orientation="vertical" data-state="closed" className="flex">
                            التصنيف
                        </h3>

                        {
                            loading ?
                                <SkeletoLoading width={24} height={4} />
                                :
                                <select name="category" id="category"
                                    className='outline-none'
                                    onChange={(e) => handelCategory(e)}
                                >
                                    <option className='text-center' value="null">الكل</option>
                                    {
                                        data.categories.map((category_item) => (
                                            <option key={category_item.id} className='text-center' value={category_item.id} >
                                                {category_item.title}
                                            </option>
                                        ))
                                    }

                                </select>
                        }


                    </div>
            }


            <div className="border-b flex justify-between py-3 mt-4">
                <h3 data-orientation="vertical" data-state="closed" className="flex">
                    Price
                </h3>

                <select name="price" id="price"
                    className='outline-none'
                    onChange={(e) => setUrlParams("price=" + e.target.value)}
                >
                    <option value="asc">Asc</option>
                    <option value="desc">Desc</option>
                </select>

            </div>
            <div className="border-b flex justify-between py-3 mt-4">
                <h3 data-orientation="vertical" data-state="closed" className="flex">
                    Date
                </h3>

                <select name="date" id="date"
                    className='outline-none'
                    onChange={e => setUrlParams("sort=" + e.target.value) && setPage(1)}
                >
                    <option value="asc">Latest</option>
                    <option value="desc">Newest</option>
                </select>


            </div>

        </div>
    )
}

export default Search