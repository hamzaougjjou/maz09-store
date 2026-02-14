import { useState, useEffect } from "react";
import axios from "axios";
import { useDispatch , useSelector  } from "react-redux";
import { fetchStoreData } from "../../components/redux/reducers/StoreSlice";

function Shipping() {
    const [loading, setLoading] = useState(false);
    const [message, setMessage] = useState("");

    const { token } = useSelector(state => state.Auth);
    const { store } = useSelector(state => state.Store);
    const [shipping, setShipping] = useState({ ...store.shipping });
    const [success, setSuccess] = useState(false);
    const dispatch = useDispatch();

    const handleChange = (e) => {
        setShipping({ ...shipping, [e.target.name]: e.target.value });
    };

    const handleSubmit = async (e) => {
        e.preventDefault();
        setLoading(true);
        try {
            await axios.post(
                import.meta.env.VITE_API_URL + "/shipping",
                shipping,
                { headers: { Authorization: `Bearer ${token}` } }
            );
            setMessage("تم تحديث إعدادات الشحن بنجاح!");
            setSuccess(true);
        } catch (error) {
            setMessage("حدث خطأ أثناء تحديث إعدادات الشحن.");
        } finally {
            setLoading(false);
        }
    };

    useEffect(() => {
        if (success === true)
            dispatch(fetchStoreData()); // Fetch store data on the first launch
    }, [success]);

    return (
        <div className="w-full mx-auto p-6 bg-white rounded-lg">
            <h2 className="text-xl font-semibold mb-4">إعدادات الشحن</h2>

            {(message && !success ) && <p className="text-red-600 text-center font-semibold">{message}</p>}
            {(message && success ) && <p className="text-green-600 text-center font-semibold">{message}</p>}

            <form onSubmit={handleSubmit}
                className="md:grid grid-cols-2 items-center gap-4
            
            ">
                <div className="my-4">
                    <label className="block text-sm font-medium">سعر الشحن</label>
                    <input
                        type="number"
                        name="price"
                        value={shipping?.price}
                        onChange={handleChange}
                        className="mt-1 p-2 w-full border outline-none rounded focus:ring-1 ring-green-400"
                        required
                    />
                </div>

                <div className="my-4">
                    <label className="block text-sm font-medium">عدد أيام التوصيل المتوقعة</label>
                    <input
                        type="number"
                        name="estimated_delivery_days"
                        value={shipping?.estimated_delivery_days}
                        onChange={handleChange}
                        className="mt-1 p-2 w-full border outline-none rounded focus:ring-1 ring-green-400"
                        placeholder="عدم التحديد ..."
                    />
                </div>

                <button
                    type="submit"
                    className="bg-blue-600 text-white px-4 py-2 rounded w-fit"
                    disabled={loading}
                >
                    {loading ? "جاري الحفظ..." : "حفظ الإعدادات"}
                </button>
            </form>
        </div>
    );
}


export default Shipping;