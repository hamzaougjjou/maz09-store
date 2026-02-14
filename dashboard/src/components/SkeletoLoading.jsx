import React from 'react'

function SkeletoLoading({ width = 16, height = 16, className = "" }) {
    return (
        <div className={`w-${width} h-${height} bg-gray-300 animate-pulse rounded ${className}`}></div>

    )
}

export default SkeletoLoading