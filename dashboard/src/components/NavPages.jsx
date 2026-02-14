import React from 'react';

import { Routes, Route } from "react-router-dom";
import Login from './auth/login/Login';
import Error404 from './Errors/Error404';
import Main from '../Main';
import Home from '../pages/home/Home';
import Analytics from '../pages/analytics/Analytics';
import General from '../pages/settings/General';
import Profile from '../pages/profile/Profile';
import Payments from '../pages/payments/Payments';
import Inbox from '../pages/messages/Inbox';
import Customers from '../pages/customers/Customers';
import Products from '../pages/products/Products';
import AddProduct from '../pages/products/add/AddProduct';
import EditProduct from '../pages/products/edit/EditProduct';
import OrdersDeails from '../pages/ordersDetails/OrdersDetails';
import Categories from '../pages/categories/Categories';
import AddCategory from '../pages/categories/add/AddCategory';
import EditCategory from '../pages/categories/edit/EditCategory';
import ChangePassword from './auth/reset-pass/ChangePassword';
import ForgotPassword from './auth/reset-pass/ForgotPassword';
import InsertResetCode from './auth/reset-pass/InsertResetCode';
import Orders from '../pages/orders/Orders';
import MediaLibrary from '../pages/mediaLibrary/MediaLibrary';
import Sliders from '../pages/design/slider/Sliders';
import Shipping from '../pages/shipping/Shipping';
import HeadFooterManager from '../pages/advancedSettings/HeadFooterManager';
import Pages from '../pages/pages/Pages';
import Faqs from '../pages/faqs/Faqs';
import AddFaq from '../pages/faqs/AddFaq';
import Newsletters from '../pages/newsLeters/NewsLetters';
import AddPage from '../pages/pages/AddPage';
import Archive from '../pages/archive/Archive';
import DeletedProducts from '../pages/archive/products/DeletedProducts';
import DeletedPages from '../pages/archive/pages/DeletedPages';
import DeletedCategories from '../pages/archive/categories/DeletedCategories';
import DeletedOrders from '../pages/archive/orders/DeletedOrders';





function NavPages() {



    return (

        <Routes>


            <Route path="/" element={<Main />}>
                <Route path="/*" element={<Error404 />} />
                <Route path="/" element={<Home />}></Route>
                <Route path="/analytics" element={<Analytics />}></Route>
                <Route path="/settings/general" element={<General />}></Route>
                <Route path="/profile" element={<Profile />}></Route>
                <Route path="/payments" element={<Payments />}></Route>
                <Route path="/inbox" element={<Inbox />}></Route>
                <Route path="/inbox/:id" element={<Inbox />}></Route>
                <Route path="/products" element={<Products />}></Route>
                <Route path="/products/add" element={<AddProduct />}></Route>
                <Route path="/products/:id/edit" element={<EditProduct />}></Route>
                <Route path="/customers" element={<Customers />}></Route>
                <Route path="/orders" element={<Orders />}></Route>
                <Route path="/orders/:id/details" element={<OrdersDeails />}></Route>
                <Route path="/categories" element={<Categories />}></Route>
                <Route path="/categories/add" element={<AddCategory />}></Route>
                <Route path="/categories/:id/edit" element={<EditCategory />}></Route>
                <Route path="/media" element={<MediaLibrary />}></Route>
                <Route path="/design/sliders" element={<Sliders />}></Route>

                <Route path="/pages" element={<Pages />}></Route>
                <Route path="/pages/add" element={<AddPage />}></Route>
                <Route path="/pages/:id/edit" element={<AddPage />}></Route>

                <Route path="/shipping" element={<Shipping />}></Route>
                <Route path="/advanced-settings/head-footer" element={<HeadFooterManager />}></Route>
                <Route path="/faqs" element={<Faqs />}></Route>
                <Route path="/faqs/add" element={<AddFaq />}></Route>
                <Route path="/faqs/:id/edit" element={<AddFaq />}></Route>
                <Route path="/news-letters" element={<Newsletters />}></Route>

                <Route exact path="/archive" element={<Archive />} />
                <Route exact path="/archive/deleted-pages" element={<DeletedPages />} />
                <Route exact path="/archive/deleted-products" element={<DeletedProducts />} />
                <Route exact path="/archive/deleted-categories" element={<DeletedCategories />} />
                <Route exact path="/archive/deleted-orders" element={<DeletedOrders />} />


            </Route>

            <Route exact path="/login" element={<Login />} />
            <Route exact path="/password/forget" element={<ForgotPassword />} />
            <Route exact path="/reset-password" element={<ChangePassword />} />
            <Route exact path="/change-password" element={<InsertResetCode />} />

        </Routes>
    )
}

export default NavPages