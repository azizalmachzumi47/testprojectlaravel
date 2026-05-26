<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Master_chart_ofaccount extends Model
{
    use HasFactory;

    protected $table = 'master_chart_ofaccount';
    protected $primaryKey = 'id_mchart_ofaccount';
    public $incrementing = true;
    protected $keyType = 'int';

    protected $fillable = [
        'id_master_kategori_coa',
        'kode',
        'nama',
        'kategori'
    ];

    public function m_kategori_coa()
    {
        return $this->belongsTo(Master_kategori_coa::class, 'id_master_kategori_coa', 'id_master_kategori_coa');
    }

    public function transaksi()
    {
        return $this->hasMany(
            Transaksi::class,
            'id_mchart_ofaccount',
            'id_mchart_ofaccount'
        );
    }
}
