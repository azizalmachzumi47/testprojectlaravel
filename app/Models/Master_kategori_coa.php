<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Master_kategori_coa extends Model
{
    use HasFactory;

    protected $table = 'master_kategori_coa';
    protected $primaryKey = 'id_master_kategori_coa';
    public $incrementing = true;
    protected $keyType = 'int';

    protected $fillable = [
        'nama'
    ];

    public function coa()
    {
        return $this->hasMany(
            Master_chart_ofaccount::class,
            'id_master_kategori_coa',
            'id_master_kategori_coa'
        );
    }
}