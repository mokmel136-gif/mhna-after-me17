<?php

namespace App\Http\Controllers;

use App\Models\Order;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Validator;

class OrderController extends Controller
{
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'user_id' => 'required|exists:users,id', // Assuming user_id is passed, or auth()->id() if auth is used
            'provider_id' => 'nullable|exists:service_providers,id',
            'buyer_type' => 'required|in:user,provider',
            'seller_id' => 'nullable|exists:sellers,id',
            'description' => 'required|string',
            'date' => 'required|date',
            'location' => 'nullable|string',
            'latitude' => 'nullable|numeric',
            'longitude' => 'nullable|numeric',
            'status' => 'in:pending,processing,completed,cancelled', // Optional, defaults to pending
        ]);

        if ($validator->fails()) {
            return response()->json(['errors' => $validator->errors()], 422);
        }

        try {
            DB::beginTransaction();

            $order = Order::create([
                'user_id' => $request->user_id, // Or auth()->id()
                'provider_id' => $request->provider_id,
                'buyer_type' => $request->buyer_type,
                'seller_id' => $request->seller_id,
                'description' => $request->description,
                'date' => $request->date,
                'location' => $request->location,
                'latitude' => $request->latitude,
                'longitude' => $request->longitude,
                'status' => $request->status ?? 'pending',
            ]);

            DB::commit();

            return response()->json([
                'message' => 'Order created successfully',
                'order' => $order
            ], 201);

        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json(['error' => 'Failed to create order: ' . $e->getMessage()], 500);
        }
    }
}
