<?php

use App\Http\Controllers\DashboardController;
use App\Models\Donasi;
use App\Models\Kegiatan;
use App\Models\Pengeluaran;
use Illuminate\Support\Facades\Route;

Route::get('/', [DashboardController::class, 'index']);

Route::get('/cek-data', function () {
    return response()->json([
        'total_kegiatan' => Kegiatan::count(),
        'total_donasi' => Donasi::count(),
        'total_pengeluaran' => Pengeluaran::count(),
        'sample_kegiatan' => Kegiatan::first(),
    ]);
});