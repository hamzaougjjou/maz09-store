import { useState } from 'react'
import BasicDateRangePicker from './BasicDateRangePicker'
import { addDays } from 'date-fns';
import { useEffect } from 'react';

function Filters({ dateRange, setDateRange, isVisible, setIsVisible }) {

    const [selectedDate, setSelectedDate] = useState([
        {
            startDate: addDays(new Date(), -30),
            endDate: new Date(),
            key: 'selection'
        }
    ]
    );



    return (
        <section dir='ltr' className="mx-auto flex items-center gap-2">
            <BasicDateRangePicker
                setDateRange={setDateRange}
                isVisible={isVisible}
                setIsVisible={setIsVisible}
                selectedDate={selectedDate}
                setSelectedDate={setSelectedDate}

            />
        </section>
    )
}

export default Filters