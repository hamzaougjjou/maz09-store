import { AlertCircle, XCircle } from "lucide-react";
import { useEffect } from "react";



const ErrorPopup = ({ message, onClose }) => {

    useEffect(() => {
        const timer = setTimeout(onClose, 5000);
        return () => clearTimeout(timer);
    }, [onClose]);


    return (
        <div className="fixed bottom-4 left-4 bg-red-500 text-white px-4 py-2 rounded-lg flex items-center gap-2 shadow-md">
            <AlertCircle className="w-5 h-5" />
            <span>{message}</span>
            <button onClick={onClose}
                className="border-none cursor-pointer text-white h-fit
            absolute -top-1 -right-1 bg-red-500 rounded-full w-fit p-1
            ">
                <XCircle className="w-5 h-5" />
            </button>
        </div>
    );
};

export default ErrorPopup;