<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Product;

class BackfillPriceSaleSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // Disable global tenant scope to update ALL products
        Product::withoutGlobalScope('tenant')->chunk(200, function ($products) {
            foreach ($products as $product) {
                if (!empty($product->price)) {
                    $product->update([
                        'price_sale' => $product->price * 1.30
                    ]);
                }
            }
        });

        echo "✔ price_sale column successfully backfilled.\n";
    }
}
