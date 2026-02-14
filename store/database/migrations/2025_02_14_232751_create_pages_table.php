<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration {
    public function up(): void
    {
        Schema::create('pages', function (Blueprint $table) {
            $table->id();
            $table->string('title');
            $table->string('slug')->unique();
            $table->text('content'); // محتوى HTML
            $table->boolean('is_static')->default(false); //ex: orivacy page is static ant be removed
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('pages');
    }
};
