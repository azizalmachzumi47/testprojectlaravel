<!-- start: sidebar -->
<aside id="sidebar-left" class="sidebar-left">

    <div class="sidebar-header">
        <div class="sidebar-title" style="color: white; font-weight: bold;">
            Navigation
        </div>
        <div class="sidebar-toggle hidden-xs" data-toggle-class="sidebar-left-collapsed" data-target="html"
            data-fire-event="sidebar-left-toggle">
            <i class="fa fa-bars" aria-label="Toggle sidebar"></i>
        </div>
    </div>

    <div class="nano">
        <div class="nano-content">
            <nav id="menu" class="nav-main" role="navigation">
                <ul class="nav nav-main">

                    @php
                        use Illuminate\Support\Facades\Auth;
                        use Illuminate\Support\Facades\DB;
                        use Illuminate\Support\Facades\Request;

                        $role_id = Auth::user()->role_id;

                        $queryMenu = "
                        SELECT users_menu.id, menu, icon_menu
                        FROM users_menu
                        JOIN users_access_menu
                            ON users_menu.id = users_access_menu.menu_id
                        WHERE users_access_menu.role_id = ?
                        ORDER BY
                            CASE
                                WHEN menu = 'Dashboard' THEN 0
                                ELSE 1
                            END,
                            menu ASC
                    ";

                        $menu = DB::select($queryMenu, [$role_id]);

                        $currentPath = Request::path();
                    @endphp

                    @foreach ($menu as $m)
                        @php
                            $subMenus = DB::table('users_sub_menu')
                                ->where('menu_id', $m->id)
                                ->where('is_active', 1)
                                ->orderBy('id', 'ASC')
                                ->get();

                            // =========================
                            // CHECK ACTIVE MENU
                            // =========================
                            $isActiveMenu = false;

                            foreach ($subMenus as $sm) {
                                // support route biasa & route child
                                if ($currentPath == trim($sm->url, '/') || Request::is(trim($sm->url, '/') . '/*')) {
                                    $isActiveMenu = true;
                                    break;
                                }
                            }
                        @endphp

                        <li class="nav-parent {{ $isActiveMenu ? 'nav-expanded nav-active' : '' }}">

                            <a href="#">
                                <i class="{{ $m->icon_menu }}"></i>
                                <span>{{ $m->menu }}</span>
                            </a>

                            <ul id="submenu-{{ $m->id }}" class="nav nav-children">

                                @foreach ($subMenus as $sm)
                                    @php
                                        $subUrl = trim($sm->url, '/');

                                        $isActiveSub =
                                            Request::path() == $subUrl ||
                                            Request::is($subUrl . '/create') ||
                                            Request::is($subUrl . '/edit/*') ||
                                            Request::is($subUrl . '/detail/*');
                                    @endphp

                                    <li class="{{ $isActiveSub ? 'nav-active' : '' }}">

                                        <a class="nav-link {{ $isActiveSub ? 'active' : '' }}"
                                            href="{{ url($sm->url) }}">
                                            {{ $sm->title }}
                                        </a>

                                    </li>
                                @endforeach

                            </ul>

                        </li>
                    @endforeach

                </ul>
            </nav>
        </div>
    </div>

</aside>
<!-- end: sidebar -->
