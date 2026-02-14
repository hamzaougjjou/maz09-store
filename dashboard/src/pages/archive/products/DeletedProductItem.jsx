import axios from 'axios';
import { useSelector } from 'react-redux';

const DeletedProductItem = ({ product, setDeletedProducts, deletedProducts }) => {

  const { token } = useSelector(state => state.Auth);
  const { store } = useSelector(state => state.Store);


  const recover = async () => {
    const confimDelete = confirm("هل متأكد من رغبتك باسترجاع المنتج من الارشيف ؟");
    if (!confimDelete) return false;

    await axios.post(import.meta.env.VITE_API_URL + '/archive/products/restore/' + product.id, null, {
      headers: {
        'Content-Type': 'multipart/form-data',
        'Authorization': "Bearer " + token,
      },
    }).then(res => {
      // Handle success
      setDeletedProducts((prev) => prev.filter(item => item.id !== product.id));
    }).catch(err => {
      alert('❌ Failed to restore the product');
    }).finally(() => {

      // setLoading(false);

    });
  };

  return (
    <div className="flex items-center justify-between bg-red-50 border border-red-200 rounded-xl p-4 shadow-sm hover:shadow-md transition">
      <div className="flex items-center space-x-4 gap-2">
        <img
          src={product.thumbnail}
          alt={product.name}
          className="w-16 h-16 object-cover rounded-lg border"
        />
        <div className='flex flex-col'>
          <h3 className="text-lg font-semibold text-red-800">{product.name}</h3>
          <p className="text-sm text-gray-600">ID: {product.id}</p>
          <p className="text-sm text-gray-500">{store?.store?.currency} {product.price}</p>
        </div>
      </div>
      <button
        onClick={() => recover(product.id)}
        className="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 transition"
      >
        استرجاع
      </button>
    </div>
  );
};

export default DeletedProductItem;
