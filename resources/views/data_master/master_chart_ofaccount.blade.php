@extends('layouts.app')

@section('title', 'Master Chart of Account')

@section('content')
    <a href="" class="btn btn-primary mb-3" data-toggle="modal" data-target="#newModal">
        Add New Master Chart of Account
    </a>
    <div class="row">
        <div class="col-md-12">
            <section class="panel">

                <div class="panel-body">

                    <table class="table table-bordered table-striped mb-none" id="datatable-default">
                        <thead>
                            <tr>
                                <th scope="col">#</th>
                                <th scope="col">Kode</th>
                                <th scope="col">Nama</th>
                                <th scope="col">Kategori</th>
                                <th scope="col">Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach ($m_chart_ofaccount as $items)
                                <tr>
                                    <td>{{ $loop->iteration }}</td>
                                    <td>{{ $items->kode }}</td>
                                    <td>{{ $items->nama }}</td>
                                    <td>{{ $items->kategori }}</td>
                                    <td>
                                        <button class="btn btn-warning btn-sm" data-toggle="modal"
                                            data-target="#edit{{ $items->id_mchart_ofaccount }}">
                                            <i class="fa fa-edit"></i>
                                        </button>
                                        <button class="btn btn-danger btn-sm" data-toggle="modal"
                                            data-target="#delete{{ $items->id_mchart_ofaccount }}">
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
                        Add New Master Chart of Account
                    </h5>

                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>

                <form action="{{ route('data_master.addchart_ofaccount') }}" method="POST">

                    @csrf

                    <div class="modal-body">

                        <div class="form-group">

                            <label>Kode</label>
                            <input type="text" class="form-control" id="kode" name="kode" placeholder="Kode"
                                required>

                            <label class="mt-3">Nama</label>
                            <input type="text" class="form-control" id="nama" name="nama" placeholder="Nama"
                                required>

                            <label class="mt-3">Kategori</label>
                            <select name="id_master_kategori_coa" id="id_master_kategori_coa" class="form-control" required>

                                <option value="">-- Pilih Kategori --</option>

                                @foreach ($m_kategori_coa as $kategori)
                                    <option value="{{ $kategori->id_master_kategori_coa }}">
                                        {{ $kategori->nama }}
                                    </option>
                                @endforeach

                            </select>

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
    @foreach ($m_chart_ofaccount as $items)
        <div class="modal fade" id="edit{{ $items->id_mchart_ofaccount }}" tabindex="-1" role="dialog"
            aria-labelledby="editModalLabel{{ $items->id_mchart_ofaccount }}" aria-hidden="true">
            <div class="modal-dialog" role="document">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="editModalLabel{{ $items->id_mchart_ofaccount }}">Edit Master Chart of
                            Account</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <form action="{{ route('data_master.editchart_ofaccount_action', $items->id_mchart_ofaccount) }}"
                            method="POST">
                            @csrf
                            @method('POST')

                            <div class="form-group">
                                <label>Kode</label>
                                <input type="text" name="kode" value="{{ $items->kode }}" class="form-control">
                            </div>

                            <div class="form-group">
                                <label>Nama</label>
                                <input type="text" name="nama" value="{{ $items->nama }}" class="form-control">
                            </div>

                            <div class="form-group">
                                <label>Kategori</label>

                                <select name="id_master_kategori_coa" class="form-control select2-edit" required>

                                    <option value="">-- Pilih Kategori --</option>

                                    @foreach ($m_kategori_coa as $kategori)
                                        <option value="{{ $kategori->id_master_kategori_coa }}"
                                            {{ $items->id_master_kategori_coa == $kategori->id_master_kategori_coa ? 'selected' : '' }}>

                                            {{ $kategori->nama }}

                                        </option>
                                    @endforeach

                                </select>
                            </div>

                            <div class="modal-footer">
                                <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                                <button type="submit" class="btn btn-primary">Save changes</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    @endforeach

    <!-- Modal Delete -->
    @foreach ($m_chart_ofaccount as $items)
        <div class="modal fade" id="delete{{ $items->id_mchart_ofaccount }}" tabindex="-1" role="dialog"
            aria-labelledby="deleteModalLabel{{ $items->id_mchart_ofaccount }}" aria-hidden="true">
            <div class="modal-dialog" role="document">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="deleteModalLabel{{ $items->id_mchart_ofaccount }}">Delete
                            {{ $items->kode }}</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <h5>Are you sure you want to delete this data...?</h5>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                        <a href="{{ route('data_master.delete_chart_ofaccount', $items->id_mchart_ofaccount) }}"
                            class="btn btn-danger">Delete</a>
                    </div>
                </div>
            </div>
        </div>
    @endforeach

@section('js')

    <script>
        $(document).ready(function() {

            $('#id_master_kategori_coa').select2({
                width: '100%',
                placeholder: '-- Pilih Kategori --'
            });

            $('.select2-edit').select2({
                width: '100%'
            });

        });
    </script>

@endsection

@endsection
