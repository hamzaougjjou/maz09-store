import React, { useEffect, useState } from 'react';
import DeletedProductItem from './DeletedProductItem';
import { Trash, Trash2 } from 'lucide-react';
import useAxiosFetch from '../../../utils/useFetch';
import Loading from '../../../components/Loading';

const fakeDeletedProducts = [
  {
    id: 1,
    name: 'ساعة يد رقمية',
    image: '/images/watch.png',
    price: 120,
  },
  {
    id: 2,
    name: 'سماعات بلوتوث',
    image: '/images/headphones.png',
    price: 85,
  },
  {
    id: 3,
    name: 'تي شيرت رياضي',
    image: '/images/tshirt.png',
    price: 45,
  },
  {
    id: 4,
    name: 'لوحة مفاتيح ميكانيكية',
    image: '/images/keyboard.png',
    price: 150,
  },
  {
    id: 5,
    name: 'كاميرا ويب HD',
    image: '/images/webcam.png',
    price: 99,
  },
];


function DeletedProducts() {

  const [deletedProducts, setDeletedProducts] = useState([]);
  const { data, loading, error } = useAxiosFetch('/archive/products');

  useEffect(() => {
    if (data?.products?.length > 0) {
      setDeletedProducts(data.products)
    }
  }, [data])


  return (
    <div className="p-6 bg-gray-50 min-h-screen">
      <h2 className="flex items-center gap-2 text-2xl font-bold mb-6 text-gray-800 border-b py-4">
        <Trash />
        <span>
          المنتجات المحذوفة
        </span>
      </h2>
      <div className="space-y-4">
        {
          loading ?
            <div className='flex justify-center items-center py-4'>
              <Loading color='blue-500' />
            </div>
            :
            deletedProducts.length > 0 ?
              deletedProducts.map((product) => (
                <DeletedProductItem
                deletedProducts={deletedProducts}
                setDeletedProducts={setDeletedProducts}
                  key={product.id}
                  product={product}
                />
              ))
              :
              <div className="text-center py-12 px-4 text-gray-500 bg-gray-50 ">
                لا توجد منتجات محذوفة
              </div>
        }
      </div>
    </div>
  );
}

export default DeletedProducts;
