import { X } from "lucide-react";
import ColorCreationModal from "../popUps/ColorCreationModal";
import SizeCreationModal from "../popUps/SizeCreationModal";

const CreateSizesColors = ({ product, setProduct }) => {
  console.log('====================================');
  console.log(product);
  console.log('====================================');
  return (
    <section className="space-y-6 block md:grid grid-cols-2 bg-gray-100 p-2">
      <div className="mt-[10px] mb-[50px]">
        <SizeCreationModal product={product} setProduct={setProduct} />

        {/* Sizes */}
        <div className="mt-4">
          <h3 className="text-lg font-bold mb-2">القياسات المتوفرة : </h3>
          <div className="flex gap-2 flex-wrap mt-6">
            {
              product.sizes.length === 0 ?
                <p className="text-orange-600 italic -mt-4">لم يتم اضافة اي قياسات للمنتج</p>
                :
                product.sizes.map((size) => (
                  <div key={size.id} className="relative h-fit px-4 py-2 border rounded bg-orange-500 text-white font-semibold">
                    <X
                      onClick={() => setProduct({ ...product, sizes: product.sizes.filter(item => item.id != size.id) })}
                      className="w-6 h-6 p-1 text-white cursor-pointer absolute -top-5 -right-2 rounded-full bg-red-600 hover:bg-red-700" />
                    <p>
                      {size.name}
                    </p>
                  </div>
                ))}
          </div>
        </div>
      </div>

      <div className="mt-[10px] mb-[50px]">
        <ColorCreationModal product={product} setProduct={setProduct} />
        {/* colors */}
        <div className="mt-4">
          <h3 className="text-lg font-bold mb-2">الالوان المتوفرة : </h3>
          <div className="flex gap-2 flex-wrap mt-6">
            {
              product.colors.length === 0 ?
                <p className="text-orange-600 italic -mt-4">لم يتم اضافة اي الوان للمنتج</p>
                :
                product.colors.map((color) => (
                  <div key={color.id} className="h-fit mb-12 relative min-w-24 min-h-11 px-4 py-2 border text-white font-semibold"
                    style={{ backgroundColor: color.hex_code }}
                  >
                    <X
                      onClick={() => setProduct({ ...product, colors: product.colors.filter(item => item.id != color.id) })}
                      className="w-6 h-6 p-1 text-white cursor-pointer absolute -top-5 -right-2 rounded-full bg-red-600 hover:bg-red-700" />
                    <p className="text-center w-full h-[28px] leading-[28px] text-black absolute bottom-[-28px] right-0 bg-gray-200 hover:bg-gray-300">
                      {color.name}
                    </p>
                  </div>
                ))}
          </div>
        </div>

      </div>




    </section>
  );
};

export default CreateSizesColors;
