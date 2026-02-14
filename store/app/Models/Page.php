<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use App\Traits\SlugTrait;
use Illuminate\Database\Eloquent\SoftDeletes;

class Page extends Model
{
    use HasFactory , SlugTrait , SoftDeletes;
    protected $fillable = ['title', 'content', 'is_static'];
    public $timestamps = false; // disable timestamps

    public static function boot()
    {
        parent::boot();
        // Automatically create a slug when a product is created
        static::creating(function ($page) {
            $page->slug = $page->createSlug($page->title);
        });
    }
}
