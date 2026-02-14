import { configureStore } from "@reduxjs/toolkit";
import refreshLoginSlice from "./reducers/refreshLoginSlice";
import StoreSlice from "./reducers/StoreSlice";



let store = configureStore( {
    reducer:{
        Auth : refreshLoginSlice,
        Store : StoreSlice,
    }
} );

export default store;