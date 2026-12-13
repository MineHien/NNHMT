:- encoding(utf8).

% PP gắn vào VP chính hoặc vào S.
test_case('t04', ['hôm nay', ',', 'lan', 'chưa', 'nộp', 'bài', 'tại', 'lớp'],
          [s(advp_time('hôm nay'), ',', np(pn('lan')),
             vp(neg('chưa'), v('nộp'), np(n('bài')), pp(p('tại'), np(n('lớp'))))),
           s(advp_time('hôm nay'), ',', np(pn('lan')),
             vp(neg('chưa'), v('nộp'), np(n('bài'))), pp(p('tại'), np(n('lớp'))))]).

test_case('t05', ['an', 'đã', 'học', 'trong', 'lớp'],
          [s(np(pn('an')),
             vp(advp(adv('đã')), v('học'), pp(p('trong'), np(n('lớp'))))),
           s(np(pn('an')),
             vp(advp(adv('đã')), v('học')), pp(p('trong'), np(n('lớp'))))]).

test_case('t06', ['anh', 'thủ thư', 'rất', 'thích', 'xem', 'báo', 'ở', 'nhà'],
          [s(np(n('anh'), np(n('thủ thư'))),
             vp(advp(adv('rất')), v('thích'), vp(v('xem'), np(n('báo'))),
                pp(p('ở'), np(n('nhà'))))),
           s(np(n('anh'), np(n('thủ thư'))),
             vp(advp(adv('rất')), v('thích'), vp(v('xem'), np(n('báo')))),
             pp(p('ở'), np(n('nhà'))))]).

% Cặp 1: khung nội động từ và khung ngoại động từ.
test_case('t07', ['an', 'mỉm cười', 'báo'], []).
test_case('t08', ['an', 'xem', 'báo'],
          [s(np(pn('an')), vp(v('xem'), np(n('báo'))))]).

% Cặp 2: quan hệ giữa danh từ chỉ đơn vị và danh từ trung tâm.
test_case('t09', ['minh', 'tìm', 'quyển', 'tạp chí'], []).
test_case('t10', ['minh', 'tìm', 'cuốn', 'tạp chí'],
          [s(np(pn('minh')), vp(v('tìm'), np(un('cuốn'), n('tạp chí'))))]).

% Cặp 3: phó từ mức độ ngoài NP chọn động từ thích.
test_case('t11', ['lan', 'rất', 'đọc', 'báo'], []).
test_case('t12', ['lan', 'đã', 'đọc', 'báo'],
          [s(np(pn('lan')),
             vp(advp(adv('đã')), v('đọc'), np(n('báo'))))]).

% Cặp 4: đặt động từ ngay sau phủ định trong VP chính.
test_case('t13', ['lan', 'không', 'đang', 'đọc', 'báo'], []).
test_case('t14', ['lan', 'không', 'thích', 'đọc', 'báo'],
          [s(np(pn('lan')),
             vp(neg('không'), v('thích'), vp(v('đọc'), np(n('báo')))))]).
