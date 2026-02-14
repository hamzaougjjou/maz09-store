import React, { useEffect, useState } from 'react'
import { Menu, ChevronDown, ChevronUp, Home, ShoppingCart, Users, BarChart2, Settings, LayoutGrid, Logs, Folder, X, NotepadTextDashed, Mail, Archive } from 'lucide-react'
import { Link, Outlet, useParams } from 'react-router-dom';
import { useSelector } from 'react-redux';
import Logout from './auth/logout';

export default function Header() {
    const [isMenuOpen, setIsMenuOpen] = useState(false)

    const [isProductsOpen, setIsProductsOpen] = useState(false);
    const [isSettingsOpen, setIsSettingsOpen] = useState(false);
    const [isAdvancedSettingsOpen, setIsAdvancedSettingsOpen] = useState(false);
    const [isCategoriesOpen, setIsCategoriesOpen] = useState(false);
    const [isDesignOpen, setIsDesignOpen] = useState(false);

    const toggleMenu = () => setIsMenuOpen(!isMenuOpen)
    const toggleProducts = () => setIsProductsOpen(!isProductsOpen);
    const Auth = useSelector(state => state.Auth);
    const path = useParams()
    useEffect(() => {
        setIsMenuOpen(false);
    }, [path])

    return (
        <div className="flex min-h-screen font-sans" dir="rtl">
            {/* Aside Menu */}
            <aside className={`bg-blue-600 text-white w-64 flex-shrink-0 scrollbar-custom
            top-0 right-0 min-h-screen  z-50 !overflow-y-scroll h-screen fixed lg:sticky
            ${isMenuOpen ? '' : 'hidden'} lg:block`}>

                <div className="p-4 flex justify-between items-center">
                    <h1 className="text-2xl font-bold">لوحة التحكم</h1>
                    <button onClick={toggleMenu} className="lg:hidden block">
                        <X className='w-10 h-10 text-red-600' />
                    </button>
                </div>
                <nav className="mt-8">
                    <Link to="/" className="py-4 my-2 px-4 hover:bg-blue-700 flex items-center">
                        <Home className="h-5 w-5 ml-2" />
                        الرئيسية
                    </Link>

                    <div>
                        <button onClick={() => setIsCategoriesOpen(!isCategoriesOpen)} className="w-full
                        py-4 my-2                        
                        px-4 hover:bg-blue-700 flex items-center justify-between">
                            <span className="flex items-center">
                                <LayoutGrid className="h-5 w-5 ml-2" />
                                التصنيفات
                            </span>
                            {isCategoriesOpen ? <ChevronUp className="h-5 w-5" /> : <ChevronDown className="h-5 w-5" />}
                        </button>
                        {isCategoriesOpen && (
                            <div className="bg-blue-500 py-2">
                                <Link to="/categories" className="block py-2 px-8 hover:bg-blue-600">
                                    جميع التصنيفات
                                </Link>
                                <Link to="/categories/add" className="block py-2 px-8 hover:bg-blue-600">
                                    اضافة تصنيفات جديد
                                </Link>
                            </div>
                        )}
                    </div>
                    <div>
                        <button onClick={toggleProducts} className="w-full py-4 my-2 px-4 hover:bg-blue-700 flex items-center justify-between">
                            <span className="flex items-center">
                                <ShoppingCart className="h-5 w-5 ml-2" />
                                المنتجات
                            </span>
                            {isProductsOpen ? <ChevronUp className="h-5 w-5" /> : <ChevronDown className="h-5 w-5" />}
                        </button>
                        {isProductsOpen && (
                            <div className="bg-blue-500 py-2">
                                <Link to="/products" className="block py-2 px-8 hover:bg-blue-600">
                                    جميع المنتجات
                                </Link>
                                <Link to="/products/add" className="block py-2 px-8 hover:bg-blue-600">اضافة منتج جديد</Link>
                            </div>
                        )}
                    </div>

                    <Link to="/orders" className="py-4 my-2 px-4 hover:bg-blue-700 flex items-center">
                        <Logs className="h-5 w-5 ml-2" />
                        الطلبات
                    </Link>

                    <Link to="/analytics" className="py-4 my-2 px-4 hover:bg-blue-700 flex items-center">
                        <BarChart2 className="h-5 w-5 ml-2" />
                        التقارير
                    </Link>

                    <Link to="/media" className="py-4 my-2 px-4 hover:bg-blue-700 flex items-center">
                        <Folder className="h-5 w-5 ml-2" />
                        الملفات
                    </Link>



                    <Link to="/customers" className="py-4 my-2 px-4 hover:bg-blue-700 flex items-center">
                        <Users className="h-5 w-5 ml-2" />
                        العملاء
                    </Link>

                    {/* <Link to="/inbox" className="py-4 my-2 px-4 hover:bg-blue-700 flex items-center">
                        <MessageCircleMore className="h-5 w-5 ml-2" />
                        الرسائل
                    </Link> */}


                    <Link to="/pages" className="py-4 my-2 px-4 hover:bg-blue-700 flex items-center">
                        <NotepadTextDashed className="h-5 w-5 ml-2" />
                        الصفحات
                    </Link>

                    <Link to="/news-letters" className="py-4 my-2 px-4 hover:bg-blue-700 flex items-center">
                        <Mail className="h-5 w-5 ml-2" />
                        النشرة الإخبارية
                    </Link>

                    <div>
                        <button onClick={() => setIsSettingsOpen(!isSettingsOpen)} className="w-full
                        py-4 my-2
                        px-4 hover:bg-blue-700 flex items-center justify-between">
                            <span className="flex items-center">
                                <Settings className="h-5 w-5 ml-2" />
                                الإعدادات
                            </span>
                            {isSettingsOpen ? <ChevronUp className="h-5 w-5" /> : <ChevronDown className="h-5 w-5" />}
                        </button>
                        {isSettingsOpen && (
                            <div className="bg-blue-500 py-2">
                                <Link to="/settings/general" className="block py-2 px-8 hover:bg-blue-600">
                                    اعدادات المتجر
                                </Link>
                                <Link to="/profile" className="block py-2 px-8 hover:bg-blue-600">
                                    الملف الشخصي
                                </Link>
                                <Link to="/shipping" className="block py-2 px-8 hover:bg-blue-600">
                                    التوصيل
                                </Link>
                                <Link to="/faqs" className="block py-2 px-8 hover:bg-blue-600">
                                    FAQs
                                </Link>
                            </div>
                        )}
                    </div>

                    <div>
                        <button onClick={() => setIsDesignOpen(!isDesignOpen)} className="w-full
                        py-4 my-2                        
                        px-4 hover:bg-blue-700 flex items-center justify-between">
                            <span className="flex items-center">
                                <LayoutGrid className="h-5 w-5 ml-2" />
                                المظهر
                            </span>
                            {isDesignOpen ? <ChevronUp className="h-5 w-5" /> : <ChevronDown className="h-5 w-5" />}
                        </button>
                        {isDesignOpen && (
                            <div className="bg-blue-500 py-2">
                                <Link to="/design/sliders" className="block py-2 px-8 hover:bg-blue-600">
                                    Sliders
                                </Link>
                            </div>
                        )}
                    </div>

                    <div>
                        <button onClick={() => setIsAdvancedSettingsOpen(!isAdvancedSettingsOpen)} className="w-full
                        py-4 my-2
                        px-4 hover:bg-blue-700 flex items-center justify-between">
                            <span className="flex items-center">
                                <Settings className="h-5 w-5 ml-2" />
                                إعدادات متقدمة
                            </span>
                            {isAdvancedSettingsOpen ? <ChevronUp className="h-5 w-5" /> : <ChevronDown className="h-5 w-5" />}
                        </button>
                        {isAdvancedSettingsOpen && (
                            <div className="bg-blue-500 py-2">
                                <Link to="/advanced-settings/head-footer" className="block py-2 px-8 hover:bg-blue-600">
                                    اكواد
                                    head && footer
                                </Link>
                            </div>
                        )}
                    </div>
                      <Link to="/archive" className="py-4 my-2 px-4 hover:bg-blue-700 flex items-center">
                        <Archive className="h-5 w-5 ml-2" />
                         الارشيف
                    </Link>
                </nav>
            </aside>

            {/* Main Content */}
            <div className="bg-white flex-1 w-full">
                {/* Header */}
                <header className="shadow-sm p-4 bg-blue-100 lg:static sticky top-0 z-40">
                    <div className="flex items-center justify-between">
                        <div className="flex items-center">
                            <button onClick={toggleMenu} className="lg:hidden ml-2 !overflow-hidden">
                                <Menu className="h-10 w-10" />
                            </button>
                            <h2 className="text-sm md:text-xl font-semibold">مرحبًا،

                                {
                                    Auth?.user.name
                                }

                            </h2>
                        </div>
                        <Logout />
                    </div>
                </header>
                <div>
                    {/* Dashboard Content */}
                    <Outlet />
                </div>
            </div>
        </div>
    )
}