import React from 'react'
import { order_statuses } from '../../utils/Vars'

function Filters({ setFilter, filter }) {


    return (
        <div className="block md:flex gap-16 py-1 items-start px-2 mb-6">
            <h1 className="text-2xl font-bold">
                الطلبيات
            </h1>

            <div className="flex gap-4 flex-wrap overflow-x-auto malx-w-full 
                scroll-smooth scrollbar-thin scrollbar-thumb-gray-400 
                scrollbar-track-gray-100 snap-x ">
                <button
                    onClick={() => setFilter(null)}
                    className={`inline-flex items-center justify-center whitespace-nowrap
                            rounded-md text-sm font-medium ring-offset-background transition-colors
                            focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring
                            focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50
                            border border-input bg-background hover:bg-accent hover:text-accent-foreground
                            h-10 px-2 py-1 gap-2 ${!filter && "bg-blue-500 text-white"}`}>
                    <span className='capitalize'>
                        جميع الطلبيات
                    </span>
                </button>
                                    
                {
                    Object.entries(order_statuses).map(([key, value]) =>
                        <button
                            key={key}
                            onClick={() => setFilter(key)}
                            className={`inline-flex items-center justify-center whitespace-nowrap
                                    rounded-md text-sm font-medium ring-offset-background transition-colors
                                    focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring
                                    focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50
                                    border border-input bg-background hover:bg-accent hover:text-accent-foreground
                                    h-10 px-2 py-1 gap-2 ${filter === key && "bg-blue-500 text-white"}`}>
                            <span className='capitalize'>{value.label}</span>
                        </button>
                    )
                }
            </div>
        </div>
    )
}

export default Filters