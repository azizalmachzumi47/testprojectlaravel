<?php

namespace App\Http\Controllers;

use App\Helpers\ActivityLogger;
use App\Models\Master_chart_ofaccount;
use App\Models\Transaksi;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class TransaksiController extends Controller
{
    public function index()
    {
        $transaksi = Transaksi::all();
        $m_chart_ofaccount = Master_chart_ofaccount::all();

        return view('transaksi.index', compact('transaksi', 'm_chart_ofaccount'));
    }

    public function addtransaksi(Request $request)
    {
        $request->validate([
            'date'   => 'required|date',
            'kode'   => 'required',
            'nama'   => 'required',
            'desc'   => 'required|string|max:255',
            'debit'  => 'required|numeric',
        ]);

        $coa = Master_chart_ofaccount::where(
            'kode',
            $request->kode
        )->firstOrFail();

        Transaksi::create([
            'id_mchart_ofaccount' => $coa->id_mchart_ofaccount,
            'tanggal'             => $request->date,
            'coa_kode'            => $coa->kode,
            'coa_nama'            => $coa->nama,
            'desc'                => $request->desc,
            'debit'               => $request->debit,
            'credit'              => $request->credit,
        ]);

        // ================= LOG ACTIVITY =================
        ActivityLogger::log(
            'Add Transaksi',
            'CREATE',
            [
                'id_mchart_ofaccount' => $coa->id_mchart_ofaccount,
                'tanggal'             => $request->date,
                'coa_kode'            => $coa->kode,
                'coa_nama'            => $coa->nama,
                'desc'                => $request->desc,
                'debit'               => $request->debit,
                'credit'              => $request->credit,
            ]
        );

        return redirect()->route('transaksi.index')->with('success','Transaksi berhasil ditambahkan!');
    }

    public function edittransaksi_action(Request $request, $id_transaksi)
    {
        $coa = Master_chart_ofaccount::findOrFail(
            $request->id_mchart_ofaccount
        );

        $transaksi = Transaksi::findOrFail($id_transaksi);

        $transaksi->update([
            'id_mchart_ofaccount' => $request->id_mchart_ofaccount,
            'tanggal'             => $request->tanggal,
            'coa_kode'            => $coa->kode,
            'coa_nama'            => $coa->nama,
            'desc'                => $request->desc,
            'debit'               => $request->debit ?? 0,
            'credit'              => $request->credit ?? 0,
        ]);

        // ================= LOG ACTIVITY =================
        ActivityLogger::log(
            'Edit Transaksi',
            'UPDATE',
            [
                'id_transaksi'         => $transaksi->id_transaksi,
                'id_mchart_ofaccount'  => $request->id_mchart_ofaccount,
                'coa_kode'             => $coa->kode,
                'coa_nama'             => $coa->nama,
                'tanggal'              => $request->tanggal,
                'desc'                 => $request->desc,
                'debit'                => $request->debit,
                'credit'               => $request->credit,
            ]
        );

        return redirect()->route('transaksi.index')->with('success', 'Transaksi berhasil diupdate!');
    }

    public function delete_transaksi($id_transaksi)
    {
        $transaksi = Transaksi::findOrFail($id_transaksi);
        $transaksi->delete();

        // ================= LOG ACTIVITY =================
        ActivityLogger::log(
            'Delete Transaksi',
            'DELETE',
            [
                'id_transaksi'    => $id_transaksi,
                'coa_kode'        => $transaksi->coa_kode
            ]
        );

        return redirect()->route('transaksi.index')->with('success', 'Transaksi berhasil dihapus!');
    }

    public function laporan()
    {
        return view('transaksi.laporan');
    }

    public function laporan_profitloss()
    {
        $data = Transaksi::select(

                'master_chart_ofaccount.nama as category',

                DB::raw("
                    CASE

                        WHEN master_chart_ofaccount.kategori IN (
                            'Salary',
                            'Other Income'
                        )

                        THEN 'income'

                        ELSE 'expense'

                    END as type
                "),

                DB::raw("
                    DATE_FORMAT(
                        transaksi.tanggal,
                        '%Y-%m'
                    ) as bulan
                "),

                DB::raw("
                    SUM(

                        CASE

                            WHEN master_chart_ofaccount.kategori IN (
                                'Salary',
                                'Other Income'
                            )

                            THEN transaksi.credit

                            ELSE transaksi.debit

                        END

                    ) as amount
                ")
            )

            ->join(
                'master_chart_ofaccount',
                'transaksi.id_mchart_ofaccount',
                '=',
                'master_chart_ofaccount.id_mchart_ofaccount'
            )

            ->groupBy(
                'master_chart_ofaccount.nama',
                'master_chart_ofaccount.kategori',

                DB::raw("
                    DATE_FORMAT(
                        transaksi.tanggal,
                        '%Y-%m'
                    )
                ")
            )

            ->orderBy('bulan')

            ->get();

        return response()->json($data);
    }
}
