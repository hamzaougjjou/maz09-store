import { useState, useEffect } from "react"
import useAxiosFetch from "../../utils/useFetch"
import { Link } from "react-router-dom"
import { useSelector } from "react-redux";
import axios from "axios";
import Loading from "../../components/Loading";
import NoFaqs from "./NoFaqs";

export default function Faqs() {

    const { token } = useSelector(state => state.Auth);

    const [faqs, setFaqs] = useState([])
    const [deleteLoading, setDeleteLoading] = useState(false)
    const [isDialogOpen, setIsDialogOpen] = useState(false)
    const [newQuestion, setNewQuestion] = useState("")
    const [newAnswer, setNewAnswer] = useState("")
    const [isConfirmDialogOpen, setIsConfirmDialogOpen] = useState(false)
    const [faqToDelete, setFaqToDelete] = useState(null)


    const { loading, data, error } = useAxiosFetch('/faqs');


    useEffect(() => {
        if (!loading && !error)
            setFaqs(data);
    }, [loading])



    const handleDeleteFAQ = async () => {
        if (!faqToDelete) return

        setDeleteLoading(true);
        await axios.delete(import.meta.env.VITE_API_URL + `/faqs/${faqToDelete}`, {
            headers: {
                Authorization: "Bearer " + token
            }
        }).then(res => {
            setFaqs(prev => faqs.filter(item => item.id != faqToDelete));
            setFaqToDelete(null);
        }).catch(err => {
            alert(err);
        }).finally(() => {
            setDeleteLoading(false);
            setIsConfirmDialogOpen(false)
        })

    }




    return (
        <div className="container mx-auto p-1 md:p-4 rtl" dir="rtl">
            <h1 className="text-xl font-bold my-4 text-green-600">إدارة الأسئلة الشائعة</h1>

            <Link
                to='/faqs/add'
                onClick={() => setIsDialogOpen(true)}
                className="block w-fit bg-blue-500 hover:bg-blue-700 text-white  py-2 px-4 rounded mb-4 text-sm"
            >
                إضافة سؤال جديد
            </Link>
            {
                (loading && !error) &&
                <div className="flex min-h-60 w-full justify-center items-center">
                    <Loading color="green-600" />
                </div>
            }

            {faqs.length > 0 &&
                <div className="w-full  bg-white border  overflow-x-auto">
                    <table className="min-w-[600px] w-full  table-auto">
                        <thead>
                            <tr className="flex">
                                <th className="border-b px-4 py-2 text-right min-w-48">السؤال</th>
                                <th className="border-b px-4 py-2 text-right flex-1">الإجابة</th>
                                <th className="border-b px-4 py-2 text-center w-44">الإجراءات</th>
                            </tr>
                        </thead>
                        <tbody>
                            {faqs.map((faq) => (
                                <tr key={faq.id} className={"flex"}>
                                    <td className="border-b px-4 py-2 min-w-96">
                                        <span className="text-sm md:text-md lg:text-lg">
                                            {faq.question}
                                        </span>
                                    </td>
                                    <td className="border-b px-4 py-2 flex-1">
                                        <span className="text-sm md:text-md lg:text-lg" dangerouslySetInnerHTML={{ __html: faq.answer }} />
                                    </td>
                                    <td className="border-b px-4 py-2 flex gap-2 jusify-center items-center">
                                        <Link
                                            to={'/faqs/' + faq.id + '/edit'}
                                            className="h-fit inline-block bg-yellow-500 hover:bg-yellow-700 text-white font-bold py-1 px-2 rounded ml-2"
                                        >
                                            تعديل
                                        </Link>
                                        <button
                                            onClick={() => { setFaqToDelete(faq.id); setIsConfirmDialogOpen(true) }}
                                            className="h-fit bg-red-500 hover:bg-red-700 text-white font-bold py-1 px-2 rounded ml-2"
                                        >
                                            حذف
                                        </button>
                                    </td>
                                </tr>
                            ))}
                        </tbody>
                    </table>
                </div>
            }

            {(faqs.length === 0 && !loading) && <NoFaqs />}


            {isConfirmDialogOpen && (
                <div className="fixed inset-0 bg-black bg-opacity-50 flex justify-center items-center">
                    <div className="bg-white p-2 md:p-4 lg:p-6  rounded-lg max-w-96 w-full mx-4">
                        <h2 className="text-xl font-bold mb-4">هل أنت متأكد من حذف هذا السؤال؟</h2>
                        <p className="mb-4">
                            يمكن استعادة هذا السؤال في  اي وقت تريد
                        </p>
                        <div className="flex justify-end gap-4">
                            <button
                                onClick={() => setIsConfirmDialogOpen(false)}
                                className="bg-gray-300 hover:bg-gray-400 text-black font-bold py-2 px-4 rounded"
                            >
                                إلغاء
                            </button>
                            <button
                                onClick={!deleteLoading && handleDeleteFAQ}
                                className="bg-red-500 hover:bg-red-700 text-white font-bold py-2 px-4 rounded mr-2 flex items-center justify-center gap-2"
                            >
                                {
                                    deleteLoading ?
                                        <Loading width={5} height={5} color="white" />
                                        :
                                        <span></span>
                                }
                                تأكيد الحذف
                            </button>
                        </div>
                    </div>
                </div>
            )}
        </div>
    )
}

