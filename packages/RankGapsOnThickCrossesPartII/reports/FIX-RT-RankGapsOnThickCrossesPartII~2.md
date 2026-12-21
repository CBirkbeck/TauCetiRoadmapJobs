# FIX-RT-RankGapsOnThickCrossesPartII~2: repair of red-team round 2 (reviews ~2a and ~2b)

Both reviews accept the package. They raise no finding (no R or F item), five small corrections
(2a/C01, 2a/C02, 2b/C01, 2b/C02, 2b/C03) and five notes (2a/N01–N03, 2b/N01–N02), two pairs of
which overlap. Every item has its own section below; none is disputed.

Files changed: `packages/RankGapsOnThickCrossesPartII/README.md` only. `Suggested.lean`,
`metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and `additions/` are
unchanged.

## RT-RankGapsOnThickCrossesPartII~2a/C01 (correction) — applied

Layer 15, Examples. Old: "the digit basis is the monomial basis x^(p₁)u^(p₂), p ∈ [R]²". New: the
digit basis of 15.4 can be taken to be these monomials for u ∈ C⁰(D_(Rn)) with component a_b at the
geometric points centred at each mark of side b and, at every geometric point, a coordinate along D
(lifted to ℙ², its differential and dx form a basis of the differentials there). A u with component
0 at some other geometric point gives no basis.

Verification. 15.4 fixes u only at the marks, so the old sentence was false for, say, u = 0 at a
geometric point off the marks: there the monomials with p₂ ≥ 1 vanish and the family spans at most
R of the R² required directions. With the coordinate condition the claim holds. U is the
p^e-power Frobenius over a finite field 𝔽 (RankGapsOnThickCrosses Layer 1, Examples; §1.4(ii)).
As a scheme map it is the absolute Frobenius followed by an automorphism, so on every stalk the
image of U^* is the ring of R-th powers. A regular local ring with étale coordinates (x, u) over
the perfect field 𝔽̄_p is free over its R-th powers on x^a u^b, a, b < R. This holds at the closed
points and at the geometric points over the generic point of D, where u restricted to D is a
separating element. Reducing modulo x^(Rn) = (x^n)^R gives a basis along U_n. At the marks
e_(Rn)(u) = t (8.3(ii): e(a_b) = α_b = t at the marks of side b), so e_(Rn)(x^(p₁)u^(p₂)) =
x^(p₁)t^(p₂), and the identity of 15.4 follows from 8.3(iv) with c_U = 1. At a mark the condition
holds for u = a_b: on the conic flag, y restricted to D is s⁴ − t⁴, with simple zeros at the four
marks of side Y, so (x, y) is a regular system of parameters there.

Pattern: "monomial basis" occurs elsewhere only in 8.3's route, about O_(D_n,p)/(a_b^m), which is
correct. The route of 15.4 already says only that u has component a_b at the marks, and it does not
claim the monomials are a basis: it replaces them by b_p = Σ_j b′_j·U_n^*(A_(jp)).

## RT-RankGapsOnThickCrossesPartII~2a/C02 (correction) — applied

15.6, Check *The size condition is satisfiable*. Old: "m, d ≤ n". New: "m ≤ n and 2d ≤ n", the
hypotheses of 15.10, which the displayed bound R·n·n^4·n·n^20 uses (one factor n for 2d). Recomputed
at n = 6, m = 6, d = 3: R·6·432·6·6^20 = 15552·6^20·R ≤ 46656·6^20·R = R·6^26 ≤ R², since R ≥ 6^40.
Under the old hypothesis d = 6 the factor 2d = 12 exceeds n = 6, so the display did not follow from
its stated hypothesis. The bound itself still held there: 31104 ≤ 46656. The Check of 15.10
(m = d = 3, n = 6) already meets 2d ≤ n and is unchanged.

## RT-RankGapsOnThickCrossesPartII~2b/C01 (correction) — applied

14.2. Old: a vacuum push of index ι is a push "of the trivial bundle twisted by H^(w_c + n³)". New:
"of the trivial bundle of index a point twisted by H^(w_c + n³)". The 15.8 route now says the same
of its transfer V.

Verification. The route of 14.3 (*Detect*) uses that vacuum pushes are shadows of
pool(U, w_c + n³). RankGapsOnThickCrosses §6.1 at its open head defines pool(U, w) = U_*(H^w),
the direct image of the line bundle itself, of rank R². By base change in the cartesian square of
RankGapsOnThickCrosses §1.3, a push of the index-point bundle has vector bundle
(U_*H^w)|_(D_(qA)), of rank R². With index I = {1, 2} it would be (U_*H^w)^⊕2, of rank 2R², which
is not a shadow of pool(U, w). The filed §14(b) and §15(d) steps 6 and 8 push "H^{w_c + n³}"
itself, and OAI26lib's VacPush takes the index a point, so the new text restores the filed reading.

Pattern: 15.6 ("a transfer of the trivial bundle twisted by H^(w_c + n³) along U, of index
[R]² × {∗}") already fixes the index through the transfer's index [R]² × I with I = {∗} (15.5). It
is unchanged, to avoid two "of index" phrases in one clause. The 15.8 route, which names the
vacuum push of 14.2, now says "of index a point" too.

## RT-RankGapsOnThickCrossesPartII~2b/C02 (correction) — applied

14.1 route, *The vacuum structure*. Old: "x^T and α_Y^T are vertical and are expansions of sections
of H^T, so they carry …". New: "x^T, α_Y^T and 1, whose truncations are the three twists μ_0, μ_1
and μ_2 of 13.1, are vertical and are the expansions of the sections x^T, y^T and z^T of H^T, so
they carry …". *Charge* gains: "Every σ_(T,m,w)(E_i) is twist-stable, by the argument given for
S₀."

Verification. Twist-stability (10.1) asks μ_t·H ⊆ H⁺ and μ_t·V ⊆ V for every twist. For μ_2 = 1 this
is H_m(V) ⊆ H_m(V(T)), which is not a tautology. It holds because e(z) = α_Y + α_W = 1 (8.3(ii),
8.1(d)), so 1 ∈ M_(L_(H^T)) (8.4(i)). If (m′, f) serves z ∈ M(V), then z^T·f is a section of
V(T)(2m′) with the same expansion. The charged family (10.4) also needs every slot to be
twist-stable, which the route did not say. The same three multipliers give it, with E_i and m in
place of V and m₀.

## RT-RankGapsOnThickCrossesPartII~2b/C03 (correction) — applied

13.2 route, *Glueing*. Old: "The classes killed on D_A are positive." New: for a vector bundle M on
D_n with A ≤ n ≤ qA, the divisor sequence 0 → M|_(D_(n−A)) ⊗ O(−A·D) → M → M|_(D_A) → 0
(SchemeAndStackFoundations Layer 2, its section on divisor sequences …) shows that the classes of
H¹(D_n, M) killed on D_A are *positive*, the images of classes of its first term. It also shows that
this image map on H¹ is injective when restriction of sections of M to D_A is onto. The supplier
contract now says "used in the glueing step of 13.2, with a = A".

Why this, and not removal. The glueing step uses the sequence twice. "Positive" classes are those
coming from the first term, by exactness of H¹(first term) → H¹(D_n, M) → H¹(D_A, M). The step that
detects "a positive scalar class killed by them … using [rigidity] at U and 2U" needs that map to be
injective. In the long exact sequence that holds exactly when H⁰(D_n, M) → H⁰(D_A, M) is onto,
which the first clause of evaluation-goodness gives. The supplier section (at the first part's
head) states the sequence for a vector bundle M on (a + b)D, with a = A, b = n − A and D_n = nD
(D = V(x) is effective Cartier, as x is a nonzerodivisor; 8.3 route). The `*Needs:*` line and the
Dependencies of 13.2 already cite the section and stay as they are. The section was not
previously part of the route.

## RT-RankGapsOnThickCrossesPartII~2a/N01, RT-RankGapsOnThickCrossesPartII~2b/N01 (note) — applied

- 15.9: Needs gains 14.2 (the round gap of its hypothesis) and 15.6 (𝔉, inside 𝔉⁺).
- 15.6 and 15.8: Needs gain 9.1 (the slots σ_(T,μ_b,w) and W-detection).
- 9.3: Needs gains 8.3 (e_n in (iii) and in the route of (i)).

The Dependencies paragraphs of Layers 9 and 15 follow.

Pattern: a mechanical scan of every section for own ids its text names that its Needs line lacks
found two more of the same kind, now added. 15.6 is stated "in the setting of 15.4" and gains 15.4,
as 15.5, stated the same way, already lists it. 15.7's statement uses π_w on all jets "(8.1)" and
gains 8.1. The scan's other leads are forward pointers or comparisons in Checks and Examples:
0.13 → 9.3, 9.1 → 10.2, 9.5 → 15.2, 15.6, 15.7, 10.3 → 10.4, 11.2 → 12.4, 12.1 → 12.2, 12.2 → 12.4,
13.2 → 8.1, 10.1 (Checks only; its stage comes from 13.1), 14.3 → 15.6, 15.2 → 15.3, 15.9,
15.6 → 15.10 and 15.8 → 15.3. These are not needs and are not listed. The section check reports no
cycle.

## RT-RankGapsOnThickCrossesPartII~2a/N02 (note) — applied

Scope and ownership, the thirteenth difference bullet: "catalogues of size at most (h + l + N)^c" →
"repertoires of size at most (h + l + N)^c". This is the name 15.2 uses, and the one
RankTestsAndBlockApproximation §1.1 uses at its open head ("Its Catalog is a repertoire (1.1)" in its
Conventions). "catalogue" no longer occurs in the README, `Suggested.lean` or the additions.

## RT-RankGapsOnThickCrossesPartII~2a/N03, RT-RankGapsOnThickCrossesPartII~2b/N02 (note) — applied

No change; the notes ask for none. The ids 0.32, 0.33 and 2.26 of this package's three
SchemeAndStackFoundations additions are main's next free ids, as the brief requires. Other open
pull requests take them too. The overlap report lists §0.32 in #4629, #7685 (the first part) and
#7690, §0.33 in #4629 and #7685, and §2.26 in #7673 and #7685. The second to merge renumbers its
addition and its citations. The README cites none of the first part's additions by number, so a
renumbering of this package's units carries no citation of the first part with it.

## Checks

- Elaboration: `lake env lean packages/RankGapsOnThickCrossesPartII/Suggested.lean` (run from the
  content checkout) printed only `Suggested.lean:337:8: warning: declaration uses 'sorry'`
  (`detection_law`) and exited 0. The file is unchanged, and so are the README statements of Layers
  10 and 12 that it states. No declaration changed, so I did not repeat the `#check @name` pass:
  the worker's `signatures.md` (27 declarations, none missing a binder) still describes the file.
- Dependency check: `depcheck: 70 roadmaps, 258 edges, 0 problem(s)`. No UPWARD or CYCLE line;
  the edges are unchanged, as only own-section ids were added to Needs lines.
- Section check: `sections: citations of roadmaps not on main read against the head of the open
  pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f);
  RankTestsAndBlockApproximation (#7661 at 1531293); PlanarPricesInPositiveCharacteristic (#7654 at
  36ed10d)` and `sections: 0 finding(s) against 75ec32675d5a`.
- Citation resolver: one lead, the format placeholder "RankGapsOnThickCrosses §k.n" in the
  Conventions (not a citation); no Lean name flagged.
- No line of the README exceeds 100 characters; no roadmap name is separated from its § id by a
  line break in the changed Needs lines and Dependencies paragraphs.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 13.2 (route, glueing) | SchemeAndStackFoundations Layer 2 (divisor sequences and Euler characteristics along nilpotent ideals) | yes, §2.28 at the first part's head | yes | 0 → M\|_(bD) ⊗ O(−aD) → M → M\|_(aD) → 0 for a vector bundle M on (a + b)D, D effective Cartier; used with a = A, b = n − A |
| 13.2 (route, glueing) | RankGapsOnThickCrosses §6.3 | yes, at its head | yes | evaluation-good, first clause: bijective restriction of sections of H^(3mT) from D_n to D_A, A ≤ n ≤ qA, m ≤ 4 (unchanged citation; it now feeds the onto hypothesis) |
| 14.2 (vacuum push) | RankGapsOnThickCrosses §1.3 | yes | yes | T^(−1)(D_n) = D_(rn), cartesian square, T_n finite flat of rank r² (unchanged) |
| 14.3 (route, detect; reading of 14.2) | RankGapsOnThickCrosses §§6.1, 6.3 | yes | yes | pool(U, w) = U_*(H^w); shadows; a vacuum push of index a point is a shadow of pool(U, w_c + n³) |
| Layer 15 Examples | RankGapsOnThickCrosses Layer 1, Examples; §1.4(ii) | yes | yes | ℙ², conics over 𝔽, the p^n-power Frobenius over 𝔽 as tilt; as a scheme map, the absolute Frobenius followed by an automorphism |
| Scope, difference bullet 13 | RankTestsAndBlockApproximation §1.1 | yes, at its head | yes | repertoire, the term the Lean's Catalog renders |

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Layer 15 Example, monomials a basis along U_n | local model k[x, u] over k[x², u²], R = 2 | basis 1, x, u, xu: rank 4 = R² | holds | — |
| same, u with zero component | u = 0 at one geometric point | family 1, x, 0, 0 there: rank ≤ 2 < 4 | no basis | stated as the negative case |
| same, u not vanishing but a coordinate | u = 1 + v at the origin | span{1, x, 1 + v, x(1 + v)} = span{1, x, v, xv} | basis: the condition is on du, not on u(p) = 0 | wording "coordinate along D" via differentials |
| same, u with du = 0 | u = v² | v² is a square: span{1, x} only | no basis; excluded by the differential condition | — |
| same, at the marks | conic flag, y\|_D = s⁴ − t⁴ | simple zeros at the 4 marks of side Y (4u³ ≠ 0, p odd) | (x, a_b) regular system of parameters | — |
| same, expansions | e(u) at marks of side Y and W | a_Y ↦ α_Y = t at side Y; a_W ↦ α_W = t at side W | e(x^(p₁)u^(p₂)) = x^(p₁)t^(p₂); identity of 15.4 with c_U = 1 | — |
| 15.6 Check | n = 6, m = 6, d = 3 | R·6·432·6·6^20 = 15552·6^20·R ≤ 46656·6^20·R = R·6^26 | holds | hypothesis now 2d ≤ n |
| 15.6 Check, old hypothesis | n = 6, d = 6 | factor 2d = 12 > n = 6; bound 31104·6^20·R ≤ 46656·6^20·R | display mismatched, bound true | replaced |
| 14.2 vacuum push, index a point | R = 2, trivial bundle of index {∗} | push index 4; vector bundle (U_*H^w)\|_(D_(qA)) of rank 4 = rank pool(U, w) | shadow of the pool | — |
| same, index {1, 2} | R = 2 | push index 8; (U_*H^w)^⊕2 of rank 8 ≠ 4 | not a shadow of pool(U, w): the route of 14.3 would not cover it | "of index a point" |
| 14.1, twist μ_2 = 1 | z ∈ M(V) served by (m′, f) | z^T·f a section of V(T)(2m′); e(z^T·f) = (α_Yα_W)^(m′)·z, as e(z) = α_Y + α_W = 1 | H_m(V) ⊆ H_m(V(T)) | sentence names 1 and z^T |
| 14.1, twist μ_0, tips | z ∈ inside(m), μ_0 = π_w(x^T) | π_w(x^T)·π_w(t^m z) = π_w(x^T t^m z), both of horizontal order ≥ 0 (8.1(b)) | tip compatible | — |
| 14.1, charged family | E_i, margin m | the same three multipliers carry M(E_i) ∩ inside(m) into M(E_i(T)) ∩ inside(m) | twist-stable, as 10.4 requires | sentence added |
| 13.2 glueing, divisor sequence | conic D ≅ ℙ¹, H\|_D = O(4), n = 2, A = 1, M = O | 0 → H⁰(O(−4)) = 0 → H⁰(O_(D_2)) → k → H¹(O(−4)) = k³ → H¹(O_(D_2)) → H¹(O_D) = 0; constants lift, so onto | h⁰ = 1, h¹ = 3, χ = −2 = 1 + (−3); every class killed on D_1 positive, image map injective | clause added |
| same, onto fails | L on D_2 with L\|_D ≅ O_D, class c ≠ 0 in H¹(O_D(−D)), deg O_D(−D) < 0 | 1 ∈ H⁰(O_D) does not lift; δ(1) = c ≠ 0 dies in H¹(D_2, L) | injectivity needs onto, as stated | — |
| same, n = A | b = 0 | first term 0; killed classes are 0 | holds | — |
| contracts line, a = A | (a + b)D = nD with b = n − A | D_n = {x^n = 0} = nD | matches the supplier's form | "with a = A" |
| 15.9 Needs + 14.2, 15.6 | cycle search | 14.2 → 9.1, 9.5; 15.6 → 9.1, 9.4, 9.5, 15.4, 15.5; none reaches 15.9 | no cycle (section check 0) | added |
| 15.6, 15.8 Needs + 9.1; 15.6 + 15.4 | cycle search | 9.1 → 8.1, 8.4; 15.4 → 8.2–8.4, 15.1 | no cycle | added |
| 9.3 Needs + 8.3; 15.7 Needs + 8.1 | cycle search | 8.3 → 8.1; 8.1 → none of ours | no cycle | added |
| Scope bullet 13, repertoire | RankTestsAndBlockApproximation §1.1; 15.2 | both say repertoire; README has no "catalogue" left | one name for the object | renamed |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §9 (c) | 9.3 | Needs line only (adds 8.3); statement same |
| §13 (b) | 13.2 | route only: the use of the divisor sequence located in the glueing step; statement same |
| §14 (a) | 14.1 | route only: twist-stability names the third twist 1 and covers the charged family; statement same |
| §14 (b) | 14.2 | reworded: "the trivial bundle of index a point twisted by H^(w_c + n³)", the filed "push … of H^{w_c + n³}" |
| §15 (d) steps 6–9 | 15.6, 15.7, 15.8, 15.9 | Needs lines (9.1, 15.4, 8.1, 14.2, 15.6), the Check of 15.6 (2d ≤ n, as in the filed step 10) and the 15.8 route ("transfer of H^{w_c+n³}" as filed); statements same |
| §16 (b) item 13 | Scope, difference bullet 13 | reworded: the filed "catalogues" named "repertoires", as 15.2 and RankTestsAndBlockApproximation §1.1 name them |

## Beyond the filed text

- The Example of Layer 15 now states the condition on u under which the monomials are a digit
  basis, with the negative case. The Example is not filed text.
- The clause in 13.2's glueing step on the divisor sequence, a citation the package already made.

## Doubts about the filed text

None.

## For the maintainer

- No section id, layer id or Lean name changed. Nothing was added to or removed from
  `Suggested.lean`, the additions or `sources.toml`. No other roadmap's citation of this one is
  affected.
- Ownership against open pull requests: no new construction was added. The only newly located
  supplier use is SchemeAndStackFoundations Layer 2's divisor sequences, which 13.2 already cited.
- The shared ids 0.32, 0.33 and 2.26 of the three additions remain a merge-order matter: whichever
  of this package, the first part (RankGapsOnThickCrosses) and the two other open pull requests
  merges second renumbers its addition and its citations.
