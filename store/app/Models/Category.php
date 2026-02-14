<?php

namespace App\Models;

use App\Traits\HandleImagePath;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class Category extends Model
{
    use HasFactory, HandleImagePath , SoftDeletes;
    protected $fillable = [
        'title',
        'description',
        'image_path',
        'level',
        'parent_id',
        'slug'
    ];

    public function getImagePathAttribute()
    {
        return $this->getImagePath($this->attributes['image_path'] ?? '');
    }
    
}
