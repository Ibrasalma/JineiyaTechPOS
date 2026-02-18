<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Facture extends Model
{
    use HasFactory;
    protected $guarded = ['id'];

    public function getCustomerNameAttribute()
    {
        $client = Customer::find($this->customer_id);
        return $client->customerName . '-' . $client->mark;
    }

    public function store()
    {
        return $this->belongsTo(Store::class);
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function customer()
    {
        return $this->belongsTo(Customer::class);
    }

    public function paiements()
    {
        return $this->hasMany(Payment::class);
    }

    protected static function booted()
    {
        static::addGlobalScope('tenant', function ($query) {
            if (auth()->check()) {
                $query->where('tenant_id', auth()->user()->tenant_id);
            }
        });
        static::creating(function ($model) {
            if (auth()->check() && empty($model->tenant_id)) {
                $model->tenant_id = auth()->user()->tenant_id;
            }

            // Only generate if not manually set
            if (empty($model->numero_facture)) {
                $tenantId = auth()->user()->tenant_id;
                $yearMonth = now()->format('Ym'); // e.g., 202511

                // Get last invoice for this tenant and month
                $lastFacture = Facture::where('tenant_id', $tenantId)
                    ->where('numero_facture', 'like', $yearMonth . '%')
                    ->orderByDesc('id')
                    ->first();

                if ($lastFacture) {
                    $lastNumber = (int) substr($lastFacture->numero_facture, -4);
                    $nextNumber = $lastNumber + 1;
                } else {
                    $nextNumber = 1;
                }

                $model->numero_facture = $yearMonth . str_pad($nextNumber, 4, '0', STR_PAD_LEFT);
            }
        });
    }
}
