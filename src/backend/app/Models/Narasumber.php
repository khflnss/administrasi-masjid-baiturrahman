<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Narasumber extends Model
{
    protected $table = 'narasumbers';
    protected $primaryKey = 'id_narasumber';
    public $timestamps = false;
    protected $guarded = [];
}