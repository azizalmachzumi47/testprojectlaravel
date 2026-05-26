@extends('layouts.app')

@section('title', 'Transaksi')

@section('content')
    <a href="" class="btn btn-primary mb-3" data-toggle="modal" data-target="#newModal">
        Add New Transaksi
    </a>
    <div class="row">
        <div class="col-md-12">
            <section class="panel">

                <div class="panel-body">

                    <table class="table table-bordered table-striped mb-none" id="datatable-default">
                        <thead>
                            <tr>
                                <th scope="col">#</th>
                                <th scope="col">Tanggal</th>
                                <th scope="col">COA Kode</th>
                                <th scope="col">COA Nama</th>
                                <th scope="col">Desc</th>
                                <th scope="col">Debit</th>
                                <th scope="col">Credit</th>
                                <th scope="col">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach ($transaksi as $items)
                                <tr>
                                    <td>{{ $loop->iteration }}</td>
                                    <td>{{ $items->tanggal }}</td>
                                    <td>{{ $items->coa_kode }}</td>
                                    <td>{{ $items->coa_nama }}</td>
                                    <td>{{ $items->desc }}</td>
                                    <td>{{ $items->debit }}</td>
                                    <td>{{ $items->credit }}</td>
                                    <td>
                                        <button class="btn btn-warning btn-sm" data-toggle="modal"
                                            data-target="#edit{{ $items->id_transaksi }}">
                                            <i class="fa fa-edit"></i>
                                        </button>
                                        <button class="btn btn-danger btn-sm" data-toggle="modal"
                                            data-target="#delete{{ $items->id_transaksi }}">
                                            <i class="fa fa-trash-o"></i>
                                        </button>
                                    </td>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>

                </div>
            </section>
        </div>

    </div>

    <!-- Modal -->
    <div class="modal fade" id="newModal" tabindex="-1" role="dialog" aria-labelledby="newModalLabel" aria-hidden="true">

        <div class="modal-dialog" role="document">
            <div class="modal-content">

                <div class="modal-header">
                    <h5 class="modal-title" id="newModalLabel">
                        Add New Transaksi
                    </h5>

                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">

                        <span aria-hidden="true">&times;</span>

                    </button>
                </div>

                <form action="{{ route('transaksi.addtransaksi') }}" method="POST">

                    @csrf

                    <div class="modal-body">

                        <div class="form-group">

                            <label>Tanggal</label>
                            <input type="date" class="form-control" id="date" name="date" required>

                            <label class="mt-3">Kode</label>
                            <select name="kode" id="kode" class="form-control" required>
                                <option value="">
                                    -- Pilih Kode --
                                </option>
                                @foreach ($m_chart_ofaccount as $coa)
                                    <option value="{{ $coa->kode }}" data-nama="{{ $coa->nama }}">
                                        {{ $coa->kode }}
                                    </option>
                                @endforeach
                            </select>

                            <label class="mt-3">Nama</label>
                            <input type="text" class="form-control" id="nama" name="nama" placeholder="Nama"
                                readonly>

                            <label class="mt-3">Desc</label>
                            <input type="text" class="form-control" id="desc" name="desc" placeholder="Desc"
                                required>

                            <label class="mt-3">Debit</label>
                            <input type="number" min="0" class="form-control" id="debit" name="debit"
                                placeholder="Debit" required>

                            <label class="mt-3">Credit</label>
                            <input type="number" min="0" class="form-control" id="credit" name="credit"
                                placeholder="Credit">
                        </div>

                    </div>

                    <div class="modal-footer">

                        <button type="button" class="btn btn-secondary" data-dismiss="modal">

                            Close

                        </button>

                        <button type="submit" class="btn btn-primary">

                            Add

                        </button>

                    </div>

                </form>

            </div>
        </div>
    </div>

    <!-- Modal Edit -->
    @foreach ($transaksi as $items)
        <div class="modal fade" id="edit{{ $items->id_transaksi }}" tabindex="-1" role="dialog"
            aria-labelledby="editModalLabel{{ $items->id_transaksi }}" aria-hidden="true">

            <div class="modal-dialog" role="document">

                <div class="modal-content">

                    <div class="modal-header">

                        <h5 class="modal-title" id="editModalLabel{{ $items->id_transaksi }}">
                            Edit Transaksi
                        </h5>

                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">

                            <span aria-hidden="true">&times;</span>

                        </button>

                    </div>

                    <div class="modal-body">

                        <form action="{{ route('transaksi.edittransaksi_action', $items->id_transaksi) }}"
                            method="POST">

                            @csrf
                            @method('POST')

                            <div class="form-group">
                                <label>Tanggal</label>
                                <input type="date" name="tanggal" value="{{ $items->tanggal }}"
                                    class="form-control">
                            </div>

                            <div class="form-group">
                                <label>Kode COA</label>
                                <select name="id_mchart_ofaccount" class="form-control select-kode-edit">
                                    <option value="">
                                        -- Pilih Kode --
                                    </option>
                                    @foreach ($m_chart_ofaccount as $coa)
                                        <option value="{{ $coa->id_mchart_ofaccount }}" data-nama="{{ $coa->nama }}"
                                            {{ $items->id_mchart_ofaccount == $coa->id_mchart_ofaccount ? 'selected' : '' }}>
                                            {{ $coa->kode }}
                                        </option>
                                    @endforeach
                                </select>
                            </div>

                            <div class="form-group">
                                <label>Nama COA</label>
                                <input type="text" name="nama" value="{{ $items->coa_nama }}"
                                    class="form-control nama-coa" readonly>
                            </div>

                            <div class="form-group">
                                <label>Desc</label>
                                <input type="text" name="desc" value="{{ $items->desc }}" class="form-control"
                                    required>
                            </div>

                            <div class="form-group">
                                <label>Debit</label>
                                <input type="number" min="0" name="debit" value="{{ $items->debit }}"
                                    class="form-control">
                            </div>

                            <div class="form-group">
                                <label>Credit</label>
                                <input type="number" min="0" name="credit" value="{{ $items->credit }}"
                                    class="form-control">
                            </div>

                            <div class="modal-footer">
                                <button type="button" class="btn btn-secondary" data-dismiss="modal">
                                    Close
                                </button>

                                <button type="submit" class="btn btn-primary">
                                    Save changes
                                </button>
                            </div>
                        </form>

                    </div>

                </div>

            </div>

        </div>
    @endforeach

    <!-- Modal Delete -->
    @foreach ($transaksi as $items)
        <div class="modal fade" id="delete{{ $items->id_transaksi }}" tabindex="-1" role="dialog"
            aria-labelledby="deleteModalLabel{{ $items->id_transaksi }}" aria-hidden="true">
            <div class="modal-dialog" role="document">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="deleteModalLabel{{ $items->id_transaksi }}">Delete
                            {{ $items->coa_kode }}</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <h5>Are you sure you want to delete this data...?</h5>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                        <a href="{{ route('transaksi.delete_transaksi', $items->id_transaksi) }}"
                            class="btn btn-danger">Delete</a>
                    </div>
                </div>
            </div>
        </div>
    @endforeach

@section('js')

    <script>
        $(document).ready(function() {

            $('#kode').select2({
                width: '100%',
                placeholder: '-- Pilih Kode --'
            });

            $('#kode').on('change', function() {

                let nama = $(this).find(':selected').data('nama');

                $('#nama').val(nama);

            });

            $('.select-kode-edit').select2({
                width: '100%',
                placeholder: '-- Pilih Kode --'
            });

            $('.select-kode-edit').on('change', function() {

                let nama = $(this).find(':selected').data('nama');

                $(this)
                    .closest('form')
                    .find('.nama-coa')
                    .val(nama);

            });

        });
    </script>

@endsection

@endsection
