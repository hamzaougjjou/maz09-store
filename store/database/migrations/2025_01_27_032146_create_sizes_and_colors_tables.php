<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateSizesAndColorsTables extends Migration
{
    public function up()
    {
        // Table for storing product colors
        Schema::create('product_colors', function (Blueprint $table) {
            $table->id();
            $table->string('name'); // Color name
            $table->string('hex_code')->nullable(); // Optional color hex code
            $table->foreignId('product_id')->constrained()->onDelete('cascade'); // Links to the product
            $table->timestamps();
        });

        // Table for storing product sizes
        Schema::create('product_sizes', function (Blueprint $table) {
            $table->id();
            $table->string('name'); // Size name
            $table->foreignId('product_id')->constrained()->onDelete('cascade'); // Links to the product
            $table->timestamps();
        });
    }

    public function down()
    {
        Schema::dropIfExists('product_colors');
        Schema::dropIfExists('product_sizes');
    }
}
