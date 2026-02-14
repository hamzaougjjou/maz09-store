import { useEffect, useState } from 'react';
import { Trash } from 'lucide-react';
import useAxiosFetch from '../../../utils/useFetch';
import Loading from '../../../components/Loading';
import DeletedCategoryItem from './DeletedCategoryItem';

function DeletedCategories() {

  const [deletedCategories, setDeletedCategories] = useState([]);
  const { data, loading, error } = useAxiosFetch('/archive/categories');

  useEffect(() => {
    if (data?.categories?.length > 0) {
      setDeletedCategories(data.categories)
    }
  }, [data])


  return (
    <div className="p-6 bg-gray-50 min-h-screen">
      <h2 className="flex items-center gap-2 text-2xl font-bold mb-6 text-gray-800 border-b py-4">
        <Trash />
        <span>
          التصنيفات المحذوفة
        </span>
      </h2>
      <div className="space-y-4">
        {
          loading ?
            <div className='flex justify-center items-center py-4'>
              <Loading color='blue-500' />
            </div>
            :
            deletedCategories.length > 0 ?
              deletedCategories.map((category) => (
                <DeletedCategoryItem
                deletedCategories={deletedCategories}
                setDeletedCategories={setDeletedCategories}
                  key={category.id}
                  category={category}
                />
              ))
              :
              <div className="text-center py-12 px-4 text-gray-500 bg-gray-50 ">
                لا توجد تصنيفات محذوفة
              </div>
        }
      </div>
    </div>
  );
}

export default DeletedCategories;
