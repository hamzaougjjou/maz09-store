import { Link } from 'react-router-dom'
import useAxiosFetch from '../../utils/useFetch';
import Loading from '../../components/Loading';
import UserItem from '../customers/UserItem';
import UserItemLoading from '../../components/loading/UserItemLoading';

function NewUsers() {

    let { data, loading, error } = useAxiosFetch("/home/users");

    if (error) {
        return (
            <h1></h1>
        )
    }

    return (
        <div className='my-4 bg-white/50 p-1'>
            <header className="mb-6 flex items-center justify-between">
                <h1 className="text-2xl font-bold">
                    المستخدمين
                    الجدد
                </h1>
                <Link
                    to="/customers"
                    className="inline-flex items-center justify-center 
                    rounded-md bg-green-600 px-4 py-2 text-sm font-bold 
                    shadow transition-colors hover:bg-primary/90
                    focus-visible:outline-none focus-visible:ring-1 focus-visible:ring-ring
                    disabled:pointer-events-none disabled:opacity-50 text-white"
                >
                    عرض جميع
                    المستخدمين
                </Link>




            </header>

            <div className="grid grid-cols-1 gap-4 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4">

                {
                    loading ?

                        <>
                            <UserItemLoading />
                            <UserItemLoading />
                            <UserItemLoading />
                            <UserItemLoading />
                            <UserItemLoading />
                        </>
                        :
                        data.users.map((user) => {
                            return (
                                <UserItem key={user.id} user={user} />
                            )
                        })
                }



            </div>
            {
                (!loading && data.users.length === 0) &&
                <div className="text-sm text-gray-900 px-4 font-bold
                    rounded-lg bg-yellow-50 leading-[65px] text-center
                    h-[65px]" role="alert">
                    المعدرة . لا يوجد اي مستخدمين جدد حاليا
                </div>
            }
        </div>
    )
}

export default NewUsers



