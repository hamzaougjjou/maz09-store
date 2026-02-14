import React, { useState } from "react";
import axios from "axios";
import { order_statuses } from "../../utils/Vars";
import { useSelector } from "react-redux";

const OrderStatusChanger = ({ order_id, setOrderStatus }) => {
    const [status, setStatus] = useState("");
    const [loading, setLoading] = useState(false);
    const [error, setError] = useState("");
    const [success, setSuccess] = useState("");
    const Auth = useSelector(state => state.Auth);

    const handleSubmit = async () => {
        if (!status) {
            setError("الرجاء اختيار حالة الطلب");
            return;
        }

        setLoading(true);
        setError("");
        setSuccess("");

        try {
            const response = await axios.put(
                `${import.meta.env.VITE_API_URL}/orders/${order_id}/status`,
                { status },
                {
                    headers: {
                        Authorization: `Bearer ${Auth.token}`,
                        "Content-Type": "application/json",
                    },
                }
            );
            setSuccess("تم تحديث حالة الطلب بنجاح");
            setOrderStatus(response.data.order.order_status);
        } catch (err) {
            console.error(err);
            setError("حدث خطأ أثناء تحديث حالة الطلب");
        } finally {
            setLoading(false);
        }
    };

    return (
        <div className="p-4 bg-white rounded shadow-md min-w-md max-w-lg w-full">
            <h3 className="text-lg font-bold mb-2">تغيير حالة الطلب</h3>
            {error && <p className="text-red-500 mb-2">{error}</p>}
            {success && <p className="text-green-500 mb-2">{success}</p>}
            <div className="mb-4">
                <select
                    className="border border-gray-300 rounded p-2 w-full"
                    value={status}
                    onChange={(e) => setStatus(e.target.value)}
                    disabled={loading}
                >
                    <option value="">اختر الحالة</option>

                    {Object.entries(order_statuses).map(([key, value]) => (
                        <option key={key} value={key}>
                            {value.label}
                        </option>
                    ))}
                </select>
            </div>
            <button
                onClick={handleSubmit}
                className="bg-blue-500 text-white px-4 py-2 rounded hover:bg-blue-600"
                disabled={loading}
            >
                {loading ? "جاري التحديث..." : "تحديث الحالة"}
            </button>
        </div>
    );
};

export default OrderStatusChanger;
