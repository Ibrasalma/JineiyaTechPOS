<?php

namespace App\Http\Controllers;

use App\Models\Expense;
use App\Models\ExpenseCategory;
use Illuminate\Http\Request;
use Carbon\Carbon;

class ExpenseController extends Controller
{
    public function __construct()
    {
        $this->middleware('auth.check');
    }
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index(Request $request)
    {
        $query = Expense::query();
        $categories_expenses = ExpenseCategory::all();
        if ($request->filled('reference')) {
            $query->where('reference', 'like', '%' . $request->input('reference') . '%');
        }

        if ($request->filled('expense_categories_id')) {
            $query->where('expense_categories_id', 'like', '%' . $request->input('expense_categories_id') . '%');
        }

        if ($request->filled('status')) {
            $query->where('status', 'like', '%' . $request->input('status') . '%');
        }

        if ($request->filled('amount')) {
            $query->where('amount', 'like', '%' . $request->input('amount') . '%');
        }

        if ($request->filled('created_at')) {
            $query->where('created_at', $request->input('created_at'));
        }

        $expenses = $query->get();
        return view('expenses.index', compact('expenses', 'categories_expenses'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        $categories = ExpenseCategory::all();
        $ref = "DEP".Carbon::now()->format('Ym').sprintf("%04d", Expense::count() + 1);
        return view('expenses.create', compact('categories', 'ref'));
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request)
    {

        $request->validate([
            'reference' => 'required|string|max:255|unique:expenses,reference',
            'expense_categories_id' => 'required|exists:expense_categories,id',
            'amount' => 'required|numeric',
            'status' => 'required|string',
            'description' => 'nullable|string',
        ],[
            'reference.required' => 'Le champ reference est obligatoire',
            'reference.string' => 'Le champ reference prend que des chaines de caractères',
            'reference.max' => 'Le champ reference prend au maximum 255 chaines de caractères',
            'reference.unique' => 'Le champ reference doit être unique, veuillez changer',
            'expense_categories_id.required' => 'Le champ expense_categories_id est obligatoire',
            'expense_categories_id.exists' => 'Le champ expense_categories_id doit être selectionné dans la liste',
            'amount.required' => 'Le champ amount est obligatoire',
            'amount.numeric' => 'Le champ amount prend que des chiffres',
            'status.required' => 'Le champ status est obligatoire',
            'status.string' => 'Le champ status prend que des chaines de caractères',
            'description.string' => 'Le champ description prend que des chaines de caractères',
        ]);

        try {
            Expense::create($request->all());

            return redirect()->route('expenses.index')->with('success', 'Expense crée avec succès.');
        } catch (\Throwable $th) {
            return redirect()->route('expenses.index')->with('error', 'Error lors de la création de cette dépense. '.$th->getMessage());
        }
    }

    /**
     * Display the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function show($id)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function edit(Expense $expense)
    {
        $categories = ExpenseCategory::all();
        return view('expenses.create', compact('expense', 'categories'));
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, Expense $expense)
    {
        $request->validate([
            'reference' => 'required|string|max:255|unique:expenses,reference,' . $expense->id,
            'expense_categories_id' => 'required|exists:expense_categories,id',
            'amount' => 'required|numeric',
            'status' => 'required|string',
            'description' => 'nullable|string',
        ],[
            'reference.required' => 'Le champ reference est obligatoire',
            'reference.string' => 'Le champ reference prend que des chaines de caractères',
            'reference.max' => 'Le champ reference prend au maximum 255 chaines de caractères',
            'reference.unique' => 'Le champ reference doit être unique, veuillez changer',
            'expense_categories_id.required' => 'Le champ expense_categories_id est obligatoire',
            'expense_categories_id.exists' => 'Le champ expense_categories_id doit être selectionné dans la liste',
            'amount.required' => 'Le champ amount est obligatoire',
            'amount.numeric' => 'Le champ amount prend que des chiffres',
            'status.required' => 'Le champ status est obligatoire',
            'status.string' => 'Le champ status prend que des chaines de caractères',
            'description.string' => 'Le champ description prend que des chaines de caractères',
        ]);

        try {
            $expense->update($request->all());

            return redirect()->route('expenses.index')->with('success', 'Expense mis à jour avec succès.');
        } catch (\Throwable $th) {
            return redirect()->route('expenses.index')->with('error', 'Error lors de la mise à jour de cette dépense. '.$th->getMessage());
        }
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  int  $id
     * @return \Illuminate\Http\Response
     */
    public function destroy(Expense $expense)
    {
        try {
            $expense->delete();
            return redirect()->route('expenses.index')->with('success', 'Expense supprimé avec succès.');
        } catch (\Throwable $th) {
            return redirect()->route('expenses.index')->with('error', 'Expense non supprimé à cause de cette erreur. '.$th->getMessage());
        }
    }
}
