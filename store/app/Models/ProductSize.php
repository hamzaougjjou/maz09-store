<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ProductSize extends Model
{
    use HasFactory;

    protected $fillable = ['name', 'product_id'];

    /**
     * Get the product associated with this size.
     */
    public function product()
    {
        return $this->belongsTo(Product::class);
    }
}
