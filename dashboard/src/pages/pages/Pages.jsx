import React, { useState, useEffect } from "react";
import { Trash, Pencil, Plus } from "lucide-react";
import useAxiosFetch from "../../utils/useFetch";
import { Link } from "react-router-dom";
import ConfirmDlete from "./ConfirmDlete";
import NoPages from "./NoPages";
import PagesSkeleton from "./PagesSkeleton";

const Pages = () => {
    const { data, loading, error } = useAxiosFetch("/pages");
    const [showDeleteModal, setShowDeleteModal] = useState(false);
    const [deletingId, setDeletingId] = useState(null);
    const [pages, setPages] = useState([]);

    useEffect(() => {
        if (!loading && !error) {
            setPages(data.pages)
        }
    }, [data, loading]);



    if (loading) return <PagesSkeleton />; // ✅ عرض الـ Skeleton أثناء التحميل;
    if (error) return <p>حدث خطأ أثناء جلب البيانات.</p>;

    return (
        <div className="p-6 mx-auto">

            {
                (deletingId && showDeleteModal) && <ConfirmDlete
                    id={deletingId}
                    setPages={setPages}
                    setShowDeleteModal={setShowDeleteModal}
                    showDeleteModal={showDeleteModal}
                />
            }

            <div className="flex justify-between items-center mb-4">
                <h2 className="text-xl font-bold">إدارة الصفحات</h2>
                <Link
                    to={'/pages/add'}
                    className="flex items-center bg-green-500 text-white px-4 py-2 rounded-md hover:bg-green-600"
                >
                    <Plus size={18} className="mr-2" /> إضافة صفحة
                </Link>
            </div>

            {/* جدول عرض الصفحات */}
            <table className="w-full bg-white shadow-md rounded-lg overflow-hidden">
                <thead className="bg-gray-100 w-full">
                    <tr>
                        <th className="p-3 text-right flex-1">العنوان</th>
                        <th className="p-3 text-center w-24">الإجراءات</th>
                    </tr>
                </thead>
                <tbody className="w-full">
                    {pages.map((page) => (
                        <tr key={page.id}>
                            <td className="p-3 flex-1">{page.title}</td>
                            <td className="p-3 flex w-24 gap-4 justify-end">
                                {
                                    !page.is_static
                                    &&
                                    <button
                                        onClick={() => { setShowDeleteModal(true); setDeletingId(page.id) }}
                                        className={`px-3 py-3 rounded-md bg-red-500 hover:bg-red-600 text-white`}
                                    >
                                        <Trash size={16} />
                                    </button>
                                }
                                <Link
                                    to={`/pages/${page.id}/edit`}
                                    className="bg-blue-500 text-white px-3 py-3 rounded-md hover:bg-blue-600"
                                >
                                    <Pencil size={16} />
                                </Link>
                            </td>
                        </tr>
                    ))}
                </tbody>
            </table>

            {(!loading && pages.length === 0) && <NoPages />}
        </div>
    );
};

export default Pages;
