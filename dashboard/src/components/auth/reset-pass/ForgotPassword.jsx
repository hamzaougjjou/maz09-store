import React, { useRef, useState } from 'react'
import { Link, Navigate, useNavigate } from 'react-router-dom'
import Header from '../Header';
import logo from "./../../../assets/logo.png"
import axios from "axios";
import Loading from '../../Loading';

function Login() {

    const [loading, setLoading] = useState(false);
    const emailInpt = useRef();
    const navigate = useNavigate();

    const handleSubmit = (e)=>{
        e.preventDefault();
        navigate("/change-password")
    }
    return (
        <section className="bg-sky-50 h-screen">
            <Header path="/login" text="تسجيل الدخول" />
            <div className="flex flex-col items-center justify-center px-6 py-5 mx-auto m:h-sdcreen lg:py-0">
                <section className="fle mkx items-center mb-6 text-2xl font-semibold text-gray-900 dark:text-white">
                    <img className="h-20 my-4" src={logo} alt="magic store" />
                </section>
                <div className="w-full bg-white rounded-lg dark:border md:mt-0 sm:max-w-md xl:p-0 dark:bg-gray-800 dark:border-gray-700">
                    <div className="p-6 space-y-4 md:space-y-6 sm:p-8">
                        <h1 className="text-xl font-bold leading-tight tracking-tight text-gray-900 md:text-2xl dark:text-white">
                            استرجاع كلمة المرور
                        </h1>

                        <form className="space-y-4 md:space-y-6"
                            action="#"
                            onSubmit={ e=>handleSubmit(e)}
                            >
                            <div className='rtl'>
                                <label htmlFor="email" className="block mb-2 text-sm font-medium text-gray-900 dark:text-white">
                                    البريد الالكتروني
                                </label>
                                <input type="email"
                                    ref={emailInpt}
                                    name="email" id="email" className="bg-gray-50 border border-gray-300 text-gray-900 sm:text-sm rounded-lg focus:ring-primary-600 focus:border-primary-600 block w-full p-2.5 dark:bg-gray-700 dark:border-gray-600 dark:placeholder-gray-400 dark:text-white dark:focus:ring-blue-500 dark:focus:border-blue-500" placeholder="name@company.com" required="" />
                            </div>

                            {
                                loading ?
                                    <button type="button" className="w-full text-white   bg-[#0284c7] hover:bg-primary-700 
                                    focus:ring-4 focus:outline-none font-medium rounded-lg text-sm px-5 py-2.5 text-center
                                    opacity-40 cursor-not-allowed flex gap-2 justify-center items-center
                                    ">
                                        <span>
                                            متابعة
                                        </span>
                                        <Loading />
                                    </button>
                                    :

                                    <button type="submit" className="w-full text-white  bg-[#0284c7] hover:bg-primary-700 
                                    focus:ring-4 focus:outline-none focus:ring-primary-300 font-medium rounded-lg text-sm px-5 py-2.5 text-center
                                    ">متابعة

                                    </button>
                            }



                        </form>
                    </div>
                </div>
            </div>
        </section>
    )
}

export default Login