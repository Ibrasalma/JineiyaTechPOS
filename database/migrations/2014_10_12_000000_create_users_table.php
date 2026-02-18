<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

return new class extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('users', function (Blueprint $table) {
            $table->id();
            $table->foreignId('tenant_id')->nullable()->constrained('tenants')->restrictOnDelete();
            $table->foreignId('role_id')->constrained('roles')->restrictOnDelete();
            $table->boolean('is_admin')->default(false)->comment('Indicates if the user is an admin');
            $table->text('description');
            $table->string('name');
            $table->string('username');
            $table->string('email')->unique();
            $table->string('password');
            $table->string('motdepasse');
            $table->string('status');
            $table->string('token');
            $table->string('profilePic')->nullable();
            $table->string('phone');
            $table->timestamps();
        });

        DB::table('users')->insert([
            [
                'name' => 'Administrator',
                'username' => 'admin',
                'phone' => '19511319802',
                'email' => 'info@ibratechengineer.com',
                'role_id' => 1,
                'is_admin' => true,
                'status' => 'Active',
                'token' => hash('sha256', time()),
                'password' => Hash::make('Abdoulaye156@'),
                'motdepasse' => 'Abdoulaye156@',
                'description' => 'Le manager principale du site, il est chargé de la gestion complète et mis à jour du site',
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
        Schema::dropIfExists('users');
    }
};
