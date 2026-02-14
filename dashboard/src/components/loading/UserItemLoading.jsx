import React from 'react';

const UserItemLoading = () => {
    return (
        <div className="rounded-lg border bg-white text-card-foreground shadow-sm pt-2 pb-2 animate-pulse">
            <div className="flex items-center justify-between mb-2 px-1">
                <div className="flex items-center gap-2">
                    <div className="w-12 h-12 rounded-full bg-gray-300"></div>
                    <div className="w-32 h-6 bg-gray-300 rounded"></div>
                </div>

                <div className="w-16 h-6 items-center rounded-full bg-gray-300"></div>
            </div>

            <div className="flex items-center px-2 mt-4 gap-2">
                <div className="w-6 h-6 bg-gray-300 rounded-full"></div>
                <div className="ml-2 w-48 h-4 bg-gray-300 rounded"></div>
            </div>

            <div className="flex items-center justify-between gap-2 mt-4 px-2">
                <div className="w-24 h-4 bg-gray-300 rounded"></div>
                <div className="w-24 h-8 bg-gray-300 rounded"></div>
            </div>
        </div>
    );
};

export default UserItemLoading;
