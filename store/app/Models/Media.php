<?php

namespace App\Models;

use App\Traits\HandleImagePath;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Media extends Model
{
    use HasFactory , HandleImagePath;
    protected $fillable = ['name', 'file_type', 'file_path', 'folder', 'user_id'];
  
    public function getFilePathAttribute()
    {
        return $this->getImagePath($this->attributes['file_path'] ?? null);
    }

}
