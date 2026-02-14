import React, { useEffect, useState } from "react";
import axios from "axios";
import useAxiosFetch from "../../utils/useFetch";
import { useSelector } from "react-redux";
import CodeItem from "./CodeItem";
import Loading from "../../components/Loading";

const HeadFooterManager = () => {
    const [codes, setCodes] = useState([]);
    const [code, setCode] = useState("");
    const [location, setLocation] = useState("head");
    const { token } = useSelector((state) => state.Auth);
    const { loading, data, error } = useAxiosFetch('/settings')
    const [addLoading, setAddLoading] = useState(false);

    useEffect(() => {
        if (!loading && !error)
            setCodes([...data.settings])
    }, [data]);

    const handleSubmit = async (e) => {
        e.preventDefault();
        setAddLoading(true);
        await axios.post(`${import.meta.env.VITE_API_URL}/settings`, { code, location }, {
            headers: {
                Authorization: `Bearer ${token}`,
            },
        })
            .then(res => {
                setCodes([res.data.settings, ...codes]);
                setCode("");
                setLocation("head");
            }).catch(err => {
                alert('حدث خطأ حاول مجددا')
            }).finally(() => {
                setAddLoading(false);
            })
    };



    return (
        <div className="container mx-auto p-4">
            <h2 className="text-xl font-bold mb-4">إدارة أكواد الهيدر والفوتر</h2>
            <form onSubmit={handleSubmit} className="mb-4">
                <label className="block mb-2">الكود:</label>
                <textarea
                dir='ltr'
                    className="border outline-none p-2 w-full mb-2"
                    value={code}
                    onChange={(e) => setCode(e.target.value)}
                    rows="4"
                    required
                ></textarea>

                <label className="block mb-2">
                    الكود موقع :
                </label>
                <select
                    className="border outline-none p-2 w-full mb-2 max-w-lg"
                    value={location}
                    onChange={(e) => setLocation(e.target.value)}
                >
                    <option value="head">Head</option>
                    <option value="footer">Footer</option>
                </select>
                <br />
                <button
                    type={addLoading ? 'button' : 'submit'}
                    className="bg-blue-500 text-white px-4 py-2 rounded
                    flex justify-center items-center min-w-[200px] gap-1
                    ">
                    {
                        addLoading ? <Loading width={4} height={4} /> : <p className="w-4 h-4"></p>
                    }
                    <span>
                        إضافة الكود
                    </span>
                </button>
            </form>

            <h3 className="text-lg font-semibold mb-2">الأكواد المضافة</h3>
            <ul>
                {
                    loading ?
                        <div className="flex justify-center items-center">
                            <Loading />
                        </div>
                        :
                        codes.map((setting) => (
                            <CodeItem key={setting.id}
                                setCodes={setCodes}
                                code={setting} />
                        ))
                }
            </ul>
        </div>
    );
};

export default HeadFooterManager;

