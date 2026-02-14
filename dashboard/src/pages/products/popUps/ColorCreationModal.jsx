import React, { useState } from "react";

const ColorCreationModal = ({ product ,setProduct }) => {
  const [isModalOpen, setIsModalOpen] = useState(false);
  const [colorName, setColorName] = useState("");
  const [colorHexCode, setColorHexCode] = useState("#00ff00");

  const handleCreateColor = () => {
    if (colorName.trim() === "") {
      alert("اسم اللون لا يمكن أن يكون فارغًا.");
      return;
    }

    setProduct({ ...product, "colors": [...product.colors, { "id": Date.now() ,"name": colorName , "hex_code":colorHexCode }] })

    setColorName("");
    setColorHexCode("#000000");
    setIsModalOpen(false);
  };

  return (
    <div>
      {/* زر لفتح النافذة المنبثقة */}
      <button
      type="button"
          className="bg-green-500 text-white w-[150px] text-canter py-2 rounded hover:bg-green-600"
        onClick={() => setIsModalOpen(true)}
      >
        إضافة لون جديد
      </button>

      {/* النافذة المنبثقة */}
      {isModalOpen && (
        <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-50">
          <div className="bg-white p-6 rounded-lg shadow-lg max-w-md w-full">
            <h2 className="text-xl font-bold mb-4 text-gray-800">إضافة لون جديد</h2>
            <input
              type="text"
              placeholder="أدخل اسم اللون"
              className="w-full border border-gray-300 p-2 rounded mb-4"
              value={colorName}
              onChange={(e) => setColorName(e.target.value)}
            />
            <div className="mb-4">
              <label className="block text-gray-700 mb-2">اختر لونًا:</label>
              <input
                type="color"
                value={colorHexCode}
                onChange={(e) => setColorHexCode(e.target.value)}
                className="w-16 h-8 border border-gray-300 rounded"
              />
            </div>
            <div className="flex justify-end gap-4">
              <button
              type="button"
                className="bg-gray-500 text-white px-4 py-2 rounded hover:bg-gray-600"
                onClick={() => setIsModalOpen(false)}
              >
                إلغاء
              </button>
              <button
              type="button"
                className="bg-green-500 text-white px-4 py-2 rounded hover:bg-green-600"
                onClick={handleCreateColor}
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

export default ColorCreationModal;
