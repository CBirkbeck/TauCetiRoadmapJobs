# GATE-SurfaceGroupCharacterVarieties~2: answers to the comment on 9ec6e91

One comment (kim-em, 2026-12-05T19:24:08Z), three points: a request to re-review the head (H01), the
claim that the general theory now lives in SchurWeyl Layer 10 and that Layer 0 states its `n = 2`
cases as cited corollaries (H02), and the claim that Layer 0 keeps the rank-two content and adds §0.8
(H03). The re-review covered every passage that 9ec6e91 changed (README and `Suggested.lean`) and every
SchurWeyl citation in the README. The repairs are commit 5a93503 on the pull-request branch (not pushed).

Pins: Mathlib 1b1ccf4, Tau Ceti 2fd255d (`lake-manifest.json`). SchurWeyl was read at the head of its
open revision #3794 (e12bd4d), which revises the roadmap on main at
`TauCetiRoadmap/RepresentationTheory/SchurWeyl`. GeometricTopologyPartII was read at #3784 and
TanglesLongKnotsAndSatellites at #3779.

## H01 (kim-em) — answered

The head was re-reviewed. The restructure stands, and seven defects were repaired in 5a93503. Five
concern how SchurWeyl Layer 10 is cited (H02). Two concern the Layer 0 content (H03): the Fricke–Klein
presentation, which `Suggested.lean` had declared not statable, is now stated, and the locator-less
citations `Horowitz1972` and `Magnus1980` are removed.

## H02 (kim-em) — applied differently

The claim holds at the head of #3794 (e12bd4d). §§10.3–10.11 exist there with the content this
README cites, and `trace_conjLinear` and `centralizer_eq_adjoin_of_isUnit_discr` are declared in
its `Suggested.lean`, lines 690–701. In five places, though, a citation had become a dependency or
named the wrong item; each is repaired below.

- **§0.1 *Needs:* (README line 280).** Old: `SchurWeyl §10.9 (items 1–2, at n = 2); Mathlib …`.
  New: Mathlib and Tau Ceti only. The route of §0.1 is the adjugate
  (`Matrix.adjugate_fin_two_eq_trace_smul_one_sub`, `Matrix.SpecialLinearGroup.coe_inv`) and uses
  nothing from SchurWeyl. The old line held the most basic identities, `trace_inv_GL` among them,
  behind an open revision of another roadmap. The sentence citing §10.9 items 1–2 as the general
  form stays.
- **§0.3 sum route and *Needs:* (lines 351, 390).** Old route: "the multilinear Cayley–Hamilton
  identity at `n = 2` (§0.1; SchurWeyl §10.9 item 2)", with the *Needs:* line listing §10.9.
  New route: polarize Tau Ceti's `Matrix.sq_eq_trace_smul_sub_det_smul_one_fin_two` (at the pin,
  `TauCeti/LinearAlgebra/Matrix/Trace/FinTwo.lean`, line 87) at `X = B + C`, cited as the case
  `n = 2` of §10.9 item 2. The *Needs:* line is now item by item: Tau Ceti for the sum, SchurWeyl
  §§10.6–10.7 for the invariants of triples. As a result `trSL_mul_mul_add_trSL_mul_mul` no longer
  depends on SchurWeyl. The polarization was rechecked by hand:
  `(B+C)² = tr(B+C)(B+C) − det(B+C)` with `det(B+C) − det B − det C = tr B tr C − tr BC`.
- **§0.5 (lines 446, 501).** Old: "in characteristic zero the positive words of length at most `3`
  suffice (SchurWeyl §10.7, `N(2) = 3`)". §10.7 states the bound for `K[M_n^m]^(GL_n)`. The
  statement for traces of words on `SL_n^m` is SchurWeyl §10.9 item 4 (line 1732 at e12bd4d:
  "over a `ℚ`-algebra … rational coefficients … length at most `N(n)`"). New: "over a `ℚ`-algebra
  … (SchurWeyl §10.9 item 4, with `N(2) = 3` from §10.7)". The *Needs:* line drops §10.7, which no
  route of §0.5 uses.
- **Layer 0 introduction (line 236).** "generation … by traces in characteristic zero (§§10.3–10.6)
  with Razmyslov's and Sibirskii's degree bounds" becomes "generation … and the relations among
  them (§§10.3–10.6), Razmyslov's degree bound and Sibirskii's generators for `n = 2` (§10.7)".
  §10.5 is the second fundamental theorem (relations), and Sibirskii's result is a minimal
  generating set, not a degree bound.
- **Supplier contract (line 2766) and Layer 0 *Dependencies* (line 645).** Old: "Layer 10, added by
  that roadmap's open revision, which merges first: …", which narrates a pull request. New: the
  contract lists only what a route consumes: §10.6, §10.7 at `n = 2`, §10.9 item 3 and §10.11
  items 1–2. Each is mapped to its user (§§10.6–10.7 → §0.3, §10.9 item 3 → §0.5, §10.11 → §§0.6,
  0.8). A sentence says that §0.1 and the sum formula of §0.3 are the rank-two cases of §10.9
  items 1–2, proved directly. The §10.6 entry now also records the surjectivity of restriction
  from `K[M_n^g]` that the proof of §0.3 uses (SchurWeyl §10.6, "Prove likewise that the
  restriction … is surjective").

**Only an open revision defines** SchurWeyl Layer 10 (§§10.6, 10.7, 10.9, 10.11 in *Needs:* lines;
§§10.3–10.5, 10.8, 10.10 named in the Layer 0 introduction and the Scope). SchurWeyl is on main, but
Layer 10 is not, so #3794 must merge first. The two pull requests have the same author, and #3794 is
a revision of a roadmap on main, not a new folder. No README text names #3794. The dependency check
reports no problem (below).

## H03 (kim-em) — applied differently

The rank-two content is kept, and §0.8 is correct as stated (computed below). Two defects in the
retained §0.3 were repaired. `Suggested.lean` said the Fricke–Klein presentation of the invariants
of triples "needs the generic triple, a SchurWeyl carrier, and is not stated". It is now stated.
The citation `(Horowitz1972; Magnus1980; …)`, which has no locator, was replaced by the Goldman2009
locator.

- **Fricke–Klein presentation (`Suggested.lean` lines 141–175; README line 338).** The presentation
  is statable at the pins with no carrier from SchurWeyl, because `SL₂(K)³` is Zariski dense in
  `SL₂³` for an infinite `K` and both halves can therefore be read on points. New declarations:
  - `tripleTraceCoords A B C = ![tr A, tr B, tr C, tr AB, tr AC, tr BC, tr ABC]`;
  - `frickeKlein R`, the polynomial `x₁₂₃² − P x₁₂₃ + Q` with real body;
  - `exists_eval_eq_eval_tripleTraceCoords` (generation): over a field `K` of characteristic zero,
    a polynomial in the twelve entries whose values on `SL₂(K)³` are invariant under conjugation by
    `SL₂(K)` agrees there with a polynomial in the seven coordinates;
  - `frickeKlein_dvd_iff` (relations): `frickeKlein K ∣ P` holds exactly when `P` vanishes at the
    coordinates of every triple in `SL₂(K)`.

  The module docstring now lists the presentation among the stated headlines. README §0.3 names
  the four declarations, and its generality (a field of characteristic zero) equals theirs. The
  headline has a consumer: GeometricTopologyPartII §2.1's *Needs:* line at #3784 ("the Fricke
  presentation of the invariants of triples, in the SurfaceGroupCharacterVarieties extension
  §0.3"). SchurWeyl at e12bd4d assigns it to this roadmap (§10.6 and its Scope).
- **Citations (README line 338 and References).** `Horowitz1972` and `Magnus1980` had no locator
  and are not in the roadmap's manifest; the review repairs of c5ac7ef3 had removed them, and
  9ec6e91 put them back. Both are removed with their References entries. The `SL₂` presentation is
  now cited as "Goldman2009, §5.1, over `ℂ`". Goldman2009 line 2529 ("V3 is a six-dimensional
  hypersurface in C7"), lines 2553–2555 ("irreducible monic quadratic") and lines 207–211 (the
  character ring as `C[x1, …, x123]/I` with `I` principal) state it.
- **`GL₂` form of §0.3 (README line 369).** The `GL₂` presentation now has its own source-free
  route: Sibirskii's generators with `tr X² = (tr X)² − 2 det X`, dimension `12 − 3 = 9`, and
  irreducibility because specializing the determinants to `1` gives the `SL₂` discriminant, which is
  not a square. Its product formula was verified on 2000 random integer triples (table below).
- **§0.8.** `tr⁅a, λ⁆ = 2 + β²(x² + y² + c² − c x y − 4)` holds; it was computed on 1520 triples
  `(a, g, λ = α + βg)` in `SL₂(𝔽₁₀₁)`. The Lean signature of `trSL_commutatorElement_of_eq_add_smul`
  (in `signatures.md`) matches the README. No target of this roadmap uses §0.8. No roadmap on main
  or in an open pull request cites it either: `roadmaps grep 'SurfaceGroupCharacterVarieties.{0,40}0\.8'`
  finds nothing. It was kept, since the point asks for no change. Whether an unconsumed item
  belongs in Layer 0 is the author's decision.

## Suggested.lean: signatures

The elaborated types of the four new declarations were checked mechanically. `#check @name` lines
were appended temporarily, the module was built with the allowed `lake build` command, and the
lines were then removed; the committed file has none. Results: `tripleTraceCoords : {R} [CommRing R]
→ SL(2,R) → SL(2,R) → SL(2,R) → Fin 7 → R`. `frickeKlein : (R) [CommRing R] → MvPolynomial (Fin 7) R`.
`exists_eval_eq_eval_tripleTraceCoords : ∀ {K} [Field K] [CharZero K] (f : MvPolynomial (Fin 3 ×
Fin 2 × Fin 2) K), (∀ g A, eval (gAg⁻¹ entries) f = eval (A entries) f) → ∃ P, ∀ A, eval (A entries)
f = eval (tripleTraceCoords (A 0) (A 1) (A 2)) P`. `frickeKlein_dvd_iff : ∀ {K} [Field K]
[CharZero K] P, frickeKlein K ∣ P ↔ ∀ A B C, eval (tripleTraceCoords A B C) P = 0`. Each binds its
own field and hypotheses; no section hypothesis is dropped, and each type matches README §0.3. The
other declarations are unchanged, and the job's `signatures.md` (45 declarations, none with a
dropped binder) applies to them. No `set_option`, no sorry'd data, and imports unchanged.

## Ownership

`frickeKlein`, `tripleTraceCoords` and Fricke–Klein declarations of any name occur in no roadmap on
main or in an open pull request (`roadmaps grep -i 'frickeKlein|tripleTraceCoords|fricke_klein'`), in
pinned Mathlib or in pinned Tau Ceti. The generic tuple `genericTuple` of SchurWeyl §10 (open
revision) is not restated: the new statements need no generic matrix.

## Adversarial pass (statements added or changed)

Scripts in the job scratch; exact integer or `𝔽_p` arithmetic.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `frickeKlein` vanishes at `tripleTraceCoords` (→ of `frickeKlein_dvd_iff`) | 5000 random triples in `SL₂(ℤ)`; README triple `A=[[1,1],[0,1]], B=[[1,0],[1,1]], C=[[2,1],[1,1]]`; `A=B=C=1` | all `0`; coords `[2,2,3,3,4,4,7]` → `0`; coords `[2,…,2]` → `4 − 8 + 4 = 0` | holds | stated |
| coordinate order of `frickeKlein` against `tripleTraceCoords` | swap `x₁₃ ↔ x₂₃` on 200 random triples | relation fails on 134 of 200 | order pinned | none |
| wrong constant (`+4` for `−4` in `Q`) | 10 random triples | nonzero | detected | none |
| ← of `frickeKlein_dvd_iff` needs `CharZero` | `K = 𝔽₂`, `P = x₁² − x₁` | vanishes at all `6³` triples of `SL₂(𝔽₂)`; `frickeKlein ∤ P` (degree `2` in `x₁`, `0` in `x₁₂₃`) | hypothesis used | none |
| `frickeKlein_dvd_iff`, degenerate `P` | `P = 0`; `P = 1`; `P = x₁₂₃ − x₁₂` | both sides true; both false (value `1`); both false (`7 − 3 = 4` at README triple) | holds | none |
| `exists_eval_eq_eval_tripleTraceCoords` | `f = tr A`; `f = det A − 1`; `f = tr ACB`; `f = b`-entry of `A` | `P = x₁`; `P = 0`; `P = (x₁x₂₃ + x₂x₁₃ + x₃x₁₂ − x₁x₂x₃) − x₁₂₃` (500 triples, all equal); hypothesis fails: entry `0` vs `−1` after conjugating `[[1,0],[1,1]]` by `[[1,1],[0,1]]` | holds / vacuous on non-invariant `f` | stated |
| §0.3 discriminant Check | `(x₁,…,x₂₃) = (0,0,0,2,2,2)` | `P = 0`, `Q = 16`, `P² − 4Q = −64` | holds | none |
| §0.3 `GL₂` product formula | 2000 random integer triples in `M₂(ℤ)`, entries in `[−9, 9]` | sum and product both equal the stated formulas in every case | holds | route added |
| §0.3 sum by polarization | symbolic | `BC + CB = tr C·B + tr B·C + (tr BC − tr B tr C)·1`; at `B=[[1,1],[0,1]], C=[[1,0],[1,1]]`: `[[3,2],[2,3]] = [[4,2],[2,4]] − 1` | holds | route changed |
| §0.1 multilinear form at `n = 2` (cited) | `A=[[1,1],[0,1]], B=[[1,0],[1,1]]` | `AB + BA = [[3,2],[2,3]] = 2A + 2B + (3 − 4)·1` | holds | none |
| §0.8 `trSL_commutatorElement_of_eq_add_smul` | 1520 triples in `SL₂(𝔽₁₀₁)` with `α² + αβc + β² = 1`; README Check `a=[[1,1],[0,1]], g=[[2,1],[1,1]], λ=g−3` | all equal; `2 + (4+16+9−24−4) = 3 = κ(2,−3,−2)` | holds | none |
| §0.5 char-0 bound now cited to SchurWeyl §10.9 item 4 | SchurWeyl e12bd4d, §10.9 item 4 text | "over a `ℚ`-algebra … rational coefficients … positive words of length at most `N(n)`", `N(2) = 3` (§10.7) | locator matches | locator fixed |
| supplier contract §10.6 | SchurWeyl e12bd4d, §10.6 | generation by traces of words and surjective restriction `K[M_n^g]^(GL_n) → O(SL_n^g)^(SL_n)`, char 0 | matches | text fixed |

## Sources

No source was fetched and no `needs-references.toml` entry was written. The Goldman2009 locators
were read from the cached text: §5.1 at lines 2512–2575, and the introduction at lines 193–215
(printed page 5). `Horowitz1972` and `Magnus1980` were removed rather than requested, because the
statements they decorated are carried by Goldman2009 §5.1 (`SL₂`) and by a computed identity with
its own route (`GL₂`).

## Citation-resolver leads

Four leads are source keys under References, not roadmaps (`MacasiebPetersenVanLuijk2011, §2.2`,
`LandesmanLitt2024, §1.1`, `BohmLafuente2021, §1`, `BateMartinRohrle2005, §2.4`). The other four
(`StandardSurface.eulerChar_model`, `StandardSurface.homeomorph_unique`,
`StandardSurface.isSurface_model`, `Surface.IsOrientable`) are TeichmullerGeometry §0.0f targets
on main, cited as such in text this pull request does not change. All eight are false positives.

## Build and gate

`lake build TauCetiRoadmap.SurfaceGroupCharacterVarieties.Suggested`: `Build completed successfully
(18606 jobs)`, with 31 `declaration uses sorry` warnings and no other diagnostic.

Gate at 5a93503: `gate SurfaceGroupCharacterVarieties: set_option=0 blob=0 latex=0 tex=0 prnum=0
sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0
no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0
empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0
stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`

Dependency check: `depcheck: 49 roadmaps, 240 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).
