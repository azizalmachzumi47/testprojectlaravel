<?php

namespace App\Http\Controllers;

use App\Helpers\ActivityLogger;
use App\Models\Master_chart_ofaccount;
use App\Models\Master_kategori_coa;
use Illuminate\Http\Request;

class Data_masterController extends Controller
{
    public function index()
    {
        $m_kategori_coa = Master_kategori_coa::all();
        return view('data_master.index', compact('m_kategori_coa'));
    }

    public function addkategori_coa(Request $request)
    {
        $request->validate([
            'nama' => 'required|string|max:128'
        ]);

        Master_kategori_coa::create([
            'nama' => $request->nama
        ]);

        // ================= LOG ACTIVITY =================
        ActivityLogger::log(
            'Add Master Kategori COA',
                'CREATE',
                [
                    'nama' => $request->nama,
                ]
        );
        return redirect()->route('data_master.index')->with('success', 'Master Kategori COA berhasil ditambahkan!');
    }

    public function editkategoricoa_action(Request $request, $id_master_kategori_coa)
    {

        $m_kategori_coa = Master_kategori_coa::findOrFail($id_master_kategori_coa);
        $m_kategori_coa->update([
            'nama' => $request->nama
        ]);

        // ================= LOG ACTIVITY =================
        ActivityLogger::log(
            'Edit Master Kategori COA',
            'UPDATE',
            [
                'id_master_kategori_coa'    => $id_master_kategori_coa,
                'nama'                      => $request->nama
            ]
        );

        return redirect()->route('data_master.index')->with('success', 'Master Kategori COA berhasil berhasil diperbarui!');
    }

    public function delete_kategori_coa($id_master_kategori_coa)
    {
        $m_kategori_coa = Master_kategori_coa::findOrFail($id_master_kategori_coa);
        $m_kategori_coa->delete();

        // ================= LOG ACTIVITY =================
        ActivityLogger::log(
            'Delete Master Kategori COA',
            'DELETE',
            [
                'id_master_kategori_coa'    => $id_master_kategori_coa,
                'nama'                      => $m_kategori_coa->nama
            ]
        );

        return redirect()->route('data_master.index')->with('success', 'Master Kategori COA berhasil dihapus!');
    }

    public function master_chart_ofaccount()
    {
        $m_chart_ofaccount = Master_chart_ofaccount::all();
        $m_kategori_coa = Master_kategori_coa::all();

        return view(
            'data_master.master_chart_ofaccount',
            compact('m_chart_ofaccount', 'm_kategori_coa')
        );
    }

   public function addchart_ofaccount(Request $request)
    {
        $request->validate([
            'kode'                     => 'required',
            'nama'                     => 'required|string|max:128',
            'id_master_kategori_coa'   => 'required',
        ]);

        $kategori = Master_kategori_coa::findOrFail(
            $request->id_master_kategori_coa
        );

        Master_chart_ofaccount::create([
            'id_master_kategori_coa' => $request->id_master_kategori_coa,
            'kode'                   => $request->kode,
            'nama'                   => $request->nama,
            'kategori'               => $kategori->nama
        ]);

        // ================= LOG ACTIVITY =================
        ActivityLogger::log(
            'Add Master Chart of Account',
            'CREATE',
            [
                'id_master_kategori_coa' => $request->id_master_kategori_coa,
                'kode'                   => $request->kode,
                'nama'                   => $request->nama,
                'kategori'               => $kategori->nama
            ]
        );

        return redirect()->route('data_master.master_chart_ofaccount')->with('success',
            'Master Chart of Account berhasil ditambahkan!'
        );
    }

    public function editchart_ofaccount_action(Request $request,$id_mchart_ofaccount)
    {
        $kategori = Master_kategori_coa::findOrFail(
            $request->id_master_kategori_coa
        );

        $m_chart_ofaccount = Master_chart_ofaccount::findOrFail(
            $id_mchart_ofaccount
        );

        $m_chart_ofaccount->update([
            'id_master_kategori_coa' => $request->id_master_kategori_coa,
            'kode'                   => $request->kode,
            'nama'                   => $request->nama,
            'kategori'               => $kategori->nama
        ]);

        // ================= LOG ACTIVITY =================
        ActivityLogger::log(
            'Edit Master Chart of Account',
            'UPDATE',
            [
                'id_mchart_ofaccount'     => $id_mchart_ofaccount,
                'id_master_kategori_coa' => $request->id_master_kategori_coa,
                'kode'                   => $request->kode,
                'nama'                   => $request->nama,
                'kategori'               => $kategori->nama
            ]
        );

        return redirect()->route('data_master.master_chart_ofaccount')->with('success',
            'Master Chart of Account berhasil diperbarui!'
        );
    }

    public function delete_chart_ofaccount($id_master_kategori_coa)
    {
        $m_kategori_coa = Master_chart_ofaccount::findOrFail($id_master_kategori_coa);
        $m_kategori_coa->delete();

        // ================= LOG ACTIVITY =================
        ActivityLogger::log(
            'Delete Master Chart of Account',
            'DELETE',
            [
                'id_master_kategori_coa'    => $id_master_kategori_coa,
                'nama'                      => $m_kategori_coa->nama
            ]
        );

        return redirect()->route('data_master.master_chart_ofaccount')->with('success', 'Master Chart of Account berhasil dihapus!');
    }
}
