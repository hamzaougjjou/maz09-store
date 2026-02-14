import React, { useState } from 'react'
import { Link } from 'react-router-dom';
import { currency } from '../../utils/Vars';
import { Trash } from 'lucide-react';
import { useSelector } from 'react-redux';
import ErrorPopup from '../../components/Errors/ErrorPopup';
import axios from 'axios';

const ProductItem = ({ products , product, setProducts }) => {

    const { token } = useSelector(state => state.Auth);
    const [errorMessage, setErrorMessage] = useState(null);
    const [loading, setLoading] = useState(false);

    const deleteProduct = async () => {
        let confirmDelete = confirm("هل تريد بالفعل حدف المنتج ؟")
        if (confirmDelete) {
            // =================================================

            setLoading(true);
            await axios.delete(`${import.meta.env.VITE_API_URL}/products/${product.id}`, {
                headers: {
                    Authorization: `Bearer ${token}`,
                },
            }).then(res => {
                setProducts(prevProducts => prevProducts.filter(p => p.id !== product.id));
                setErrorMessage('تم حدف المنتج');
            }).catch(error => {

            }).finally(() => {
                setLoading(false);
            });

            // =================================================
        }
    }

    return (
        <>
            {
                errorMessage
                &&
                <ErrorPopup message={errorMessage} onClose={() => setErrorMessage(null)} />
            }

            <tr className="hover:cursor-pointer">
                <td className="px-1 py-1 border-b border-gray-200">
                    <img
                        src={product?.thumbnail}
                        alt={product?.title}
                        className="w-16 h-16 object-cover bg-[#EDF2F4] border-none"
                    />
                </td>
                <td className="px-2 md:px-4 py-1 min-w-[300px] border-b border-gray-200">
                    {product?.name}
                </td>
                <td className="px-2 md:px-4 py-1 border-b border-gray-200">
                    {product?.discount_price ?? product?.price} {currency}
                </td>
                <td className="px-2 md:px-4 py-1 border-b border-gray-200">
                    <div className='flex gap-3 items-center justify-center'>
                        <Link
                            to={`/products/${product?.id}/edit`}
                            className="inline-flex items-center justify-center whitespace-nowrap rounded-md text-sm font-medium ring-offset-background transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 border border-input bg-background hover:bg-accent hover:text-accent-foreground h-10 px-2 md:px-4 py-2"
                        >
                            تعديل المنتج
                        </Link>

                        {
                            loading ?
                                <div className="w-5 h-5 border-2 border-red-500 border-t-transparent rounded-full animate-spin"></div>
                                :
                                <Trash
                                    onClick={deleteProduct}
                                    className='text-red-500 cursor-pointer'
                                />
                        }

                    </div>
                </td>
            </tr>
        </>
    );
};

export default ProductItem