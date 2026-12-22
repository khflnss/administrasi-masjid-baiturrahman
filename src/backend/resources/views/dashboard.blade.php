<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Administrasi Masjid Baiturrahman</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-stone-50 text-stone-800 antialiased">
    <header class="bg-emerald-900 text-emerald-50 border-b border-emerald-800">
        <div class="max-w-6xl mx-auto px-6 py-5 flex flex-wrap items-center justify-between gap-4">
            <div>
                <p class="text-xs uppercase tracking-widest text-emerald-300">Sistem Informasi Masjid</p>
                <h1 class="text-2xl font-semibold">Administrasi Masjid Baiturrahman</h1>
            </div>
            <span class="text-xs bg-emerald-800/80 px-3 py-1.5 rounded-full text-emerald-100">
                Data Terhubung ke Database
            </span>
        </div>
    </header>

    <main class="max-w-6xl mx-auto px-6 py-8 space-y-8">
        <!-- Ringkasan Kas -->
        <section class="grid grid-cols-1 md:grid-cols-3 gap-5">
            <div class="bg-white rounded-xl border border-stone-200 p-5 shadow-xs">
                <p class="text-sm text-stone-500">Total Donasi Masuk</p>
                <p class="text-2xl font-bold text-emerald-700 mt-1">
                    Rp {{ number_format($totalDonasi, 0, ',', '.') }}
                </p>
            </div>
            <div class="bg-white rounded-xl border border-stone-200 p-5 shadow-xs">
                <p class="text-sm text-stone-500">Total Pengeluaran</p>
                <p class="text-2xl font-bold text-rose-700 mt-1">
                    Rp {{ number_format($totalPengeluaran, 0, ',', '.') }}
                </p>
            </div>
            <div class="bg-white rounded-xl border border-stone-200 p-5 shadow-xs">
                <p class="text-sm text-stone-500">Saldo Kas Tercatat</p>
                <p class="text-2xl font-bold text-stone-900 mt-1">
                    Rp {{ number_format($saldoKas, 0, ',', '.') }}
                </p>
            </div>
        </section>

        <!-- Daftar Kegiatan -->
        <section class="bg-white rounded-xl border border-stone-200 shadow-xs overflow-hidden">
            <div class="px-6 py-4 border-b border-stone-200 flex items-center justify-between">
                <h2 class="text-lg font-semibold text-stone-800">Daftar Kegiatan Masjid</h2>
                <span class="text-sm text-stone-500">{{ $kegiatans->count() }} kegiatan</span>
            </div>
            <div class="overflow-x-auto">
                <table class="w-full text-left text-sm">
                    <thead class="bg-stone-100 text-stone-600 uppercase text-xs">
                        <tr>
                            <th class="px-6 py-3">Kegiatan</th>
                            <th class="px-6 py-3">Tema</th>
                            <th class="px-6 py-3">Tanggal</th>
                            <th class="px-6 py-3">Lokasi</th>
                            <th class="px-6 py-3">Status</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-stone-100">
                        @forelse ($kegiatans as $kegiatan)
                            <tr class="hover:bg-stone-50/80">
                                <td class="px-6 py-3.5 font-medium text-stone-900">
                                    {{ $kegiatan->nama_kegiatan ?? '-' }}
                                </td>
                                <td class="px-6 py-3.5 text-stone-600">
                                    {{ $kegiatan->tema ?? '-' }}
                                </td>
                                <td class="px-6 py-3.5 text-stone-600">
                                    {{ $kegiatan->tanggal ?? '-' }}
                                </td>
                                <td class="px-6 py-3.5 text-stone-600">
                                    {{ $kegiatan->lokasi ?? '-' }}
                                </td>
                                <td class="px-6 py-3.5">
                                    <span class="inline-block px-2.5 py-0.5 rounded-full text-xs font-medium bg-emerald-50 text-emerald-700 border border-emerald-200">
                                        {{ $kegiatan->status_kegiatan ?? 'Terjadwal' }}
                                    </span>
                                </td>
                            </tr>
                        @empty
                            <tr>
                                <td colspan="5" class="px-6 py-6 text-center text-stone-500">
                                    Belum ada data kegiatan.
                                </td>
                            </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
        </section>

        <!-- Pengeluaran Terbaru -->
        <section class="bg-white rounded-xl border border-stone-200 shadow-xs overflow-hidden">
            <div class="px-6 py-4 border-b border-stone-200">
                <h2 class="text-lg font-semibold text-stone-800">Pengeluaran Terbaru</h2>
            </div>
            <div class="overflow-x-auto">
                <table class="w-full text-left text-sm">
                    <thead class="bg-stone-100 text-stone-600 uppercase text-xs">
                        <tr>
                            <th class="px-6 py-3">Tanggal</th>
                            <th class="px-6 py-3">Jenis</th>
                            <th class="px-6 py-3">Keterangan</th>
                            <th class="px-6 py-3 text-right">Nominal</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-stone-100">
                        @forelse ($pengeluarans as $item)
                            <tr class="hover:bg-stone-50/80">
                                <td class="px-6 py-3.5 text-stone-600">{{ $item->tanggal ?? '-' }}</td>
                                <td class="px-6 py-3.5 font-medium text-stone-800">{{ $item->jenis_pengeluaran ?? '-' }}</td>
                                <td class="px-6 py-3.5 text-stone-600">{{ $item->keterangan ?? '-' }}</td>
                                <td class="px-6 py-3.5 text-right font-semibold text-rose-700">
                                    Rp {{ number_format($item->nominal ?? 0, 0, ',', '.') }}
                                </td>
                            </tr>
                        @empty
                            <tr>
                                <td colspan="4" class="px-6 py-6 text-center text-stone-500">
                                    Belum ada data pengeluaran.
                                </td>
                            </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>
        </section>
    </main>
</body>
</html>