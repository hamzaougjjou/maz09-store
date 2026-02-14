<?php

namespace App\Services;

use App\Models\ProductColor;

class ProductColorService
{
    public function create(array $data)
    {
        return ProductColor::create($data);
    }

    public function update(ProductColor $color, array $data)
    {
        return $color->update($data);
    }

    public function delete(ProductColor $color)
    {
        return $color->delete();
    }

    public function getAll($productId)
    {
        return ProductColor::where('product_id', $productId)->get();
    }
}
