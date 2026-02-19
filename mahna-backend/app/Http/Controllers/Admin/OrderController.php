<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Order;
use Illuminate\Http\Request;

class OrderController extends Controller
{
    public function index()
    {
        $orders = Order::with(['user', 'provider'])->latest()->paginate(10);
        return view('admin.orders.index', compact('orders'));
    }

    public function show($id)
    {
        $order = Order::with(['user', 'provider'])->findOrFail($id);
        return view('admin.orders.show', compact('order'));
    }

    public function updateStatus(Request $request, $id)
    {
        $request->validate([
            'status' => 'required|in:pending,processing,completed,cancelled'
        ]);

        $order = Order::findOrFail($id);
        $order->update(['status' => $request->status]);

        return redirect()->back()->with('success', 'Order status updated successfully.');
    }

    /**
     * Join Requests (Providers & Sellers)
     */
    public function joinRequests()
    {
        $requests = \App\Models\User::where('approval_status', \App\Models\User::STATUS_PENDING)
            ->whereIn('user_type', [\App\Models\User::TYPE_PROVIDER, \App\Models\User::TYPE_SELLER])
            ->with(['serviceProvider.mainCategory', 'seller'])
            ->latest()
            ->paginate(15);

        return view('admin.orders.join_requests', compact('requests'));
    }

    public function approve($id)
    {
        $user = \App\Models\User::findOrFail($id);
        $user->update([
            'approval_status' => \App\Models\User::STATUS_APPROVED,
            'is_active' => true
        ]);

        return redirect()->back()->with('success', 'تم قبول الطلب وتفعيل الحساب بنجاح.');
    }

    public function reject(Request $request, $id)
    {
        $user = \App\Models\User::findOrFail($id);
        $user->update([
            'approval_status' => \App\Models\User::STATUS_REJECTED,
            'is_active' => false,
            'rejection_reason' => $request->reason
        ]);

        return redirect()->back()->with('success', 'تم رفض الطلب.');
    }
}
