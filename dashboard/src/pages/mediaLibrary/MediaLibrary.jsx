import React, { useState, useEffect } from 'react'
import { File , Video, FileText , Copy, CheckCircle, FileWarning } from 'lucide-react'
import useAxiosFetch from '../../utils/useFetch';
import NoResult from '../../components/NoResult';
import UploadFile from './UploadFile';
import TextTruncator from '../../utils/TextTruncator';

export default function MediaLibrary() {

  const [files, setFiles] = useState([]);
  // let { data: folders, loading: foldersLoading, error: foldersError } = useAxiosFetch("/media/folders");
  let { data: filesData, loading: filesLoading, error: filesError } = useAxiosFetch("/media/files");

  useEffect(() => {
    if (!filesLoading && !filesError)
      setFiles(filesData.files);
  }, [filesData]);

  const [showToast, setShowToast] = useState(false)

  useEffect(() => {
    if (showToast) {
      const timer = setTimeout(() => {
        setShowToast(false)
      }, 3000)

      return () => clearTimeout(timer)
    }
  }, [showToast])


  const copyFileUrl = (file) => {
    const url = file.file_path;
    // Simulating a copy action
    navigator.clipboard.writeText(url)
      .then(() => setShowToast(true))
      .catch(err => console.error('Failed to copy: ', err))
  }


  const getIcon = (file) => {
    if (file?.file_type.includes("image")) return <img
      src={file.file_path}
      className="w-20 h-20 text-blue-500" />
    if (file?.file_type.includes("pdf")) return <File className="w-20 h-20 text-gray-400" />
    if (file?.file_type.includes("video")) return <Video className="w-20 h-20 text-red-500" />
    if (file?.file_type.toLowerCase().includes("txt")) return <FileText className="w-20 h-20 text-red-500" />
    return <FileWarning className="w-20 h-20 text-gray-400" />
  }

  return (
    <>
      {
        showToast && (
          <div className="fixed bottom-4 right-4 flex items-center space-x-2 bg-green-500 text-white px-4 py-2 rounded-md shadow-lg transition-opacity duration-300 ease-in-out">
            <CheckCircle className="h-5 w-5" />
            <span>
              ثم نسخ رابط الملف بنجاح
            </span>
          </div>
        )}

      <div className="container h-[calc(100%-60px)]  mx-auto p-4 font-arabic rtl">
        <div className="flex justify-between items-center mb-4">
          <h1 className="text-2xl font-bold">مكتبة الوسائط</h1>
          <div className="flex space-x-2 space-x-reverse">

            <UploadFile setFiles={setFiles} />

            {/* <button
            className="px-4 py-2 bg-white text-gray-800 rounded border border-gray-300 hover:bg-gray-100 flex items-center"
            onClick={() => setIsDialogOpen(true)}
          >
            <FolderPlus className="w-4 h-4 ml-2" />
            إنشاء مجلد
          </button> */}
          </div>
        </div>

        <section
          className="h-[100%]">
          {
            filesLoading ?
              <div className="flex flex-wrap gap-x-4 gap-y-8 p-6">
                {/* Skeleton items */}
                {
                  [...Array(10)].map((_, index) => (
                    <div
                      key={index}
                      className="border rounded-lg p-4 flex flex-col items-center
                  bg-white animate-pulse
                  cursor-pointer w-[150px] h-[150px]"
                    >

                      <div className="w-24 h-24 bg-gray-300 rounded"></div>
                      <div className="w-[100%] mt-[20px] flex-0 space-y-2 h-4 bg-gray-300 rounded"></div>
                    </div>
                  ))

                }
              </div>
              :
              <div
                className="overflow-y-auto scrollbar-custom h-full flex flex-wrap gap-x-4 gap-y-8 p-6">
                {
                  files.map(file => (

                    <div
                      key={file.id}
                      className="border relative rounded-lg p-4 flex flex-col items-center cursor-pointer w-[150px] h-[150px]"
                    >
                      <Copy className="absolute w-10 h-10 bg-white rounded
                                top-0 right-0 p-2 
                                "
                        onClick={() => copyFileUrl(file)}
                      />

                      {/* <Download className="absolute w-10 h-10 bg-white rounded
                                top-0 left-0 p-2 
                                "
                      onClick={() => handleDownload(file)}
                    /> */}

                      {getIcon(file)}
                      <span className="mt-2 text-center text-sm">{

                        file.name == null || file.name == "null" ?
                          <TextTruncator text={file.file_path} len={15} />
                          :
                          <TextTruncator text={file.name} len={15} />
                      }</span>
                    </div>
                  ))
                }
              </div>
          }

        </section>
        
        {
          (files.length === 0 && !filesLoading) &&
          <NoResult
            title="لايوجد اي ملفات"
            height='fit'
            description="عذراً، لم نتمكن من العثور على أي نتائج مطابقة. يرجى تجربة بحث آخر."

          />
        }

      </div>
    </>
  )
}