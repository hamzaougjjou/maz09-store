import React, { useState } from "react";

const LogoIconUploader = ({ store, setStore }) => {
    const [logoPreview, setLogoPreview] = useState(store?.logo || null);
    const [iconPreview, setIconPreview] = useState(store?.icon || null);

    // Function to handle logo change
    const handleLogoChange = (e) => {
        const file = e.target.files[0];
        if (file) {
            const fileURL = URL.createObjectURL(file);
            setLogoPreview(fileURL);
            setStore((prev) => ({ ...prev, new_logo: file })); // Update state with the new logo file
        }
    };

    // Function to handle icon change
    const handleIconChange = (e) => {
        const file = e.target.files[0];
        if (file) {
            const fileURL = URL.createObjectURL(file);
            setIconPreview(fileURL);
            setStore((prev) => ({ ...prev, new_icon: file })); // Update state with the new icon file
        }
    };

    return (
        <div className="p-6 mx-auto bg-white rounded-lg shadow-md">
            <h2 className="text-xl font-semibold mb-4 text-blue-600">
                لوغو و ايقونة الموقع
            </h2>

            <section className="flex flex-wrap gap-6">
                {/* Logo Upload Section */}
                <div className="flex-1 border-blue-500 border-r px-4 min-w-[300px]">
                    <label htmlFor="logo" className="block text-lg font-medium text-gray-700">
                        لوغو
                    </label>
                    <input
                        type="file"
                        id="logo"
                        name="new_logo"
                        accept="image/*"
                        onChange={handleLogoChange}
                        className="w-full p-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                    />
                    <div className="mt-4 flex justify-center">
                        {logoPreview || store.logo ? (
                            <img
                                src={logoPreview || store.logo}
                                alt="Logo Preview"
                                className="h-32 rounded-md shadow-sm"
                            />
                        ) : (
                            <div className="h-32 w-32 flex items-center justify-center bg-gray-200 rounded-md">
                                <span className="text-gray-500">No Logo</span>
                            </div>
                        )}
                    </div>
                </div>

                {/* Icon Upload Section */}
                <div className="flex-1 border-blue-500 border-l px-4 min-w-[300px]">
                    <label htmlFor="icon" className="block text-lg font-medium text-gray-700">
                        الايقونة
                    </label>
                    <input
                        type="file"
                        id="icon"
                        name="new_icon"
                        accept="image/*"
                        onChange={handleIconChange}
                        className="w-full p-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                    />
                    <div className="mt-4 flex justify-center">
                        {iconPreview || store.icon ? (
                            <img
                                src={iconPreview ?? store.icon}
                                alt="Icon Preview"
                                className="h-16 w-16 rounded-full shadow-sm"
                            />
                        ) : (
                            <div className="h-16 w-16 flex items-center justify-center bg-gray-200 rounded-full">
                                <span className="text-gray-500">No Icon</span>
                            </div>
                        )}
                    </div>
                </div>
            </section>
        </div>
    );
};

export default LogoIconUploader;
