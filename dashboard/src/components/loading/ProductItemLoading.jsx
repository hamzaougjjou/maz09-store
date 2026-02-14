import React from 'react'

function ProductItemLoading() {
    return (
        <tr>
            <td className="px-4 py-1 border-b border-gray-200">
                <div className="w-16 h-16 bg-gray-200 animate-pulse"></div>
            </td>
            <td className="px-4 py-1 border-b border-gray-200">
                <div className="h-4 bg-gray-200 animate-pulse"></div>
            </td>
            <td className="px-4 py-1 border-b border-gray-200">
                <div className="h-4 bg-gray-200 animate-pulse"></div>
            </td>
            <td className="px-4 py-1 border-b border-gray-200">
                <div className="h-10 bg-gray-200 animate-pulse"></div>
            </td>
        </tr>
    )
}

export default ProductItemLoading