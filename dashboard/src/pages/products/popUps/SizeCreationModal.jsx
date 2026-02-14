import React, { useState } from "react";

const SizeCreationModal = ({ product, setProduct }) => {
    const [isModalOpen, setIsModalOpen] = useState(false);
    const [newSize, setNewSize] = useState("");


    const handleCreateSize = () => {
        if (newSize.trim() === "") {
            alert("اسم الحجم لا يمكن أن يكون فارغًا.");
            return;
        }
        setProduct({ ...product, "sizes": [...product.sizes, { "id": Date.now() ,"name": newSize }] });
        setNewSize("");
        setIsModalOpen(false);
    };

    return (
        <div>
            {/* زر لفتح النافذة المنبثقة */}
            <button
                type='button'
                className="bg-green-500 text-white w-[150px] text-canter py-2 rounded hover:bg-green-600"
                onClick={() => setIsModalOpen(true)}
            >
                إضافة حجم جديد
            </button>

            {/* النافذة المنبثقة */}
            {isModalOpen && (
                <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-50">
                    <div className="bg-white p-6 rounded-lg shadow-lg max-w-md w-full">
                        <h2 className="text-xl font-bold mb-4 text-gray-800">إضافة حجم جديد</h2>
                        <input
                            type="text"
                            placeholder="أدخل اسم الحجم"
                            className="w-full border border-gray-300 p-2 rounded mb-4"
                            value={newSize}
                            onChange={(e) => setNewSize(e.target.value)}
                        />
                        <div className="flex justify-end gap-4">
                            <button
                                type='button'
                                className="bg-gray-500 text-white px-4 py-2 rounded hover:bg-gray-600"
                                onClick={() => setIsModalOpen(false)}
                            >
                                إلغاء
                            </button>
                            <button
                                type='button'
                                className="bg-green-500 text-white px-4 py-2 rounded hover:bg-green-600"
                                onClick={handleCreateSize}
                            >
                                إضافة
                            </button>
                        </div>
                    </div>
                </div>
            )}
        </div>
    );
};

export default SizeCreationModal;
