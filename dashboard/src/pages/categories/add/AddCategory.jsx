import axios from 'axios';
import { useRef } from 'react';
import { useState } from 'react'
import { useSelector } from 'react-redux';
import { Link } from 'react-router-dom';
import placeholder_photo from "./../../../assets/placeholder_photo.webp"
import SlectParentCategory from './SlectParentCategory';


function AddCategory() {

  const { token } = useSelector(state => state.Auth);
  const [selectedCategory, setSelectedCategory] = useState(null);
  const defaultImage = placeholder_photo;

  const [selectedImage, setSelectedImage] = useState(defaultImage);

  const [name, setName] = useState('');
  const [description, setDescription] = useState('');
  const [image, setImage] = useState(null);

  const [loading, setLoading] = useState(false);
  const [error, setError] = useState(null);
  const [success, setSuccess] = useState(null);
  const imageInput = useRef(null);


  const handleImageChange = (e) => {
    const file = e.target.files[0];
    setImage(file);
    if (file) {
      const imageUrl = URL.createObjectURL(file);
      setSelectedImage(imageUrl);
    }
  };
  // Reset image to default
  const handleResetImage = () => {
    setSelectedImage(defaultImage);
    imageInput.current.value = "";
  };

  const handleSubmit = async (e) => {
    e.preventDefault();

    setLoading(true);
    setError(null);
    setSuccess(null);


    // Create form data object to send with the request
    const formData = new FormData();
    formData.append('title', name);
    formData.append('description', description);
    formData.append('parent_category', selectedCategory ? selectedCategory.id : null);
    if (image) {
      formData.append('image', image);
    }

    try {
      // Replace 'http://your-server-url/api/categories' with your actual API endpoint
      const response = await axios.post(import.meta.env.VITE_API_URL + '/categories', formData, {
        headers: {
          'Content-Type': 'multipart/form-data',
          'Authorization': "Bearer " + token, // Pass token here
        },
      });

      // Handle success
      setSuccess('ثم انشاء الفئة بنجاح');
      setName('');
      setDescription('');
      setImage(null);
      setSelectedCategory(null);
      imageInput.current.value = "";
      setSelectedImage(defaultImage);
    } catch (err) {
      // Handle error
      console.log(err );
      setError('حدث خطأ و تأكد من ان جميع الحقول ممتلئة');
    } finally {
      setLoading(false);
    }
  };

  return (
    <div className="rounded-lg border bg-card text-card-foreground shadow-sm mt-4 mx-1 md:mx-4" data-v0-t="card">
      <div className="flex flex-col space-y-1.5  p-2 md:p-6">
        <h3 className="whitespace-nowrap text-3xl font-bold leading-none 
        text-blue-500 tracking-tight py-2">
          إنشاء تصنيف جديد
        </h3>
        <p className="text-sm text-muted-foreground">
          أضف تصنيفًا جديدًا إلى كتالوج منتجاتك.
        </p>
      </div>
      <div className="p-6">
        <form className="grid gap-4"
          onSubmit={e => handleSubmit(e)}
        >
          <div className="grid gap-2">
            <img src={selectedImage} alt="Selected" className="max-w-[400px] max-h-[400px]
            object-cover block mx-auto rounded-full w-full h-full
            " />
            <label className="text-sm font-medium leading-none peer-disabled:cursor-not-allowed peer-disabled:opacity-70" htmlFor="image">
              الصورة التقسيم
            </label>
            <input
              className="flex h-10 w-full rounded-md border border-input bg-background px-3 py-2 text-sm ring-offset-background file:border-0 file:bg-transparent file:text-sm file:font-medium placeholder:text-muted-foreground focus-visible:outline-none focus-visible:ring-ring focus-visible:ring-offset-2 disabled:cursor-not-allowed disabled:opacity-50"
              id="image"
              type="file"
              accept='image/*'
              ref={imageInput}
              onChange={handleImageChange}
            />
            <button
              type="button"
              className="mt-2 w-fit 
              inline-flex items-center justify-center rounded-md text-sm
              font-medium bg-red-500 text-white h-8 px-3 py-1"
              onClick={handleResetImage}
            >
              حدف الصورة
            </button>
          </div>
          <div className="grid gap-2">
            <label className="text-sm font-medium leading-none peer-disabled:cursor-not-allowed peer-disabled:opacity-70" htmlFor="name">
              اسم التقسيم
            </label>
            <input
              type="text"
              id="name"
              value={name}
              onChange={(e) => setName(e.target.value)}
              placeholder="الاسم ..."
              className="flex h-10 w-full rounded-md border border-input bg-background px-3 py-2 text-sm ring-offset-background file:border-0 file:bg-transparent file:text-sm file:font-medium placeholder:text-muted-foreground focus-visible:outline-none focus-visible:ring-ring focus-visible:ring-offset-2 disabled:cursor-not-allowed disabled:opacity-50"
            />
          </div>
          <div className="grid gap-2">
            <label className="text-sm font-medium leading-none peer-disabled:cursor-not-allowed peer-disabled:opacity-70" htmlFor="description">
              وصف التقسيم
            </label>
            <textarea
              id="description"
              value={description}
              onChange={(e) => setDescription(e.target.value)}
              placeholder="الوصف ..."
              className="flex w-full rounded-md border border-input bg-background px-3 py-2 text-sm ring-offset-background placeholder:text-muted-foreground focus-visible:outline-none focus-visible:ring-ring focus-visible:ring-offset-2 disabled:cursor-not-allowed disabled:opacity-50 min-h-[100px]"
            />
          </div>

          <SlectParentCategory selectedCategory={selectedCategory} setSelectedCategory={setSelectedCategory} />

          <div className="flex items-center p-6">
            <button
              type="submit"
              disabled={loading}
              className="inline-flex items-center justify-center whitespace-nowrap rounded-md text-md
              font-medium ring-offset-background transition-colors focus-visible:outline-none 
              focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none 
              disabled:opacity-50 bg-green-500 animate-zoom
               h-10 px-4 py-2 ml-auto text-white"
            >
              {loading ? 'جاري الحفظ...' : 'حفظ التصنيف'}
            </button>
          </div>
          {error && <p className="text-red-500 font-bold text-2xl">{error}</p>}

          {
            success &&
            <div className="bg-[#12121212] flex items-center justify-center
            h-screen w-screen fixed top-0 left-0">
              <div className="bg-white p-6 h-[310px] rounded">
                <svg viewBox="0 0 24 24" className="text-green-600 w-16 h-16 mx-auto my-6">
                  <path fill="currentColor"
                    d="M12,0A12,12,0,1,0,24,12,12.014,12.014,0,0,0,12,0Zm6.927,8.2-6.845,9.289a1.011,1.011,0,0,1-1.43.188L5.764,13.769a1,1,0,1,1,1.25-1.562l4.076,3.261,6.227-8.451A1,1,0,1,1,18.927,8.2Z">
                  </path>
                </svg>
                <div className="text-center">
                  <h3 className="md:text-2xl text-base text-gray-900 font-semibold text-center">
                    Category Created
                  </h3>
                  <p className="text-gray-600 my-2">
                    {success}
                  </p>
                  <div className="py-10 text-center flex align-center justify-center gap-4">
                    <Link
                      to="/categories"
                      className="px-12 bg-indigo-600 hover:bg-indigo-500 text-white font-semibold py-3">
                     عودة
                    </Link>

                    <button
                      onClick={() => setSuccess(null)}
                      className="px-10 bg-red-600 hover:bg-red-500 text-white font-semibold py-3">
                      اغلاق
                    </button>

                  </div>
                </div>
              </div>
            </div>
          }
        </form>
      </div>
    </div>
  )
}

export default AddCategory



