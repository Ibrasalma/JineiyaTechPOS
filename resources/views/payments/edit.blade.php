<!DOCTYPE html>
<html lang="en">
    @include('layouts.head')
    <body>
        <style>
            .hidden { display: none; }
        </style>

        <div class="main-wrapper">
            @include('layouts.header')
            @include('layouts.sidebar')

            <div class="page-wrapper">
                <div class="content">
                    <div class="page-header">
                        <div class="page-title">
                            <h4>Modifier Paiement - {{ $facture->numero_facture }}</h4>
                        </div>
                        <div class="page-btn">
                            <a href="{{ route('factures.index') }}" class="btn btn-added">
                                <img src="{{ asset('assets/img/icons/return1.svg') }}" alt="img" class="me-2">
                            </a>
                        </div>
                    </div>

                    @include('layouts.flash')

                    <div class="card">
                        <div class="card-body">
                            <form action="{{ route('payments.update', $payment->id) }}" id="paiementEditForm" method="post">
                                @csrf
                                @method('PUT')

                                <input type="hidden" name="facture_id" value="{{ $facture->id }}">

                                <div class="row">
                                    <div class="col-lg-4 col-sm-4 col-12">
                                        <div class="form-group">
                                            <label for="reste" style="font-weight:800px;">Montant A Payer</label>
                                            <input class="form-control" type="text" id="reste" value="{{ number_format($facture->reste, 2, ',', ' ') }}" readonly>
                                        </div>
                                    </div>

                                    <div class="col-lg-4 col-sm-4 col-12">
                                        <div class="form-group">
                                            <label for="versement" style="font-weight:800px;">Montant Reçu</label>
                                            <input class="form-control @error('versement') is-invalid @enderror" type="text" name="versement" id="versement" value="{{ old('versement', $payment->versement) }}">
                                            @error('versement')
                                                <span class="text-danger">{{ $message }}</span>
                                            @enderror
                                        </div>
                                    </div>

                                    <div class="col-lg-4 col-sm-4 col-12">
                                        <div class="form-group">
                                            <label for="paid_by" style="font-weight:800px;">Type Paiement</label>
                                            <select class="form-control @error('paid_by') is-invalid @enderror" name="paid_by" id="paid_by">
                                                <option value="">Selectionner le paiement</option>
                                                <option value="cash" {{ old('paid_by', $payment->paid_by) == 'cash' ? 'selected' : '' }}>Cash</option>
                                                <option value="check" {{ old('paid_by', $payment->paid_by) == 'check' ? 'selected' : '' }}>Check</option>
                                                <option value="orange money" {{ old('paid_by', $payment->paid_by) == 'orange money' ? 'selected' : '' }}>Orange Money</option>
                                            </select>
                                            @error('paid_by')
                                                <span class="text-danger">{{ $message }}</span>
                                            @enderror
                                        </div>
                                    </div>

                                    <div class="col-lg-12">
                                        <div class="form-group mb-0">
                                            <label for="note" style="font-weight:800px;">Note</label>
                                            <textarea class="form-control @error('note') is-invalid @enderror" name="note" id="note">{{ old('note', $payment->note) }}</textarea>
                                            @error('note')
                                                <span class="text-danger">{{ $message }}</span>
                                            @enderror
                                        </div>
                                    </div>
                                </div>

                                <div class="modal-footer mt-3">
                                    <button type="submit" class="btn btn-submit">Enregistrer</button>
                                    <a href="{{ route('factures.index') }}" class="btn btn-cancel">Fermer</a>
                                </div>
                            </form>
                        </div>
                    </div>

                    {{-- Optional: show the list of payments for this facture --}}
                    <div class="card mt-3">
                        <div class="card-body">
                            <h5>Historique des paiements</h5>
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th>#</th>
                                        <th>Versement</th>
                                        <th>Total payé</th>
                                        <th>Reste</th>
                                        <th>Date</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @foreach($payments as $p)
                                        <tr @if($p->id == $payment->id) class="table-warning" @endif>
                                            <td>{{ $p->id }}</td>
                                            <td>{{ number_format($p->versement, 2, ',', ' ') }}</td>
                                            <td>{{ number_format($p->total_paye, 2, ',', ' ') }}</td>
                                            <td>{{ number_format($p->reste, 2, ',', ' ') }}</td>
                                            <td>{{ $p->created_at }}</td>
                                        </tr>
                                    @endforeach
                                </tbody>
                            </table>
                        </div>
                    </div>

                </div>
            </div>
        </div>

        @include('layouts.scripts')
    </body>
</html>
