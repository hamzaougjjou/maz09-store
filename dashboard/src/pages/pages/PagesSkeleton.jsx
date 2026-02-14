import React from "react";

const PagesSkeleton = () => {
  return (
    <div className="p-6 mx-auto">
      <div className="flex justify-between items-center mb-4">
        <div className="h-8 w-32 bg-gray-300 animate-pulse rounded"></div>
        <div className="h-10 w-40 bg-gray-300 animate-pulse rounded"></div>
      </div>

      {/* جدول التحميل */}
      <table className="w-full bg-white shadow-md rounded-lg overflow-hidden">
        <thead className="bg-gray-100">
          <tr>
            <th className="p-3 text-right">العنوان</th>
            <th className="p-3 text-center w-24">الإجراءات</th>
          </tr>
        </thead>
        <tbody>
          {[...Array(5)].map((_, index) => (
            <tr key={index}>
              <td className="p-3">
                <div className="h-5 bg-gray-300 animate-pulse rounded w-3/4"></div>
              </td>
              <td className="p-3 flex justify-end gap-4">
                <div className="h-8 w-8 bg-gray-300 animate-pulse rounded"></div>
                <div className="h-8 w-8 bg-gray-300 animate-pulse rounded"></div>
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
};

export default PagesSkeleton;
