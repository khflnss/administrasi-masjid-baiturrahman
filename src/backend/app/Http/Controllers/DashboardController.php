<?php

namespace App\Http\Controllers;

use App\Models\Donasi;
use App\Models\Kegiatan;
use App\Models\Pengeluaran;

class DashboardController extends Controller
{
    public function index()
    {
        $totalDonasi = Donasi::sum('nominal');
        $totalPengeluaran = Pengeluaran::sum('nominal');
        $saldoKas = $totalDonasi - $totalPengeluaran;

        $kegiatans = Kegiatan::orderByDesc('tanggal')->get();
        $donasis = Donasi::latest('id_donasi')->take(5)->get();
        $pengeluarans = Pengeluaran::orderByDesc('tanggal')->take(5)->get();

        return view('dashboard', compact(
            'totalDonasi',
            'totalPengeluaran',
            'saldoKas',
            'kegiatans',
            'donasis',
            'pengeluarans'
        ));
    }
}