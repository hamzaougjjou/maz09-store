import axios from 'axios';
import { StickyNote } from 'lucide-react';
import { useSelector } from 'react-redux';

const DeletedPageItem = ({ page, setDeletedPages }) => {

  const { token } = useSelector(state => state.Auth);


  const recover = async () => {
    const confimDelete = confirm("هل متأكد من رغبتك باسترجاع المنتج من الارشيف ؟");
    if (!confimDelete) return false;

    await axios.post(import.meta.env.VITE_API_URL + '/archive/pages/restore/' + page.id, null, {
      headers: {
        'Authorization': "Bearer " + token,
      },
    }).then(res => {
      // Handle success
      setDeletedPages((prev) => prev.filter(item => item.id !== page.id));
    }).catch(err => {
      alert('❌ Failed to restore the page');
    }).finally(() => {

      // setLoading(false);

    });
  };

  return (
    <div className="flex items-center justify-between bg-red-50 border border-red-200 rounded-xl p-4 shadow-sm hover:shadow-md transition">
      <div className="flex items-center space-x-4 gap-2">
        <StickyNote  className="w-12 h-12 object-cover rounded-lg"/>
        <div className='flex flex-col'>
          <h3 className="text-lg font-semibold text-red-800">{page.title}</h3>
          <p className="text-sm text-gray-600">URL: /{page.slug}</p>
        </div>
      </div>
      <button
        onClick={() => recover(page.id)}
        className="px-4 py-2 bg-green-600 text-white rounded-lg hover:bg-green-700 transition"
      >
        استرجاع
      </button>
    </div>
  );
};

export default DeletedPageItem;
