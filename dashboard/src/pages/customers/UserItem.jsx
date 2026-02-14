import React, { useState } from 'react'
import axios from 'axios';
import { useSelector } from 'react-redux';
import { Loader2 } from 'lucide-react';


const UserItem = ({ user }) => {

    const [accountDisabled, setAccountDisbled] = useState(user?.disabled_at ? true : false);
    const [loading, setLoading] = useState(false);

    const Auth = useSelector(state => state.Auth);
    const enableDisbleUserAccount = async () => {

        setLoading(true);

        await axios({
            url: import.meta.env.VITE_API_URL + "/user/toggle-status/" + user?.id,
            method: "PUT",

            headers: {
                Authorization: "Bearer " + Auth.token, // Pass token here
                "Content-Type": "application/json"
            },
            data: null // Send form data in request body

        }).then(res => {
            setAccountDisbled(!accountDisabled);
        })
            .catch(err => {


            })
            .finally(() => {
                setLoading(false);
            });
    };

    return (
        <div className="rounded-lg border bg-white text-card-foreground shadow-sm pt-2 pb-4">
            <div className="flex items-center justify-between mb-2" >


                <div className="flex align-center gap-2 mt-4">
                    <img
                        src={user?.profile}
                        alt={user?.name}
                        width="40"
                        height="40"
                        className='w-12 h-12 bg-gray-200 object-cover rounded-full'
                    />

                    <h3 className="text-lg font-semibold">
                        {
                            user?.name
                        }
                    </h3>

                </div>

                <div
                    className="inline-flex w-fit items-center whitespace-nowrap
            rounded-full border px-2.5 py-0.5 text-xs font-semibold 
            transition-colors focus:outline-none focus:ring-2 focus:ring-ring
            focus:ring-offset-2 border-transparent text-primary-foreground"
                >

                    {
                        accountDisabled ?
                            "مفعل"
                            :
                            "غير مفعل"
                    }
                </div>
            </div>

            {
                user?.email_verified_at
                    ?
                    <div className="flex items-center px-2">
                        <span className="text-green-500">
                            <svg xmlns="http://www.w3.org/2000/svg" className="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                            </svg>
                        </span>
                        <span className="ml-2 text-sm font-medium text-gray-700">البريد الإلكتروني مُفعل</span>
                    </div>
                    :
                    <div className="flex items-center px-2">
                        <span className="text-red-500">
                            <svg xmlns="http://www.w3.org/2000/svg" className="h-6 w-6" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth="2" d="M10 14l2-2m0 0l2-2m-2 2l-2-2m2 2l2 2m7-2a9 9 0 11-18 0 9 9 0 0118 0z" />
                            </svg>
                        </span>
                        <span className="ml-2 text-sm font-medium text-gray-700">البريد الإلكتروني غير مُفعل</span>
                    </div>
            }


            <div className="flex align-center justify-between gap-2 mt-4 px-2">
                <p className="text-sm text-gray-600">
                    {
                        " " + user?.joined_at
                    }
                </p>


                {
                    accountDisabled ?
                        <button
                            onClick={enableDisbleUserAccount}
                            className='bg-green-500 flex items-center gap-1
                                          text-white px-2 py-1
                                          rounded 
                                          '>
                            تفعيل الحساب
                            {
                                loading && <Loader2 className="w-6 h-6 text-blue-500 animate-spin" />
                            }
                        </button>
                        :
                        <button
                            onClick={enableDisbleUserAccount}
                            className='bg-yellow-500 flex items-center gap-1
                              text-white px-2 py-1
                              rounded 
                              '>
                            تعطيل الحساب
                            {
                                loading && <Loader2 className="w-6 h-6 text-blue-500 animate-spin" />
                            }
                        </button>
                }


            </div>
        </div>
    )
}
export default UserItem