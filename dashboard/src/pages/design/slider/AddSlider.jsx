import React, { useState } from "react";
import axios from "axios";
import { useSelector } from "react-redux";
import { Plus } from "lucide-react";

const AddSlider = ({ setSliders }) => {
    const [form, setForm] = useState({
        background: "",
        background_sm: "",
        title: "",
        subtitle: "",
        button1_text: "",
        button1_link: "",
        button2_text: "",
        button2_link: ""
    });
    const [loading, setLoading] = useState(false);
    const [error, setError] = useState("");
    const { token } = useSelector((state) => state.Auth);

    const handleSubmit = async (e) => {
        e.preventDefault();
        setLoading(true);
        setError("");

        try {
            const { data } = await axios.post(
                `${import.meta.env.VITE_API_URL}/sliders`,
                form,
                {
                    headers: {
                        Authorization: `Bearer ${token}`,
                    },
                }
            );
            setSliders(prev => [data.slider , ...prev]);
            setForm({
                background: "",
                background_sm: "",
                title: "",
                subtitle: "",
                button1_text: "",
                button1_link: "",
                button2_text: "",
                button2_link: "",
                location: "HOME",
            });
        } catch (err) {
            setError("فشل في إنشاء السلايدر.");
        } finally {
            setLoading(false);
        }
    };

    return (
        <div className="w-full mx-auto bg-white shadow-md rounded-lg overflow-hidden">
            <div className="px-2 md:px-6 py-4 bg-gray-50 border-b border-gray-200">
                <h2 className="text-2xl font-bold text-right text-gray-800">إضافة سلايدر جديد</h2>
            </div>
            <form onSubmit={handleSubmit} className="px-2 md:px-6 py-3 space-y-6">
                <div className="space-y-4">
                    <div>
                        <label htmlFor="background" className="block text-sm font-medium text-right text-gray-700 mb-1">
                            الصورة الخلفية
                        </label>
                        <input
                            id="background"
                            type="text"
                            placeholder="رابط الصورة الخلفية"
                            value={form.background}
                            onChange={(e) => setForm({ ...form, background: e.target.value })}
                            required
                            className="w-full px-3 py-2 text-right border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                    </div>
                    <div>
                        <label htmlFor="background_sm" className="block text-sm font-medium text-right text-gray-700 mb-1">
                            الصورة الخلفية (للشاشات الصغيرة)
                        </label>
                        <input
                            id="background_sm"
                            type="text"
                            placeholder="رابط الصورة (للشاشات الصغيرة)"
                            value={form.background_sm}
                            onChange={(e) => setForm({ ...form, background_sm: e.target.value })}
                            className="w-full px-3 py-2 text-right border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                    </div>
                    <div>
                        <label htmlFor="title" className="block text-sm font-medium text-right text-gray-700 mb-1">
                            العنوان
                        </label>
                        <input
                            id="title"
                            type="text"
                            placeholder="العنوان"
                            value={form.title}
                            onChange={(e) => setForm({ ...form, title: e.target.value })}
                            className="w-full px-3 py-2 text-right border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                    </div>
                    <div>
                        <label htmlFor="subtitle" className="block text-sm font-medium text-right text-gray-700 mb-1">
                            الوصف
                        </label>
                        <textarea
                            id="subtitle"
                            placeholder="الوصف"
                            value={form.subtitle}
                            onChange={(e) => setForm({ ...form, subtitle: e.target.value })}
                            className="w-full px-3 py-2 text-right border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                            rows={3}
                        />
                    </div>
                </div>

                <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                    <div className="space-y-2">
                        <label htmlFor="button1_text" className="block text-sm font-medium text-right text-gray-700">
                            الزر الأول
                        </label>
                        <input
                            id="button1_text"
                            type="text"
                            placeholder="نص الزر الأول"
                            value={form.button1_text}
                            onChange={(e) => setForm({ ...form, button1_text: e.target.value })}
                            className="w-full px-3 py-2 text-right border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                        <input
                            type="url"
                            placeholder="رابط الزر الأول"
                            value={form.button1_link}
                            onChange={(e) => setForm({ ...form, button1_link: e.target.value })}
                            className="w-full px-3 py-2 text-right border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                    </div>
                    <div className="space-y-2">
                        <label htmlFor="button2_text" className="block text-sm font-medium text-right text-gray-700">
                            الزر الثاني
                        </label>
                        <input
                            id="button2_text"
                            type="text"
                            placeholder="نص الزر الثاني"
                            value={form.button2_text}
                            onChange={(e) => setForm({ ...form, button2_text: e.target.value })}
                            className="w-full px-3 py-2 text-right border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                        <input
                            type="url"
                            placeholder="رابط الزر الثاني"
                            value={form.button2_link}
                            onChange={(e) => setForm({ ...form, button2_link: e.target.value })}
                            className="w-full px-3 py-2 text-right border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                    </div>
                </div>

                {error && (
                    <div
                        className="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded relative text-right"
                        role="alert"
                    >
                        <span className="block sm:inline">{error}</span>
                    </div>
                )}

                <button
                    type="submit"
                    className={`w-fit flex items-center justify-center px-4 py-2 border border-transparent text-sm font-medium rounded-md
                     text-white bg-blue-600 hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-blue-500 ${loading ? "opacity-50 cursor-not-allowed" : ""}`}
                    disabled={loading}
                >
                    {loading ? (
                        <span className="flex  gap-2 items-center justify-center">
                            <svg
                                className="animate-spin -ml-1 mr-3 h-5 w-5 text-white"
                                xmlns="http://www.w3.org/2000/svg"
                                fill="none"
                                viewBox="0 0 24 24"
                            >
                                <circle className="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" strokeWidth="4"></circle>
                                <path
                                    className="opacity-75"
                                    fill="currentColor"
                                    d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"
                                ></path>
                            </svg>
                            جارٍ الإضافة...
                        </span>
                    ) : (
                        <span className="flex  gap-2 items-center justify-center">
                            <Plus className="w-5 h-5 mr-2" />
                            إضافة
                        </span>
                    )}
                </button>
            </form>
        </div>
    )
};

export default AddSlider;
