
import { useEffect, useState } from "react"
import Editor from "../../components/Editor"
import { Link, useParams } from "react-router-dom"
import { useSelector } from "react-redux"
import useAxiosFetch from "../../utils/useFetch"
import Loading from "../../components/Loading"
import NoPageFound from "./NoPageFound"
import axios from "axios"

export default function AddPage() {

    const { token } = useSelector(state => state.Auth);

    const [editingPage, setEditingPage] = useState(null)
    const [isDialogOpen, setIsDialogOpen] = useState(false)
    const [newTitle, setNewTitle] = useState("")
    const [newContent, setNewContent] = useState("");
    const [addLoadidng, setAddLoadidng] = useState(false);
    const [editLoadidng, setEditLoadidng] = useState(false);
    const [slug, setSlug] = useState(null); //page slug to redirect see page inside a store

    const { id } = useParams();
    const { loading, data, error } = id ? useAxiosFetch('/pages/' + id) : {};

    useEffect(() => {
        if (id && !loading && !error) {
            setNewTitle(data?.page?.title);
            setNewContent(data?.page?.content);
        }
    }, [data]);

    const handleAddFAQ = async (e) => {
        e.preventDefault()

        if (newTitle.length === 0 || newContent.length === 0) {
            alert('المرجو ملئ البيانات  !!');
            return false;
        }
        setAddLoadidng(true)

        await axios.post(import.meta.env.VITE_API_URL + "/pages", JSON.stringify({ title: newTitle, content: newContent }),
            {
                headers: {
                    Authorization: "Bearer " + token,
                    "Content-Type": "application/json"
                }
            }).then(res => {

                // console.log(res.data.page.slug);
                setSlug(res.data.page.slug);
                setNewTitle("");
                setNewContent("");
                setIsDialogOpen(true);
            }).catch(err => {

                alert('Ooopss, something went wrong');

            }).finally(() => {
                setAddLoadidng(false);
            })
    }

    const handleEditFAQ = async (e) => {
        e.preventDefault();
        if (newTitle.length === 0 || newContent.length === 0) {
            alert('المرجو ملئ البيانات  !!');
            return false;
        }
        setAddLoadidng(true)

        await axios.put(import.meta.env.VITE_API_URL + "/pages/"  + id , JSON.stringify({ title: newTitle, content: newContent }),
            {
                headers: {
                    Authorization: "Bearer " + token,
                    "Content-Type": "application/json"
                }
            }).then(res => {
                setSlug(res.data.page.slug);
                setIsDialogOpen(true);
            }).catch(err => {
                alert('Ooopss, something went wrong');
            }).finally(() => {
                setAddLoadidng(false);
            })
    }

    if (error && id) {
        return <NoPageFound />
    }

    if (id && loading) {
        return (<div className="w-full min-h-[50vh] flex items-center justify-center">
            <Loading />
        </div>);
    }
    return (
        <div className="container mx-auto p-2 md:p-4 rtl">
            <h1 className="text-3xl font-bold mb-4">
                {
                    id
                        ?
                        "تعديل الصفحة"
                        :
                        "إضافة سؤال صفحة جدبدة"
                }

            </h1>

            {
                !(id && loading) &&
                <div className="bg-white rounded-lg w-full">
                    <form
                        action="#"
                        onSubmit={id ? handleEditFAQ : handleAddFAQ}>
                        <div className="mb-4">
                            <label htmlFor="question" className="block mb-2">
                                عنوان الصفحة:
                            </label>
                            <input
                                placeholder="اكتب عنوان الصفحة هنا"
                                value={editingPage ? editingPage.question : newTitle}
                                onChange={(e) =>
                                    editingPage
                                        ? setEditingPage({ ...editingPage, question: e.target.value })
                                        : setNewTitle(e.target.value)
                                }
                                required
                                className="w-full p-2 border border-gray-300 rounded"
                            />
                        </div>
                        <div className="mb-4">
                            <label htmlFor="answer" className="block mb-2">
                                محتوى الصفحة:
                            </label>
                            <Editor value={newContent} setValue={setNewContent} placeholder={newContent.length > 0 ? '' : 'اكتب محتوى الصفحة هنا'} />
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
                                        editLoadidng ? 'جاري التعديل' : "تعديل الصفحة"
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
                                    "ثم تعديل الصفحة بنجاح ."
                                    :
                                    "ثم اضافة الصفحة بنجاح ."
                            }
                        </h2>
                        {/* <p className="mb-4">هذا الإجراء لا يمكن التراجع عنه. سيتم حذف الصفحة بشكل ناعم.</p> */}
                        <div className="flex justify-between">
                            <button
                                onClick={() => setIsDialogOpen(false)}
                                className="bg-gray-300 hover:bg-gray-400 text-black font-bold py-1 px-4 rounded"
                            >
                                اغلاق
                            </button>
                            <Link
                                target="_blank"
                                to={`${import.meta.env.VITE_BACKEND_URL}/pages/${slug}`}
                                className="inline-block bg-green-500 hover:bg-green-700 text-white font-bold py-1 px-4 rounded mr-2"
                            >
                                زيارة الصفحة
                            </Link>
                        </div>
                    </div>
                </div>
            )}
        </div>
    )
}

