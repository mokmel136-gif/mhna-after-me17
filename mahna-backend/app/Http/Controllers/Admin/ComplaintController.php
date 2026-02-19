<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Complaint;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class ComplaintController extends Controller
{
    /**
     * Display a listing of complaints (Admin).
     */
    public function index()
    {
        $complaints = Complaint::with(['user'])->latest()->paginate(10);
        return view('admin.orders.complaints', compact('complaints'));
    }

    /**
     * Store a new complaint (API).
     */
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'user_id' => 'required|exists:users,user_id',
            'type' => 'required|in:complaint,suggestion',
            'subject' => 'required|string|max:255',
            'message' => 'required|string',
        ]);

        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }

        $complaint = Complaint::create($request->all());

        return response()->json([
            'message' => 'تم استلام طلبك بنجاح، شكراً لتواصلك معنا.',
            'data' => $complaint
        ], 201);
    }

    /**
     * Update complaint status (Admin).
     */
    public function updateStatus(Request $request, $id)
    {
        $complaint = Complaint::findOrFail($id);
        $complaint->update(['status' => $request->status]);
        return redirect()->back()->with('success', 'Complaint status updated.');
    }
}
