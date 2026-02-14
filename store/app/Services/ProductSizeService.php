<?php

namespace App\Services;

use App\Models\ProductSize;

class ProductSizeService
{
    public function create(array $data)
    {
        return ProductSize::create($data);
    }

    public function update(ProductSize $size, array $data)
    {
        return $size->update($data);
    }

    public function delete(ProductSize $size)
    {
        return $size->delete();
    }

    public function getAll($productId)
    {
        return ProductSize::where('product_id', $productId)->get();
    }
}
