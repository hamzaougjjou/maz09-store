
import { useEffect, useState } from "react"
import Editor from "../../components/Editor"
import { Link, useParams } from "react-router-dom"
import { useSelector } from "react-redux"
import useAxiosFetch from "../../utils/useFetch"
import Loading from "../../components/Loading"
import NoFaqs from "./NoFaqs"

export default function AddFaq() {

    const { token } = useSelector(state => state.Auth);

    const [editingFaq, setEditingFaq] = useState(null)
    const [isDialogOpen, setIsDialogOpen] = useState(false)
    const [newQuestion, setNewQuestion] = useState("")
    const [newAnswer, setNewAnswer] = useState("");
    const [addLoadidng, setAddLoadidng] = useState(false);
    const [editLoadidng, setEditLoadidng] = useState(false);

    const { id } = useParams();
    const { loading, data, error } = id ? useAxiosFetch('/faqs/' + id) : {};

    useEffect(() => {
        if (id && !loading && !error) {
            setNewQuestion(data?.faq?.question);
            setNewAnswer(data?.faq?.answer);
        }
    }, [data]);

    const handleAddFAQ = async (e) => {
        e.preventDefault()

        if (newQuestion.length === 0 || newAnswer.length === 0) {
            alert('المرجو ملئ البيانات  !!');
            return false;
        }
        setAddLoadidng(true)
        try {
            const response = await fetch(import.meta.env.VITE_API_URL + "/faqs", {
                method: "POST",
                headers: {
                    Authorization: "Bearer " + token,
                    "Content-Type": "application/json"
                },
                body: JSON.stringify({ question: newQuestion, answer: newAnswer }),
            })
            if (response.ok) {
                setNewQuestion("")
                setNewAnswer("")
                setIsDialogOpen(true)
            }
        } catch (error) {
            alert('Ooopss, something went wrong')
        } finally {
            setAddLoadidng(false);
        }
    }

    const handleEditFAQ = async (e) => {
        e.preventDefault()

        if (newQuestion.length === 0 || newAnswer.length === 0) {
            alert('المرجو ملئ البيانات  !!');
            return false;
        }
        setEditLoadidng(true)
        try {
            const response = await fetch(import.meta.env.VITE_API_URL + "/faqs/" + id, {
                method: "PUT",
                headers: {
                    Authorization: "Bearer " + token,
                    "Content-Type": "application/json"
                },
                body: JSON.stringify({ question: newQuestion, answer: newAnswer }),
            })
            if (response.ok) {
                setIsDialogOpen(true)
            }
        } catch (error) {
            alert('Ooopss, something went wrong')
        } finally {
            setEditLoadidng(false);
        }
    }


    if (error && id) {
        return <NoFaqs />
    }

    return (
        <div className="container mx-auto p-2 md:p-4 rtl">
            <h1 className="text-3xl font-bold mb-4">
                {
                    id
                        ?
                        "تعديل السؤال"
                        :
                        "إضافة سؤال جديد"
                }

            </h1>

            {
                (id && loading)
                    ?
                    <div className="w-full min-h-[50vh] flex items-center justify-center">
                        <Loading />
                    </div>
                    :
                    <div className="bg-white rounded-lg w-full">
                        <form
                            action="#"
                            onSubmit={id ? handleEditFAQ : handleAddFAQ}>
                            <div className="mb-4">
                                <label htmlFor="question" className="block mb-2">
                                    السؤال:
                                </label>
                                <input
                                    placeholder="اكتب الإجابة هنا"
                                    value={editingFaq ? editingFaq.question : newQuestion}
                                    onChange={(e) =>
                                        editingFaq
                                            ? setEditingFaq({ ...editingFaq, question: e.target.value })
                                            : setNewQuestion(e.target.value)
                                    }
                                    required
                                    className="w-full p-2 border border-gray-300 rounded"
                                />
                            </div>
                            <div className="mb-4">
                                <label htmlFor="answer" className="block mb-2">
                                    الإجابة:
                                </label>
                                <Editor value={newAnswer} setValue={setNewAnswer} placeholder={newAnswer.length > 0 ? '' : 'اكتب الإجابة هنا'} />
                            </div>
                            <div className="flex justify-start">
                                <button
                                    type={addLoadidng ? 'button' : "submit"}
                                    className={`${addLoadidng ? 'bg-opacity-50 cursor-not-allowed' : 'hover:bg-green-600 bg-opacity-[100%] cursor-pointer'}
                             bg-green-500 text-white font-bold py-2 px-4 rounded mr-2`}
                                >

                                    {
                                        id
                                            ?
                                            editLoadidng ? 'جاري التعديل' : "تعديل السؤال"
                                            :
                                            addLoadidng ? 'جاري الإضافة' : "إضافة"
                                    }
                                </button>
                            </div>
                        </form>
                    </div>
            }
            {isDialogOpen && (
                <div className="fixed inset-0 bg-black bg-opacity-50 flex justify-center items-center z-50">
                    <div className="bg-white p-6 rounded-lg w-80" >
                        <h2 className="text-xl font-bold mb-4">
                            {
                                id ?
                                    "ثم تعديل السؤال بنجاح ."
                                    :
                                    "ثم اضافة السؤال بنجاح ."
                            }
                        </h2>
                        {/* <p className="mb-4">هذا الإجراء لا يمكن التراجع عنه. سيتم حذف السؤال بشكل ناعم.</p> */}
                        <div className="flex justify-between">
                            <button
                                onClick={() => setIsDialogOpen(false)}
                                className="bg-gray-300 hover:bg-gray-400 text-black font-bold py-1 px-4 rounded"
                            >
                                اغلاق
                            </button>
                            <Link
                                to='/faqs'
                                className="inline-block bg-green-500 hover:bg-green-700 text-white font-bold py-1 px-4 rounded mr-2"
                            >
                                عودة
                            </Link>
                        </div>
                    </div>
                </div>
            )}
        </div>
    )
}

