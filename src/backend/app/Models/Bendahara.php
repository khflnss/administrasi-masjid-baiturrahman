<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Bendahara extends Model
{
    protected $table = 'bendaharas';
    protected $primaryKey = 'id_bendahara';
    public $timestamps = false;
    protected $guarded = [];
}