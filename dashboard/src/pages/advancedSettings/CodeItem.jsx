import { Edit, Eye, Trash } from 'lucide-react';
import React, { useState } from 'react'
import { useSelector } from 'react-redux';
import TextTruncator from '../../utils/TextTruncator';
import axios from 'axios';
import Loading from '../../components/Loading';
import PopupMessage from './PopupMessage';

function CodeItem({ code, setCodes }) {
    const { token } = useSelector((state) => state.Auth);
    const [deleteLoading, setDeleteLoading] = useState(false);
    const [showPopup, setShowPopup] = useState(false);


    const handleDelete = async (id) => {
        let confirmDelete = confirm("هل متأكد من رغبتك في حدف الرمز ؟")
        if (!confirmDelete) {
            return false;
        }
        setDeleteLoading(true);
        try {
            await axios.delete(`${import.meta.env.VITE_API_URL}/settings/${id}`, {
                headers: {
                    Authorization: `Bearer ${token}`,
                },
            });
            //remove deleted item from array by id
            setCodes(prevState => prevState.filter(code => code.id !== id));
        } catch (error) {
            alert("خطأ في حذف الكود");
        } finally {
            setDeleteLoading(false);
        }
    };

    const handleSubmit = async (e) => {
        e.preventDefault();
        // try {
        //     if (editingId) {
        //         await axios.put(`${import.meta.env.VITE_API_URL}/settings/${editingId}`, { code, location }, {
        //             headers: {
        //                 Authorization: `Bearer ${token}`,
        //             },
        //         });
        //     } else {
        //         await axios.post(`${import.meta.env.VITE_API_URL}/settings`, { code, location }, {
        //             headers: {
        //                 Authorization: `Bearer ${token}`,
        //             },
        //         });
        //     }
        //     setCode("");
        //     setLocation("head");
        //     setEditingId(null);
        // } catch (error) {
        //     console.error("خطأ في حفظ الكود", error);
        // }
    };

    return (
        <>
            {showPopup && <PopupMessage message={code.code} onClose={() => setShowPopup(false)} />}

            <li className="border bg-gray-100 p-2 mb-2 flex gap-1" >
                <p className='w-14'><strong>{code.location}</strong></p>
                <section className="w-full text-start border-x-4 border-green-300 px-2 flex-1">
                    <TextTruncator text={code.code} len={200} />
                </section>

                <div className='flex gap-1 flex-0'>
                    <button className="text-white px-2 py-1 rounded mr-2">
                        <Eye
                            onClick={() => setShowPopup(true)}
                            className='text-green-600 hover:text-green-400 bg-gray-200 rounded-md' />
                    </button>
                    <button onClick={() => handleDelete(code.id)} className="text-white px-2 py-1 rounded">
                        {
                            deleteLoading
                                ?
                                <Loading width={6} height={6} />
                                :
                                <Trash className='text-red-600 hover:text-red-400 bg-gray-200 rounded-md' />
                        }
                    </button>
                </div>
            </li>
        </>
    )
}

export default CodeItem