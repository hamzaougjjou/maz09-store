import { useEffect } from 'react';
import { DateRangePicker } from 'react-date-range';
import 'react-date-range/dist/styles.css'; // main css file
import 'react-date-range/dist/theme/default.css'; // theme css file

function BasicDateRangePicker({ isVisible, setIsVisible, setSelectedDate, selectedDate, setDateRange }) {

    const handleSubmit = () => {
        setDateRange({
            start_date: selectedDate[0].startDate,
            end_date: selectedDate[0].endDate
        })
        setIsVisible(false)
    }

    useEffect(() => {
        setDateRange({
            start_date: selectedDate[0].startDate,
            end_date: selectedDate[0].endDate
        });
    }, [])


    return (
        <>
            {
                isVisible ?

                    <div className="flex justify-center items-center top-0 left-0 fixed w-screen min-h-screen bg-black/60 z-50"
                    dir='ltr'
                    >
                        <div className='bg-white p-3' >
                            <DateRangePicker
                                onChange={item => setSelectedDate([item.selection])}
                                showSelectionPreview={true}
                                moveRangeOnFirstSelection={false}
                                months={2}
                                ranges={selectedDate}
                                direction="horizontal"
                            />
                            <footer className='flex justify-start p-4 bg-gray-100 gap-6'>
                                <button
                                    onClick={handleSubmit}
                                    className='bg-green-500 text-white font-bold rounded-sm px-4 py-2 text-center text-md hover:bg-green-600'>
                                    تأكيد
                                </button>
                                <button
                                    onClick={ ()=>setIsVisible(false) }
                                    className='bg-red-500 text-white font-bold rounded-sm px-4 py-2 text-center text-md hover:bg-red-600'>
                                    اغلاق
                                </button>
                            </footer>
                        </div>
                    </div>
                    :
                    null
            }
        </>
    )
}

export default BasicDateRangePicker