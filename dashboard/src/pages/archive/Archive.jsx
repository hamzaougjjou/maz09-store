import React from 'react';
import { Trash2, Package, FileText, Folder, ShoppingCart } from 'lucide-react';
import { Link } from 'react-router-dom';
const archiveItems = [
  {
    title: 'المنتجات المحذوفة',
    icon: <Package className="w-6 h-6 text-red-600" />,
    to: '/archive/deleted-products',
  },
  {
    title: 'الصفحات المحذوفة',
    icon: <FileText className="w-6 h-6 text-blue-600" />,
    to: '/archive/deleted-pages',
  },
  {
    title: 'التصنيفات المحذوفة',
    icon: <Folder className="w-6 h-6 text-yellow-600" />,
    to: '/archive/deleted-categories',
  },
  {
    title: 'الطلبات المحذوفة',
    icon: <ShoppingCart className="w-6 h-6 text-purple-600" />,
    to: '/archive/deleted-orders',
  },
];


const Archive = () => {
  return (
    <div className="px-6 py-8">
      <h2 className="text-2xl font-bold mb-6 text-gray-800">🗃️ الأرشيف</h2>
      <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-8">
        {archiveItems.map((item, index) => (
          <Link
            to={item.to}
            key={index}
            className="flex items-center gap-4 p-4 bg-white shadow rounded-lg hover:shadow-md transition"
          >
            <div className="mr-4">{item.icon}</div>
            <span className="text-lg font-medium text-gray-700">{item.title}</span>
          </Link>
        ))}
      </div>
    </div>
  );
};

export default Archive;
