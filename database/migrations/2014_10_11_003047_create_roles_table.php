<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('roles', function (Blueprint $table) {
            $table->id();
            $table->string('slug');
            $table->string('nameRole');
            $table->timestamps();
        });

        DB::table('roles')->insert([
            [
                'slug' => 'admin',
                'nameRole' => 'Administrator'
            ],
            [
                'slug' => 'superuser',
                'nameRole' => 'Store Administrator'
            ],
            [
                'slug' => 'user',
                'nameRole' => 'store manager'
            ]
        ]);
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('roles');
    }
};
