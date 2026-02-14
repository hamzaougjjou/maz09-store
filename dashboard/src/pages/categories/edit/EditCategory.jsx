import axios from 'axios';
import React, { useEffect, useRef, useState } from 'react';
import { useParams } from 'react-router-dom';
import Loading from '../../../components/Loading';
import useAxiosFetch from '../../../utils/useFetch';
import { useSelector } from 'react-redux';

function EditCategory() {

  const defaultImage = "placeholder_photo";
  const { id } = useParams();
  const imageInput = useRef(null);
  const { token } = useSelector(state => state.Auth);

  const [category, setCategory] = useState({});
  const [selectedImage, setSelectedImage] = useState(defaultImage);

  const [image, setImage] = useState(null);
  const [editLoading, setEditLoading] = useState(false);
  const [editError, setEditError] = useState(null);
  const [success, setSuccess] = useState(null);

  let { data, loading, error } = useAxiosFetch("/categories/" + id);

  const handleImageChange = (e) => {
    const file = e.target.files[0];
    setImage(file);
    if (file) {
      const imageUrl = URL.createObjectURL(file);
      setSelectedImage(imageUrl);
    }
  };

  const handleResetImage = () => {
    setSelectedImage(defaultImage);
    imageInput.current.value = "";
  };

  const handleSubmit = async (e) => {
    e.preventDefault();

    setEditLoading(true);
    setEditError(null);
    setSuccess(null);

    try {
      let formData = new FormData();
      formData.append("title", category.title);
      formData.append("description", category.description);
      if (image) {
        formData.append("image", image);
      }

      const response = await axios.put(
        `${import.meta.env.VITE_API_URL}/categories/${id}`,
        formData,
        {
          headers: {
            'Content-Type': 'multipart/form-data',
          'Authorization': "Bearer " + token,
          },
        }
      );

      console.log("Category updated successfully", response.data);
      setSuccess("تم تحديث التصنيف بنجاح!");
      imageInput.current.value = "";
    } catch (err) {
      setEditError("حدث خطأ أثناء تحديث التصنيف.");
      alert(err);
    } finally {
      setEditLoading(false);
    }
  };

  useEffect(() => {
    if (!loading && !error) {
      setCategory(data.category);
      if (data.category.image_path)
        setSelectedImage(data.category.image_path);
    }
  }, [data, loading, error]);

  if (loading) {
    return (
      <div className="w-full h-[60vh] flex align-center justify-center">
        <Loading width={10} height={10} />
      </div>
    );
  }

  return (
    <div
      className="rounded-lg border bg-card text-card-foreground shadow-sm mt-4 mx-4"
      data-v0-t="card"
    >
      <div className="flex flex-col space-y-1.5 p-6">
        <h3 className="whitespace-nowrap text-2xl font-semibold leading-none tracking-tight">
          تحديث التصنيف
        </h3>
      </div>

      <div className="p-6">
        <form className="grid gap-4" onSubmit={(e) => handleSubmit(e)}>

          {/* Image Upload */}
          <div className="grid gap-2">
            <img
              src={selectedImage}
              alt="Selected"
              className="rounded-md w-[150px] max-h-[150px] object-cover block mx-auto"
            />

            <label htmlFor="image" className="text-sm font-medium">
              صورة التصنيف
            </label>

            <input
              type="file"
              id="image"
              ref={imageInput}
              onChange={handleImageChange}
              className="flex h-10 w-full rounded-md border border-input bg-background px-3 py-2 text-sm"
            />

            <button
              type="button"
              className="mt-2 w-fit inline-flex items-center justify-center rounded-md text-sm font-medium bg-red-500 text-white h-8 px-3 py-1"
              onClick={handleResetImage}
            >
              إعادة تعيين الصورة
            </button>
          </div>

          {/* Name */}
          <div className="grid gap-2">
            <label htmlFor="name" className="text-sm font-medium">
              اسم التصنيف
            </label>
            <input
              type="text"
              id="name"
              value={category.title}
              onChange={(e) =>
                setCategory({ ...category, name: e.target.value })
              }
              placeholder="أدخل اسم التصنيف"
              className="flex h-10 w-full rounded-md border border-input bg-background px-3 py-2 text-sm"
            />
          </div>

          {/* Description */}
          <div className="grid gap-2">
            <label htmlFor="description" className="text-sm font-medium">
              وصف التصنيف
            </label>
            <textarea
              id="description"
              placeholder="أدخل وصف التصنيف"
              className="flex w-full rounded-md border border-input bg-background px-3 py-2 text-sm min-h-[100px]"
              value={category.description}
              onChange={(e) =>
                setCategory({ ...category, description: e.target.value })
              }
            />
          </div>

          {/* Submit */}
          <div className="flex items-center p-6">
            <button
              type="submit"
              disabled={editLoading}
              className="inline-flex items-center justify-center rounded-md text-sm font-medium bg-green-500 text-white hover:bg-green-600 h-10 px-4 py-2 ml-auto"
            >
              {editLoading ? "جارٍ التحديث..." : "تحديث التصنيف"}
            </button>
          </div>

          {/* Messages */}
          {editError && <p className="text-red-500">{editError}</p>}
          {success && <p className="text-green-500">{success}</p>}
        </form>
      </div>
    </div>
  );
}

export default EditCategory;


