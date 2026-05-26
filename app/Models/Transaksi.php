<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Transaksi extends Model
{
    use HasFactory;

    protected $table = 'transaksi';
    protected $primaryKey = 'id_transaksi';
    public $incrementing = true;
    protected $keyType = 'int';

    protected $fillable = [
        'id_mchart_ofaccount',
        'tanggal',
        'coa_kode',
        'coa_nama',
        'desc',
        'debit',
        'credit'
    ];

    public function m_kategori_coa()
    {
        return $this->belongsTo(Master_chart_ofaccount::class, 'id_mchart_ofaccount', 'id_mchart_ofaccount');
    }
}