<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ProductColor extends Model
{
    use HasFactory;

    protected $fillable = ['name', 'hex_code', 'product_id'];

    /**
     * Get the product associated with this color.
     */
    public function product()
    {
        return $this->belongsTo(Product::class);
    }
}
