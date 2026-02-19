<?php

use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return view('admin.auth.login');
})->name('admin.login');

Route::post('/admin/login', function (\Illuminate\Http\Request $request) {
    $credentials = $request->validate([
        'email' => ['required', 'email'],
        'password' => ['required'],
    ]);

    if (Auth::attempt($credentials)) {
        $request->session()->regenerate();
        return redirect()->intended('admin/dashboard');
    }

    return back()->withErrors([
        'email' => 'The provided credentials do not match our records.',
    ])->onlyInput('email');
})->name('admin.login.submit');

Route::middleware('auth')->prefix('admin')->name('admin.')->group(function () {
    Route::get('/dashboard', function () {
        return view('admin.dashboard');
    })->name('dashboard');

    // Users Management
    Route::resource('users', \App\Http\Controllers\Admin\UserController::class);

    // Services Management
    Route::resource('services', \App\Http\Controllers\Admin\ServiceController::class);

    // AI Assistant Management
    Route::prefix('ai')->name('ai.')->group(function () {
        Route::get('/dashboard', [\App\Http\Controllers\Admin\AiController::class, 'dashboard'])->name('dashboard');
        Route::post('/toggle', [\App\Http\Controllers\Admin\AiController::class, 'toggle'])->name('toggle');

        // Knowledge Base
        Route::post('/knowledge', [\App\Http\Controllers\Admin\AiController::class, 'knowledgeStore'])->name('knowledge.store');
        Route::put('/knowledge/{id}', [\App\Http\Controllers\Admin\AiController::class, 'knowledgeUpdate'])->name('knowledge.update');
        Route::delete('/knowledge/{id}', [\App\Http\Controllers\Admin\AiController::class, 'knowledgeDestroy'])->name('knowledge.destroy');

        // Sessions
        Route::get('/sessions', [\App\Http\Controllers\Admin\AiController::class, 'sessionsIndex'])->name('sessions.index');
        Route::get('/sessions/{id}', [\App\Http\Controllers\Admin\AiController::class, 'sessionsShow'])->name('sessions.show');
    });

    Route::post('/logout', function (\Illuminate\Http\Request $request) {
        Auth::logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();
        return redirect('/admin/login');
    })->name('logout');
});


Route::get('/test-chat', function () {
    return view('chat_test');
});
Route::get('/chat2', function () {
    return view('chat-test2');
});