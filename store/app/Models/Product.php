<?php

namespace App\Models;

use App\Traits\HandleImagePath;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
use App\Traits\SlugTrait;
use Illuminate\Database\Eloquent\SoftDeletes;

class Product extends Model
{
    use HasFactory, HandleImagePath , SlugTrait , SoftDeletes;
    protected $fillable = [
        "name",
        "description",
        "slug",
        "price",
        "buy_from_product_page",
        "discount_price",
        "body",
        "category_id",
        "thumbnail",
        "meta_title",
        "meta_description",
        "meta_keywords",
        "deleted_at",
        "featured"
    ];

    protected $dates = ['deleted_at'];

    public static function boot()
    {
        parent::boot();

        // Automatically create a slug when a product is created
        static::creating(function ($product) {
            $product->slug = $product->createSlug($product->name);
        });
    }    

    public function getThumbnailAttribute()
    {
        return $this->getImagePath($this->attributes['thumbnail'] ?? '');
    }
    public function reviews(): HasMany
    {
        return $this->hasMany(Review::class);
    }

    public function subImages()
    {
        return $this->hasMany(ProductSubImage::class);
    }

    public function sizes(): HasMany
    {
        return $this->hasMany(ProductSize::class);
    }

    public function colors()
    {
        return $this->hasMany(ProductColor::class);
    }

}
