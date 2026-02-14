import React, { useState } from 'react';
import axios from "axios";
import Loading from '../Loading';
import { useSelector } from 'react-redux';


function Logout() {

    const [showLogOutPopUp, setShowLogOutPopUp] = useState(false);
    const [loading, setLoading] = useState(false);
    const { token } = useSelector(state => state.Auth); // Retrieve token from storage

    const logOut = async () => {
        setLoading(true);
        await axios
            .post(`${import.meta.env.VITE_API_URL}/logout`, {},
                { headers: { Authorization: `Bearer ${token}` } }
            )
            .then((response) => {
                if (response.data.success) {
                    localStorage.removeItem('authInfo');
                    localStorage.removeItem('user');
                    localStorage.removeItem('auth');
                    window.location.href = "/login";
                }
            })
            .catch((error) => {
                alert("Something went wrong");
            })
            .finally(() => {
                setLoading(false);
            });
    }


    return (
        <>
            <button
                onClick={() => setShowLogOutPopUp(true)}
                className="bg-blue-500 hover:bg-blue-600 text-white px-4 py-1
                    text-sm
                    rounded">
                تسجيل الخروج
            </button>

            {/* // <!-- Main modal --> */}
            {
                showLogOutPopUp &&
                <div id="deleteModal" tabindex="-1"
                    aria-hidden="true"
                    className="flex bg-black/60
                overflow-y-auto overflow-x-hidden w-screen h-screen
                fixed top-0 right-0 left-0 !justify-center 
                !items-center md:inset-0 z-50">
                    <div
                        className="relative p-4 w-full max-w-md h-full md:h-auto">
                        {/* <!-- Modal content --> */}
                        <div
                            className="relative p-4 text-center bg-white rounded-lg shadow dark:bg-gray-800 sm:p-5">
                            <button type="button"
                                onClick={() => setShowLogOutPopUp(false)}
                                className="text-gray-400 absolute top-2.5 right-2.5 bg-transparent hover:bg-gray-200 hover:text-gray-900 rounded-lg text-sm p-1.5 ml-auto inline-flex items-center dark:hover:bg-gray-600 dark:hover:text-white" data-modal-toggle="deleteModal">
                                <svg aria-hidden="true"
                                    className="w-5 h-5" fill="currentColor" viewBox="0 0 20 20"
                                    xmlns="http://www.w3.org/2000/svg"><path
                                        fill-rule="evenodd" d="M4.293 4.293a1 1 0 011.414 0L10 8.586l4.293-4.293a1 1 0 111.414 1.414L11.414 10l4.293 4.293a1 1 0 01-1.414 1.414L10 11.414l-4.293 4.293a1 1 0 01-1.414-1.414L8.586 10 4.293 5.707a1 1 0 010-1.414z" clip-rule="evenodd"></path></svg>
                                <span
                                    className="sr-only">Close</span>
                            </button>
                            <svg
                                className="text-gray-400 dark:text-gray-500 w-11 h-11 mb-3.5 mx-auto"
                                fill="currentColor" viewBox="0 0 20 20" xmlns="http://www.w3.org/2000/svg">
                                <path fill-rule="evenodd" d="M9 2a1 1 0 00-.894.553L7.382 4H4a1 1 0 000 2v10a2 2 0 
                            002 2h8a2 2 0 002-2V6a1 1 0 100-2h-3.382l-.724-1.447A1 1 0 0011 2H9zM7 8a1 1 0 012 
                            0v6a1 1 0 11-2 0V8zm5-1a1 1 0 00-1 1v6a1 1 0 102 0V8a1 1 0 00-1-1z"
                                    clipRule="evenodd"></path></svg>
                            <p
                                className="mb-4 text-gray-500 dark:text-gray-300">
                                هل أنت متأكد أنك تريد  تسجيل الخروج؟
                            </p>
                            <div
                                className="flex justify-evenly items-center w-full">
                                <button
                                    onClick={() => setShowLogOutPopUp(false)}
                                    type="button"
                                    className="py-2 px-3 text-sm font-medium
                                text-gray-500 bg-white rounded-lg border 
                                border-gray-200 hover:bg-gray-100 focus:outline-none 
                                hover:text-gray-900 focus:z-10 dark:bg-gray-700
                                ">
                                    لا , تراجع
                                </button>

                                <button type={loading ? "button" : "submit"}
                                    onClick={() => logOut()}
                                    className={`${loading ? 'bg-opacity-50 cursor-not-allowed' : 'hover:bg-red-700 bg-opacity-100 cursor-pointer'} py-2 px-3 text-sm font-medium text-center 
                                            text-white bg-red-600 rounded-lg  focus:outline-none dark:bg-red-500 dark:hover:bg-red-600
                                            flex justify-center items-center gap-2`}>
                                    {
                                        loading ?
                                            <Loading width={4} height={4} />
                                            :
                                            <span></span>
                                    }
                                    <span>
                                        نعم , تسجيل الخروج
                                    </span>
                                </button>
                            </div>
                        </div>
                    </div>
                </div>
            }
        </>
    );
}

export default Logout;