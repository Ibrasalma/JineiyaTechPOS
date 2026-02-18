<!DOCTYPE html>
<html lang="en">
    @include('layouts.head')
    <body>
        <div id="global-loader">
            <div class="whirly-loader"> </div>
        </div>

        <div class="main-wrapper">
            @include('layouts.header')
            @include('layouts.sidebar')
            <div class="page-wrapper">
                <div class="content">
                    <div class="page-header">
                        <div class="page-title">
                            <h4>Paiements : {{ $facture->numero_facture }}</h4>
                            <h6>Gerer vos Paiements</h6>
                        </div>
                        <div class="page-btn">
                            <a href="{{ route('factures.index') }}"  class="btn btn-added"><img src="{{ asset('assets/img/icons/return1.svg') }}" alt="img"></a>
                        </div>
                    </div>
                    @include('layouts.flash')
                    <div class="card">
                        <div class="card-body">
                            <div class="table-top">
                                <div class="search-set">
                                    <div class="search-input">
                                        <a class="btn btn-searchset"><img src="{{ asset('assets/img/icons/search-white.svg') }}" alt="img"></a>
                                    </div>
                                </div>
                            </div>
                            <div class="table-responsive">
                                <table class="table  datanew">
                                    <thead>
                                        <tr>
                                            <th>Date</th>
                                            <th>Reference</th>
                                            <th>Montant versé</th>
                                            <th>Total versé</th>
                                            <th>reste</th>
                                            <th>Paid By	</th>
                                            <th>Note	</th>
                                            <th>Admin</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                    @php
                                        $payements = App\Models\Payment::where('facture_id', $facture->id)->get();
                                    @endphp
                                    @if ($payements->isNotEmpty())
                                        @foreach ($payements as $item)
                                        <tr class="bor-b1">
                                        <td>{{ $item->created_at }}</td>
                                        <td>{{ $item->numeroFacture }}</td>
                                        <td>{{ $item->versement }}</td>
                                        <td>{{ $item->total_paye }}</td>
                                        <td>{{ $item->reste }}</td>
                                        <td>{{ $item->paid_by }}</td>
                                        <td>{{ $item->note }}</td>
                                        <td>
                                            @if ($item->reste > 0)
                                            <a class="me-3" href="{{ route('payments.edit', $item->id) }}">
                                                <img src="{{ asset('assets/img/icons/edit.svg') }}" alt="img">
                                            </a>
                                            <a
                                                type="button"
                                                class="me-3 deleteButtionItem"
                                                data-bs-toggle="modal"
                                                data-id="{{ $item->numeroFacture }}"
                                                data-bs-target="#confirmDeleteModal"
                                                onclick="setDeleteFormAction('{{ route('payments.destroy', $item->id) }}')">
                                                <img src="{{ asset('assets/img/icons/delete.svg') }}" alt="img">
                                            </a>
                                            @else
                                            No action
                                            @endif
                                        </td>
                                        </tr>
                                        @endforeach
                                    @endif
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        @include('layouts.scripts')
        @include('proformas.delete')
    </body>
</html>

