

import { Link } from 'react-router-dom'
import TextTruncator from '../utils/TextTruncator';
import { currency } from '../utils/Vars';

const ProductItem = ({ product }) => {

    return (
        <div className="bg-white rounded-lg shadow-md
                            overflow-hidden w-[300px]
                            h-[410px]
                            ">
            <div className="relative">
                <img
                    src={import.meta.env.VITE_BACKEND_URL + "/" + product.thumbnail}
                    alt={product.name}
                    className="w-full object-cover
                                    h-[200px]
                                    " />
            </div>
            <div className="p-6 space-y-4">
                <div className="space-y-2">
                    <h3 className="text-lg font-semibold h-[35px]">
                        {/* <TextTruncator text={product.name}
                            len={60} /> */}
                        {product.name}
                    </h3>
                    <p className="text-muted-foreground text-sm h-[75px]">

                        <TextTruncator text={product.description}
                            len={150} />

                    </p>
                </div>
                <div className="flex items-center justify-between">
                    <div className="text-2xl font-bold">
                        {
                            product.price
                        }
                        {currency}
                    </div>
                    <Link
                        to={`products/${product.id}/edit`}
                        className="inline-flex items-center justify-center whitespace-nowrap rounded-md text-sm font-medium ring-offset-background transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring focus-visible:ring-offset-2 disabled:pointer-events-none disabled:opacity-50 border border-input bg-background hover:bg-accent hover:text-accent-foreground h-10 px-4 py-2">
                        Edit Product
                    </Link>
                </div>
            </div>
        </div>
    )
}

export default ProductItem