import React from 'react'
import ProductItemLoading from '../../components/loading/ProductItemLoading'
import ProductItem from './ProductItem'

function ProductsTable({ products, setProducts, loading }) {
    return (
        
        <div className="overflow-x-auto mb-2">
            <table className="w-full table-auto bg-white ">
                <thead className='border-b-2'>
                    <tr >
                        <th className="w-20 px-6 py-3 text-right text-sm font-semibold text-gray-700">
                            الصورة
                        </th>
                        <th className="w-full px-6 py-3 text-right text-sm font-semibold text-gray-700">
                            الاسم
                        </th>
                        <th className="w-fit px-6 py-3 text-right text-sm font-semibold text-gray-700">
                            السعر
                        </th>
                        <th className="w-fit px-6 py-3 text-right text-sm font-semibold text-gray-700">
                            الإجراءات
                        </th>
                    </tr>
                </thead>
                <tbody >
                    {loading ? (
                        <>
                            {[...Array(6)].map((_, index) => (
                                <ProductItemLoading key={index} />
                            ))}
                        </>
                    ) : (
                        <>
                            {products.map((product) => (
                                <ProductItem key={product.id} products={products} setProducts={setProducts} product={product} />
                            ))}
                        </>
                    )}
                </tbody>
            </table>
        </div>
    )
}

export default ProductsTable