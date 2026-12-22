<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class PenugasanNarasumber extends Model
{
    protected $table = 'penugasan_narasumbers';
    protected $primaryKey = 'id_penugasan';
    public $timestamps = false;
    protected $guarded = [];
}