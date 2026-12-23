<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42219#issuecomment-7977942380 -->
Red team round 2 pass b (claude) of 6b97be4

Verdict: accepted

**Source independence:** 12 passages compared with 5 sources, none shared (longest run of shared words: 5, in item (vi) of the comparison with the manuscript, against OAI26TCD line 2457); largest share OAI26lib, 30 of 52 locators; contents compared with OAI26lib: only its file SurfaceDeformation/Main.lean is held, whose six imports the layers do not follow one to one; the folder's own arrangement could not be read; the order 17 → 25 is forced by the `*Needs:*` lines (18 needs 17; 19 needs 17; 21 needs 20; 22 needs 21; 23 needs 19–22; 25 needs 18, 23, 24).

**Research link:** 25.1 is the geometric deformation statement that the formal library takes as one of seven hypotheses of the exclusion statement, from which TwistedBundlesAndHermitianPencils deduces the Tate conjecture for divisors on surfaces over finite fields (OpenAI, 2026, preprint and formal library); rests on the README's Summary and on OAI26lib Main.lean as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the OpenAI collection, which carries every headline here (OAI26lib; OAI26TCD, a preprint, not refereed). Field: arithmetic geometry, mathematics. The cited authors (OpenAI) do not match the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and two format notes, none blocking. The four
findings of round 1 are repaired at this head and no repair introduced an error. The 30 targets and
the three supplier additions were recomputed afresh in this round (table below); no stated
theorem, definition, Check, route or sentence of commentary was found false, and every supplier
citation resolves and states what is used.

Source independence: 12 passages compared with 5 sources, none shared (longest run of shared words: 5, in item (vi) of the comparison with the manuscript, against OAI26TCD line 2457); largest share OAI26lib, 30 of 52 locators; contents compared with OAI26lib: only its file SurfaceDeformation/Main.lean is held, whose six imports the layers do not follow one to one; the folder's own arrangement could not be read; the order 17 → 25 is forced by the `*Needs:*` lines (18 needs 17; 19 needs 17; 21 needs 20; 22 needs 21; 23 needs 19–22; 25 needs 18, 23, 24).

Research link: 25.1 is the geometric deformation statement that the formal library takes as one of seven hypotheses of the exclusion statement, from which TwistedBundlesAndHermitianPencils deduces the Tate conjecture for divisors on surfaces over finite fields (OpenAI, 2026, preprint and formal library); rests on the README's Summary and on OAI26lib Main.lean as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the OpenAI collection, which carries every headline here (OAI26lib; OAI26TCD, a preprint, not refereed). Field: arithmetic geometry, mathematics. The cited authors (OpenAI) do not match the pull request's author.

## Earlier findings, verified at this head

- **Pass a, F01 (the resolution statement cited at §5(b)): repaired.** Conventions (iv) now reads
  "the resolution statement (R₀) that the formal library takes as a class,
  DivisorClassesOnSurfacesOverFiniteFields §10.6" (README line 138), and Scope and ownership "the
  resolution statement (R₀) of DivisorClassesOnSurfacesOverFiniteFields §10.6" (line 1380). At the
  head of that roadmap's open pull request the heading `### 10.6 The resolution statement` stands at
  README line 1815 and defines (R) and (R₀); its Check (line 1848) says that in dimension one (R₀)
  holds through SchemeAndStackFoundations §4.13. No occurrence of "§5(b)" remains. Pass b, C01 is the
  same point.
- **Pass a, F02 (two statements attributed to DivisorClassesOnSurfacesOverFiniteFields): repaired.**
  The paragraph now says that roadmap states "the joint statement J7 … as a named input with the
  manuscript's locators (DivisorClassesOnSurfacesOverFiniteFields §8.4)" and attributes the count to
  the formal library: "one of the seven class hypotheses from which the exclusion statement is
  derived, the compression statement being another (OAI26lib, BoundedGerbeExponent/UniformBound.lean,
  instance exclusion …; TwistedBundlesAndHermitianPencils §4.5, Checks)" (lines 1435–1441). Witness:
  J7 is at line 1451 of that README under `### 8.4`; "deformation" and "compression" occur 0 times
  there; TwistedBundlesAndHermitianPencils §4.5, Checks, says "derives an instance of that class from
  seven further class hypotheses". The repair's row `corrected: 1a/F02` agrees with the finding.
- **Pass a, F03 (finiteness of the normalisation in a finite extension): repaired.** Step (3) of
  19.2 now reads "It is finite over S, the coordinate rings of the affine opens of S being normal
  Noetherian domains of finite type over k, whose integral closures in finite separable extensions
  of their fraction fields are finite (SchemeAndStackFoundations §0.20); being normal of dimension 1,
  B is regular (SchemeAndStackFoundations §4.13)" (lines 451–454). §0.20 on main names
  `finite_integralClosure_of_isSeparable` ("the integral closure of a Noetherian N-1 domain in a
  finite separable extension of its fraction field is finite") and `IsN1.of_isIntegrallyClosed`;
  the declaration exists at the pin (`TauCeti/RingTheory/Japanese.lean`). §0.20 is on the `*Needs:*`
  line of 19.2 and of 17.5, in the Layer 1 Dependencies and in the contracts. Recomputed on
  S = ℙ¹, U = 𝔾_m, U′ : s ↦ sⁿ: the closure of k[t] in k(s) is k[s], free of rank n.
- **Pass b, F01 (statuses attached to all universes): repaired.** Conventions (i): "The formal
  library states the statements of §§17–25 for fields and schemes in universe 0 …: that case of each
  statement is a target of this roadmap beside the general one, and follows from it by
  specialisation; the status 'proved in the collection's Lean development' (Conventions (v)) is that
  of this case" (lines 63–67); Conventions (v) and Provenance repeat it. Witness: OAI26lib line 25
  (`variable {k : Type}`) and line 27 (`Scheme.{0}`).
- **Small corrections and notes of round 1.** Pass a C01 (the double planes are now "a family of
  covers of the projective plane, not a family of sheets", line 1012), C02 with pass b C02 (both
  halves named: PrismaticCohomology §2.0, whose text on main says "For a torsion étale sheaf G on a
  base, X ↦ RΓ(X_ét, G) satisfies arc descent and excision", and ArcTopologyAndDescent §§1.3–1.4,
  whose headings on main are "The h-site and abstract blowup squares" and "Abstract blowup criterion
  for h-descent"), C03 (the clause on the divisor formula, line 1593), N03 (the pinned
  `TauCeti.AlgebraicGeometry.existsUnique_comp_affineBlowup_eq_iff`, which exists in
  `TauCeti/AlgebraicGeometry/Blowup/Dilatation.lean`) and pass b N01 are applied. Pass a N01 and pass
  b C03 were answered with a reason that holds (the two ids are not on main yet, so a `*Needs:*`
  line names the layer; the suppliers' Lean files sign only some sections); they are not raised again.
- **No repair introduced an error.** The new sentences were each recomputed (rows "repairs" of the
  table below).

## Findings

None.

## C01 — The Check of 22.4 concludes "x is deep at every N" from one dilatation, while depth quantifies over every base curve, map and gauge

A reader takes the Check (lines 920–923) as a computation of depth, but what it computes is the echo
for r the identity and δ = t^N near 0; depth at N (22.3) asks the same of every C, r and δ. The
conclusion is true, and one sentence gives it in general: for X = B × 𝔸¹ and x = v, a test triple
(a, c, u) is the pair (c, u), since v = c^*δ·u, so every dilatation is the total space of Δ⁻¹ over C
with E its zero section; homotopy invariance on that line bundle and on its restriction over
good(δ) makes restriction to the zero section bijective on both, hence on cohomology with supports
over bad(δ), for every r, δ and N ≥ 1. Add that sentence, or say that the Check computes the echo
of the basic dilatation only.

## C02 — 21.2 keeps two hypotheses, "r is flat" and "T is locally noetherian", that its route does not use

An implementer of 21.2 looks for the step where they enter and finds none: the route (lines
702–710) takes everything from SchemeAndStackFoundations §5.14, whose clause (e) asks only that s be
flat, x regular with D flat over S, and δ regular, and whose route proves flatness without a
noetherian hypothesis. An instance without them: S = 𝔸¹_t, X = 𝔸²_(t,v), x = v, T = 𝔸¹_w with r
constant at t = 0 (not flat) and δ = w; then X ×_S T = Spec k[v, w] and the dilatation is
Spec k[v, w, u]/(wu − v) = Spec k[w, u], flat over T with y = u regular and f affine. The statement
is the filed one (board issue 40712, §21(b)) and stays; a sentence after the route, "the route uses
of r only that it is affine, and no noetherian hypothesis on T", tells the reader so. The only
consumer, 21.4, has r finite and flat and C noetherian in any case.

## C03 — 22.4 lists the package (EB) among its needs, and the contracts name 22.4 as a user of it, but its route does not use it

The `*Needs:*` line of 22.4 ends with "RankGapsOnThickCrosses Conventions (iii)" (lines 938–939), the
Layer 2 Dependencies repeat it (line 965) and the contract entry reads "(EB) … for 19.2, 22.2 and
22.4" (line 1506). The route of 22.4 and its "Classes used" line (homotopy invariance, excision along
étale maps, approximation, the henselisation of a pair, dilatations) never invoke integral direct
images; (EB) enters Layer 2 in 22.2 only, for the relative cochains of a pair. Either say where the
route of 22.4 uses it, or drop it from those three places. No edge of the merge order changes:
RankGapsOnThickCrosses is a supplier of 20.1–21.4 already.

## N01 — SchemeAndStackFoundations §5.14 is added by two other changes as well

An open pull request and the board package DonaldsonThomasTheoryDictionary add "§5.14 Segre classes
of cones and of closed subschemes" at the end of the same Layer 5. The second to merge renumbers its
addition and its citations.

## N02 — The Summary's paragraph on suppliers names two of the three sections the roadmap adds

It says that EtaleCohomologyFoundations "gains a section on proper excision" and
SchemeAndStackFoundations "gains a section on dilatations" (lines 49–52), and does not name
AdicEtaleGeometry, which gains §A1.17. One clause would complete it.

## Verified sound

Counts: 0 declarations in `Suggested.lean` (49 lines read: the module docstring and an empty
namespace); 30 README targets read (17.1–17.6, 18.1–18.2, 19.1–19.2, 20.1–20.5, 21.1–21.4, 22.1–22.4,
23.1–23.4, 24.1–24.2, 25.1) and the 3 added units, every line of the README (1617 lines); 15 source
locators verified against the texts in this round; 58 Checks of the README and 7 of the additions
recomputed; 72 rows of supplier citations checked (table below); 24 pinned declarations and files
opened.

**Running table of declarations and targets.** `Suggested.lean` declares nothing, so there is no
signature to compare; its docstring names 18.1–18.2, 19.1–19.2, 22.4, 23.3–23.4 and 25.1 and what each
lacks. Checked at the pin: `TauCeti/AlgebraicGeometry/Sites/Etale/ExtensionByZero.lean` has
`smallEtaleExtensionByZero`, its adjunction, exactness, stalks, `j^*j_! ≅ 𝟭`
(`smallEtaleExtensionByZeroCompSmallEtalePullbackIso`, for the same étale monomorphism j, not a base
change along another morphism) and the vanishing of the pullback off the image; there is no map
f⁻¹j_! → j′_!f′⁻¹ for a morphism of schemes f, so f^* on relative classes is not available. 
`TauCeti/CategoryTheory/Sites/SheafCohomology/Relative.lean` has `relativeH'` with its long exact
sequence and no restriction along a closed immersion. Flags, panels and the Kummer class are not at
the pins. So no statable headline is absent; nothing is padding; no `set_option`, no sorry'd data, no
`lemma`. No Lean was run in this pass.

**Adversarial pass** (statement; instances; values computed on each side; result). All values were
computed in this round.

| statement | instances tried | values computed | result |
|---|---|---|---|
| Conv. (i), c₁^ζ and its Checks | n = 5, u = 2; n = 2; pairs of ℙ¹ | (ζ∘u)_* = ζ_*∘u so c₁^(ζ∘u) = u⁻¹c₁^ζ, 2⁻¹ = 3 in ℤ/5; −1 = 1 in ℤ/2; {0} ⊂ {0, ∞} but not conversely | holds |
| Conv. (ii)–(iii) | base curve versus curve; gauge (O, t) on 𝔸¹ | smooth connected ⇒ integral ⇒ connected; good = {t ≠ 0}, pullback to 0 is (k, 0) | holds |
| 17.1 | f = id, U ≠ ∅; U = ∅ | rank 1, W = U ∪ {φ} cofinite hence open; W = {m} closed point of a curve, not open | holds |
| 17.2 | n = 1; Z = X; X = S × F | groups 0; H²(X, X) = 0; composite fibre → W × F → F is the identity of (F, G), so restriction is onto | holds |
| 17.3 | ℙ² ∖ line; ℙ² ∖ conic; Z = ∅ | 𝔸²; nonvanishing locus of a section of O(2), affine; ℙ² not affine | holds |
| 17.4 | nodal cubic; Y = Spec k, X elliptic, U = ∅; n = p; E nonreduced | E = g⁻¹(Z) finite, residue fields purely inseparable over the separably closed k, so H^i(E) = 0 for i > 0 for every n (EtaleCohomologyFoundations §F.3 states no condition on torsion orders); then H¹(Y) ↠ H¹(Z) ⊕ H¹(X) and H²(Y) ↪ H²(Z) ⊕ H²(X); cubic: ℤ/n → 0 onto, H²(Y) ≅ H²(ℙ¹); elliptic: 0 → (ℤ/n)² not onto | holds; g(X) ∩ U ≠ ∅ needed and present |
| 17.4(d) | K-points for all fields K | unique lifting ⇒ surjective and universally injective; proper ⇒ universally closed; hence universal homeomorphism | holds |
| 17.5 | dim Y₀ = 0; cusp; nodal cubic in degree 1; line class on ℙ², n = 2 | C = point, H² = 0; k[t] finite over k[t², t³]; loop class kills every curve but not Y; h restricts to the generator on a line | holds; Z = Y ∖ U ⊊ Y so the induction ends |
| 17.6 | j_!A; pushforward along t ↦ t² on 𝔾_m at m = 1 | V ×_W V has one point over m, (v, v), on the open diagonal; off it both pullbacks are the constant a; stalk (ℤ/2)² against global sections ℤ/2 | holds |
| 18.1, 18.2 | f = id; ℙ² with a conic, n = 2; n = 1; η ∈ f⁻¹(∂Q) | every class descends; H²(ℙ², C; ℤ/2) = ker(·2 on ℤ/2) = ℤ/2 with π(v) = h not curve-zero; 0; η ∈ ∂P would give dim P ≤ 1 | holds; (0, π(v)) maps to −π(v)|_(f⁻¹Z) = 0 by 17.5 |
| 19.1, 19.2 | constant family; n = p (Legendre); U = ∅; b < 2 rows of Leray | R² constant, identity cover; H¹(E_λ; ℤ/p) = ℤ/p or 0; excluded by the affine fibre; E₂^(a,b) = 0 for a > 0, b < 2, so d₂ : E^(0,2) → E^(2,1) = 0 and d₃ : E^(0,2) → E^(3,0) = 0 | holds |
| 20.1 | j = 0, 1; τ = σ² | t⁰ = 1 cuts out ∅; X₁ the fibre; zero scheme a double point, excluded | holds |
| 20.2 | δ = 0 on O(−1); constant family | deg −1 < 0 excluded; H ⊗ H_x⁻¹ = O = π^*O, product of amples ample | holds |
| 20.3, 20.4 | δ(c) = 0; conic u² + v² + w² over ℝ; deg Δ = 1, κ = 0 | ι₁^*π^*δ = 0 ≠ 1; no ℝ-point, so no evaluation and no travel; 1 ≤ 0·e false | holds |
| 20.5 | corner section τ_(b,i) | τ^*m_(b,j) = t_g·δ_(ij) (TwistedBundlesAndHermitianPencilsPartII §3.1(c)), so δ_(ij) after trivialising the ink | holds |
| 21.1 | v = t^N u; x = 0, δ = t; δ ↦ aδ | Spec k[t, u], zero scheme {u = 0} = {v = 0} ×_S T; Spec k[t, u]/(tu) ≠ blow-up of (t); f^*x = b^*(aδ)·(b^*a)⁻¹y | holds |
| 21.2 | basic example; x = 0; maps Z → {y = 0} | flat, y = u regular; u is t-torsion, b not flat; (a, c, 0) with a^*x = 0, that is Z → D ×_S T, for any dilatation | holds (C02 on two unused hypotheses) |
| 21.3, 21.4 | unit ink, r = id, δ = 1; a point of {y′ = 0} | hull = M.X; f^*x_M = δy′ = 0 there, and x_M, y_M, w_M have no common zero; marks in π^*(r^*Λ_ink ⊗ Λ_h) = π^*Δ | holds |
| 22.1 | S = ∅; E = Y; 𝔸¹ with {0}, {0, 1}; n = p | 0 = 0; identity; ℤ/n → ℤ/n against the diagonal into (ℤ/n)²; t ≠ f^p − f since p ∤ 1 = deg t | holds |
| 22.2 | S = Y; S = ∅ | conclusion H^q(Y, E) = 0, hypothesis H^q(Y) ≅ H^q(E), the pair sequence agrees; identity | holds |
| 22.3, 22.4 | good(g) = B; r constant; x = 0; X = B × 𝔸¹, x = v | bad(δ) = ∅; a constant r to a bad point gives δ = 0 on an open and closed set, so bad(δ) = ∅; b flat excludes k[t, u]/(tu); Y = total space of Δ⁻¹, H^q_(Y₀)(𝔸²) = H^(q−1)(𝔾_m) = H^q₀(𝔸¹) for q ≥ 2, 0 otherwise | holds (C01) |
| 22.4, steps (3)–(4) | application of §A1.17; K′ against K | R = O(U), A = A_α/(x), V = A″^h, n = N > 2h_α; K₀ × 𝔸¹ → K′₀ × 𝔸¹ → K₀ × 𝔸¹ is the identity, so K′₀ = K₀; q regular on both sides and an isomorphism modulo q give isomorphisms modulo q^m by the five lemma | holds; N₀ fixed before C, r, δ, n |
| 23.1 | z² = xy − b·w²; o outside good(ink) | at b = 0 the gradient (2z, −y, −x) vanishes at the origin; no dock | holds |
| 23.2 | u = id, c = o; u = r ramified at m | jets = infinitesimal neighbourhoods of the fibre; the route needs no étaleness of u, only of the inclusion of its base | holds |
| 23.3, 23.4 | unit ink, r = id, F = {a}; general r | μ = N, δ = σ_a^N·σ_a^(−N) = 1, deg Δ = 0 ≤ κ = N; good(δ) = r⁻¹(U) ∪ {m} = W, g′ = ink^(N−1)·σ_F^N, deg Δ = eκ − μ ≤ κe − 1 | holds |
| 24.1, 24.2 | m = 0; r = 0; n = 5, u = 2; n = 1 | c·π(α) = 0; gcd(0, n) = n; r′ = 3r, c₁^ζ(L^(r′)) = u⁻¹r·c₁^ζ(L) = c₁^(ζ∘u)(L^r); α = 0 = ν^*ι^*0 | holds; agrees with TwistedBundlesAndHermitianPencilsPartII §4.3(b) (c > 0, r ≥ 0 prime to ℓ^t, digits below ℓ^t) |
| 25.1 | p = 2, e = 1; ℓ = p | d = 3 ≥ 2; no root datum of order p^t for t ≥ 1 and 23.4 needs n invertible | holds; route agrees with OAI26lib lines 92–119 (position, projected, Hermitian sheet, pencil, docks) |
| §F.2.8 | nodal cubic; Z = ∅; X′ = Z a point of 𝔸¹ | coker of (a, b) ↦ (a − b, a − b) on (ℤ/n)² is ℤ/n; topological invariance; stalks ℤ/n and 0 at 1 | holds; F.2.8 is the next free id (F.2.4–F.2.7 stand in Layer EC.5) |
| §5.14 | basic example; x = 0; flatness | Tor_q^A(O/I, −) = (O/I) ⊗ Tor_q^A(A/δ, −) = 0 for q ≥ 2, so Tor₁(I^(n+1)) lies between Tor₂(I^n/I^(n+1)) = 0 and Tor₁(I^n) = 0; B = colim (I^n, ·δ) | holds without a noetherian hypothesis |
| §A1.17 | ℤ[X]/(X² − 7), p = 14, 2; p = 1; smooth point ⇒ outside V(H) | 14 = X·2X − 2(X² − 7); modulo 7, H + J = (X) ∌ 2; V = 0; a basis of J/J² ⊗ κ among the f_i gives an invertible minor and, by Nakayama, s ∉ 𝔮 with sJ ⊂ (f_α) | holds; matches *henselian-approximate-solutions* of A1.0.4 with t = p, I = V |
| repairs: 19.2 step (3), 17.5 | ℙ¹ ← ℙ¹, s ↦ sⁿ; cusp | closure k[s] free of rank n; k[t] = k[t², t³] ⊕ k[t², t³]·t | holds |
| repairs: relation paragraph, Conv. (i) | count of hypotheses; universe | "seven further class hypotheses" in TwistedBundlesAndHermitianPencils §4.5; `{k : Type}`, `Scheme.{0}` at OAI26lib lines 25, 27 | holds |

**Supplier citations of the `*Needs:*` lines.** "Open head" is the head of the open pull request
that adds the cited roadmap; the others are on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 17.2 | TwistedBundlesAndHermitianPencils §4.3 | yes (open head) | yes | pairs, π, maps of pairs with f(Z′) ⊆ Z, the long exact sequence |
| 17.4 | EtaleCohomologyFoundations Layer EC.4 (§F.2.8, added) | added unit | yes | |
| 17.4 | EtaleCohomologyFoundations §F.3 | yes | yes | affine vanishing, "no condition on the torsion orders" |
| 17.5 | SchemeAndStackFoundations §0.20 | yes | yes | finiteness of normalisation |
| 17.5 | SchemeAndStackFoundations §4.13 | yes | yes | regular and a modification, Y integral of dimension ≤ 1 |
| 17.5 | EtaleCohomologyFoundations §F.0.4 | yes | yes | |
| 17.5 | TwistedBundlesAndHermitianPencils §4.4 | yes (open head) | yes | "vanishes on curves" is its Conventions (ii) |
| 18.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | |
| 18.2 | TwistedBundlesAndHermitianPencils §4.4 | yes | yes | curve-zero, k algebraically closed |
| 18.2 | EtaleCohomologyFoundations Layer EC.4 (§F.2.8, added) | added unit | yes | |
| 19.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | |
| 19.2 | EtaleCohomologyFoundations §0.7 | yes | yes | |
| 19.2 | EtaleCohomologyFoundations §F.0.2 | yes | yes | finite lisse sheaves and continuous finite π₁-actions on connected X |
| 19.2 | EtaleCohomologyFoundations §F.2.1 | yes | yes | D⁺ of torsion sheaves, no noetherian hypothesis |
| 19.2 | EtaleCohomologyFoundations §F.2.3 | yes | yes | smooth ULA for finite lisse invertible coefficients, cospecialisation |
| 19.2 | EtaleCohomologyFoundations §F.3 | yes | yes | finiteness over separably closed k, lisse direct images |
| 19.2 | EtaleDualityAndPerverseSheaves §4.1 | yes | yes | its clause (d), smooth case of compact-support vanishing |
| 19.2 | SchemeAndStackFoundations §0.20 | yes | yes | `finite_integralClosure_of_isSeparable` |
| 19.2 | SchemeAndStackFoundations §2.2 | yes | yes | `leray_spectral_sequence` with edge maps |
| 19.2 | SchemeAndStackFoundations §2.11 | yes | yes | `finite_pushforward_exact`, integral base change |
| 19.2 | SchemeAndStackFoundations §4.13 | yes | yes | normal of dimension ≤ 1 is regular |
| 19.2 | RankGapsOnThickCrosses Conventions (iii) | yes (open head) | yes | (EB) |
| 20.1 | RankGapsOnThickCrosses §1.1 | yes | yes | |
| 20.1 | RankGapsOnThickCrosses §1.2 | yes | yes | split flags, panels |
| 20.2 | RankGapsOnThickCrosses §1.1 | yes | yes | |
| 20.2 | RankGapsOnThickCrosses §1.2 | yes | yes | a flag over π in degree d |
| 20.2 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | divisor formula on a regular integral proper curve |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §1.2 | yes (open head) | yes | |
| 20.5 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | (c), (e) |
| 20.5 | RankGapsOnThickCrosses §1.1 | yes | yes | marks over U_z |
| 20.5 | RankGapsOnThickCrosses §1.2 | yes | yes | σ^*m_(b,j) = δ_(ij) |
| 21.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | gauges, (a) |
| 21.1 | SchemeAndStackFoundations Layer 5 (§5.14, added) | added unit | yes | N01 |
| 21.2 | SchemeAndStackFoundations Layer 5 (§5.14, added) | added unit | yes | clauses (a), (c), (d), (e) |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §1.2 | yes | yes | |
| 21.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | |
| 21.3 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 21.3 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §1.2 | yes | yes | |
| 21.4 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | |
| 21.4 | RankGapsOnThickCrosses §1.1 | yes | yes | |
| 21.4 | RankGapsOnThickCrosses §1.2 | yes | yes | the four conditions of "over π in degree d" |
| 21.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | |
| 22.1 | EtaleCohomologyFoundations §0.7 | yes | yes | localisation, Mayer–Vietoris |
| 22.1 | PurityForFlatCohomology §0.2 | yes | yes | "Étale excision", with the comparison to étale supports for smooth group schemes |
| 22.2 | TwistedBundlesAndHermitianPencils §4.3 | yes | yes | |
| 22.2 | EtaleCohomologyFoundations §0.7 | yes | yes | |
| 22.2 | SchemeAndStackFoundations §2.11 | yes | yes | |
| 22.2 | RankGapsOnThickCrosses Conventions (iii) | yes | yes | |
| 22.3 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | |
| 22.4 | AdicEtaleGeometry §A1.0.4 | yes | yes | *henselian-approximate-solutions*: R neither noetherian nor complete, n > 2h |
| 22.4 | AdicEtaleGeometry Layer A1 (§A1.17, added) | added unit | yes | |
| 22.4 | SchemeAndStackFoundations §0.12 | yes | yes | |
| 22.4 | SchemeAndStackFoundations §0.13 | yes | yes | |
| 22.4 | SchemeAndStackFoundations §0.14 | yes | yes | |
| 22.4 | SchemeAndStackFoundations Layer 5 (§5.14, added) | added unit | yes | |
| 22.4 | LefschetzPencilsAndVanishingCycles §2.5 | yes | yes | k algebraically closed, Λ torsion prime to char k; its Check is the homothety |
| 22.4 | AdicSpacesPartIII §R2.1 | yes | yes | *adic-local-flatness-criterion*, its noetherian case |
| 22.4 | EtaleCohomologyFoundations §0.7 | yes | yes | |
| 22.4 | PurityForFlatCohomology §0.2 | yes | yes | |
| 22.4 | RankGapsOnThickCrosses Conventions (iii) | yes | yes | C03: the route does not use it |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §1.2 | yes | yes | |
| 23.1 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | (d), (e)(i) |
| 23.1 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 23.2 | TwistedBundlesAndHermitianPencilsPartII §3.1 | yes | yes | (e)(iii) |
| 23.2 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 23.4 | RankGapsOnThickCrosses §1.2 | yes | yes | H = H_x ample |
| 23.4 | AlgebraicModuliForArithmeticGeometryPartII §0.1 | yes | yes | deg π^*L = [κ(C′) : κ(C)]·deg L |
| 24.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | yes | yes | |
| 24.2 | TwistedBundlesAndHermitianPencils §§1.1, 4.3 and 4.4 | yes | yes | §1.1 read at its heading and through its uses in §4.4 only |
| 25.1 | TwistedBundlesAndHermitianPencilsPartII §§1.1, 1.2, 2.2, 2.3, 3.1, 3.2 and 4.3 | yes | yes | 2.2(d): every p ≥ 2 gives degree p^e + 1; 2.3: ν an isomorphism near corner points; 3.2(d): places φ ≠ ψ; 4.3(d)–(e); §1.1 read at its heading and through its uses in §§2.3, 3.1, 3.2 |
| 25.1 | RankGapsOnThickCrosses §1.2 | yes | yes | X, D integral, dimensions 2 and 1, π projective |

**Supplier additions.** Each unit was recomputed (rows §F.2.8, §5.14, §A1.17 above). Placement and
form: on main, Layer EC.4 of EtaleCohomologyFoundations ends with `### F.2.3`, and F.2.4–F.2.7 are
used in the next layer, so `### F.2.8` is the next free id; Layer 5 of SchemeAndStackFoundations
ends with `### 5.13`; Layer A1 of AdicEtaleGeometry ends with `### A1.16 generalized adic
presentations`, in lower case as the new heading is. None of the three ids is mentioned in its
supplier's README on main. Each unit has a needs line and no record line; the sources cited in
them (Stacks 0EW5 and 0EW3, MRR20, Elkik §0.2) are in this README's references. Ownership, searched
by object over main and the open pull requests: "dilatation" occurs in
NeronModelsAndSemistableAbelianVarieties only as a pointer to blow-ups along closed subschemes of
the special fibre (SchemeAndStackFoundations §§4.11–4.13), a different statement; no other roadmap
states proper excision for étale cohomology or the uniform approximation.

**Sources.** OAI26TCD: Proposition 8.3 (line 2078), Lemma 8.5 (2220), section 9.1 (2272),
Definition 10.1 (2440), Definition 10.2 (2445), Lemma 10.3 (2452), with the printed page 49 read from
the running head at line 2444. MRR20: Definition 2.1 (line 148, p. 3), Lemma 2.5 (198, p. 4),
Proposition 2.6 (230, p. 5), Proposition 2.9 (289, p. 6), Proposition 2.16 (490, p. 11; its clause (3)
has the noetherian and finite-presentation alternatives that §5.14 says it does not use).
StacksEtale: Lemmas 0EW5 (line 10979) and 0EW3 (11016), both for a closed subscheme cut out by an
ideal of finite type, as F.2.8 says. Elkik §0.2 (line 90; noetherian base, as §A1.17 says).
OAI26lib: the instance `deformation` (lines 92–119). The remaining OAI26TCD locators (Lemmas 9.1,
9.2, section 9.4, Remark 10.4 to Proposition 10.8) were verified by the passes of round 1 and are
unchanged.

**Mechanical checks.** Dependency check: `depcheck: 86 roadmaps, 349 edges, 0 problem(s)`; no
UPWARD, no CYCLE. Section check: `sections: citations of roadmaps not on main read against the head
of the open pull request that adds each: TwistedBundlesAndHermitianPencils …;
RankGapsOnThickCrosses …; TwistedBundlesAndHermitianPencilsPartII …` and `sections: 0 finding(s)`.

**Policy.** The pull request changes only the package folder (README, Suggested.lean, the three
units, additions.json, metadata, sources.toml, reports). No pull-request number, machine path or
process narrative in the README or the Lean file; every target has a Locator line; the planned
fourth and fifth parts are called planned and own nothing here.

Filed text: 15 sections compared (Scope, statuses, Owned elsewhere, Conventions, §§17–26, the relation paragraph, Why it matters); departures: none (the row `corrected: 1a/F02` of the round-1 repair was checked against that finding and holds; §5(b) → §10.6 is a filed citation following its text to its present id).

## Not verifiable

- The OAI26lib locators other than SurfaceDeformation/Main.lean (the file and declaration names in
  the Locator lines of 17.1–24.2): the one file held is Main.lean.
- The statuses "proved in the collection's Lean development" for 18.1, 19.1, 21.2, 21.4, 22.2, 22.4,
  23.2 and 23.3: their files were not available to this pass; carried as filed.
- The numbering of MRR20 in the published version (the README cites arXiv v4 and says so).
- Whether `Suggested.lean` elaborates: no Lean command was run in this pass; it has two imports,
  both of files that exist at the pins, and an empty namespace.

## Source issues

- none

## For the human reviewers

- Licence: OAI26TCD and OAI26lib are recorded with licence class `author-page`
  (`packages/TwistedBundlesAndHermitianPencilsPartIII/sources.toml`); the filed text says the
  repository is Apache-2.0 with its copyright placeholder unfilled.
- Not tested: the source with the largest share of locators, OAI26lib, is held as one file
  (SurfaceDeformation/Main.lean); wording and arrangement were compared with that file only.
- Status: the instance `deformation` (OAI26lib line 92) derives 25.1 from six class hypotheses
  (integral base change, homotopy, transport, spectral, Hermitian, Bertini); "proved in the
  collection's Lean development" is carried as filed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "6b97be4c0826ea582dd6d92f56d6c51e73617f6b", "job": "RT-TwistedBundlesAndHermitianPencilsPartIII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
