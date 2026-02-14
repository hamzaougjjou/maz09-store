import React, { useState, useEffect } from "react";
import SliderItem from "./SliderItem";
import AddSlider from "./AddSlider";
import useAxiosFetch from "../../../utils/useFetch";
import SliderItemLoading from "./SliderItemLoading";
import { File, X } from "lucide-react";
import MediaLibrary from "../../mediaLibrary/MediaLibrary";
const Sliders = () => {

    const [sliders, setSliders] = useState([]);

    const [showFiles, setShowFiles] = useState(false);

    const { data, loading, error } = useAxiosFetch("/sliders");

    useEffect(() => {
        if (!loading && !error) {
            setSliders(data);
        }
    }, [loading, data]);
    // إغلاق عند النقر خارج المحتوى
    const handleClose = (e) => {
        if (e.target === e.currentTarget) {
            setShowFiles(false);
        }
    };

    if (error) return null;
    return (
        <div className="p-1 md:p-4">

            <section className="flex justify-end">
                {showFiles && (
                    <div
                        className="fixed inset-0 flex justify-center items-center bg-black/60 z-50 transition-opacity duration-300 opacity-100"
                        onClick={handleClose}
                    >
                        <div
                            className={`w-full max-w-[740px] h-[90%] bg-white z-50 shadow-lg rounded-lg transform transition-all duration-300 ${showFiles ? "scale-100 opacity-100" : "scale-95 opacity-0"
                                }`}
                        >
                            <button
                                onClick={() => setShowFiles(false)}
                                className="absolute -top-2 -right-2 bg-red-500 text-white p-2 rounded-full"
                            >
                                <X size={20} />
                            </button>
                            <MediaLibrary />
                        </div>
                    </div>
                )}

                <button
                    onClick={() => setShowFiles(true)}
                    className="px-3 py-2 rounded flex justify-center items-center gap-2 bg-green-300"
                >
                    <File />
                    <span>اختيار صورة</span>
                </button>
            </section>


            <AddSlider setSliders={setSliders} />
            <div>
                <h3 className="text-xl font-bold my-4">السلايدرات الحالية</h3>

                {
                    (!loading && sliders.length === 0) &&
                    <p className="text-center text-red-500 font-semibold my-8">
                        لايوجد اي
                        سلايدرات حاليا
                    </p>
                }
                <div className="flex gap-4 w-full flex-wrap">

                    {loading ? (
                        [...Array(3)].map((_, index) => (
                            <SliderItemLoading key={index} />
                        ))
                    ) : (
                        sliders.map((slider) => (
                            <SliderItem
                                setSliders={setSliders}
                                key={slider.id}
                                id={slider.id}
                                background={slider.background}
                                title={slider.title}
                                subtitle={slider.subtitle}
                                button1_text={slider.button1_text}
                                button1_link={slider.button1_link}
                                button2_text={slider.button2_text}
                                button2_link={slider.button2_link}
                            />
                        ))
                    )}

                </div>
            </div>
        </div>
    );
};

export default Sliders;
