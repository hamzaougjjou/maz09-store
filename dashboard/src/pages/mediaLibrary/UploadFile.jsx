import axios from 'axios';
import { File, Upload } from 'lucide-react'
import React, { useRef, useState } from 'react';
import { useSelector } from 'react-redux';
import Loading from '../../components/Loading';

function UploadFile({setFiles}) {

    const { token } = useSelector(state => state.Auth);

    const [fileName, setFileName] = useState(null);
    const [selectedFile, setSelectedFile] = useState(null);
    const [previewUrl, setPreviewUrl] = useState(null); // State for preview URL
    const [isDialogOpen, setIsDialogOpen] = useState(false);
    const [uploadStatus, setUploadStatus] = useState('');
    const fileInputRef = useRef(null);

    const [loading, setLoading] = useState(false);

    // Handle file input change
    const handleFileChange = (event) => {
        const file = event.target.files[0];
        setSelectedFile(file);

        // Check if the selected file is an image and create a preview URL
        if (file && file.type.startsWith('image/')) {
            setPreviewUrl(URL.createObjectURL(file)); // Generate preview URL
        } else {
            setPreviewUrl(null); // Reset preview if the file is not an image
        }
    };

    // Handle form submission to upload the file
    const handleUpload = async () => {
        if (!selectedFile) {
            setUploadStatus('Please select a file first.');
            return;
        }

        const formData = new FormData();
        formData.append('file', selectedFile);
        formData.append('folder', null);
        formData.append('name', fileName);

        setLoading(true);
        try {
            const response = await axios.post(import.meta.env.VITE_API_URL + '/media', formData, {
                headers: {
                    'Content-Type': 'multipart/form-data',
                    'Authorization': "Bearer " + token,
                },
            });

            setFiles( prev=> [response.data.media , ...prev]);
        } catch (error) {
            setUploadStatus('Error during file upload.');
        } finally {
            setLoading(false)
            setIsDialogOpen(false);
        }

    };

    return (
        <>
            <button
                onClick={() => setIsDialogOpen(true)}
                type='submit'
                className="px-4 py-2 bg-white text-gray-800 rounded border border-gray-300 hover:bg-gray-100 flex items-center"
            >
                <Upload className="w-4 h-4 ml-2" />
                رفع ملف
            </button>

            {isDialogOpen && (
                <div className="fixed inset-0 bg-black bg-opacity-50 z-50 flex items-center justify-center">
                    <div className="bg-white p-6 rounded-lg max-w-[500px] w-full">
                        <h2 className="text-lg font-semibold mb-4">إنشاء مجلد جديد</h2>
                        <form onSubmit={e => e.preventDefault()}>
                            <input
                                type="text"
                                onChange={e => setFileName(e.target.value.trim())}
                                placeholder="اسم الملف"
                                className="w-full px-3 py-2 border border-gray-300 rounded-md mb-4"
                            />

                            <input
                                onChange={handleFileChange}
                                type="file"
                                ref={fileInputRef}
                                multiple={false}
                                className="hidden"
                            />
                            <button
                                onClick={() => fileInputRef.current?.click()}
                                type='button'
                                className="px-4 py-2 text-gray-800 bg-blue-300 min-w-[200px] rounded border border-gray-300 hover:bg-gray-100 flex items-center"
                            >
                                <Upload className="w-4 h-4 ml-2" />
                                اختر ملف
                            </button>
                        </form>

                        {/* Display the preview if it's an image */}
                       
                        {previewUrl && (
                            <div className="border rounded-lg p-4 mt-6 text-center">
                                <img src={previewUrl} alt="Preview" className="w-[90px] h-[90px] object-cover mx-auto" />
                                <span className="mt-2 text-center text-sm">{selectedFile?.name}</span>
                            </div>
                        )}

                        <div className="flex justify-end gap-8 mt-4">

                            <button
                                className="px-4 py-2 bg-gray-200 text-gray-800 rounded hover:bg-gray-300"
                                onClick={() => setIsDialogOpen(false)}
                            >
                                إلغاء
                            </button>

                            {
                                loading?
                                    <button
                                        className="px-4 flex items-center justify-center gap-2 py-2 bg-blue-500 text-white rounded
                                        opacity-7">
                                        حفظ الملف
                                        <Loading width={4} height={4} />
                                    </button>
                                    :
                                    <button
                                        onClick={() => handleUpload()}
                                        className="px-4 py-2 bg-blue-500 text-white rounded hover:bg-blue-600">
                                        حفظ الملف
                                    </button>

                            }

                        </div>
                    </div>
                </div>
            )}
        </>
    );
}

export default UploadFile;
