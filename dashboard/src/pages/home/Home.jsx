import React from 'react'
import VisitorsByCountry from '../analytics/VisitorsByCountry'
import BestSelling from './BestSelling'
import NewUsers from './NewUser'
import Orders from './Orders'
import Statistics from './Statistics'

function Home() {
  return (

    <div className="flex-1 flex flex-col max-w-screen p-2 bg-gray-200">
      {/* <!-- Header --> */}
      {/* <!-- Dashboard Content --> */}
      <main className="flex-1">

      <div className='max-w-full'>
      <h1 className='font-bold text-blue-600'>احصائيات هدا الشهر</h1>
        <Statistics />
      </div>

         <Orders />

        <div className='h-[500px] !overflow-y-hidden mt-[50px] bg-white p-0 rounded'>
          <VisitorsByCountry />
        </div>

        <NewUsers />
        
        <BestSelling />

      </main>
    </div>
  )
}

export default Home