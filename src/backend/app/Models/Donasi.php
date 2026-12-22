<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Donasi extends Model
{
    protected $table = 'donasis';
    protected $primaryKey = 'id_donasi';
    public $timestamps = false;
    protected $guarded = [];
}