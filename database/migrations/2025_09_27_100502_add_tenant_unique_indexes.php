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
        /** Schema::table('achats', function (Blueprint $table) {
            // Drop old unique index if it exists
            $table->dropUnique(['identifier']);
            // Add composite unique index
            $table->unique(['tenant_id', 'identifier']);
        });
        
        Schema::table('categories', function (Blueprint $table) {
            // Drop old unique index if it exists
            $table->dropUnique(['slug']);
            // Add composite unique index
            $table->unique(['tenant_id', 'slug']);
        });*/
        
        Schema::table('factures', function (Blueprint $table) {
            // Drop old unique index if it exists
            $table->dropUnique(['numero_facture']);
            // Add composite unique index
            $table->unique(['tenant_id', 'numero_facture']);
        });
        
        Schema::table('logistics', function (Blueprint $table) {
            // Drop old unique index if it exists
            $table->dropUnique(['numeroPurchase']);
            // Add composite unique index
            $table->unique(['tenant_id', 'numeroPurchase']);
        });
        
        Schema::table('products', function (Blueprint $table) {
            // Drop old unique index if it exists
            $table->dropUnique(['sku']);
            // Add composite unique index
            $table->unique(['tenant_id', 'sku']);
        });
    
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        /** Schema::table('achats', function (Blueprint $table) {
            $table->dropUnique(['tenant_id', 'identifier']);
            $table->unique('identifier');
        });
        
        Schema::table('categories', function (Blueprint $table) {
            $table->dropUnique(['tenant_id', 'slug']);
            $table->unique('slug');
        }); */
        
        Schema::table('factures', function (Blueprint $table) {
            $table->dropUnique(['tenant_id', 'numero_facture']);
            $table->unique('numero_facture');
        });
        
        Schema::table('logistics', function (Blueprint $table) {
            $table->dropUnique(['tenant_id', 'numeroPurchase']);
            $table->unique('numeroPurchase');
        });
        
        Schema::table('products', function (Blueprint $table) {
            $table->dropUnique(['tenant_id', 'sku']);
            $table->unique('sku');
        });

    }
};
