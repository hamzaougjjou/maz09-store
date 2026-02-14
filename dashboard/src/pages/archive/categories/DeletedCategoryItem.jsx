import axios from 'axios';
import { useSelector } from 'react-redux';

const DeletedCategoryItem = ({ category, setDeletedCategories, }) => {

  const { token } = useSelector(state => state.Auth);
  const { store } = useSelector(state => state.Store);


  const recover = async () => {
    const confimDelete = confirm("هل متأكد من رغبتك باسترجاع التصنيف من الارشيف ؟");
    if (!confimDelete) return false;

    await axios.post(import.meta.env.VITE_API_URL + '/archive/categories/restore/' + category.id, null, {
      headers: {
        'Content-Type': 'application/json',
        'Authorization': "Bearer " + token,
      },
    }).then(res => {
      // Handle success
      setDeletedCategories((prev) => prev.filter(item => item.id !== category.id));
    }).catch(err => {
      alert('❌ Failed to restore the category');
    }).finally(() => {

      // setLoading(false);

    });
  };

  return (
    <div className="flex items-center justify-between bg-red-50 border border-red-200 rounded-xl p-4 shadow-sm hover:shadow-md transition">
      <div className="flex items-center space-x-4 gap-2">
        <img
          src={category.image_path}
          alt={category.title}
          className="w-16 h-16 object-cover rounded-lg border"
        />
        <div className='flex flex-col'>
          <h3 className="text-lg font-semibold text-red-800">{category.title}</h3>
          <p className="text-sm text-gray-600">{category.description}</p>
        </div>
      </div>
      <button
        onClick={() => recover(category.id)}
        className="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 transition"
      >
        استرجاع
      </button>
    </div>
  );
};

export default DeletedCategoryItem;
