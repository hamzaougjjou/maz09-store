import { createSlice } from "@reduxjs/toolkit";
import useAxiosFetch from "../../../utils/useFetch";
import axios from "axios";

const initialState = {
    loading: false,
    error: false,
    store: null, // To store fetched store information
};

const StoreSlice = createSlice({
    name: "StoreSlice",
    initialState,
    reducers: {
        fetchStoreStart(state) {
            state.loading = true;
            state.error = false;
        },
        fetchStoreSuccess(state, action) {
            state.loading = false;
            state.store = action.payload;
        },
        fetchStoreFailure(state) {
            state.loading = false;
            state.error = true;
        },
    },
});

export const { fetchStoreStart, fetchStoreSuccess, fetchStoreFailure } = StoreSlice.actions;

export default StoreSlice.reducer;

// Thunk function to fetch store data using Axios
export const fetchStoreData = () => async (dispatch) => {
    dispatch(fetchStoreStart());
    try {
        const response = await axios.get(import.meta.env.VITE_API_URL + "/store");
        dispatch(fetchStoreSuccess(response.data));
    } catch (error) {
        console.error("Failed to fetch store data:", error);
        dispatch(fetchStoreFailure());
    }
};