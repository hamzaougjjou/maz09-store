
const SeoForm = ( { article , setArticle }) => {
   
    const handleChange = (e) => {
        const { name, value } = e.target;
        setArticle({ ...article, [name]: value });
    };


    return (
        <div className="mx-auto p-6 bg-white shadow-md rounded-md ltr">
            <h2 className="text-lg font-semibold text-gray-800 mb-4">SEO Settings</h2>
            <section className="space-y-4">
                {/* Meta Title */}
                <div>
                    <label htmlFor="meta_title" className="block text-sm font-medium text-gray-700">
                        Meta Title
                    </label>
                    <input
                        type="text"
                        id="meta_title"
                        name="meta_title"
                        value={article.meta_title}
                        onChange={handleChange}
                        className="min-h-[70px] mt-1 block w-full rounded-md border-blue-500 border-2 shadow-sm outline-none py-2 px-3 sm:text-sm"
                        placeholder="Enter meta title"
                    />
                </div>

                {/* Meta Description */}
                <div>
                    <label htmlFor="meta_description" className="block text-sm font-medium text-gray-700">
                        Meta Description
                    </label>
                    <textarea
                        id="meta_description"
                        name="meta_description"
                        value={article.meta_description}
                        onChange={handleChange}
                        className="min-h-[70px] mt-1 block w-full rounded-md border-blue-500 border-2 shadow-sm outline-none py-2 px-3 sm:text-sm"
                        placeholder="Enter meta description"
                        rows={4}
                    />
                </div>

                {/* Meta Keywords */}
                <div>
                    <label htmlFor="meta_keywords" className="block text-sm font-medium text-gray-700">
                        Meta Keywords
                    </label>
                    <input
                        type="text"
                        id="meta_keywords"
                        name="meta_keywords"
                        value={article.meta_keywords}
                        onChange={handleChange}
                        className="min-h-[70px] mt-1 block w-full rounded-md border-blue-500 border-2 shadow-sm outline-none py-2 px-3 sm:text-sm mb-2"
                        placeholder="Enter keywords separated by commas"
                    />
                   
                </div>
            </section>
        </div>
    );
};

export default SeoForm;
