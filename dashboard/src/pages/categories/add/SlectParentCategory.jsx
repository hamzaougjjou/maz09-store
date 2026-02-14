import axios from 'axios';
import { ChevronLeft } from 'lucide-react';
import { useEffect } from 'react';
import { useState } from 'react'
import { useSelector } from 'react-redux';
import Loading from '../../../components/Loading';
import useAxiosFetch from '../../../utils/useFetch';


function SlectParentCategory({ selectedCategory, setSelectedCategory }) {


    const { token } = useSelector(state => state.Auth);

    const [subCategories, setSubCategories] = useState(null);
    const [loadingSubCategories, setloadingSubCategories] = useState(false);

    let { data, loading: loadinParentsCategories, error: errorParentsCategories }
        =
        useAxiosFetch("/parents-categories");


    const getSubCategories = async (parent_id) => {
        setloadingSubCategories(true);
        try {
            // Replace 'http://your-server-url/api/categories' with your actual API endpoint
            const response = await axios.get(import.meta.env.VITE_API_URL + '/categories/' + parent_id + '/sub-categories'
                ,
                {
                    headers: {
                        'Content-Type': 'multipart/form-data',
                        'Authorization': "Bearer " + token, // Pass token here
                    },
                });
            setSubCategories(response.data.categories);
        } catch (err) {
            // Handle error
            alert('حدث خطأ حاول مجددا')
        } finally {
            setloadingSubCategories(false);
        }
    };

    useEffect(() => {

        if (selectedCategory != null && selectedCategory.sub_categories_count > 0)
            getSubCategories(selectedCategory.id);
        if (!selectedCategory || !selectedCategory.parent_id)
            setSubCategories(null);
    }, [selectedCategory])

    return (
        <div
            className='h-[300px] w-full border border-cyan-400 rounded p-2 bg-gray-50 my-2 mx-auto
                grid grid-cols-2
                '
        >
            <div className='min-h-full overflow-y-auto scrollbar-custom'>
                {
                    loadinParentsCategories ?
                        <div className="flex items-center justify-center h-full" >
                            <Loading />
                        </div>
                        :
                        data.categories.map(category => (
                            <p
                                onClick={() => setSelectedCategory(category)}
                                key={category.id}
                                className={`'px-2 py-4 my-2 
                        ${(selectedCategory && (category.id == selectedCategory.id || selectedCategory.parent_id == category.id)) ? "bg-blue-400" : "bg-gray-100"}
                        rounded mx-2 cursor-pointer
                                    flex items-center justify-between bkg-blue-500/50 font-bold
                                    '`}>

                                <span className='px-2'>
                                    {category.title}
                                </span>
                                {
                                    category.sub_categories_count != 0 && <ChevronLeft />
                                }
                            </p>
                        ))
                }

            </div>
            <div className='min-h-full overflow-y-auto scrollbar-custom'>
                {
                    loadingSubCategories ?
                        <div className="flex items-center justify-center h-full" >
                            <Loading />
                        </div>
                        :
                        subCategories != null &&
                        subCategories.map(category => (
                            <p
                                onClick={() => setSelectedCategory(category)}
                                key={category.id}
                                className={`'px-2 py-4 my-2 
                                ${(selectedCategory && category.id == selectedCategory.id) ? "bg-blue-400" : "bg-gray-100"}
                                rounded mx-2 cursor-pointer
                                            flex items-center justify-between bkg-blue-500/50 font-bold
                                            '`}>

                                <span className='px-2'>
                                    {category.title}
                                </span>
                            </p>
                        ))
                }
            </div>
        </div>
    )
}

export default SlectParentCategory