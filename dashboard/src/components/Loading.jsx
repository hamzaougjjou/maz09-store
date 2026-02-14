
function Loading({ width = 10, height = 10, color = 'red-500' }) {
    return (
        <div className={`w-${width} h-${height} border-2 border-${color} border-t-transparent rounded-full animate-spin`}></div>
    )
}

export default Loading