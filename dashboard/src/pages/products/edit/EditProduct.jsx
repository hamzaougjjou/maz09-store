import { useSelector } from "react-redux";
import useAxiosFetch from "../../../utils/useFetch";
import { Link, useParams } from "react-router-dom";
import { useEffect, useState } from "react";
import Loading from "../../../components/Loading";
import UploadMainImage from "../add/UploadMainImage";
import UploadSubmages from "../add/UploadSubmages";
import CreateSizesColors from "../add/CreateSizesColors";
import BodyEditor from "../add/ContnetEditor";
import { XIcon } from "lucide-react";
import Editor from "../../../components/Editor";

function EditProduct() {

  const [loading, setLoading] = useState();
  const [error, setError] = useState(null);
  const [success, setSuccess] = useState(null);
  const [createdProduct, setCreatedProduct] = useState(null);
  const [product, setProduct] = useState({});

  const { id } = useParams();
  const { token } = useSelector(state => state.Auth);


  let { data: prevProduct, loading: prevProductLoading, error: prevProductError } = useAxiosFetch("/products/" + id);
  let { data: categories, loading: loadingCategories, error: categoriesError } = useAxiosFetch("/categories");

  useEffect(() => {
    if (!prevProductLoading && !prevProductError) {
      setProduct({ ...prevProduct?.product});
      // setProduct({ ...prevProduct?.product, colors: prevProduct?.product.colors ?? [], sizes: prevProduct?.product.sizes ?? [] });
    }
  }, [prevProduct,prevProductLoading]);


  console.log("================================================");
  console.log(product)
  console.log("================================================");

  const hndleStats = (e) => {
    setProduct({
      ...product,
      [e.target.name]: e.target.value
    });
    setError(null)
  }

  const submitData = async (e) => {
    e.preventDefault();


    if (!product.name || product.name.length === 0) {
      setError('Product name is required');
      return 0;
    }
    if (!product.price || product.price.length === 0) {
      setError('Product Price is required');
      return 0;
    }
    if (!product.description || product.description.length === 0) {
      setError('Product description is required');
      return 0;
    }
    if (!product.thumbnail) {
      setError('Product Main Image is required');
      return 0;
    }


    // Create form data object to send with the request
    const formData = new FormData();
    Object.keys(product).forEach((key) => {
      if (key != 'sub_images')
        if (key === 'colors' || key === 'sizes') {
          product[key].forEach((item) =>
            formData.append(`${key}[]`, item instanceof File ? item.file : JSON.stringify(item))
          );
        } else {
          formData.append(key, product[key]);
        }
    });
    product.sub_images.forEach((image) => {
      formData.append('sub_images[]', image.file);
    });

    setLoading(true);

    await axios.post(import.meta.env.VITE_API_URL + '/products', formData, {
      headers: {
        'Content-Type': 'multipart/form-data',
        'Authorization': "Bearer " + token,
      },
    }).then(res => {
      // Handle success
      setSuccess('Product created successfully!');
      setCreatedProduct(res.data.product)
    }).catch(err => {

      setError('There was an error creating the Product.');

    }).finally(() => {

      setLoading(false);

    });



  }

  if (prevProductError && id) {
    return (<div className="flex flex-col items-center justify-center min-h-[calc(100vh-100px)] bg-gray-100 text-center">
      <h1 className="text-6xl font-bold text-red-500">404</h1>
      <p className="text-xl text-gray-600 mt-2">عذرًا، المنتج غير موجودة!</p>
      <Link to="/products" className="mt-4 px-4 py-2 bg-blue-500 text-white rounded-md hover:bg-blue-600">
        العودة إلى صفحة المنتجات
      </Link>
    </div>)
  }

  if (id && prevProductLoading) {
    return (<div className="w-full min-h-[50vh] flex items-center justify-center">
      <Loading />
    </div>);
  }

  return (
    <div className="rounded-lg border bg-white
    text-card-foreground shadow-sm my-4 md:my-8 lg:my-12 mx-2">

      <div className="flex flex-col space-y-1.5 p-2 md:4 lg:p-6">
        <h3 className="whitespace-nowrap text-4xl font-semibold leading-none tracking-tight
        text-blue-600 text-center
        ">
          اضافة منتج جديد
        </h3>
      </div>

      <div className="p-2 md:p-4 lg:py-6 block md:block lg:flex gap-12 flex-wrap">
        <form className="flex-1"
          onSubmit={e => submitData(e)}
        >

          <section className="flex flex-wrap gap-[30px]">


            <div className="mt-[30px] grid gap-2 flex-1">
              <label
                className="text-sm font-medium leading-none peer-disabled:cursor-not-allowed peer-disabled:opacity-70"
                htmlFor="name"
              >
                العنوان :
              </label>
              <input
                onChange={(e) => hndleStats(e)}
                value={product.name}
                className="flex h-10 w-full rounded-md border border-input bg-background px-3 py-2 text-sm ring-offset-background file:border-0 file:bg-transparent file:text-sm file:font-medium placeholder:text-muted-foreground focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:cursor-not-allowed disabled:opacity-50"
                id="name"
                required=""
                type="text"
                name="name"
              />
            </div>
          </section>

          <div className="mt-[30px] grid gap-2">
            <label
              className="text-sm font-medium leading-none peer-disabled:cursor-not-allowed peer-disabled:opacity-70"
              htmlFor="description"
            >
              وصف المنتج :
            </label>
            <textarea
              className="flex min-h-[80px] w-full rounded-md border border-input bg-background px-3 py-2 text-sm ring-offset-background placeholder:text-muted-foreground focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:cursor-not-allowed disabled:opacity-50"
              id="description"
              name="description"
              onChange={(e) => hndleStats(e)}
              required
              value={product.description}
            ></textarea>
          </div>



          <section className="block md:flex flex-wrap gap-5 justify-between items-start">
            <div className="mt-[30px] grid gap-2 flex-1 bg-blue-300">
              <label
                className="text-sm font-medium leading-none peer-disabled:cursor-not-allowed peer-disabled:opacity-70"
                htmlFor="image_id"
              >
                صورة المنتج :
              </label>
              <UploadMainImage product={product} setProduct={setProduct} />
            </div>

            <div className="mt-[30px] flex gap-4 algn-center mb-[50px] p-4 bg-green-300 min-w-lg flex-1">
              <input
                aria-hidden="true"
                className="p-2 w-6 h-6 cursor-pointer"
                type="checkbox"
                checked={product.featured}
                onChange={() => setProduct({ ...product, featured: !product.featured })}
                name="approved" />
              <label
                className="text-sm font-medium leading-none peer-disabled:cursor-not-allowed peer-disabled:opacity-70"
                htmlFor="approved"
              >
                منتج مميز
              </label>
            </div>
          </section>



          <section className="block md:flex flex-wrap gap-[30px]">
            <div className="mt-[30px] grid gap-2 flex-1">
              <label
                className="text-sm font-medium leading-none peer-disabled:cursor-not-allowed peer-disabled:opacity-70"
                htmlFor="price"
              >
                الثمن :
                {/* <span className="text-red-500 text-[12px]"> (ثمن المنتج بعد التخفيض )</span> */}
              </label>
              <input
                onChange={(e) => hndleStats(e)}
                value={product.price}
                className="flex h-10 w-full rounded-md border border-input bg-background px-3 py-2 text-sm ring-offset-background file:border-0 file:bg-transparent file:text-sm file:font-medium placeholder:text-muted-foreground focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:cursor-not-allowed disabled:opacity-50"
                id="price"
                required=""
                type="number"
                name="price"
              />
            </div>
            <div className="mt-[30px] grid gap-2 flex-1">
              <label
                className="text-sm font-medium leading-none peer-disabled:cursor-not-allowed peer-disabled:opacity-70"
                htmlFor="discount_price"
              >
                الثمن بعد التخفيض
                <span className="text-red-500 text-[12px]">
                  (في حالة وجود تخفيض)
                </span>
              </label>
              <input
                onChange={(e) => hndleStats(e)}
                value={product.discount_price}
                className="flex h-10 w-full rounded-md border border-input bg-background px-3 py-2 text-sm ring-offset-background file:border-0 file:bg-transparent file:text-sm file:font-medium placeholder:text-muted-foreground focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:cursor-not-allowed disabled:opacity-50"
                id="discount_price"
                type="number"
                name="discount_price"
              />
            </div>
          </section>

          <section className="flex flex-wrap gap-[30px] min-h-[80px]">
            <div className="mt-[30px] grid gap-2 w-full max-w-[500px]">
              <label
                className="text-sm font-medium leading-none peer-disabled:cursor-not-allowed peer-disabled:opacity-70"
                htmlFor="category_id"
              >
                تصنيف المنتج :
              </label>

              {
                loadingCategories ?
                  <div className="w-full h-8 bg-gray-300  animate-pulse"></div>
                  :
                  <select name="category_id" id="category"
                    className='outline-none bg-gray-200 p-1 cursor-pointer'
                    onChange={(e) => hndleStats(e)}
                  >
                    <option
                      className="cursor-pointer bg-blue-500"
                      value="" defaultValue={null}>
                      اختر تصنيفًا
                    </option>

                    {
                      !categoriesError &&
                      categories.categories.map((category_item) => (
                        <option
                          key={category_item.id}
                          className="cursor-pointer bg-blhue-500"
                          value={category_item.id} >
                          {category_item.title}
                        </option>
                      ))
                    }

                  </select>
              }

            </div>
            <p></p>
          </section>


          <div className="mt-[50px] grid gap-2">
            <label
              className="text-sm font-medium leading-none peer-disabled:cursor-not-allowed peer-disabled:opacity-70"
              htmlFor="sub_images"
            >
              صور فرعية
              <span className="text-yellow-500 text-[12px]">
                (تظهر فقط في صفحةالمنتج)
              </span>
            </label>
            <UploadSubmages product={product} setProduct={setProduct} />
          </div>


          {/* <CreateSizesColors product={product} setProduct={setProduct} /> */}

          <div className="mt-[50px] grid gap-2">
            <label
              className="text-sm font-medium leading-none peer-disabled:cursor-not-allowed peer-disabled:opacity-70 my-2"
            >
              تفاصيل المنتج
              <span className="text-yellow-500 text-[12px]">
                (تظهر فقط في صفحةالمنتج)
              </span>
            </label>
            <Editor value={product.body} setValue={setProduct} placeholder='وصف شامل للمنتج ...'/>
          </div>


          <section className="flex flex-col-reverse  md:flex-row flex-wrap gap-4">
            <div className="mt-[30px] flex gap-4 algn-center mb-[50px] p-4 bg-green-300 min-w-lg flex-1">
              <input
                aria-hidden="true"
                className="p-2 w-6 h-6 cursor-pointer"
                type="checkbox"
                checked={product.is_active}
                onChange={() => setProduct({ ...product, is_active: !product.is_active })}
                name="approved" />
              <label
                className="text-sm font-medium leading-none peer-disabled:cursor-not-allowed peer-disabled:opacity-70"
                htmlFor="approved"
              >
                السماح بالنشر الان
              </label>
            </div>
            <div className="mt-[30px] flex gap-4 algn-center mb-[50px] p-4 bg-green-300 min-w-lg flex-1">
              <input
                aria-hidden="true"
                className="p-2 w-6 h-6 cursor-pointer"
                type="checkbox"
                checked={product.buy_from_product_page}
                onChange={() => setProduct({ ...product, buy_from_product_page: !product.buy_from_product_page })}
                name="buy_from_product_page" />
              <label
                className="text-sm font-medium leading-none peer-disabled:cursor-not-allowed peer-disabled:opacity-70"
                htmlFor="buy_from_product_page"
              >
                الشراء من صفحةالمنتج
              </label>
            </div>
          </section>

          <button
            className={`
          whitespace-nowrap rounded-md font-medium 
          ring-offset-background transition-colors focus-visible:outline-none
          focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2
          disabled:pointer-events-none disabled:opacity-50 bg-blue-500
         flex-item-end text-white flex justify-center items-center
          px-4 py-2 w-[300px] h-[50px] ${loading ? 'cursor-not-allowed opacity-50' : 'cursor-pointer'}`}
            type={loading ? "button" : "submit"}
          >
            {
              loading && <div className="w-5 h-5 border-2 border-white border-t-transparent rounded-full animate-spin mx-2"></div>
            }
            <span>
              حفظ المنتوج
            </span>
          </button>
        </form>
      </div>


      {error && (
        <div
          className="bg-red-300 shadow-md rounded-lg py-6 px-12 max-w-md h-[100px] 
          w-fit fixed bottom-[150px] left-1 transform
      transition-transform duration-900 ease-out z-50"
        >
          <XIcon
            className="w-5 h-5 stroke-current absolute top-2 right-2 cursor-pointer"
            onClick={() => {
              setError(null);
            }}
          />

          <div className="flex items-center space-x-4">
            <svg
              xmlns="http://www.w3.org/2000/svg"
              className="h-8 w-8 text-red-500"
              viewBox="0 0 24 24"
              fill="none"
              stroke="currentColor"
              strokeWidth="2"
              strokeLinecap="round"
              strokeLinejoin="round"
            >
              <path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"></path>
              <line x1="12" y1="9" x2="12" y2="13"></line>
              <line x1="12" y1="17" x2="12.01" y2="17"></line>
            </svg>
            <div>
              <h3 className="text-lg font-medium">
                معلومات غير صالحة
              </h3>
              <p className="text-gray-500">{error} </p>
            </div>
          </div>
          <div className="mt-4 text-right"></div>
        </div>
      )}


      {
        success && //success
        <div className="bg-black/50 flex items-center justify-center
            h-screen w-screen fixed top-0 left-0">
          <div className="bg-white p-6 rounded-md h-[300px]">
            <svg viewBox="0 0 24 24" className="text-green-600 w-16 h-16 mx-auto my-6">
              <path fill="currentColor"
                d="M12,0A12,12,0,1,0,24,12,12.014,12.014,0,0,0,12,0Zm6.927,8.2-6.845,9.289a1.011,1.011,0,0,1-1.43.188L5.764,13.769a1,1,0,1,1,1.25-1.562l4.076,3.261,6.227-8.451A1,1,0,1,1,18.927,8.2Z">
              </path>
            </svg>
            <div className="text-center">
              <h3 className="md:text-2xl text-base text-gray-900 font-semibold text-center">
                ثم اضافة المنتج
              </h3>
              <p>
                ثم اضافة منتجك بنجاح
              </p>
              <div className="py-10 text-center flex align-center justify-center gap-4">
                {
                  !createdProduct.deleted_at ?
                    <Link
                      target="_blank"
                      to={import.meta.env.VITE_BACKEND_URL + "/products/" + createdProduct.slug}
                      className="px-4 bg-blue-600 hover:bg-blue-500 text-white rounded-md font-semibold py-1">
                      مشاهدة في المتجر
                    </Link>

                    :
                    <span></span>
                }


                <button
                  onClick={() => setSuccess(null)}
                  className="px-4 bg-red-600 hover:bg-red-500 text-white rounded-md font-semibold py-1">
                  اغلاق
                </button>
              </div>
            </div>
          </div>
        </div>
      }

    </div>
  )
}
export default EditProduct