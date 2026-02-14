<?php

namespace App\Http\Controllers\API\ADMIN;

use App\Http\Controllers\Controller;
use App\Models\Product;
use App\Models\ProductSubImage;
use Illuminate\Http\Request;
use App\Services\ProductColorService;
use App\Services\ProductSizeService;


class ProductController extends Controller
{

    protected $colorService;
    protected $sizeService;

    public function __construct(ProductColorService $colorService, ProductSizeService $sizeService)
    {
        $this->colorService = $colorService;
        $this->sizeService = $sizeService;
    }
    // get and search for all product
    public function index(Request $request)
    {

        // / Retrieve a single parameter
        $sort = $request->input('sort'); //asc or desc
        $category = $request->input('category'); //category id
        $price = $request->input('price'); //asc or desc
        $q = $request->input('q'); //search text

        if (!$q)
            $q = "";

        // =====================================
        if ($sort) {
            $products = Product::
                where("name", "like", "%" . $q . "%")
                ->orderBy("created_at", $sort)
                ->paginate(9);
        } else if ($price) {
            $products = Product::
                where("name", "like", "%" . $q . "%")
                ->orderBy('price', $price)
                ->paginate(9);
        } else if ($category) {
            $products = Product::
                where("name", "like", "%" . $q . "%")
                ->where('category_id', $category)
                ->paginate(9);
        } else {
            $products = Product::
                where("name", "like", "%" . $q . "%")
                ->paginate(9);
        }


        return response()->json([
            "success" => true,
            "message" => 'products retrieved successfully',
            "products" => $products
        ], 200);
    }


    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        // Validate the product data
        $validatedData = $request->validate([
            'name' => 'required|string|max:255',
            'description' => 'nullable|string',
            'price' => 'required|numeric|min:0',
            'body' => 'nullable|string',
            'discount_price' => 'nullable',
            'featured' => 'nullable|string',
            'buy_from_product_page' => 'nullable|string',
            'category_id' => 'nullable|exists:categories,id',
            'thumbnail' => 'nullable|image', // Thumbnail validation
            'meta_title' => 'nullable|string|max:255',
            'meta_description' => 'nullable|string',
            'meta_keywords' => 'nullable|string',
            'sub_images.*' => 'image', // Validation for sub images
            'colors' => 'nullable|array',
            'sizes' => 'nullable|array'
        ]);

        // Handle thumbnail upload
        $thumbnailPath = null;
        if ($request->hasFile('thumbnail')) {
            $thumbnailPath = $request->file('thumbnail')->store('images/products', 'public');
        }


        $is_active = 1;
        if ($request->is_active == false || $request->is_active == 'false' || $request->is_active == 0) {
            $is_active = 0;
        }

        // return $validatedData['sizes'];
        // Store the product
        $product = Product::create([
            'name' => $validatedData['name'],
            'description' => $validatedData['description'],
            'price' => $validatedData['price'],
            'discount_price' => $validatedData['discount_price'] ?? null,
            'category_id' => $validatedData['category_id'] ?? null,
            'body' => $validatedData['body'],
            'deleted_at' => $is_active ? null : now(),
            'thumbnail' => $thumbnailPath,
            'meta_title' => $validatedData['meta_title'] ?? null,
            'meta_description' => $validatedData['meta_description'] ?? null,
            'meta_keywords' => $validatedData['meta_keywords'] ?? null,
            'featured' => $validatedData['featured'] ? ($validatedData['featured'] === 'true' ? true : false) : false,
            'buy_from_product_page' => $validatedData['buy_from_product_page']
                ?
                ($validatedData['buy_from_product_page'] === 'true' ? true : false) : false
        ]);

        // Store sub images
        $this->storeSubImages($request, $product->id);

        // Handle colors
        if (isset($validatedData['colors'])) {
            foreach ($validatedData['colors'] as $color) {
                $this->colorService->create([
                    'name' => json_decode($color)->name,
                    'hex_code' => json_decode($color)->hex_code,
                    'product_id' => $product->id,
                ]);
            }
        }


        // Handle sizes
        if (isset($validatedData['sizes'])) {
            foreach ($validatedData['sizes'] as $size) {
                // return json_($size);
                $this->sizeService->create([
                    'name' => json_decode($size)->name,
                    'product_id' => $product->id,
                ]);
            }
        }
        return response()->json([
            "success" => true,
            "message" => 'product created successfully',
            "product" => $product
        ], 200);

    }


    /**
     * Display the specified resource.
     */
    public function show($id)
    {
        //
        $product = Product::find($id);
        // $product = Product::inRandomOrder()->get()->first();

        if (!$product) {
            return response()->json([
                "success" => false,
                "message" => 'product not found'
            ], 404);
        }
        $product->category; 
        $product->colors; 
        $product->sizes;

        return response()->json([
            "success" => true,
            "message" => 'product retrieved successfully',
            "product" => $product
        ], 200);
    }



    /**
     * Delete a product.
     */
    public function destroy($id)
    {
        // Find the product by ID
        $product = Product::find($id);

        // If the product doesn't exist, return a 404 error
        if (!$product) {
            return response()->json(['message' => 'Product not found'], 404);
        }

        // Delete the product
        $product->delete();

        // Return a success response
        return response()->json(['message' => 'Product deleted successfully']);
    }

    public function saveImage($request, $name, $saving_path = "images/products")
    {
        $file = $request->file($name);
        $origin_name = $file->getClientOriginalName();
        $extension = $file->getClientOriginalExtension();
        $size = $file->getSize();
        $image_path = $file->store($saving_path, 'public');
        // Create a new file record and get its ID
        return [
            "type" => "image/" . $extension,
            "size" => $size,
            "path" => $image_path,
            "origin_name" => $origin_name,
        ];
    }





    public function storeSubImages($request, $product_id): bool|null
    {
        if (!$request->hasFile('sub_images')) {
            return null;
        }

        foreach ($request->file('sub_images') as $image) {
            $imagePath = $image->store('sub_images', 'public'); // Save to public storage

            ProductSubImage::create([
                'product_id' => $product_id,
                'image_path' => $imagePath,
            ]);
        }

        return true;
    }

}
