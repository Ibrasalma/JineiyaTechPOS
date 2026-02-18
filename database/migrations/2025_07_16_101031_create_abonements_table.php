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
        Schema::create('abonements', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->constrained('tenants')->restrictOnDelete();
            $table->integer('duration')->comment('Duration in months');
            $table->decimal('price', 10, 2)->comment('Price of the abonement');
            $table->string('status')->default('active')->comment('Status of the abonement');
            $table->string('description')->nullable()->comment('Description of the abonement');
            $table->timestamp('start_date')->nullable()->comment('Start date of the abonement');
            $table->timestamp('end_date')->nullable()->comment('End date of the abonement');
            $table->boolean('is_active')->default(true)->comment('Indicates if the abonement is currently active');
            $table->string('paiement_method')->nullable()->comment('Payment method used for the abonement');
            $table->string('transaction_id')->nullable()->comment('Transaction ID for the payment');
            $table->string('receipt')->nullable()->comment('Receipt of the payment');
            $table->string('paiement_status')->default('pending')->comment('Payment status of the abonement');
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
        Schema::dropIfExists('abonements');
    }
};
