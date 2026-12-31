# Review of QuadraticLieAlgebras (pull request #10633 at cfce6cd)
**Verdict:** accepted

**Summary.** Accepted for a human’s final approval: all three previous findings are repaired, with no new findings, small corrections or format notes. The exponential pullback statement has the required hypotheses and agrees with the computed examples; the duality statement now distinguishes injectivity from finite-dimensional invertibility. All automatic checks pass. One source erratum is recorded below; the roadmap already includes the exception and needs no change for it.

## Previous findings

- R01 — repaired: `expMetric_eq_pullback` in `TauCetiRoadmap/QuadraticLieAlgebras/Suggested.lean`, line 160, states the missing comparison using `mulInvariantExp`; the docstring no longer calls that map unavailable.
- R02 — repaired: README §§4.1–4.2 cite the existing left-translation, smoothness, invariance and exponential-series results; Scope and ownership, lines 368–372, identifies the positive-definite case and preserves the arbitrary-signature targets.
- R03 — repaired: README lines 88–91 identify invariant symmetric forms with symmetric module maps, use injectivity for nondegeneracy, and explicitly require finite dimension for the isomorphism assertion.
- C01 — repaired: README lines 220–223 credit Medina–Revoy §3.3 for the oscillator construction and isometry classes, and Medina’s article for the classification.
- N01 — repaired: README lines 122–123, 251–252 and 310 identify all four previously unnamed Lean statements.
- N02 — repaired: README lines 186 and 389 give `TauCeti.exists_leviComplement` with its namespace.
- N03 — repaired: README line 367 cites RepresentationTheory/LieGroups Layer 5A.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.2 symmetric module maps | `sl₂`, trace form; `H=diag(1,−1)`, `E=E₁₂`, `F=E₂₁` | `B([H,E],F)=2=−B(E,[H,F])`; transpose pairs both equal `1` | coadjoint sign and symmetry agree | R03 repaired |
| §0.2 nondegenerate iff injective | abelian `K²`, matrices `diag(1,0)` and `[[0,1],[1,0]]`, including characteristic two | first: radical and kernel `K e₂`; second: both `0`, determinant `−1≠0` | both directions distinguish degeneracy | R03 repaired |
| §0.2 finite-dimensional isomorphism qualification | countable direct sum of real lines, dot product; finite-dimensional hyperbolic plane | infinite: kernel `0`, image finite-support covectors, constant-one covector excluded; finite: matrix inverse equals matrix | infinite-dimensional counterexample no longer contradicts text | R03 repaired |
| §4.1 symmetry, nondegeneracy and signature | additive `ℝ²`, `B=diag(1,−1)` | translation derivative `Id`; transported Gram matrix `diag(1,−1)`, determinant `−1`, signature `(1,1)` | positivity unnecessary | R02 repaired |
| §4.1 right-invariance and inversion | `GL₂(ℝ)`, `B(U,V)=tr(UV)` | conjugation: `tr(gUVg⁻¹)=tr(UV)`; inversion: `tr((−gUg⁻¹)(−gVg⁻¹))=tr(UV)` | indefinite example satisfies both laws | R02 repaired |
| §4.2 `leftTrivialization` and cited series | `x=diag(1,0)`, `u=E₁₂`, `v=E₂₁` | `θₓu=(1−e⁻¹)u`; `θₓv=(e−1)v`; library series gives the same factors | left-trivialization sign agrees | citation repaired |
| §4.2 `expMetric` | zero algebra; abelian `ℝ²`, `B=diag(1,−1)`, `u=(2,3)`, `v=(5,7)` | zero: `0=0`; abelian: coefficient `2/2!=1`, both sides `10−21=−11` | no division-by-zero interpretation | definition moved |
| §4.2 `form_leftTrivialization` | `A=ad x`; coefficient convolution through degree six | `θ₋ₓθₓ` and cosh series coefficients both `(1,0,1/12,0,1/360,0,1/20160)` | evenness and normalization agree | theorem moved |
| §4.2 `expMetric_eq_pullback` | `GL₂(ℝ)`, trace form, `x=diag(1,0)`, `u=E₁₂`, `v=E₂₁` | pullback `(1−e⁻¹)(e−1)=e+e⁻¹−2`; series `2(cosh 1−1)`; both `1.086161269630487` | nonabelian comparison agrees, including disconnected group | R01 repaired |
| §2.2 exception retained; source erratum | one-dimensional abelian quadratic algebra | roadmap: `finrank=1`; nontrivial double extension: dimension `dim w+2 dim b≥2` | roadmap includes the necessary exception | none |

The adversarial rows for untouched statements stand as in the previous review of `13e07f0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | RepresentationTheory/LieGroups §7.1 | yes, main | yes: real Cartan involution and positive `−κ(X,θY)` | citation unchanged; source attribution repaired |
| 3.1 | NilpotentLieHeightsAndFiltrations §5.3 | yes, main | yes: free nilpotent quotient and universal property | lower-central-series indexing agrees |
| 4.1 | RepresentationTheory/LieGroups §§0.1, 0.2, 1.1–1.3 | yes, main | yes: tangent Lie algebra, exponential, `Ad`, `ad`, and their comparison | five section ids resolved |
| 4.2 | RepresentationTheory/LieGroups §§1.4, 3.3, 4.2, 5.3 | yes, main | yes: left differential, BCH germ, integration, global nilpotent coordinates | `exp(−s ad x)` sign agrees |
| 4.3 | SemiRiemannianFoundations §§2.4, 2.5, 3.2 | yes, main | yes: nondegenerate Levi-Civita theory, curvature and geodesics | finite-dimensional hypotheses cover the use |
| 4.3 | RepresentationTheory/LieGroups §0.3 | yes, main | yes: one-parameter subgroups | positive-definite ownership clarification preserves the use |
| Scope and ownership | RiemannianGeometry §1.3 | yes, main | yes: positive-definite invariant metrics, connection and curvature | explicitly consumes the pinned library |
| Scope and ownership | RepresentationTheory/LieGroups Layer 5A and §7.4 | yes, main | yes: compact averaging and compact semisimple metric geometry | corrected Layer 5A locator |

- Source texts reopened: Medina–Revoy §0.2, Proposition 1.2 and its remark, Corollaire 1.4, Théorème I, §2.2 and §3.3; Ovando §4, pp. 23–24. The unchanged nilpotent correspondence locators retain the previous certification.
- Pinned declarations opened: `TauCeti.exists_leviComplement` (TauCeti/Algebra/Lie/LeviDecomposition/Solvable.lean:143); `mulInvariantExp` (TauCeti/Geometry/Lie/Exponential/Basic.lean:55); `LeftInvariantDerivation.mfderiv_lieExp_apply` (TauCeti/Geometry/Lie/Exponential/Derivative/Formula.lean:437); intertwining (TauCeti/Algebra/Lie/InvariantForm/Basic.lean:236).
- Pinned metric declarations opened: left translation, smoothness and positive-definite right-invariance (TauCeti/Geometry/Manifold/Riemannian/LieGroup/LeftInvariant.lean:114, 131, 277); `ad`/`Ad` equivalence (TauCeti/Geometry/Lie/Adjoint/InvariantForm.lean:493); connection, curvature and Ricci (TauCeti/Geometry/Manifold/Riemannian/LieGroup/BiInvariant.lean:155, 241; TauCeti/Geometry/Manifold/Riemannian/LieGroup/Ricci.lean:117); exponential series (TauCeti/Analysis/Normed/Algebra/OneSubExpNegDivSelf/Basic.lean:59–124).
- Elaborated all 14 declaration signatures with `#check @name`: no required binder lost; the new theorem retains finite dimension, completeness, boundarylessness and Hausdorffness. Neither `rfl` nor `simp` closes any of the seven theorems.
- Automatic checks at this head all passed, including the targeted build and supplier-gap check; direct `lake env lean` elaboration passed with exactly seven `sorry` warnings. No failed check was set aside.
- Independently rerun dependency output: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`; section output: `sections: 0 finding(s) against 99c259ac2e34 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Pull request title and description agree with the head; no removed headings or targets, no newly added supplier roadmap, no changes outside this folder; `math.RA` and `core = true` are present; no fingerprint transition requires classification.
- Filed text: none found.

Overlap check: read SemiRiemannianFoundations, RealSemisimpleLieGroups, RepresentationTheory/LieGroups and RiemannianGeometry on main, plus the relevant scopes at #6810, #8513 and #6774; shared metric foundations belong to SemiRiemannianFoundations, group exponentials to LieGroups, and positive-definite invariant metrics to RiemannianGeometry and Tau Ceti. The repaired scope cites those owners. Searches of main and open roadmaps found no competing owner of the added quadratic exponential-metric comparison.

Source independence: changed passages only; five substantive changed passages compared with two literature sources (MedinaRevoy85 and Ovando) and the cited pinned-library texts, with no borrowed prose found. MedinaRevoy85 has the largest share, appearing in 8 of the 14 numbered sections’ source lines. No layer was added, removed or reordered; the previous independent-arrangement check stands. Helgason’s text remains unverified.

Research link: Layer 2 is the structure theorem of Medina and Revoy (1985), as restated by Figueroa-O'Farrill and Stanciu (1996); Layer 3 is the equivalence of Benito, de-la-Concepción and Laliena (2017); Layer 4 follows the survey of Ovando (2016), §4. Rests on the sources read.

Scope: mainstream mathematics — Medina–Revoy, Ann. Sci. École Norm. Sup. (4) 18 (1985), read on Numdam; Benito–de-la-Concepción–Laliena, Linear Algebra Appl. 519 (2017), refereed, co-authored by the pull request's author as the description states; Figueroa-O'Farrill–Stanciu, J. Math. Phys. 37 (1996); the last two read on arXiv.

## Filed text

Filed text: none found.

## Not verifiable

- Medina, *Groupes de Lie munis de métriques bi-invariantes*: the previous review found no file on the journal page; the newly explicit attribution follows Medina–Revoy §3.3, p. 558, reference [3]; Medina’s original proof was not reopened.
- O’Neill, Chapter 11, and Helgason, Chapter II, Theorem 1.7: the previous review found no legal open copy; this review uses Ovando §4 and the pinned exponential-differential theorem for the changed geometry passages.
- Benito–de-la-Concepción–Laliena: journal numbering remains unverified; the previous review checked arXiv v2, and this update changes only the names linking §3.1 to Lean.

## Source issues

- **Error** in MedinaRevoy85 at Théorème I, printed p. 554: the source says every nonsimple indecomposable quadratic algebra is a double extension; it should be restricted to dimension greater than one, since a nontrivial double extension has dimension at least two; affects nothing.

## For the human reviewers

- none
