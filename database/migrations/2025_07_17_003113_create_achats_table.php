<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('achats', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->constrained('tenants')->restrictOnDelete();
            $table->string('identifier')->unique();
            $table->foreignId('store_id')->constrained('stores')->restrictOnDelete();
            $table->integer('total_ctns')->default(0);
            $table->integer('total_pcs')->default(0);
            $table->decimal('total_amount', 10, 2)->default(0.00);
            $table->decimal('shippment', 10, 2)->default(0.00);
            $table->decimal('grand_total', 10, 2)->default(0.00);
            $table->date('date_achat');
            $table->string('status')->default('commanded'); // pending, completed, cancelled
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('achats');
    }
};
