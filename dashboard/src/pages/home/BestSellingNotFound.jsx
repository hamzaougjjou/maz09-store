import React from "react";

const BestSellingNotFound = () => {
  return (
      <div className="py-8 text-center">
        <h1 className="text-2xl font-bold text-red-500 mb-4">
          لم يتم العثور على المنتجات الأكثر مبيعاً
        </h1>
        <p className="text-gray-600 mb-6">
          عذرًا، لا توجد منتجات ضمن قائمة الأكثر مبيعًا في الوقت الحالي.
        </p>
      </div>
  );
};

export default BestSellingNotFound;
