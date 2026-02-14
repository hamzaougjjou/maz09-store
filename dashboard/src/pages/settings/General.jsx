import React, { useState, useEffect } from 'react';
import axios from 'axios';
import useAxiosFetch from '../../utils/useFetch';
import { useSelector } from 'react-redux';
import Loading from '../../components/Loading';
import LogoIconUploader from './LogoIconUploader';
import Error500 from '../../components/Errors/Error500';

function General() {
  const { data: result, loading, error } = useAxiosFetch("/store");
  const [store, setStore] = useState({
    name: '',
    about: '',
    address: '',
    phone: '',
    whatsapp: '',
    email: '',
    logo: '',
    icon: '',
    facebook: '',
    twitter: '',
    instagram: '',
    linkedin: ''
  });

  useEffect(() => {
    if (result) {
      setStore({
        name: result.store.name || '',
        about: result.store.about || '',
        address: result.store.address || '',
        phone: result.store.phone || '',
        whatsapp: result.store.whatsapp || '',
        email: result.store.email || '',
        logo: result.store.logo || null,
        icon: result.store.icon || null,
        facebook: result.store.facebook || '',
        twitter: result.store.twitter || '',
        instagram: result.store.instagram || '',
        linkedin: result.store.linkedin || ''
      });
    }
  }, [result]);

  const [saving, setSaving] = useState(false);
  const [saveError, setSaveError] = useState(false);
  const [success, setSuccess] = useState(false);
  const [txtError, setTxtError] = useState(null);

  const handleInputChange = (e) => {
    const { name, value } = e.target;
    setStore((prevData) => ({
      ...prevData,
      [name]: value
    }));
  };

  const Auth = useSelector(state => state.Auth);

  const handleSubmit = async (e) => {
    e.preventDefault();
    setSaving(true);
    setSuccess(false);
    setSaveError(false);

    // Create FormData to send files along with text data
    const formData = new FormData();
    formData.append('name', store.name);
    formData.append('about', store.about);
    formData.append('address', store.address);
    formData.append('phone', store.phone);
    formData.append('whatsapp', store.whatsapp);
    formData.append('email', store.email);
    formData.append('facebook', store.facebook);
    formData.append('twitter', store.twitter);
    formData.append('instagram', store.instagram);
    formData.append('linkedin', store.linkedin);

    // Append files if they exist
    if (store.new_logo) formData.append('logo', store.new_logo);
    if (store.new_icon) formData.append('icon', store.new_icon);

    try {
      await axios.post(`${import.meta.env.VITE_API_URL}/store/update`, formData, {
        headers: {
          Authorization: `Bearer ${Auth.token}`,
          'Content-Type': 'multipart/form-data'  // Set to multipart/form-data for file upload
        }
      });
      setSuccess(true);
    } catch (err) {
      setSaveError(true);
      setTxtError(err.response?.data?.message || 'حدث خطأ غير متوقع');
    } finally {
      setSaving(false);
    }
  };

  if (error) return <Error500 />;

  return (
    <div className="container mx-auto py-10  px-1 md:px-4">
      <h1 className="text-3xl font-bold mb-6 text-blue-600">معلومات المتجر</h1>

      {loading ? (
        <div className="min-h-[40vh] flex items-center justify-center">
          <Loading />
        </div>
      ) : (
        <form id="storeInfoForm" className="space-y-8" onSubmit={handleSubmit}>
          <div className="bg-white shadow-md rounded-lg p-2 md:p-6 ">
            <h2 className="text-xl font-semibold mb-4 text-blue-600">المعلومات الأساسية</h2>
            <LogoIconUploader store={store} setStore={setStore} />
            <div className="space-y-4">
              <div>
                <label htmlFor="name" className="block text-sm font-medium text-gray-700">الاسم</label>
                <input
                  type="text"
                  id="name"
                  name="name"
                  value={store.name}
                  onChange={handleInputChange}
                  dir='ltr'
                  className="mt-1 block w-full rounded-md border border-green-600 shadow-sm focus:border-green-600 px-3 py-2"
                />
              </div>
              <div>
                <label htmlFor="about" className="block text-sm font-medium text-gray-700">نبذة</label>
                <textarea
                  id="about"
                  name="about"
                  rows="3"
                  value={store.about}
                  onChange={handleInputChange}
                  dir='ltr'
                  className="mt-1 block w-full rounded-md border border-green-600 shadow-sm focus:border-green-600 px-3 py-2"
                ></textarea>
              </div>
            </div>
          </div>

          <div className="bg-white shadow-md rounded-lg p-6">
            <h2 className="text-xl font-semibold mb-4 text-blue-600">معلومات الاتصال</h2>
            <div className="space-y-4">
              <ContactInput
                label="العنوان"
                id="address"
                name="address"
                value={store.address}
                onChange={handleInputChange}
              />
              <ContactInput
                label="الهاتف"
                id="phone"
                name="phone"
                value={store.phone}
                onChange={handleInputChange}
              />
              <ContactInput
                label="واتساب"
                id="whatsapp"
                name="whatsapp"
                value={store.whatsapp}
                onChange={handleInputChange}
              />
              <ContactInput
                label="البريد الإلكتروني"
                id="email"
                name="email"
                type="email"
                value={store.email}
                onChange={handleInputChange}
              />
            </div>
          </div>

          <div className="bg-white shadow-md rounded-lg p-6">
            <h2 className="text-xl font-semibold mb-4 text-blue-600">وسائل التواصل الاجتماعي</h2>
            <SocialInput
              label="فيسبوك"
              id="facebook"
              name="facebook"
              value={store.facebook}
              onChange={handleInputChange}
            />
            <SocialInput
              label="تويتر"
              id="twitter"
              name="twitter"
              value={store.twitter}
              onChange={handleInputChange}
            />
            <SocialInput
              label="إنستغرام"
              id="instagram"
              name="instagram"
              value={store.instagram}
              onChange={handleInputChange}
            />
            <SocialInput
              label="لينكدإن"
              id="linkedin"
              name="linkedin"
              value={store.linkedin}
              onChange={handleInputChange}
            />
          </div>

          <button
            type="submit"
            disabled={saving}
            className={`bg-blue-600 text-white py-2 px-4 rounded ${saving ? 'opacity-50' : 'hover:bg-blue-700'}`}
          >
            {saving ? 'جاري الحفظ...' : 'حفظ المعلومات'}
          </button>
        </form>
      )}

      {success && (
        <Popup
          type="success"
          message="تم حفظ معلوماتك بنجاح"
          onClose={() => setSuccess(false)}
        />
      )}

      {saveError && (
        <Popup
          type="error"
          message={txtError || 'حدث خطأ أثناء حفظ المعلومات'}
          onClose={() => setSaveError(false)}
        />
      )}
    </div>
  );
}

// Reusable Components
const ContactInput = ({ label, id, name, value, onChange, type = "text" }) => (
  <div>
    <label htmlFor={id} className="block text-sm font-medium text-gray-700">{label}</label>
    <input
      type={type}
      id={id}
      name={name}
      value={value}
      onChange={onChange}
      dir='ltr'
      className="mt-1 block w-full rounded-md border border-green-600 shadow-sm focus:border-green-600 px-3 py-2"
    />
  </div>
);

const SocialInput = ContactInput;

const Popup = ({ type, message, onClose }) => (
  <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center">
    <div className={`bg-white p-6 rounded shadow-xl ${type === 'success' ? 'text-green-600' : 'text-red-600'}`}>
      <h2 className={`text-2xl font-bold mb-4`}>{type === 'success' ? 'نجاح!' : 'خطأ'}</h2>
      <p>{message}</p>
      <button
        onClick={onClose}
        className="mt-4 bg-gray-500 text-white px-4 py-2 rounded hover:bg-gray-600"
      >
        إغلاق
      </button>
    </div>
  </div>
);

export default General;
