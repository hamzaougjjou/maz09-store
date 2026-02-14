import { combineReducers } from "redux";
import refreshLoginSlice from "./reducers/refreshLoginSlice";
import StoreSlice from "./reducers/StoreSlice";


const RootReducer = combineReducers({
    Auth : refreshLoginSlice,
    Store : StoreSlice
})


export default RootReducer;