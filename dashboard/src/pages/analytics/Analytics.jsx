import { useState } from "react";
import Statistics from "../home/Statistics";
import Visitors from "./Visitors";
import Filters from "./Filters";
import Visits from "./Visits";
import VisitorsByCountry from "./VisitorsByCountry";
import "./style.css";
import BestSelling from "../home/BestSelling";
import Orders from "./Orders";
import Sales from "./Sales";
import Loading from "./Loading";
// import MostVisitedArticles from "../../components/MostVisitedArticles";

function Analytics() {

    const [isVisible, setIsVisible] = useState(false);
    const [dateRange, setDateRange] = useState({
        start_date: null,
        end_date: null
    });

    const handleDate = (dateToFotmat) => {
        if (!dateToFotmat)
            return null;
        const date = new Date(dateToFotmat);
        const day = String(date.getDate()).padStart(2, '0');
        const month = String(date.getMonth() + 1).padStart(2, '0'); // Months are 0-indexed
        const year = date.getFullYear();
        return `${day}-${month}-${year}`;
    }
    
    return (
        <>

            <div className="flex flex-wrap gap-8 py-8">

                <div className="min-h-screen w-full ">

                    <div className="w-full">
                        <header className="border-b bg-muted/40 px-6 py-2 flex items-center gap-4">

                            <h1 className="font-semibold text-lg md:text-xl mb-2 text-green-600">
                                الاحصائيات
                            </h1>

                            <div className="flex items-center justify-center p-2 -mt-1 gap-2">
                                <span >من</span>
                                <span className="font-bold">{handleDate(dateRange?.start_date)}</span>
                                <span>الى</span>
                                <span className="font-bold">{handleDate(dateRange?.end_date)}</span>
                            </div>




                            <section className="flex-1 flex justify-end">
                                <button
                                    onClick={() => setIsVisible(true)}
                                    className='bg-blue-500 text-white font-bold rounded-md px-4 py-2 text-center text-md hover:bg-blue-600'>
                                    اختيار تاريخ جديد
                                </button>
                            </section>

                        </header>
                        <Filters isVisible={isVisible} setIsVisible={setIsVisible} dateRange={dateRange} setDateRange={setDateRange} />
                        {
                            (dateRange?.end_date && dateRange?.start_date)
                                ?
                                <section>
                                    <div className='max-w-full  mt-8'>
                                        <Statistics start_date={handleDate(dateRange?.start_date)} end_date={handleDate(dateRange?.end_date)} />
                                    </div>
                                    <main className="flex flex-1 flex-col gap-4 p-4 md:gap-8 md:p-6">
                                        <div className="grid gap-6">
                                            <div className="flex flex-wrap gap-6 overflow-x-auto overflow-y-hidden">
                                                {/* <div className="flex md:grid-cols-3 gap-6"> */}

                                                <div className="border rounded p-2 bg-[#F9F9F9] h-[500px] w-full min-w-[500px] flex-1">
                                                    <Visitors
                                                        start_date={handleDate(dateRange?.start_date)} end_date={handleDate(dateRange?.end_date)} />
                                                </div>


                                                <div className="border rounded p-2 bg-[#F9F9F9] h-[500px] min-w-[500px] flex-1">
                                                    <Visits w={600} start_date={handleDate(dateRange?.start_date)} end_date={handleDate(dateRange?.end_date)} />
                                                </div>

                                                <div className="border rounded p-2 bg-[#F9F9F9] h-[500px] min-w-[500px] flex-1">
                                                    <VisitorsByCountry start_date={handleDate(dateRange?.start_date)} end_date={handleDate(dateRange?.end_date)} />
                                                </div>

                                            </div>

                                            <div className="flex flex-wrap gap-6 overflow-x-auto overflow-y-hidden">

                                                <div className="border rounded p-2 bg-[#F9F9F9] h-[500px] w-full min-w-[500px] flex-1">
                                                    <Orders
                                                        start_date={handleDate(dateRange?.start_date)} end_date={handleDate(dateRange?.end_date)} />
                                                </div>




                                                <div className="border rounded p-2 bg-[#F9F9F9] h-[500px] min-w-[500px] flex-1">
                                                    <Sales w={600} start_date={handleDate(dateRange?.start_date)} end_date={handleDate(dateRange?.end_date)} />
                                                </div>

                                            </div>


                                            <div>
                                                <BestSelling />
                                            </div>
                                        </div>
                                    </main>

                                </section>
                                :
                                <Loading />
                        }
                    </div>
                </div>
            </div>
        </>
    );
}


export default Analytics













