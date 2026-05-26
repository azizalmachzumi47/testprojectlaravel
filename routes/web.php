<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\AdminController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\Data_masterController;
use App\Http\Controllers\Data_mhsController;
use App\Http\Controllers\MenuController;
use App\Http\Controllers\MonitoringController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\TransaksiController;
use App\Http\Controllers\UserController;
use App\Http\Middleware\AdminMiddleware;
use App\Http\Middleware\UserMiddleware;
use App\Models\User;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Route;
use Laravel\Socialite\Facades\Socialite;
use Illuminate\Support\Str;

Route::get('/', [AuthController::class, 'auth']);

Route::get('login', function () {
    return redirect()->route('auth');
});

Route::middleware(['guest'])->group(function () {
    Route::get('auth', [AuthController::class, 'auth'])->name('auth');

    Route::post('login', [AuthController::class, 'login'])->name('login');
    Route::post('register', [AuthController::class, 'register'])->name('register');
});

Route::get('admin', [AdminController::class, 'index'])
    ->name('admin')
    ->middleware('role:1');

Route::get('user', [UserController::class, 'index'])
    ->name('user')
    ->middleware('role:2');


Route::middleware(['auth', AdminMiddleware::class])->group(function () {
    // Admin routes
    Route::get('admin', [AdminController::class, 'index'])->name('admin.index');
    Route::put('admin/edituser/{id}', [AdminController::class, 'edituser'])->name('admin.edituser');
    Route::delete('admin/{id}', [AdminController::class, 'destroy'])->name('admin.destroy');

    Route::get('admin/role', [AdminController::class, 'role'])->name('admin.role');
    Route::post('admin/addrole', [AdminController::class, 'addrole'])->name('admin.addrole');
    Route::get('admin/role_edit/{id}', [AdminController::class, 'role_edit'])->name('admin.role_edit');
    Route::post('admin/role_update/{id}', [AdminController::class, 'role_update'])->name('admin.role_update');
    Route::get('admin/role_delete/{id}', [AdminController::class, 'role_delete'])->name('admin.role_delete');
    Route::get('admin/roleaccess/{id}', [AdminController::class, 'roleAccess'])->name('admin.roleaccess');
    Route::post('admin/changeAccess', [AdminController::class, 'changeAccess'])->name('admin.changeAccess');

    //Menu
    Route::get('menu', [MenuController::class, 'index'])->name('menu.index');
    Route::post('menu/addmenu', [MenuController::class, 'addmenu'])->name('menu.addmenu');
    Route::get('menu/editmenu/{id}', [MenuController::class, 'editmenu'])->name('menu.editmenu');
    Route::post('menu/editmenu_action/{id}', [MenuController::class, 'editmenu_action'])->name('menu.editmenu_action');
    Route::get('menu/delete/{id}', [MenuController::class, 'delete'])->name('menu.delete');

    //SubMenu
    Route::get('menu/submenu', [MenuController::class, 'submenu'])->name('menu.submenu');
    Route::post('menu/submenu', [MenuController::class, 'addSubMenu'])->name('menu.addSubMenu');
    Route::put('menu/editSubMenu/{id}', [MenuController::class, 'editSubMenu'])->name('menu.editSubMenu');
    Route::delete('menu/deleteSubMenu/{id}', [MenuController::class, 'deleteSubMenu'])->name('menu.deleteSubMenu');

    //Monitoring
    Route::get('monitoring', [MonitoringController::class, 'index'])->name('monitoring.index');

    //Data Master
    Route::get('data_master', [Data_masterController::class, 'index'])->name('data_master.index');
    Route::post('data_master/addkategori_coa', [Data_masterController::class, 'addkategori_coa'])->name('data_master.addkategori_coa');
    Route::post('data_master/editkategoricoa_action/{id_master_kategori_coa}', [Data_masterController::class, 'editkategoricoa_action'])->name('data_master.editkategoricoa_action');
    Route::get('data_master/delete_kategori_coa/{id_master_kategori_coa}',[Data_masterController::class, 'delete_kategori_coa'])->name('data_master.delete_kategori_coa');

    Route::get('data_master/master_chart_ofaccount', [Data_masterController::class, 'master_chart_ofaccount'])->name('data_master.master_chart_ofaccount');
    Route::post('data_master/addchart_ofaccount', [Data_masterController::class, 'addchart_ofaccount'])->name('data_master.addchart_ofaccount');
    Route::post('data_master/editchart_ofaccount_action/{id_mchart_ofaccount}', [Data_masterController::class, 'editchart_ofaccount_action'])->name('data_master.editchart_ofaccount_action');
    Route::get('data_master/delete_chart_ofaccount/{id_mchart_ofaccount}',[Data_masterController::class, 'delete_chart_ofaccount'])->name('data_master.delete_chart_ofaccount');


    //Transaksi
    Route::get('transaksi', [TransaksiController::class, 'index'])->name('transaksi.index');
    Route::post('transaksi/addtransaksi', [TransaksiController::class, 'addtransaksi'])->name('transaksi.addtransaksi');
    Route::post('transaksi/edittransaksi_action/{id_transaksi}', [TransaksiController::class, 'edittransaksi_action'])->name('transaksi.edittransaksi_action');
    Route::get('transaksi/delete_transaksi/{id_transaksi}',[TransaksiController::class, 'delete_transaksi'])->name('transaksi.delete_transaksi');

    Route::get('transaksi/laporan', [TransaksiController::class, 'laporan'])->name('transaksi.laporan');

    });
    Route::get('/laporan-profitloss',[TransaksiController::class, 'laporan_profitloss']);

Route::middleware(['auth', UserMiddleware::class])->group(function () {
    // User routes
    Route::get('user', [UserController::class, 'index'])->name('user.index');
});

Route::get('dashboard', [DashboardController::class, 'index'])->name('dashboard.index');


// Route::middleware(['auth'])->group(function(){

// });



Route::post('logout', [AuthController::class, 'logout'])->name('logout');

Route::get('email/verify/{id}/{hash}', [AuthController::class, 'verify'])->name('verification.verify');
Route::get('/auth/google/redirect', function () {
    return Socialite::driver('google')->redirect();
})->name('google');

Route::get('/auth/google/callback', function () {
    // dd(Socialite::driver('google'));
    $googleUser = Socialite::driver('google')->user();
    // dd($googleUser);
    $user = User::where('email', $googleUser->getEmail())->first();

    if ($user) {
        if (empty($user->image) || !str_starts_with($user->image, 'images/')) {
            $user->image = $googleUser->getAvatar();
        }

        // if (is_null($user->email_verified_at)) {
        //     $user->email_verified_at = now();
        // }

        $user->save();
    } else {
        $user = User::create([
            'name' => $googleUser->getName(),
            'email' => $googleUser->getEmail(),
            'email_verified_at' => now(),
            'password' => Hash::make($googleUser->password),
            'entitas' => $googleUser->getName(),
            'image' => $googleUser->getAvatar(),
            'google_id' => $googleUser->getId()
        ]);
    }

    Auth::login($user);
    return redirect()->route('user.index');
});

// Route::get('/test-email', function () {
//     Mail::raw('Ini adalah tes pengiriman email dari Laravel', function ($message) {
//         $message->to('azizalmachzumi21@gmail.com')
//                 ->subject('Tes Pengiriman Email dari Laravel');
//     });

//     return 'Cek email untuk memastikan pengiriman berhasil!';
// });