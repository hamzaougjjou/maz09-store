const NoPages = () => {
    return (
      <div className="flex flex-col items-center justify-center h-64 rounded-lgp-6">
        <svg
          xmlns="http://www.w3.org/2000/svg"
          className="w-16 h-16 text-gray-400 mb-4"
          viewBox="0 0 24 24"
          fill="none"
          stroke="currentColor"
          strokeWidth="2"
          strokeLinecap="round"
          strokeLinejoin="round"
        >
          <circle cx="12" cy="12" r="10" />
          <path d="M9 9h.01M15 9h.01M9.5 16a3.5 3.5 0 0 1 5 0" />
        </svg>
        <h2 className="text-xl font-semibold text-gray-700">لا توجد  صفحات حاليا</h2>
        <p className="text-gray-500 mt-2">لم يتم إضافة أي صفحة حتى الآن.</p>
      </div>
    );
  };
  
  export default NoPages;
  