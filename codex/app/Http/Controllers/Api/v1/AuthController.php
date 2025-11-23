<?php

namespace App\Http\Controllers\Api\v1;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Models\UserAuth;
use App\Models\UserAccess;
use App\Models\UserPassword;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Str;

class AuthController extends Controller
{
    public function controlloUtente($utente)
    {
        $sale = hash("sha512", trim(Str::random(200)));
        
        $userAuth = UserAuth::where('user', $utente)->first();
        
        if ($userAuth) {
            // Utente esiste, prepara la sfida
            $userAuth->secretJWT = hash("sha512", trim(Str::random(200)));
            $userAuth->inizioSfida = time();
            $userAuth->save();

            // Aggiorna il sale nella password corrente
            $currentPassword = UserPassword::where('user_id', $userAuth->user_id)
                ->whereNull('deleted_at')
                ->first();
                
            if ($currentPassword) {
                $currentPassword->sale = $sale;
                $currentPassword->save();
            }

            return response()->json([
                'sale' => $sale,
                'sfida' => $userAuth->secretJWT
            ]);
        } else {
            // Utente non esiste
            return response()->json([
                'sale' => $sale
            ]);
        }
    }

    public function register(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'email' => 'required|email|unique:users',
            'password' => 'required|min:8',
            'name' => 'required',
            'surname' => 'required',
            'birth_date' => 'required|date',
            'country_code' => 'required',
            'region' => 'required',
            'city' => 'required',
            'address' => 'required',
            'zip_code' => 'required',
        ]);

        if ($validator->fails()) {
            return response()->json(['error' => $validator->errors()], 400);
        }

        try {
            // Crea l'utente principale
            $user = User::create([
                'name' => $request->name,
                'surname' => $request->surname,
                'email' => $request->email,
                'birth_date' => $request->birth_date,
                'country_code' => $request->country_code,
                'region' => $request->region,
                'city' => $request->city,
                'address' => $request->address,
                'zip_code' => $request->zip_code,
                'role' => 'user', // Fisso a 'user', non accetta dal request
                'subscription_plan' => 'free',
                'subscription_end_date' => null,
                'credits' => 0.00
            ]);

            // Crea record in users_auth
            $userAuth = UserAuth::create([
                'user_id' => $user->id,
                'user' => $request->email,
                'obbligoCambio' => false
            ]);

            // Crea la password con sale
            $sale = hash("sha512", trim(Str::random(200)));
            $passwordHash = hash("sha512", $request->password . $sale);

            UserPassword::create([
                'user_id' => $user->id,
                'psw' => $passwordHash,
                'sale' => $sale
            ]);

            // Registra il primo accesso
            UserAccess::create([
                'user_id' => $user->id,
                'autenticato' => true,
                'ip' => $request->ip()
            ]);

            return response()->json([
                'message' => 'User registered successfully',
                'user_id' => $user->id
            ], 201);

        } catch (\Exception $e) {
            return response()->json(['error' => 'Registration failed: ' . $e->getMessage()], 500);
        }
    }

    public function login(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'email' => 'required|email',
            'password' => 'required',
            'sfida' => 'required'
        ]);

        if ($validator->fails()) {
            return response()->json(['error' => $validator->errors()], 400);
        }

        try {
            $userAuth = UserAuth::where('user', $request->email)->first();
            
            if (!$userAuth || $userAuth->secretJWT !== $request->sfida) {
                // Registra tentativo fallito
                UserAccess::create([
                    'user_id' => $userAuth ? $userAuth->user_id : null,
                    'autenticato' => false,
                    'ip' => $request->ip()
                ]);
                return response()->json(['error' => 'Unauthorized'], 401);
            }

            // Verifica la password
            $currentPassword = UserPassword::where('user_id', $userAuth->user_id)
                ->whereNull('deleted_at')
                ->first();

            if (!$currentPassword) {
                return response()->json(['error' => 'Password not found'], 401);
            }

            $passwordHash = hash("sha512", $request->password . $currentPassword->sale);
            
            if ($passwordHash !== $currentPassword->psw) {
                // Registra tentativo fallito
                UserAccess::create([
                    'user_id' => $userAuth->user_id,
                    'autenticato' => false,
                    'ip' => $request->ip()
                ]);
                return response()->json(['error' => 'Unauthorized'], 401);
            }

            // Login riuscito - uso attempt invece di login
            $credentials = ['email' => $request->email, 'password' => $request->password];
            
            if (!$token = Auth::attempt($credentials)) {
                return response()->json(['error' => 'Unauthorized'], 401);
            }

            $user = Auth::user();
            
            // Registra accesso riuscito
            UserAccess::create([
                'user_id' => $user->id,
                'autenticato' => true,
                'ip' => $request->ip()
            ]);

            // Resetta la sfida
            $userAuth->secretJWT = null;
            $userAuth->inizioSfida = null;
            $userAuth->save();

            return response()->json([
                'token' => $token,
                'user_id' => $user->id,
                'role' => $user->role,
                'expires_in' => config('jwt.ttl') * 60
            ]);

        } catch (\Exception $e) {
            return response()->json(['error' => 'Login failed: ' . $e->getMessage()], 500);
        }
    }

    public function logout()
    {
        Auth::logout();
        return response()->json(['message' => 'Successfully logged out']);
    }
}