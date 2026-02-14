import React from "react";

const SliderItemLoading = () => {
    return (
        <div className="w-full h-60 max-w-[400px] bg-gray-300 rounded overflow-hidden
                        shadow-lg flex flex-col animate-pulse justify-center" >
            <div>
                <div className="p-4 text-center w-full">
                    <div className="h-4 bg-gray-400 rounded w-1/2 mx-auto mb-2"></div>
                    <div className="h-3 bg-gray-400 rounded w-3/4 mx-auto"></div>
                </div>
                <div className="p-4">
                    <div className="flex justify-center gap-2">
                        <div className="h-8 bg-gray-400 rounded-md w-1/3"></div>
                        <div className="h-8 bg-gray-400 rounded-md w-1/3"></div>
                    </div>
                </div>
            </div>
        </div>
    );
};

export default SliderItemLoading;
