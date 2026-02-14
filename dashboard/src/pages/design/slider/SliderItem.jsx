import React from "react";
import { Trash2 } from "lucide-react"; // Importing delete icon from Lucide
import { useSelector } from "react-redux";
import axios from "axios";

const SliderItem = ({
    id,
    setSliders,
    background,
    title,
    subtitle,
    button1_text,
    button1_link,
    button2_text,
    button2_link
}) => {
    const { token } = useSelector((state) => state.Auth);
    const handleDeleteSlider = async () => {
        if (!window.confirm("هل أنت متأكد أنك تريد حذف هذا السلايدر؟")) return;

        try {
            await axios.delete(`${import.meta.env.VITE_API_URL}/sliders/${id}`, {
                headers: {
                    Authorization: `Bearer ${token}`,
                },
            });
            setSliders(sliders=>sliders.filter((slider) => slider.id !== id));
        } catch (err) {
            console.error("Error deleting slider:", err);
        }
    };

    return (
        <div className="w-full max-w-[400px] bg-blue-500 rounded overflow-hidden shadow-lg flex flex-col">
            <section
                className="h-60 bg-cover relative bg-center bg-no-repeat flex flex-col justify-center"
                style={{ backgroundImage: `url('${background}')` }}
            >
                <div className="absolute inset-0 bg-black bg-opacity-50 z-20"></div>

                <div className="p-4 text-center w-full z-30">
                    <h1 className="text-[14px] font-bold text-yellow-400">
                        {title}
                    </h1>
                    {subtitle && (
                        <p className="text-[10px] text-gray-300 mt-1">{subtitle}</p>
                    )}
                </div>

                <div className="p-1 z-30">
                    <div className="flex justify-center gap-2">
                        {button1_text && (
                            <a
                                target="_blank"
                                href={button1_link}
                                className="block text-center w-fit text-[12px] font-medium text-white bg-yellow-400 hover:bg-yellow-500 px-3 py-2 rounded-md"
                            >
                                {button1_text}
                            </a>
                        )}
                        {button2_text && (
                            <a
                                target="_blank"
                                href={`/${button2_link}`}
                                className="block text-center w-fit text-[12px] font-medium text-white bg-slate-400 hover:bg-slate-500 px-3 py-2 rounded-md"
                            >
                                {button2_text}
                            </a>
                        )}
                    </div>
                </div>

                <button
                    onClick={() => handleDeleteSlider()}
                    className="absolute top-2 right-2 z-40 bg-red-500 hover:bg-red-600 text-white p-2 rounded-full"
                    title="حذف"
                >
                    <Trash2 size={20} />
                </button>
            </section>
        </div>
    );
};

export default SliderItem;
