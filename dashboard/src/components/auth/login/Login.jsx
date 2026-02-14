import React, { useRef, useState } from 'react'
import { Link } from 'react-router-dom'
import Loading from '../../Loading';
import Header from '../Header';
import logo from "./../../../assets/logo.png"
import { Eye, EyeClosed } from 'lucide-react';



function Login() {

    const emailInpt = useRef();
    const passwordInpt = useRef();

    const [loginError, setLoginError] = useState('');
    const [passwordType, setPasswordType] = useState('password');
    const [loading, setLoading] = useState(false);



    const [email, setEmail] = useState("");
    const [password, setPassword] = useState("");



    const handeLogin = async (e) => {
        e.preventDefault();
        setLoginError('');

        const body = {
            "email": email,
            "password": password
        };

        if (!/^\w+([\.-]?\w+)*@\w+([\.-]?\w+)*(\.\w{2,3})+$/.test(email)) {
            setLoginError('البريد الالكتروني غير صحبح');
            emailInpt.current.focus();
            return 0;
        }
        if (password.length < 6) {
            setLoginError('كلمة المرور غير صالحة');
            passwordInpt.current.focus();
            return 0;
        }
        setLoading(true);
        await fetch(`${import.meta.env.VITE_API_URL}/login`,
            {
                method: 'POST',
                body: JSON.stringify(body),
                headers: {
                    'Content-type': 'application/json; charset=UTF-8'
                }
            }
        )
            .then(res => res.json())
            .then(data => {


                setLoading(false);
                if (data.success === true) {
                    localStorage.setItem('authInfo', JSON.stringify(body));
                    localStorage.setItem('auth', JSON.stringify(data.auth));
                    localStorage.setItem('user', JSON.stringify(data.user));
                    window.location.href = "/";
                    return 0;
                }
                // if (data.code === 0) {
                setLoginError('كلمة المرور او البريد الالكتروني غير صحيح');
                // }
            }
            ).catch(errors => {
                setLoginError('حدث خطأ حاول مرة اخرى');
                setLoading(false);
            }).finally(() => {
            })

    }

    return (
        <section className="bg-sky-50 h-screen">
            <Header path="/register" text="" />
            <div className="flex flex-col items-center justify-center px-6 py-5 mx-auto m:h-sdcreen lg:py-0">
                <section className="flex items-center mb-6 text-2xl font-semibold text-gray-900 dark:text-white">
                    <img className="h-20 my-4" src={logo} alt="Magic store" />
                </section>
                <div className="w-full bg-white rounded-lg dark:border md:mt-0 sm:max-w-md xl:p-0 dark:bg-gray-800 dark:border-gray-700">
                    <div className="p-6 space-y-4 md:space-y-6 sm:p-8">
                        <h1 className="text-xl rtl font-bold leading-tight tracking-tight text-gray-900 md:text-2xl dark:text-white">
                            تسجيل الدخول الى لوحة التحكم
                        </h1>

                        <form className="space-y-4 md:space-y-6 rtl"
                            onSubmit={e => handeLogin(e)}
                            action="#">
                            <span className='p-1 text-center text-red-600 font-bold block text-sm'>
                                {loginError}
                            </span>

                            <div>
                                <label htmlFor="email" className="block rtl mb-2 text-sm font-medium text-gray-900 dark:text-white">
                                    البريد الالكتروني
                                </label>
                                <input type="email"
                                    ref={emailInpt}
                                    onChange={e => setEmail(e.target.value)}
                                    dir='ltr' name="email" id="email"
                                    className="bg-gray-50 border border-gray-300 text-gray-900 sm:text-sm rounded-lg focus:ring-primary-600 focus:border-primary-600 block w-full p-2.5 dark:bg-gray-700 dark:border-gray-600 dark:placeholder-gray-400 dark:text-white dark:focus:ring-blue-500 dark:focus:border-blue-500" placeholder="name@company.com" required="" />
                            </div>
                            <div>
                                <label htmlFor="password" className="block mb-2 text-sm font-medium text-gray-900 dark:text-white">
                                    كلمة المرور
                                </label>
                                <div className='relative'>
                                    {
                                        passwordType === 'password' ?
                                            <EyeClosed 
                                            onClick={()=>setPasswordType("text")}
                                            className='absolute cursor-pointer top-[10px] right-2' />
                                            :
                                            <Eye 
                                            onClick={()=>setPasswordType("password")}
                                            className='absolute cursor-pointer top-[10px] right-2' />
                                    }
                                    <input type={passwordType} name="password"
                                        ref={passwordInpt}
                                        onChange={e => setPassword(e.target.value)}
                                        id="password" placeholder="••••••••"
                                        dir='ltr'
                                        className="bg-gray-50 border border-gray-300 text-gray-900 sm:text-sm rounded-lg
                                    focus:ring-primary-600 focus:border-primary-600 block w-full p-2.5 dark:bg-gray-700 dark:border-gray-600
                                    dark:placeholder-gray-400 dark:text-white dark:focus:ring-blue-500 dark:focus:border-blue-500"
                                        required="" />
                                </div>
                            </div>
                            <div className="flex items-center justify-between">

                                <Link to="/password/forget" className="text-sm font-medium text-primary-600 hover:underline dark:text-primary-500">
                                    نسيت كلمة المرور ؟
                                </Link>
                            </div>

                            {
                                loading ?
                                    <button type="button" className="w-full text-white   bg-[#0284c7] hover:bg-primary-700 
                                    focus:outline-none font-medium rounded-lg text-sm px-5 py-2.5 text-center
                                    opacity-40 cursor-not-allowed flex gap-2 justify-center items-center
                                    ">
                                        <span>
                                            جاري تسجيل الدخول
                                        </span>
                                        <Loading width={4} height={4} />
                                    </button>
                                    :
                                    <button type="submit" className="w-full text-white  bg-[#0284c7] hover:bg-primary-700 
                                    focus:outline-none focus:ring-primary-300 font-medium rounded-lg text-sm px-5 py-2.5 text-center
                                    ">
                                        تسجيل الدخول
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