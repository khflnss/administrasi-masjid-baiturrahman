<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Kepanitiaan extends Model
{
    protected $table = 'kepanitiaans';
    protected $primaryKey = 'id_kepanitiaan';
    public $timestamps = false;
    protected $guarded = [];
}