<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Dkm extends Model
{
    protected $table = 'dkms';
    protected $primaryKey = 'id_dkm';
    public $timestamps = false;
    protected $guarded = [];
}