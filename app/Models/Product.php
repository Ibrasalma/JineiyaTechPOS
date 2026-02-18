<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Auth;

class Product extends Model
{
    use HasFactory;

    protected $guarded = ['id'];

    protected static function booted()
    {
        // Tenant scope
        static::addGlobalScope('tenant', function ($query) {
            if (auth()->check()) {
                $query->where('products.tenant_id', auth()->user()->tenant_id);
            }
        });

        // On create
        static::creating(function ($product) {
            if (auth()->check()) {
                $product->tenant_id = auth()->user()->tenant_id;
            }

            // Only auto-calc if user did NOT type price_sale
            if (empty($product->price_sale) && !empty($product->price)) {
                $product->price_sale = $product->price * 1.30;
            }
        });

        // On update
        static::updating(function ($product) {
            // If user manually modifies price_sale → keep it
            if ($product->isDirty('price_sale')) {
                return;
            }

            // If price changed & price_sale was not manually changed → recalc
            if ($product->isDirty('price') && empty($product->getOriginal('price_sale'))) {
                $product->price_sale = $product->price * 1.30;
            }
        });
    }

    public function category()
    {
        return $this->belongsTo(Category::class);
    }
    public function categories()
    {
        return $this->belongsToMany(Category::class, 'category_products')
            ->where('categories.tenant_id', auth()->user()->tenant_id);
    }

    public function stores()
    {
        return $this->belongsToMany(Store::class, 'store_products')
            ->withPivot('quantity')
            ->where('stores.tenant_id', auth()->user()->tenant_id); // FIX: specify table name
    }

    public function ligneCommande()
    {
        return $this->hasMany(LigneCommande::class);
    }

    public function latestLigneCommande()
    {
        return $this->hasOne(LigneCommande::class)->latestOfMany();
    }
}
