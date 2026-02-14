import { Trash } from 'lucide-react';
import React, { useState } from 'react'
import { useSelector } from 'react-redux';
import ErrorPopup from '../../components/Errors/ErrorPopup';
import axios from 'axios';

function DeleteOrder({ setOrders , id }) {
    const { token } = useSelector(state => state.Auth);
    const [errorMessage, setErrorMessage] = useState(null);
    const [loading, setLoading] = useState(false);

    const deleteOrderFunc = async () => {
        let confirmDelete = confirm("هل تريد بالفعل حدف الطلب ؟")
        if (confirmDelete) {
            // =================================================

            setLoading(true);
            await axios.delete(`${import.meta.env.VITE_API_URL}/orders/${id}`, {
                headers: {
                    Authorization: `Bearer ${token}`,
                },
            }).then(res => {
                setOrders(prevOrders => prevOrders.filter(p => p.id !== id));
                setErrorMessage('تم حدف الطلب');
                setLoading(false);
            }).catch(error => {
                setLoading(false);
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

            {
                loading ?
                    <div className="w-5 h-5 border-2 border-red-500 border-t-transparent rounded-full animate-spin"></div>
                    :
                    <Trash
                        onClick={deleteOrderFunc}
                        className='text-red-500 cursor-pointer'
                    />
            }
        </>
    )
}

export default DeleteOrder