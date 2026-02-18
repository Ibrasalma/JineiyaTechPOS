<?php

namespace App\Http\Controllers;

use App\Models\Customer;
use App\Models\Facture;
use App\Models\Payment;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\DB;

class PaymentController extends Controller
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
        $factures = Facture::all();
        $query = Payment::query();

        if ($request->filled('facture_id')) {
            $query->where('facture_id', 'like', '%' . $request->input('facture_id') . '%');
        }

        if ($request->filled('paid_by')) {
            $query->where('paid_by', 'like', '%' . $request->input('paid_by') . '%');
        }

        if ($request->filled('created_at')) {
            $query->where('created_at', $request->input('created_at'));
        }

        $dataTable = $query->get();
        return view('payments.index', compact('dataTable', 'factures'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        //
    }

    public function creation($id){
        $facture = Facture::find($id);
        // dd($depot);
        return view('factures.addPayment', compact('facture'));
    }

    public function voir($id){
        $facture = Facture::find($id);
        // dd($depot);
        return view('factures.showPayment', compact('facture'));
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'paid_by' => 'required',
            'versement' => 'required|numeric',
            'note' => 'nullable|string',
        ],[
            'paid_by.required' => 'Veuillez selectionner le moyen de paiement',
            'versement.required' => 'Veuillez entrer un montant, à la rigueure 0',
        ]);

        try {
            $old = Payment::where('facture_id', $request->facture_id)->orderBy('id', 'DESC')->first();
            $total_paye = $old->total_paye + $request->versement;
            $reste = $old->reste - $request->versement;
            if ($reste >= 0) {
               // dd($old);
                Payment::create([
                    "facture_id" => $request->facture_id,
                    "versement" => $request->versement,
                    "paid_by" => $request->paid_by,
                    "note" => $request->note,
                    "total_paye" => $total_paye,
                    "reste" => $reste
                ]);
            }
            //dd($old, $total_paye, $reste);
            if($reste == 0){
                $factu = Facture::where('id', $request->facture_id);
                $factu->update([
                    'avance' => $total_paye,
                    'statut'=>'payé',
                    'reste'=>$reste
                ]);
                $client_id = $factu->first()->customer_id;
                $client = Customer::where('id',$client_id)->first()->customerName;
                $sms = "Facture ".$factu->first()->numero_facture." mis à jour et le montant total a été payée, merci au client ".$client;
                session(['success' => $sms]);
                return redirect()->route('factures.index');
            }
            elseif ($reste > 0) {
                $factu = Facture::where('id',$request->facture_id);
                $factu->update([
                    'avance' => $total_paye,
                    'statut'=>'partial',
                    'reste'=>$reste
                ]);
                $sms = "Le montant de ".$request->versement." a été versé au compte de la facture ".$factu->first()->numero_facture.".";
                session(['success' => $sms]);
                return redirect()->route('factures.index');
            } else {
                $sms = "Le montant ne peut pas être négatif ou supérieur au montant total";
                session(['success' => $sms]);
                return redirect()->route('factures.index');
            }

        } catch (\Throwable $th) {
            return back()->with('fall', 'une erreur lors de lajout, voici le message : '.$th->getMessage());
        }
    }

    /**
     * Display the specified resource.
     *
     * @param  \App\Models\Payment  $payment
     * @return \Illuminate\Http\Response
     */
    public function show(Payment $payment)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  \App\Models\Payment  $payment
     * @return \Illuminate\Http\Response
     */
    public function edit($id)
    {
        $payment = Payment::findOrFail($id);
        $facture = Facture::findOrFail($payment->facture_id);

        // load all payments for display if you want
        $payments = Payment::where('facture_id', $facture->id)->orderBy('id', 'asc')->get();

        return view('payments.edit', compact('payment', 'facture', 'payments'));
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \App\Models\Payment  $payment
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, $id)
    {
        $validator = Validator::make($request->all(), [
            'paid_by'   => 'required',
            'versement' => 'required|numeric|min:0',
            'note'      => 'nullable|string',
        ], [
            'paid_by.required' => 'Veuillez selectionner le moyen de paiement',
            'versement.required' => 'Veuillez entrer un montant, à la rigueur 0',
        ]);

        if ($validator->fails()) {
            return redirect()->back()->withErrors($validator)->withInput();
        }

        DB::beginTransaction();

        try {
            $paymentToEdit = Payment::findOrFail($id);
            $facture = Facture::findOrFail($paymentToEdit->facture_id);

            // Load all payments for this facture in ascending order (oldest -> newest)
            $payments = Payment::where('facture_id', $facture->id)->orderBy('id', 'asc')->get();

            if ($payments->isEmpty()) {
                DB::rollBack();
                return redirect()->back()->with('error', 'Aucune paiement trouvé pour cette facture.');
            }

            // Determine invoice total.
            // Prefer explicit facture total if exists (uncomment and change 'total' to your column):
            // $invoiceTotal = $facture->total; 
            // otherwise compute from the first payment (first->total_paye + first->reste)
            $first = $payments->first();
            $invoiceTotal = ($first->total_paye ?? 0) + ($first->reste ?? 0);

            // Replace the versement value for the edited payment in the in-memory collection
            // We'll accumulate from the start and update each DB row.
            $editedVersement = (float) $request->versement;

            // Validate that the final cumulative sum won't exceed invoice total
            // Build temporary cumulative with replacement
            $tempCum = 0;
            foreach ($payments as $p) {
                if ($p->id == $paymentToEdit->id) {
                    $tempCum += $editedVersement;
                } else {
                    $tempCum += (float) $p->versement;
                }
            }

            if ($tempCum > $invoiceTotal) {
                DB::rollBack();
                return redirect()->back()->with('error', 'Le total cumulé des versements dépasse le montant de la facture.')->withInput();
            }

            // Now update rows in order, computing total_paye and reste for each
            $cumulative = 0;
            foreach ($payments as $p) {
                if ($p->id == $paymentToEdit->id) {
                    $p->versement = $editedVersement;
                    $p->paid_by = $request->paid_by;
                    $p->note = $request->note;
                }

                // accumulate using (possibly modified) versement
                $cumulative += (float) $p->versement;
                $p->total_paye = $cumulative;
                $p->reste = $invoiceTotal - $cumulative;

                // Keep values non-negative
                if ($p->reste < 0) {
                    DB::rollBack();
                    return redirect()->back()->with('error', 'Calcul du reste impossible (valeur négative).')->withInput();
                }

                // persist each payment row
                $p->save();
            }

            // Update facture based on the last payment's reste
            $last = $payments->last();
            $finalReste = $last->reste;
            $newStatut = ($finalReste == 0) ? 'payé' : 'partial';

            $facture->update([
                'avance' => $cumulative,
                'reste' => $finalReste,
                'statut' => $newStatut,
            ]);

            // Optional: prepare success message with client name
            try {
                $clientName = optional($facture->customer)->customerName ?? null;
                if ($newStatut === 'payé') {
                    $sms = "Facture {$facture->numero_facture} mise à jour et le montant total a été payé" . ($clientName ? ", client: {$clientName}" : "");
                } else {
                    $sms = "Paiement modifié. Reste de la facture {$facture->numero_facture} : {$finalReste}";
                }
            } catch (\Throwable $t) {
                $sms = "Paiement modifié avec succès.";
            }

            DB::commit();
            return redirect()->route('factures.index')->with('success', $sms);

        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException $e) {
            DB::rollBack();
            return redirect()->back()->with('error', 'Paiement ou facture non trouvé.');
        } catch (\Throwable $th) {
            DB::rollBack();
            \Log::error('Error updating payment: '.$th->getMessage());
            return redirect()->back()->with('error', 'Une erreur est survenue lors de la mise à jour : '.$th->getMessage());
        }
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  \App\Models\Payment  $payment
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        DB::beginTransaction();

        try {
            $payment = Payment::findOrFail($id);
            $facture = Facture::findOrFail($payment->facture_id);

            // Delete the selected payment
            $payment->delete();

            // Get all remaining payments for this facture
            $payments = Payment::where('facture_id', $facture->id)
                ->orderBy('id', 'asc')
                ->get();

            // If no payments left, reset facture status to unpaid (pending)
            if ($payments->isEmpty()) {
                $facture->update([
                    'reste' => $facture->montant ?? 0, // replace 'montant' by your total column name
                    'statut' => 'pending',
                ]);

                DB::commit();
                return redirect()->route('factures.index')->with('success', 'Paiement supprimé et facture réinitialisée.');
            }

            // Recalculate totals based on invoice total
            // If your Facture has a total column (ex: montant, total, grand_total), use that instead
            $invoiceTotal = ($payments->first()->total_paye ?? 0) + ($payments->first()->reste ?? 0);
            if (isset($facture->montant)) {
                $invoiceTotal = $facture->montant;
            }

            $cumulative = 0;
            foreach ($payments as $p) {
                $cumulative += (float) $p->versement;
                $p->total_paye = $cumulative;
                $p->reste = $invoiceTotal - $cumulative;
                $p->save();
            }

            // Update facture’s reste and statut
            $lastPayment = $payments->last();
            $finalReste = $lastPayment->reste;
            $staut = 'pending';
            if ($finalReste == 0) {
                $statut = 'paye';
            } elseif ($finalReste > 0) {
                $statut = 'partial';
            }
            $facture->update([
                'reste' => $finalReste,
                'statut' => $statut,
            ]);

            DB::commit();

            return redirect()->route('factures.index')->with('success', 'Paiement supprimé et totaux mis à jour avec succès.');
        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException $e) {
            DB::rollBack();
            return redirect()->back()->with('error', 'Paiement ou facture introuvable.');
        } catch (\Throwable $th) {
            DB::rollBack();
            \Log::error('Erreur suppression paiement: '.$th->getMessage());
            return redirect()->back()->with('error', 'Une erreur est survenue: '.$th->getMessage());
        }
    }
}
