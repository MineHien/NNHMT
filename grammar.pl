:- ensure_loaded(lexicon).
:- encoding(utf8).

% Chỉ một cụm nơi chốn được phép gắn vào VP hoặc vào S.
s(s(NP, VP)) -->
    np(NP, _), vp(VP, _).
s(s(NP, VP, PP)) -->
    np(NP, _), vp(VP, without_pp), pp(PP).
s(s(Time, ',', NP, VP)) -->
    advp_time(Time), [','], np(NP, _), vp(VP, _).
s(s(Time, ',', NP, VP, PP)) -->
    advp_time(Time), [','], np(NP, _), vp(VP, without_pp), pp(PP).

vp(VP, without_pp) -->
    vp_core(VP).
vp(VP, with_pp) -->
    vp_core(Core), pp(PP),
    { Core =.. [vp|Children],
      append(Children, [PP], LocatedChildren),
      VP =.. [vp|LocatedChildren] }.

vp_core(VP) -->
    vp_prefix(Prefix, Verb), v(Verb, Frame), vp_complement(Complement, Frame),
    { append(Prefix, [Verb|Complement], Children),
      VP =.. [vp|Children] }.

vp_prefix([ADVP|Negation], Verb) -->
    advp(ADVP, Verb), optional_negation(Negation).
vp_prefix(Negation, _) -->
    optional_negation(Negation).

optional_negation([Neg]) --> neg(Neg).
optional_negation([]) --> [].

vp_complement([], intransitive) --> [].
vp_complement([NP], transitive) --> np(NP, _).
vp_complement([VP], vp_complement_verb) --> embedded_vp(VP).

embedded_vp(vp(V)) --> v(V, intransitive).
embedded_vp(vp(V, NP)) --> v(V, transitive), np(NP, _).

% Định từ và số từ dùng chung một vị trí. Danh từ xưng hô chọn cụm chỉ người.
np(NP, Class) --> nominal(NP, Class).
np(np(Det, NP), Class) --> det(Det), nominal(NP, Class).

nominal(NP, Class) --> basic_np(NP, Class).
nominal(np(Title, NP), person_noun) -->
    title(Title), basic_np(NP, person_noun).

basic_np(np(PN), person_noun) --> pn(PN).
basic_np(NP, Class) -->
    n(N, Class), optional_modifiers(Modifiers),
    { NP =.. [np, N|Modifiers] }.
basic_np(NP, Class) --> unit_np(NP, Class).
basic_np(NP, Class) -->
    unit_np(UnitNP, Class), modifiers(Modifiers),
    { NP =.. [np, UnitNP|Modifiers] }.

unit_np(np(un(Unit), n(Noun)), Class) -->
    un(un(Unit)), n(n(Noun), Class),
    { unit_for(Unit, Noun) }.

optional_modifiers([]) --> [].
optional_modifiers(Modifiers) --> modifiers(Modifiers).

modifiers([ADJP]) --> adjp(ADJP).
modifiers([Dem]) --> dem(Dem).
modifiers([ADJP, Dem]) --> adjp(ADJP), dem(Dem).

pp(pp(P, NP)) --> p(P), np(NP, place_noun).

advp(advp(Adv), _) --> adv(Adv, aspect_adverb).
advp(advp(Adv), v('thích')) --> adv(Adv, degree_adverb).

adjp(adjp(Adj)) --> adj(Adj).
adjp(adjp(Adv, Adj)) --> adv(Adv, degree_adverb), adj(Adj).

det(det(W)) --> [W], { entry(W, determiner) }.
det(det(CD)) --> cd(CD).

% Từ vựng và thông tin lớp dùng để hợp nhất trong các luật phía trên.
v(v(W), Frame) -->
    [W],
    { entry(W, Frame),
      memberchk(Frame, [intransitive, transitive, vp_complement_verb]) }.

n(n(W), Class) -->
    [W],
    { entry(W, Class),
      memberchk(Class, [person_noun, object_noun, place_noun]) }.

pn(pn(W)) --> [W], { entry(W, proper_name) }.
pn(pn(W)) --> [W], { entry(W, pronoun) }.

title(n(W)) --> [W], { entry(W, title_noun) }.
un(un(W)) --> [W], { entry(W, unit_noun) }.
cd(cd(W)) --> [W], { entry(W, cardinal) }.
dem(dem(W)) --> [W], { entry(W, demonstrative) }.
p(p(W)) --> [W], { entry(W, preposition) }.
neg(neg(W)) --> [W], { entry(W, negation) }.
adv(adv(W), Class) --> [W], { entry(W, Class) }.
adj(adj(W)) --> [W], { entry(W, adjective) }.
advp_time(advp_time(W)) --> [W], { entry(W, time_adverb) }.
