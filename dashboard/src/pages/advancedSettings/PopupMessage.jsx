import { X } from "lucide-react";

const PopupMessage = ({ message, onClose }) => {
    return (
        <div className="fixed inset-0 flex items-center justify-center bg-black bg-opacity-50 z-50">
            <div className="w-11/12 max-w-5xl bg-white rounded-lg shadow-lg h-">
                <div dir="ltr" className="flex justify-between items-center p-4 border-b border-gray-200">
                    <h2 className="text-lg font-semibold">Code</h2>
                    <button onClick={onClose} className="text-gray-500 hover:text-gray-700">
                        <X size={24} />
                    </button>
                </div>
                <pre
                dir="ltr"
                 className="text-left p-4 max-h-[600px] h-screen overflow-auto scrollbar-custom
                break-words px-2">
                    {message}
                </pre>
            </div>
        </div>
    )
}

export default PopupMessage;
