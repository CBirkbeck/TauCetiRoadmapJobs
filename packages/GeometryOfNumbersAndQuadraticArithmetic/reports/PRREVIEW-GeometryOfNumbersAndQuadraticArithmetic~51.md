# Review of GeometryOfNumbersAndQuadraticArithmetic (pull request #7217 at 4beff1e)
**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `6c9c035`, with the title and description read against this head. The three small corrections of the previous review that concerned 4.2 are repaired, and the new route of `unipotentPropertyD` for a connected unipotent subgroup of any dimension (boxes in the Baker–Campbell–Hausdorff group, polar coordinates, Tonelli) was recomputed and holds. No finding remains: accepted, with two small corrections (one on the description, one in untouched text) and no format note, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The description does not say that the pull request adds a file under `goals/fingerprint-changes/`

The description accounts for the two roadmap folders only, while the pull request also adds `goals/fingerprint-changes/unipotent-no-escape-suppliers.toml`, which classifies the changes to 4.2 and 4.2.5 as strengthened and that to 4.2.6 as editorial. It is the record the repository asks for when a pull request changes what an existing section requires, so nothing is wrong with the file; a reader of the description is simply not told of it. One sentence would do, for example: "`goals/fingerprint-changes/unipotent-no-escape-suppliers.toml` records the changes to what 4.2, 4.2.5 and 4.2.6 require (4.2 and 4.2.5 strengthened, 4.2.6 editorial)."

## C02 — Untouched text: README lines 64, 2627, 2646, 2648, 3041, 3181 and 3216 still consume the `𝔽₂` Arf algebra under `gap:finite-quadratic-arf`

This supplier gap is inherited from `main`. GeometricTopology §4.3.1 (*Quadratic refinements and proper links*) is on `main`; citing that section and dropping the gap token and the contract wording would close the gap, in a separate pull request.

## Previous findings

- C01 — repaired: "For a connected unipotent subgroup U of dimension m≥1, such as U=WN below, the same argument runs over boxes", with `E_R·E_R⊆E_(c₀R)`, ε=1/(2m) and the bound `2c₀^Q·σ(K)` (line 1307).
- C02 — repaired: "For a lattice of `PU(1,n)` the structure of cusps is also BallQuotientsAndComplexHyperbolicLattices §6.1, in another form … the statement here … is the one for every group of real rank one" (line 3021).
- C03 — repaired: "the exterior covolumes are suprema of absolute values of polynomials in t of degree at most d², hence `(C_d,1/d²)`-good by `polynomial_good`, `GoodOn_abs` and `GoodOn_sup`" (line 1269).
- C04 — not repaired, untouched text: the seven lines still carry `gap:finite-quadratic-arf` (C02 here).

## Verified sound

| statement | instances tried | README value | computed value | result | change |
|---|---|---|---|---|---|
| `unipotentPropertyD`, box inclusion `E_R·E_R⊆E_(c₀R)` | U=ℝ; U=ℝ²; Heisenberg, weights 1,1,2 | some c₀≥1, `vol(E_(c₀R))=c₀^Q·vol(E_R)` | ℝ, ℝ²: sum ≤2R, c₀=2, Q=1, 2. Heisenberg: weight-2 coordinate ≤2R²+R²=3R²≤(2R)², c₀=2, Q=4; vol(E_R)=2^m·R^Q | holds | none |
| `unipotentPropertyD`, polar step | m=1; general m | good set ≥vol(E_R)/2 with ε=1/(2m) | bad volume ≤∫∫_bad t^(m−1)dt dμ≤ε·μ(∂E_R)=mε·vol(E_R)=vol(E_R)/2; m=1: bad ≤R of 2R | holds | none |
| `unipotentPropertyD`, Tonelli over `E_(c₀R)` | x=exp(B)y, B∈E_R | `vol(E_R)·σ(exp(E_R)C)/2≤vol(E_(c₀R))·σ(K)` | {W·(−B)} has volume ≥vol(E_R)/2 by right invariance, lies in E_(c₀R) (box symmetric); ∫σ(A_R∩exp(−V)K)dV≤vol·σ(K); m=1 gives 4σ(K), weaker than the direct 2σ(K) | holds | none |
| Lie(U) nilpotent, exp onto U | U a circle (Heisenberg mod central ℤ); U=ℝ | Engel; exp a surjective homomorphism from the BCH group | ad X nilpotent on Lie(G) restricts to Lie(U); circle: exp onto, not injective, argument uses only surjectivity; Lebesgue is Haar (unipotent polynomial translations) | holds | none |
| `SL_d(ℤ)` goodness wording (previous C03) | d=2, k=1 | suprema of absolute values of polynomials | covolume of ℤv under u_t g is the sup norm of a vector of polynomials of degree ≤1; needs abs and finite sup, both named | holds | none |
| scope sentence on `PU(1,n)` (previous C02) | n=1 | §6.1: finitely many cusp classes, precisely invariant horoballs, compact complement | §6.1 states exactly these for a lattice of PU(1,n); n=1 is PSL₂(ℝ), matching the Check of 4.2 | holds | none |

The rows of the previous review for untouched statements stand as in the previous review, of `6c9c035`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 (`unipotentPropertyD`) | RepresentationTheory/LieGroups §5.3 | yes, `main` | yes | *Nilpotent global BCH coordinates and connected quotients*: BCH group of a nilpotent real Lie algebra; `lieExp_surjective_of_isNilpotent` for connected H with nilpotent Lie algebra, through `H̃/Γ≃H` |
| 4.2 (`unipotentPropertyD`) | LatticesInLieGroups §1.2 | yes, this pull request | yes | `exists_smallest_closed_orbit_subgroup`, `isClosed_orbit_inf`; unchanged use |
| 4.2 (`unipotentPropertyD`) | ProbabilisticAndMetricNumberTheory §4.9a | yes, `main` | yes | *Lattice quotients, Howe–Moore and Moore ergodicity*; unchanged use |
| scope paragraph on 4.2 | BallQuotientsAndComplexHyperbolicLattices §6.1 | yes, `main` | yes | *The cusp structure theorem*, for lattices of `PU(1,n)` |
| supplier contracts | RepresentationTheory/LieGroups §5.3 | yes, `main` | yes | description matches the section |

- Source locators checked against the text: 2. Shah1994 Lemma 1.10 (line 416, printed p.8: polar decomposition of a bounded open convex set at a pole, with ε₁,ε₂<1/m; ε₁=1/(2m) and F=B give the factor 1/2); Kleinbock–Shah–Starkov Theorem 3.1.2, Definition 3.1.3 and Corollary 3.1.4 (lines 1874–1900), now readable from a co-author's page: property D for every unipotent subgroup, deduced from compact return.
- Library declarations opened at the pins: Mathlib `LieAlgebra.isNilpotent_iff_forall` (`Mathlib/Algebra/Lie/Engel.lean`, needs `IsNoetherian R L`, met in finite dimension); `MeasureTheory.lintegral_lintegral_swap` (`Mathlib/MeasureTheory/Measure/Prod.lean`, needs `SFinite μ`, met by a locally finite measure on G/Γ).
- Cross-roadmap citations resolved: 5 (table above).
- Title and description against this head: the six bullets on 4.2, the supplier-contract sentence (two `### From` headings added; AdelicAlgebraicGroups extended to §3.4, RepresentationTheory/LieGroups to §5.3), "Section numbers are unchanged" and the `Suggested.lean` sentence agree with the diff against `main` (no heading or declaration removed); one omission, C01.
- Record kept: no heading, layer or Lean declaration removed against `f50dae0`; `Suggested.lean` is unchanged since `6c9c035`.
- Elaboration: `Suggested.lean` elaborates with 21 `sorry` warnings and no error.
- Automatic checks: dependency check `depcheck: 52 roadmaps, 187 edges, 0 problem(s)`; section check `sections: 0 finding(s) against f50dae0cdcdd (CYCLE, UNRESOLVED and HELD block)`. One inherited supplier gap (C02).
- Seeded sample: none of the fifteen targets falls in the changed passages; the README flags no locator as unverified.

Overlap check: read HermitianKTheoryOfPoincareCategories, GeneralAlgebraicKTheory and GeometryOfNumbersAndQuadraticArithmeticPartII (closest on `main`) and HermitianFormsAndLattices (open); none touches 4.2. The Baker–Campbell–Hausdorff group and surjectivity of exp: RepresentationTheory/LieGroups §5.3, cited. Cusps of `PU(1,n)` lattices: BallQuotientsAndComplexHyperbolicLattices §6.1, now recorded in the scope paragraph. Open pull requests #3027, #4629 and #2772 also change this folder; the description's merge-order paragraph states the rule.

Source independence: changed passages only. 2 passages compared with 2 sources (Shah1994 Lemma 1.10; Kleinbock–Shah–Starkov §3.1), none shared: the box argument is not in either text. No layer added, removed or reordered, so the arrangement was not compared.

Research link: 4.2 builds Ratner's measure-classification, orbit-closure and equidistribution theorems (Ratner 1991; Margulis–Tomanov 1994; Morris 2005) on Dani–Margulis compact return (1993) as arranged by Shah (1994), with Margulis arithmeticity and Garland–Raghunathan (1970) as inputs; 4.3.1 uses them for Margulis's Oppenheim theorem. Rests on the README's 4.2–4.3 and Shah1994, Chapters 1–2.

Scope: mainstream mathematics — the added targets are repairs a review asked for: Margulis's arithmeticity theorem (Morris, Introduction to Arithmetic Groups, Deductive Press 2015, arXiv text read; Benoist's notes) and Garland–Raghunathan, Ann. of Math. 92 (1970), as cited in Shah's TIFR thesis (1994), read. No source is the pull request author's.

## Not verifiable

- Dani 1984, Theorem 4.3 (Ergodic Theory Dynam. Systems 4), for the clause "which rests on compact return": publisher's site only, not fetched; Kleinbock–Shah–Starkov, the sentence before Corollary 3.1.4, attributes the deduction to Dani.
- Margulis–Tomanov, Theorem 1, p.347, for discrete Γ, and Garland–Raghunathan 1970, Theorems 0.6–0.7: paywalled; read only as Shah1994 and Morris2005 quote them (untouched text).

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged the file under `goals/fingerprint-changes/`; that file is the per-pull-request record the repository requires when a change alters what an existing section requires, not a change to another roadmap.

## Source issues

- **Misprint** in Shah1994 at proof of Theorem 1.22, printed p.16: the source says the contradiction is with part (2) of Proposition 1.21; it should be part (3), the uniqueness statement for η₀; affects nothing.

## For the human reviewers

- none
