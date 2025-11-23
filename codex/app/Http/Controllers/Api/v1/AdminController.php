<?php

namespace App\Http\Controllers\Api\v1;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Models\Movie;
use App\Models\Series;
use App\Models\Episode;
use App\Models\Category;
use App\Models\Watchlist;
use App\Models\WatchHistory;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;

class AdminController extends Controller
{
    // ==================== USERS ====================
    public function getUser($id)
    {
        $user = User::find($id);

        if (!$user) {
            return response()->json(['error' => 'User not found'], 404);
        }

        return response()->json([
            'id' => $user->id,
            'email' => $user->email,
            'name' => $user->name,
            'surname' => $user->surname,
            'birth_date' => $user->birth_date,
            'subscription_plan' => $user->subscription_plan,
            'subscription_end_date' => $user->subscription_end_date,
            'credits' => $user->credits,
            'role' => $user->role,
            'payment_methods' => $user->paymentMethods,
            'ip_address' => request()->ip(),
            'device_info' => request()->userAgent(),
            'account_status' => 'active'
        ]);
    }

    public function updateUser(Request $request, $id)
    {
        $user = User::find($id);

        if (!$user) {
            return response()->json(['error' => 'User not found'], 404);
        }

        $validator = Validator::make($request->all(), [
            'name' => 'sometimes|required',
            'surname' => 'sometimes|required',
            'email' => 'sometimes|required|email|unique:users,email,' . $id,
            'subscription_plan' => 'sometimes|in:free,premium,vip',
            'role' => 'sometimes|in:guest,user,admin',
            'credits' => 'sometimes|numeric|min:0'
        ]);

        if ($validator->fails()) {
            return response()->json(['error' => $validator->errors()], 400);
        }

        $user->update($request->all());

        return response()->json(['message' => 'User updated successfully']);
    }

    public function deleteUser($id)
    {
        $user = User::find($id);

        if (!$user) {
            return response()->json(['error' => 'User not found'], 404);
        }

        $user->delete();

        return response()->json(['message' => 'User deleted successfully']);
    }

    // ==================== MOVIES ====================
    public function addMovie(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'title' => 'required',
            'genre' => 'required',
            'description' => 'required',
            'director' => 'required',
            'release_year' => 'required|integer',
            'duration' => 'required|integer',
            'poster' => 'required|string',
            'trailer_url' => 'required|url'
        ]);

        if ($validator->fails()) {
            return response()->json(['error' => $validator->errors()], 400);
        }

        $movie = Movie::create([
            'title' => $request->title,
            'movie_genre' => $request->genre,
            'description' => $request->description,
            'director' => $request->director,
            'release_year' => $request->release_year,
            'duration' => $request->duration,
            'poster' => $request->poster,
            'youtube_link' => $request->trailer_url
        ]);

        return response()->json([
            'id' => $movie->id,
            'message' => 'Movie added successfully'
        ], 201);
    }

    public function updateMovie(Request $request, $id)
    {
        $movie = Movie::find($id);

        if (!$movie) {
            return response()->json(['error' => 'Movie not found'], 404);
        }

        $validator = Validator::make($request->all(), [
            'title' => 'sometimes|required',
            'movie_genre' => 'sometimes|required',
            'description' => 'sometimes|required',
            'director' => 'sometimes|required',
            'release_year' => 'sometimes|integer',
            'duration' => 'sometimes|integer',
            'poster' => 'sometimes|string',
            'youtube_link' => 'sometimes|url'
        ]);

        if ($validator->fails()) {
            return response()->json(['error' => $validator->errors()], 400);
        }

        $movie->update($request->all());

        return response()->json(['message' => 'Movie updated successfully']);
    }

    public function deleteMovie($id)
    {
        $movie = Movie::find($id);

        if (!$movie) {
            return response()->json(['error' => 'Movie not found'], 404);
        }

        // Elimina anche dalla watchlist degli utenti
        Watchlist::where('content_id', $id)
            ->where('content_type', 'movie')
            ->delete();

        // Elimina dalla cronologia di visualizzazione
        WatchHistory::where('content_id', $id)
            ->where('content_type', 'movie')
            ->delete();

        // ELIMINAZIONE FORZATA
        $movie->forceDelete();

        return response()->json([
            'message' => 'Movie permanently deleted successfully',
            'deleted_id' => $id
        ]);
    }

    // ==================== SERIES ====================
    public function addSeries(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'title' => 'required',
            'genre' => 'required',
            'description' => 'required',
            'director' => 'required',
            'release_year' => 'required|integer',
            'duration' => 'required|integer',
            'seasons' => 'required|integer',
            'episodes' => 'required|integer',
            'poster' => 'required|string',
            'trailer_url' => 'required|url'
        ]);

        if ($validator->fails()) {
            return response()->json(['error' => $validator->errors()], 400);
        }

        $series = Series::create([
            'title' => $request->title,
            'series_genre' => $request->genre,
            'description' => $request->description,
            'director' => $request->director,
            'release_year' => $request->release_year,
            'duration' => $request->duration,
            'poster' => $request->poster,
            'youtube_link' => $request->trailer_url,
            'seasons' => $request->seasons,
            'episodes' => $request->episodes
        ]);

        return response()->json([
            'id' => $series->id,
            'message' => 'Series added successfully'
        ], 201);
    }

    public function updateSeries(Request $request, $id)
    {
        $series = Series::find($id);

        if (!$series) {
            return response()->json(['error' => 'Series not found'], 404);
        }

        $validator = Validator::make($request->all(), [
            'title' => 'sometimes|required',
            'series_genre' => 'sometimes|required',
            'description' => 'sometimes|required',
            'director' => 'sometimes|required',
            'release_year' => 'sometimes|integer',
            'duration' => 'sometimes|integer',
            'seasons' => 'sometimes|integer',
            'episodes' => 'sometimes|integer',
            'poster' => 'sometimes|string',
            'youtube_link' => 'sometimes|url'
        ]);

        if ($validator->fails()) {
            return response()->json(['error' => $validator->errors()], 400);
        }

        $series->update($request->all());

        return response()->json(['message' => 'Series updated successfully']);
    }

    public function deleteSeries($id)
    {
        $series = Series::find($id);

        if (!$series) {
            return response()->json(['error' => 'Series not found'], 404);
        }

        // Elimina prima tutti gli episodi correlati
        Episode::where('series_id', $id)->forceDelete();

        // Elimina dalla watchlist degli utenti
        Watchlist::where('content_id', $id)
            ->where('content_type', 'series')
            ->delete();

        // Elimina dalla cronologia di visualizzazione
        WatchHistory::where('content_id', $id)
            ->where('content_type', 'series')
            ->delete();

        // ELIMINAZIONE FORZATA
        $series->forceDelete();

        return response()->json([
            'message' => 'Series and all related episodes permanently deleted successfully',
            'deleted_series_id' => $id
        ]);
    }

    // ==================== EPISODES ====================
    public function addEpisode(Request $request, $seriesId, $seasonNumber)
    {
        $validator = Validator::make($request->all(), [
            'title' => 'required',
            'description' => 'required',
            'duration' => 'required|integer',
            'episode_number' => 'required|integer',
            'video' => 'required|string'
        ]);

        if ($validator->fails()) {
            return response()->json(['error' => $validator->errors()], 400);
        }

        $series = Series::find($seriesId);
        if (!$series) {
            return response()->json(['error' => 'Series not found'], 404);
        }

        $episode = Episode::create([
            'series_id' => $seriesId,
            'season_number' => $seasonNumber,
            'episode_number' => $request->episode_number,
            'title' => $request->title,
            'description' => $request->description,
            'duration' => $request->duration,
            'streaming_url' => $request->video
        ]);

        return response()->json([
            'episode_id' => $episode->id,
            'message' => 'Episode added successfully'
        ], 201);
    }

    public function updateEpisode(Request $request, $id)
    {
        $episode = Episode::find($id);

        if (!$episode) {
            return response()->json(['error' => 'Episode not found'], 404);
        }

        $validator = Validator::make($request->all(), [
            'title' => 'sometimes|required',
            'description' => 'sometimes|required',
            'duration' => 'sometimes|integer',
            'episode_number' => 'sometimes|integer',
            'season_number' => 'sometimes|integer',
            'streaming_url' => 'sometimes|url'
        ]);

        if ($validator->fails()) {
            return response()->json(['error' => $validator->errors()], 400);
        }

        $episode->update($request->all());

        return response()->json(['message' => 'Episode updated successfully']);
    }

    public function deleteEpisode($id)
    {
        $episode = Episode::find($id);

        if (!$episode) {
            return response()->json(['error' => 'Episode not found'], 404);
        }

        // Elimina dalla cronologia di visualizzazione
        WatchHistory::where('content_id', $id)
            ->where('content_type', 'episode')
            ->delete();

        // ELIMINAZIONE FORZATA
        $episode->forceDelete();

        return response()->json([
            'message' => 'Episode permanently deleted successfully',
            'deleted_episode_id' => $id
        ]);
    }

    // ==================== CATEGORIES ====================
    public function addCategory(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'name' => 'required|unique:categories',
            'description' => 'sometimes'
        ]);

        if ($validator->fails()) {
            return response()->json(['error' => $validator->errors()], 400);
        }

        $category = Category::create([
            'name' => $request->name,
            'description' => $request->description
        ]);

        return response()->json([
            'id' => $category->id,
            'message' => 'Category added successfully'
        ], 201);
    }

    public function updateCategory(Request $request, $id)
    {
        $category = Category::find($id);

        if (!$category) {
            return response()->json(['error' => 'Category not found'], 404);
        }

        $validator = Validator::make($request->all(), [
            'name' => 'sometimes|required|unique:categories,name,' . $id,
            'description' => 'sometimes'
        ]);

        if ($validator->fails()) {
            return response()->json(['error' => $validator->errors()], 400);
        }

        $category->update($request->all());

        return response()->json(['message' => 'Category updated successfully']);
    }

    public function deleteCategory($id)
    {
        $category = Category::find($id);

        if (!$category) {
            return response()->json(['error' => 'Category not found'], 404);
        }

        $category->delete();

        return response()->json(['message' => 'Category deleted successfully']);
    }

    // ==================== STATISTICS ====================
    public function getStats()
    {
        $totalUsers = User::count();
        $activeSubscriptions = User::where('subscription_plan', '!=', 'free')->count();
        $totalMovies = Movie::count();
        $totalSeries = Series::count();
        $totalEpisodes = Episode::count();
        $totalCategories = Category::count();

        // Esempio di film più visto
        $mostWatched = Movie::limit(5)->get()->map(function ($movie) {
            return [
                'id' => $movie->id,
                'title' => $movie->title,
                'views' => rand(1000, 50000)
            ];
        });

        // Utenti recenti
        $recentUsers = User::orderBy('created_at', 'desc')
            ->limit(5)
            ->get()
            ->map(function ($user) {
                return [
                    'id' => $user->id,
                    'name' => $user->name,
                    'email' => $user->email,
                    'joined_at' => $user->created_at
                ];
            });

        return response()->json([
            'total_users' => $totalUsers,
            'active_subscriptions' => $activeSubscriptions,
            'total_movies' => $totalMovies,
            'total_series' => $totalSeries,
            'total_episodes' => $totalEpisodes,
            'total_categories' => $totalCategories,
            'monthly_revenue' => 120000,
            'most_watched' => $mostWatched,
            'recent_users' => $recentUsers
        ]);
    }
}