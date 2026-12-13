:- encoding(utf8).

% subst: thay một danh từ chỉ đơn vị, một tính từ và một ngoại động từ.
derived('s04_subst', 's04', subst,
        ['minh', 'mượn', 'hai', 'quyển', 'sách', 'mới'],
        [s(np(pn('minh')),
           vp(v('mượn'),
              np(det(cd('hai')),
                 np(np(un('quyển'), n('sách')), adjp(adj('mới'))))))]).

derived('s07_subst', 's07', subst,
        ['nam', 'đang', 'đọc', 'một', 'cuốn', 'sách', 'rất', 'cũ'],
        [s(np(pn('nam')),
           vp(advp(adv('đang')), v('đọc'),
              np(det(cd('một')),
                 np(np(un('cuốn'), n('sách')), adjp(adv('rất'), adj('cũ'))))))]).

derived('s08_subst', 's08', subst,
        ['anh ấy', 'đang', 'xem', 'một', 'cuốn', 'tạp chí', 'cũ'],
        [s(np(pn('anh ấy')),
           vp(advp(adv('đang')), v('xem'),
              np(det(cd('một')),
                 np(np(un('cuốn'), n('tạp chí')), adjp(adj('cũ'))))))]).

% neg: chèn phủ định trước động từ đầu VP.
derived('s09_neg', 's09', neg,
        ['sáng nay', ',', 'nam', 'chưa', 'học', 'bài', 'ở', 'thư viện'],
        [s(advp_time('sáng nay'), ',', np(pn('nam')),
           vp(neg('chưa'), v('học'), np(n('bài')), pp(p('ở'), np(n('thư viện'))))),
         s(advp_time('sáng nay'), ',', np(pn('nam')),
           vp(neg('chưa'), v('học'), np(n('bài'))), pp(p('ở'), np(n('thư viện'))))]).

derived('s18_neg', 's18', neg,
        ['an', 'không', 'tìm', 'ba', 'quyển', 'sách', 'cũ'],
        [s(np(pn('an')),
           vp(neg('không'), v('tìm'),
              np(det(cd('ba')),
                 np(np(un('quyển'), n('sách')), adjp(adj('cũ'))))))]).

derived('s19_neg', 's19', neg,
        ['tuần trước', ',', 'minh', 'chưa', 'trả', 'tạp chí'],
        [s(advp_time('tuần trước'), ',', np(pn('minh')),
           vp(neg('chưa'), v('trả'), np(n('tạp chí'))))]).

% time: thêm trạng ngữ thời gian và dấu phẩy thành hai con đầu của S.
derived('s01_time', 's01', time,
        ['sáng nay', ',', 'lan', 'đang', 'mỉm cười'],
        [s(advp_time('sáng nay'), ',', np(pn('lan')),
           vp(advp(adv('đang')), v('mỉm cười')))]).

derived('s02_time', 's02', time,
        ['hôm nay', ',', 'các', 'sinh viên', 'đang', 'làm', 'bài'],
        [s(advp_time('hôm nay'), ',', np(det('các'), np(n('sinh viên'))),
           vp(advp(adv('đang')), v('làm'), np(n('bài'))))]).

derived('s11_time', 's11', time,
        ['tối qua', ',', 'hoa', 'đang', 'học', 'ở', 'nhà'],
        [s(advp_time('tối qua'), ',', np(pn('hoa')),
           vp(advp(adv('đang')), v('học'), pp(p('ở'), np(n('nhà'))))),
         s(advp_time('tối qua'), ',', np(pn('hoa')),
           vp(advp(adv('đang')), v('học')), pp(p('ở'), np(n('nhà'))))]).

% loc: cây đầu gắn PP vào VP, cây sau gắn PP vào S.
derived('s06_loc', 's06', loc,
        ['anh', 'sinh viên', 'đó', 'rất', 'thích', 'đọc', 'sách', 'tại', 'thư viện'],
        [s(np(n('anh'), np(n('sinh viên'), dem('đó'))),
           vp(advp(adv('rất')), v('thích'), vp(v('đọc'), np(n('sách'))),
              pp(p('tại'), np(n('thư viện'))))),
         s(np(n('anh'), np(n('sinh viên'), dem('đó'))),
           vp(advp(adv('rất')), v('thích'), vp(v('đọc'), np(n('sách')))),
           pp(p('tại'), np(n('thư viện'))))]).

derived('s13_loc', 's13', loc,
        ['lan', 'không', 'đọc', 'sách', 'ở', 'nhà'],
        [s(np(pn('lan')),
           vp(neg('không'), v('đọc'), np(n('sách')), pp(p('ở'), np(n('nhà'))))),
         s(np(pn('lan')),
           vp(neg('không'), v('đọc'), np(n('sách'))), pp(p('ở'), np(n('nhà'))))]).

derived('s16_loc', 's16', loc,
        ['hôm nay', ',', 'nam', 'nghỉ', 'ở', 'nhà'],
        [s(advp_time('hôm nay'), ',', np(pn('nam')),
           vp(v('nghỉ'), pp(p('ở'), np(n('nhà'))))),
         s(advp_time('hôm nay'), ',', np(pn('nam')),
           vp(v('nghỉ')), pp(p('ở'), np(n('nhà'))))]).

% dem: thêm chỉ định từ vào NP tân ngữ.
derived('s05_dem', 's05', dem,
        ['hoa', 'đã', 'trả', 'sách', 'đó'],
        [s(np(pn('hoa')),
           vp(advp(adv('đã')), v('trả'), np(n('sách'), dem('đó'))))]).

derived('s12_dem', 's12', dem,
        ['các', 'sinh viên', 'đang', 'đọc', 'sách', 'này', 'trong', 'thư viện'],
        [s(np(det('các'), np(n('sinh viên'))),
           vp(advp(adv('đang')), v('đọc'), np(n('sách'), dem('này')),
              pp(p('trong'), np(n('thư viện'))))),
         s(np(det('các'), np(n('sinh viên'))),
           vp(advp(adv('đang')), v('đọc'), np(n('sách'), dem('này'))),
           pp(p('trong'), np(n('thư viện'))))]).

derived('s20_dem', 's20', dem,
        ['nam', 'không', 'mượn', 'tờ', 'báo', 'này'],
        [s(np(pn('nam')),
           vp(neg('không'), v('mượn'), np(np(un('tờ'), n('báo')), dem('này'))))]).

% adjp: thêm cụm tính từ sau danh từ trong tân ngữ.
derived('s10_adjp', 's10', adjp,
        ['hôm qua', ',', 'minh', 'mượn', 'sách', 'mới', 'ở', 'thư viện'],
        [s(advp_time('hôm qua'), ',', np(pn('minh')),
           vp(v('mượn'), np(n('sách'), adjp(adj('mới'))), pp(p('ở'), np(n('thư viện'))))),
         s(advp_time('hôm qua'), ',', np(pn('minh')),
           vp(v('mượn'), np(n('sách'), adjp(adj('mới')))), pp(p('ở'), np(n('thư viện'))))]).

derived('s14_adjp', 's14', adjp,
        ['minh', 'chưa', 'trả', 'sách', 'cũ'],
        [s(np(pn('minh')),
           vp(neg('chưa'), v('trả'), np(n('sách'), adjp(adj('cũ')))))]).

derived('s17_adjp', 's17', adjp,
        ['sinh viên', 'này', 'mượn', 'một', 'cuốn', 'sách', 'rất', 'hay'],
        [s(np(n('sinh viên'), dem('này')),
           vp(v('mượn'),
              np(det(cd('một')),
                 np(np(un('cuốn'), n('sách')), adjp(adv('rất'), adj('hay'))))))]).
