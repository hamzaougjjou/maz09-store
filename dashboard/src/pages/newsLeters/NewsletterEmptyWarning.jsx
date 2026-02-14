import React from 'react';

const NewsletterEmptyWarning = () => {
    return (
        <div className="mx-auto mt-8 p-4 border border-red-500 bg-red-100 text-red-700 rounded-lg">
            <h2 className="text-lg font-bold mb-2">تنبيه</h2>
            <p className="text-sm">
                لا يوجد أي شخص مشترك بعد.
            </p>
        </div>
    );
};

export default NewsletterEmptyWarning;
