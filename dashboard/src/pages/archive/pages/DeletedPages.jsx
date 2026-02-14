import { useEffect, useState } from 'react';
import { Trash } from 'lucide-react';
import useAxiosFetch from '../../../utils/useFetch';
import Loading from '../../../components/Loading';
import DeletedPageItem from './DeletedPageItem';


function DeletedPages() {

  const [deletedPages, setDeletedPages] = useState([]);
  const { data, loading, error } = useAxiosFetch('/archive/pages');

  useEffect(() => {
    if (data?.pages?.length > 0) {
      setDeletedPages(data.pages)
    }
  }, [data])


  return (
    <div className="p-6 bg-gray-50 min-h-screen">
      <h2 className="flex items-center gap-2 text-2xl font-bold mb-6 text-gray-800 border-b py-4">
        <Trash />
        <span>
          الصفحات  المحذوفة
        </span>
      </h2>
      <div className="space-y-4">
        {
          loading ?
            <div className='flex justify-center items-center py-4'>
              <Loading color='blue-500' />
            </div>
            :
            deletedPages.length > 0 ?
              deletedPages.map((page) => (
                <DeletedPageItem
                  setDeletedPages={setDeletedPages}
                  key={page.id}
                  page={page}
                />
              ))
              :
              <div className="text-center py-12 px-4 text-gray-500 bg-gray-50 ">
                لا توجد صفحات محذوفة
              </div>
        }
      </div>
    </div>
  );
}

export default DeletedPages;
