# PKG-FunctionFieldLeadingTermsPartIV — report

The accepted design (with its accepting review's one small correction, C01) is written out as
`packages/FunctionFieldLeadingTermsPartIV/README.md`, `Suggested.lean`, `metadata.toml` and `sources.toml`; the
two planned supplier statements are written as units under `additions/` with `additions.json`.

## Headline theorems

| headline | README | Lean |
|---|---|---|
| The incomplete Euler product of an abelian scheme over a window converges to its L-fraction near `0` | 2.3 (c), (d) | not statable: the Frobenius polynomial of the fibre of an abelian scheme at a point with values in a finite field (geometric Frobenius on its Tate module), hence trace sums and L-fractions, is not at the pins |
| A germ continues as a rational function of `q^(1−s)` (contractions by `e`) | 2.5 (b), general form 2.5 (d) | stated: `continuation_of_germ` |
| Every continuation has leading term `a·(log p)^r` | 2.5 (c), general form 2.5 (d) | stated: `leading_of_germ` |
| Positivity of a lead with bounded ghost components after a positive factor is removed | 2.4 (e) (with 2.4 (d)) | stated: `lead_pos_of_bounded_ghost_add` |
| Two main terms of the point counts of a smooth projective geometrically connected variety over a finite field | 3.8 (c) | stated: `two_main_terms` |
| The sign of the leading coefficient over the torus | 3.9 (b), (c) | not statable: needs `IsL` (as above); its first clause also needs the resolution statement (R₀) |
| The formula from one finite primary part of `Ш`, the internal statement | 4.10, 4.11, 5.15 | not statable: Néron models with `c_v` and Lie bundles, local polynomials (inertia invariants of `ℓ`-adic Tate modules at completions), Néron–Tate heights and regulators, duals are not at the pins |
| The comparison with the statement of DivisorClassesOnSurfacesOverFiniteFields | 5.12 | not statable: besides the above, the statement file's packages, restriction and volume data, and Godement cohomology on the small étale site |

The definitions in `Suggested.lean` are those the stated theorems need: `ghost`, `IsLead` (on pairs of
polynomials over a field), `shiftValue`, `lValue`, `Continuation`, `Leading`, `Germ`, `pointCount`. Not stated
there, as lemmas or algebra on free variables (they stay README targets and Checks): 2.3 (a) (crude point
count), 2.5 (a) (rotation identity), 3.6 (a) (product estimate on a multiset of complex numbers), 1.1 (c)
API. The design's Conventions bullet listed these for the Lean file; the bullet now says what the file
states.

## What the README could not support

Nothing of the design was dropped: every target, Check and worked example stays. The notions the design took
from TransferToTheTorus could not be cited there (no design, no place in the merge order) and are now stated or
cited as below. Duplication removals: none (sweep below).

## Corrections and changes against the design

- **C01 (accepting review), applied.** 5.12 (h): the Zariski identification is now "the inverse of
  `TauCeti.Topology.rightDerivedΓIsoGodement` (derived global sections → Godement cohomology), after
  forgetting the module structure, followed by `TauCeti.Topology.moduleCohomologyForgetComparison`
  (underlying group of derived global sections → `Sheaf.H`)"; both have the derived global sections as source
  (checked at the pin: `TauCeti/Topology/Sheaves/Cohomology/Godement/Basic.lean:48`,
  `TauCeti/Topology/Sheaves/Cohomology/Forget.lean:176`, the latter defined as the whiskered former followed
  by the forgetful comparisons). The same composite is written in SchemeAndStackFoundations §2.27.
- **TransferToTheTorus cannot supply.** It has a board triage only (no design, no line in
  `merge-order/ORDER.txt`, no content pull request). Its notions are taken as follows:
  - fractions, series, ghost components, values, leads (its §1.2 in the design) → FunctionFieldLeadingTerms
    §§1.1 (a) and 1.3 (a), where the package of FunctionFieldLeadingTerms (board pull request, earlier in the
    merge order) already moved them;
  - trace sums and `IsL` (its §1.3) → FunctionFieldLeadingTerms §1.26 (moved there by that package);
  - families over a window (its §1.1) → FunctionFieldLeadingTerms §1.27 (moved there by that package);
  - `lead(f, d)` and `KT(f)` (its §1.4) → **moved down here as 4.16**;
  - the torus class and the transfer class (its §1.5) → **moved down here as 4.17**.
  4.16 and 4.17 restate OAI26lib `LFunctions/KT.lean` (`Family.leading`, `Family.KT`, `GmKT`, `SpreadKT`,
  OAI26lib KT.lean extraction lines 25–49, file lines 21–45, read for this package) and the filed TransferToTheTorus
  §1(d), (e). They stand before 4.10 in the text; the Conventions say so. 5.14 names TransferToTheTorus only
  as provenance (VolumeTransfer), without a section id.
- **Board-only suppliers.** AbelianDualityAndLifting, NeronModelsAndHeightsPartII and FunctionFieldLeadingTerms
  are accepted board designs or packages, earlier in the merge order, not yet in content pull requests. On
  `*Needs:*` lines they are cited in parentheses after the roadmap's name (`NeronModelsAndHeightsPartII (its
  sections §§1.1 and 1.6)`), the form the accepted package of FunctionFieldLeadingTerms uses (its review's
  small correction C01 asks for the signed form at the port); a Conventions bullet "Citations" says so, and the
  Dependencies paragraphs and supplier contracts use the signed form.
- **Additions.** Addition 1 → DeligneWeightsAndPurity §4.8; Addition 2 → SchemeAndStackFoundations §2.27
  (below). On `*Needs:*` lines they are cited through their layers (`DeligneWeightsAndPurity Layer DWP.4 (its
  section §4.8, …)`, `SchemeAndStackFoundations Layer 2 (… its section §2.27, …)`), in prose and Dependencies by
  id. The "A section this roadmap adds" paragraphs of the supplier contracts are replaced by ordinary entries.
- **Supplier contracts trimmed.** InverseGaloisAndArithmeticFundamentalGroups §IG.0.T3 and
  EtaleCohomologyFoundations §§F.2.2, F.5, F.6, F.10.1, F.10.2b were used only by the route of Addition 1; they
  are now the needs of DeligneWeightsAndPurity §4.8, named in Scope and ownership, and no longer contracts of
  this roadmap.
- **Summary.** "through TransferToTheTorus" replaced by "through the transfer class"; the suppliers sentence
  names FunctionFieldLeadingTerms for fractions, L-fractions and families; one paragraph states the
  two-main-terms theorem (3.8 (c)), the other deep result the Lean file states.
- **Lean names in the README.** 1.1 (a)–(c), 2.4 (e), 2.5, 2.5 (d), 3.8 (c) and the Conventions name the
  declarations of `Suggested.lean`; no other backticked name of this roadmap's own occurs.

## Supplier additions

| slug | supplier, layer | id | statement | check |
|---|---|---|---|---|
| `arith-normalised-weil` | DeligneWeightsAndPurity, Layer DWP.4 | 4.8 | for `X₀` smooth projective of pure dimension `d` over `𝔽_q`, `Ω ⊇ k` algebraically closed and `g` the base change of the identity along the arithmetic Frobenius of `Ω`: `Σ(−1)^i tr(g^* | Hⁱ) = #X₀(k)/q^d`, eigenvalues on `Hⁱ` of absolute value `q^(−i/2)` | last unit of DWP.4 on main is `### 4.7.`; no `4.8` occurs in the README; heading form `### 4.8.` with `#### Checks` as 4.5–4.7; inserted before `### Examples` |
| `godement-sheafh-naturality` | SchemeAndStackFoundations, Layer 2 | 2.27 | on the Zariski and small étale sites, the comparison `γ_n` of Godement cohomology with `Sheaf.H` is a natural isomorphism of `δ`-functors and commutes with pullback along morphisms of schemes | last unit of Layer 2 on main is `### 2.26`; `2.27` occurs nowhere on main (the hits `42.25`–`42.37` are Stacks numbers inside longer ids); inserted before `### Examples` |

- Neither unit has a `.lean` file. DeligneWeightsAndPurity's `Suggested.lean` carries headline signatures
  only (its DWP.4 part is `degreeFactorExtraction`), and the statement needs `ℓ`-adic cohomology with
  Frobenius, not at the pins. SchemeAndStackFoundations' `Suggested.lean` has no signature for §2.5's Godement
  comparison; §2.27 needs the Godement complex on the small étale site and the pullback of Godement complexes,
  not at the pins (the pin has Tau Ceti's `CategoryTheory.Sheaf.H.pullback` and `pullback_δ`, which §2.27 cites,
  but no Godement resolution on a site with points).
- Duplication check (step 1): DeligneWeightsAndPurity states purity for the geometric Frobenius (§4.3) and the
  arithmetic Frobenius on Tate modules (§1.4) only; EtaleCohomologyFoundations §§F.10.1–F.10.2b compare the
  Frobenius actions but state no alternating trace in this normalisation; WeilConjectures, Mathlib and Tau Ceti
  have no `ℓ`-adic cohomology of varieties with Frobenius. For §2.27: SchemeAndStackFoundations §2.5 (main)
  plans `sheafH_iso_godement` on topological spaces with `_exact` and `_restrict`, not connecting maps or
  pullback along continuous maps; the RankGapsOnThickCrosses addition to Layer 2 (§2.28 at pull request head
  2895bfd) states the étale Godement complex, its acyclicity, the `δ`-functor isomorphism and the strict
  functoriality of Godement complexes, but not that the comparison commutes with pullback; Tau Ceti has the
  topological comparison natural in the sheaf only (no `Godement` declaration mentions pullback, comap or
  continuous maps). §2.27 recalls the construction in one sentence so that it stands on main, where the
  RankGapsOnThickCrosses section is not yet; its new content is the connecting maps on the Zariski site and
  pullback on both sites.
- **Two adders of one id.** Three open pull requests that change SchemeAndStackFoundations also add a
  `### 2.27` (RankGapsOnThickCrosses at 2895bfd, "Étale direct images along integral morphisms";
  TwistedBundlesAndHermitianPencilsPartV at ee58df5, "Generation along thickenings";
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII at f01f9a3, "Cohomology of henselian local rings with
  arbitrary coefficients"): the second to merge renumbers its addition and its citations. No open head of
  DeligneWeightsAndPurity (#6810, #9167) has a `4.8`. The 17 open heads that change SchemeAndStackFoundations
  and the 2 that change DeligneWeightsAndPurity were read with `roadmaps show`.
- The worker's own checks on the package: `additions.package_problems` → `[]`; the units applied to the
  suppliers on main by `additions.apply_package` land at the end of Layer DWP.4 (before its `### Examples`) and
  of Layer 2 (before its `### Examples`); section checks of the applied supplier READMEs below.

The plan's `gaps` entries are unchanged: both are realised as these units (no entry was stated already).

## Notions moved down from later roadmaps

- `lead(f, d)` and `KT(f)` (TransferToTheTorus §1(d) as filed; its planned §1.4): now 4.16 here.
- The torus class and the transfer class (TransferToTheTorus §1(e) as filed; its planned §1.5): now 4.17 here.

TransferToTheTorus is in no list of the merge order and has no design, so it cannot be a supplier; its
fractions, trace sums and families were already moved into FunctionFieldLeadingTerms (§§1.1, 1.3, 1.26, 1.27)
by that roadmap's package, which this roadmap cites. FunctionFieldLeadingTermsPartIII's design (board pull
request head d102848) also cites TransferToTheTorus §§1.1–1.5 for families, `KT(f)` and the torus class; when
it is packaged it can cite 4.16 and 4.17 here (FunctionFieldLeadingTermsPartIII is not in the merge order;
this roadmap is).

## Duplication sweep (by object)

Nothing was deleted. Checked:

- 1.1 (a), (b) are DivisorClassesOnSurfacesOverFiniteFields §10.4's value at the shift and continuations,
  carried as recalls (the filed text states them); 1.1 (k) is AbelianDualityAndLifting §1.1 (a2), cited as its
  proof. The Lean file restates `shiftValue`, `lValue` and `Continuation` because a roadmap's Lean file imports
  no other roadmap's; the README says so.
- The Lean `ghost` and `IsLead` restate, on pairs of polynomials, FunctionFieldLeadingTerms §§1.1 (a), 1.3 (a)
  (whose Lean file has `Fraction` and `Fraction.IsLead` on a structure); the fully qualified names differ
  (`TauCetiRoadmap.FunctionFieldLeadingTermsPartIV.*`).
- 2.3 (a): SieveMethodsAndPrimePatterns §5.4 (uniform point counts of affine varieties presented by bounded
  equations, `SieveLangWeil.lang_weil_uniform`) gives the first clause for each chart and is named there as an
  alternative route; the scheme form with a constant depending on `Y`, and the second clause, are not stated
  there. Mathlib has neither.
- 2.4, 2.5: Mathlib has `Polynomial.contract` but no rotation identity, no ghost components of rational
  functions and no continuation of Euler products; `roadmaps grep` (main and open heads) finds "ghost" only in
  unrelated senses, "KT(f)", "lead(f, d)", "leading-term statement", "transfer class" nowhere outside this
  family's board files (results below).
- 3.6–3.9: DeligneWeightsAndPurity §§1.4–1.5 (Weil estimate, abelian point counts), §4.3 (purity), §1.10
  (zeta functions) are cited; SchemeAndStackFoundations §5.11 (`weil_bound`, curves only) does not state the
  two-main-terms estimate; Mathlib and Tau Ceti have no point counts of varieties over finite fields beyond
  definitions.
- 4.16/4.17: stated nowhere on main, at the open heads or at the pins; OAI26lib is the source.
- 5.12: the statement-file side is DivisorClassesOnSurfacesOverFiniteFields §§10.1–10.8, cited; the Godement
  comparisons are Tau Ceti's (topological) and SchemeAndStackFoundations' (Layer 2), cited.

## Ownership against open work

The 162 open roadmap pull requests listed for this job, the board packages of the family, main and the pins
were searched by object (`roadmaps grep -i --fixed --readme-only`, one phrase per call: `KT(f)`, `transfer
class`, `arithmetic normalisation`, `arithmetic Frobenius`, `Godement comparison`, `godement_comparison`,
`leading-term statement`, `lead(f, d)`; results summarised below). The closest roadmaps (overlaps report:
NeronModelsAndHeights, AbelianDualityOnToriPartII, DivisorClassesOnSurfacesOverFiniteFields and its Parts II–III,
TwistedBundlesAndHermitianPencils) own models and volumes, native BSD and packages, Picard varieties, bases and
`Ш`, and surface constructions; none owns the analytic targets, the sign, the transfer vocabulary of 4.16–4.17
or the comparison of 5.12. No declaration of `Suggested.lean` has the fully qualified name of a declaration of
another roadmap.
The searches found: `KT(f)`, `lead(f, d)`, `Godement comparison`, `godement_comparison`: no match on main or
at any open head; `transfer class`: EndoscopicTransferAndUnitaryTraceComparison and VectorBundlesAndIsocrystals
only (endoscopic transfer, perfect traces; unrelated); `leading-term statement`: SelmerIwasawaCohomology only
(Iwasawa main conjectures; unrelated); `arithmetic normalisation` and `arithmetic Frobenius`: Galois-theoretic
uses (Artin maps, Frobenius elements, Tate twists of `μ_(ℓⁿ)`), and in EtaleCohomologyFoundations the
Frobenius comparisons §§F.10.1–F.10.2b that DeligneWeightsAndPurity §4.8 cites; none states the alternating
trace of pullback by the arithmetic-Frobenius base change.

## Adversarial pass

Every value below was computed for this package (the design's rows were recomputed for the statements this
package changed or added, and for the Lean statements).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 (c) `Leading`, Lean `Leading` | `L(s) = s − 1`, `r = 1, 0` | `(s−1)/(s−1) = 1 → 1`; at `r = 0` the limit is `0`, excluded by `a ≠ 0` | holds; uniqueness of `(r, a)` | none |
| 1.1 (f) factor `log p` | `deg B = 2`, `h(x, y) = 2` | `r = 2 log p`; weighting by `log q = 2 log p` gives `4 log p` | `log p` pinned | none |
| 1.1 Check, constant curve | `p = 2`, `a = 1` | `N₀ = 2`; `den(1) = (1 − 1 + 2)(1 − 1/2 + 1/2) = 2`, `L(1) = 1/2 = p/N₀²` | holds | none |
| 2.3 (a) | `𝔸¹`, `𝔾_m ⊂ 𝔸¹` over `𝔽_p` | `#𝔸¹(𝔽_(p^n)) = p^n ≤ 1·p^n`; `C·p` fails at `n = 2`; difference `1 ≤ (#k)^0` | holds | none |
| 2.3 (b) | `T² + T + 1` over `𝔽₂` | `2` points over `𝔽₄`, `0` over `𝔽₂`, `𝔽₈` (`2 ∤ 3`) | holds | none |
| 2.3 (c) multiplicity | `y² + y = x³` over `𝔽₂`, place of degree `2`, `z = 1/2` | `#E = 3`, `a = 0`, `α² = −2`, `ρ = −1/2` twice; `(1 + 1/8)^(−2) = 64/81` vs `(9/8)^(−1) = 8/9` | multiplicity needed | none |
| 2.3 Check, torus curve | `E × 𝕋_p` | `Z(𝕋_p, t) = (1 − t)/(1 − pt)`; at `t = z/α, z/β`: numerator `1 − (a/p)z + z²/p`, denominator `(1 − βz)(1 − αz) = 1 − az + pz²` | equals `L` | none |
| 2.4 (a) | `F = (1, 1 − X)` | `gh_n = 1`; `Σ z^n/n = −log(1 − z)`; `(1 − z)·(1 − z)⁻¹ = 1` | holds | none |
| 2.4 (b), (d) | `F = (1 − 2X, 1)` | `gh_n = −2^n` unbounded; `F(0.9) = −0.8`; lead `(0, −1)` | boundedness needed | none |
| 2.4 (e), Lean `lead_pos_of_bounded_ghost_add` | `F = (1 − 2X, 1)`, `G = (1, 1 − 2X)`; `F = (1 − X, 1)`, `G = 1`, `C = 1`; torus `L` with `G = (1 − aX + pX², 1)` | sum `0` but `G(1) = −1`, lead `−1`; sum `−1`, lead `(1, 1)`, `a = 1 > 0`; `gh_n(L) + gh_n(G) = −a_n/p^n`, `|·| ≤ 2`, lead `1/p > 0` | `G(1) > 0` needed; holds | none |
| 2.5 (a) | `d = 2`, `Q = 1 + X + X²` | `Q(z) + Q(−z) = 2 + 2z² = 2·(1 + z²)`, `contract_2 Q = 1 + X` | holds | none |
| 2.5 (b), Lean `continuation_of_germ` | `e = 2`, `F = (1, 1 − X²)`; `V = ∅` | contracted `(1, 1 − X)`: `1/(1 − z²) = F(z)`, uncontracted `1/(1 − z⁴)`; empty product `1` forces `num = den`, `N = D`, `L ≡ 1 ≠ 0` | contraction needed; degenerate case holds | none |
| 2.5 (c), Lean `leading_of_germ` | `e = 2`, `F = (1 − X², 1)`; `V = ∅`, `r = 0` | lead `(1, 2)`; `L′ = 1 − q^(1−s)`, `L′/(s − 1) → log q = 2 log p = 2·(log p)¹`; `a·(log q)^r` would give `4 log p`; empty case `Leading(1, 0, 1)` | holds; `log p` pinned | none |
| 2.5 Lean shift | `q_v = p^(deg v)` | `exp((1 − s)·log p^(deg v)) = exp((1 − s)·log p)^(deg v) = z(s)^(deg v)` (`log` of a positive real) | `Germ` and `Continuation` products agree on a half-plane | none |
| 3.6 (a) | elliptic curve; `d = 0`; `{1/2, 1/2}` | `#E/q − (1 − a/q) = 1/q ≤ 9/q`; `0 ≤ 1/#k`; `1/4 ≤ 9/4` | holds; trace `a/q` pinned | none |
| 3.7 (a) | elliptic curve over `𝔽_p` | eigenvalues of `f^*` on `H¹`: `1/α, 1/β`; `p^n(α^(−n) + β^(−n)) = α^n + β^n` (`p/α = β`); `gh_n(L) = −(α^n + β^n)`; `L(1) = #E(𝔽_p)` | holds | none |
| 3.8 (c), Lean `two_main_terms` | `ℙ¹ × ℙ¹` (`d = 1`); a curve (`d = 0`); `ℙ¹`; `ℙ¹ ⊔ ℙ¹` | `(q^n + 1)²/q^n − q^n = 2 + q^(−n) ≤ 3`; `q^n + 1 − Σα_i^n − (q^n − Σα_i^n) = 1`; `#ℙ¹ − q^n = 1`; disconnected: `2(q^n + 1) − q^n` unbounded | holds; geometric connectedness needed (negative control) | none |
| 3.8 (b) route | identity `N/q^d − (q + gh_n) = q·Σ_(j≥2) s_j` | `Σ_(i≤2d+2) s_i = N/q^(d+1)`, `s_0 = 1`, `q·s_1 = −q·t_1 = gh_n`; `q·|t_i| ≤ dim Hⁱ·q^(1−i/2) ≤ dim Hⁱ` for `i ≥ 2` | holds | none |
| DeligneWeightsAndPurity §4.8 | `ℙ¹_k`; elliptic curve over `𝔽_p` | `1 + 1/q = #ℙ¹(k)/q` (geometric: `1 + q`); `1 − (1/α + 1/β) + 1/p = (p + 1 − a)/p` | holds; normalisation pinned | none |
| 3.9 (b) | `E × 𝕋_p ⊂ E × ℙ¹` | `gh_n(L) + gh_n(F) = (p^n − 1)a_n/p^n − a_n = −a_n/p^n`, `|·| ≤ 2p^(n/2)/p^n ≤ 2`; `gh_n(L)` alone up to `2p^(n/2)` | factor removal needed | none |
| 4.10 (e), (f) | `E × 𝕋_p`, ends `0`, `∞` | `P_v(1) = 1 − a/p + 1/p = N₀/p`, `u = (N₀/p)²`, `a/u = (1/p)·p²/N₀² = p/N₀²` = formula | holds | none |
| 4.16 (a), (b) | zero family; `E × 𝕋_p`; positive rank | `lead(f, 1) = 1`, `L = 1` lead `(0, 1)`; `volume = p·(N₀/p)² = N₀²/p`, `lead(f, 1) = N₀²/(p·N₀²) = 1/p` = lead of the torus fraction; with orders in place of torsion orders, `Nat.card = 0` and the quotient `0`, the lead of no fraction | holds; torsion orders pinned | added (new section) |
| 4.17 (a), (b) | zero triple; `E ⊗ 𝔽_p(T)` with `E × ℙ¹` | generic data of the zero family and of `E × 𝕋_p`, both with `KT` | consistent | added (new section) |
| 5.12 (c) degree `0` | `Spec 𝔽_p`, `F = ℤ`, all geometric points | equaliser of the two cofaces is `Γ(X, F) = ℤ`; `Γ(X, G(F))` is a product of copies of `ℤ` | first term alone wrong | none |
| 5.12 (h) direction (C01) | one-point space, `𝔽₂` | `rightDerivedΓIsoGodement`: `R⁰Γ → H⁰(Γ G^•)`; `moduleCohomologyForgetComparison`: `R⁰Γ → Sheaf.H 0`; composite of the inverse of the first with the second is the identity of the two-element group; positive degrees `0` | direction fixed | C01 applied |
| SchemeAndStackFoundations §2.27 | identity; open immersion; point sets missing images | projection = identity, pullback = identity; restriction of `G^•(F)` to `U`; no factor at `f ∘ id_Ω` | hypothesis on point sets needed | added (unit) |
| 5.12 Degrees | `ℙ¹` over `𝔽₄`, `O(1)` | absolute degree `2`, degree `2 log 2 = log 4`; with `log q`: `2 log 4` | `log p` pinned | none |
| 5.15 `c_v` | nonsplit `I₅` | Frobenius acts on `ℤ/5` by `x ↦ −x`: fixed points `{0}` so `c_v = 1`; orbits `{0}, {1, 4}, {2, 3}`: `3` components over `k_v` | `c_v ≠ 3` | none |

Context: every declaration of `Suggested.lean` carries its binders in its own signature (no `variable`); the
`#check @name` of all twelve declarations was elaborated in one scratch file and compared with the README:
`ghost`, `IsLead` (field `K`), `shiftValue`, `lValue`, `Continuation` (any index type `V`, `q` and `q_v` as
parameters), `Leading`, `Germ`, `lead_pos_of_bounded_ghost_add` (four constant-term hypotheses, `C : ℚ`,
`0 ≤ C`), `continuation_of_germ` and `leading_of_germ` (`[Countable V]`, `1 < p`, `0 < e`, `0 < deg v ∧ e ∣
deg v`, constant terms `1`, `r : ℕ` read as an integer in `IsLead`), `pointCount`, `two_main_terms`
(`[Finite k]`, `IsProjective`, `SmoothOfRelativeDimension (d + 1)`, `GeometricallyConnected`, a section
`x ≫ π = 𝟙`, every finite field `K` with `[Algebra k K]`). Nothing changed after the comparison.
Padding probe: each `sorry` replaced by `first | rfl | simp | (intros; simp_all) | infer_instance | decide`
leaves all four theorems unproved.

Generality: the README's 2.4 (e) is over `ℚ` with `C ≥ 0` (Lean `C : ℚ`, the same), 2.5 (d) over a countable
`V` (Lean `[Countable V]`), 3.8 (c) for every finite field and every extension of degree `n` (Lean: every finite
field extension `K`, whose degree is `n`; the count depends on `K` only up to `k`-isomorphism).
Unused hypotheses (small, as filed): `[Countable V]` and `0 < deg v` in 2.5 (d); `0 ≤ C` in 2.4 (e) (implied
by the bound at `n = 1`).

## Elaboration

`lake env lean packages/FunctionFieldLeadingTermsPartIV/Suggested.lean` from the content checkout at its
pins: exit 0; exactly four warnings, all `declaration uses 'sorry'` (lines 112, 126, 136, 159:
`lead_pos_of_bounded_ghost_add`, `continuation_of_germ`, `leading_of_germ`, `two_main_terms`); no other
message. First line `module`; seven `public import` lines (six Mathlib modules from `#min_imports`, one Tau
Ceti module, `TauCeti.AlgebraicGeometry.Morphisms.Projective`, whose object file exists at the pin); no
`set_option`, no sorry'd data, no `lemma`.

## Dependency check

```text
depcheck: 156 roadmaps, 1033 edges, 0 problem(s)
```

## Section check

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3); DivisorClassesOnSurfacesOverFiniteFields (#8015 at a9f7fc6); NeronModelsAndHeights (#9780 at 9bc9937); DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce)
sections: 0 finding(s) against 974480aa8d8b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The suppliers with the units applied (`additions.apply_package`, written to scratch, then `gate --sections`
with `--name` the supplier):

```text
DeligneWeightsAndPurity: sections: 0 finding(s) against 974480aa8d8b (CYCLE, UNRESOLVED and HELD block)
SchemeAndStackFoundations: sections: 0 finding(s) against 974480aa8d8b (CYCLE, UNRESOLVED and HELD block)
```

## Other checks

- Worker checks run locally with the worker's python: `additions.package_problems` `[]`;
  `lanes.package.gap_reference_problems` `[]`; `board.file_problems` `[]` for README.md, Suggested.lean,
  metadata.toml, sources.toml, additions.json and both units; `gates.readme_identifiers_missing` `[]`;
  `scan_latex`, `scan_tex_residue`, `scan_pr_numbers`, `scan_private_paths`, `scan_layer_ids`,
  `scan_target_ids`, `scan_long_fences`, `scan_process_residue`, and the Lean scans (`residue`, statement
  hygiene, sorry data, `set_option`, sorry examples, imports): all empty.
- `roadmaps resolve` on the README lists only the board-only suppliers (AbelianDualityAndLifting,
  NeronModelsAndHeightsPartII, FunctionFieldLeadingTerms), the provenance names of 5.14
  (AbelianDualityAndLiftingPartII, FunctionFieldLeadingTermsPartII and Part III, the CrystalsAndSyntomicWindows
  parts, AbelianDualityOnTori), all accepted board designs or triages, and DeligneWeightsAndPurity §4.8, the
  unit of this package; no Lean name is unresolved.
- `sources check sources.toml`: 0 problems.

## Sources

No new source. OAI26lib's `cited_for` gains 4.16 and 4.17 (LFunctions/KT.lean, already in its locator; the
file was read through the sources service for this package, without changing the manifest entry's
certification). OAI26TCD, MilneADT and KT03 (uncertified, cited by its locator) are unchanged. No
`needs-references.toml` is written. Classical facts the README uses (Weil's theorems, the trace formula,
Poincaré duality, the Lefschetz–Verdier formula, Noether normalisation) are cited to the supplier sections that
carry their classical sources.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1 (a)–(l), Objects taken, Known, Check | 1.1 (a)–(l), Conventions, 4.16 | reworded; (a), (b) cited: DivisorClassesOnSurfacesOverFiniteFields §10.4 (recalled); (k) cited: AbelianDualityAndLifting §1.1 (a2) for its proof. The objects taken from "TransferToTheTorus §1(a)–(d)" moved: TransferToTheTorus is in no list of the merge order, so the dependency and section checks refuse it as a supplier; fractions, `IsLead`, `IsL` and families are cited at FunctionFieldLeadingTerms §§1.1, 1.3, 1.26, 1.27 (where its package moved them), and `lead(f, d)`, `KT(f)` are stated in 4.16 |
| §2 | 1.2 | reworded (the comparison with MilneADT completed after the first review's C01; statement unchanged) |
| §3 (a)–(c) | 2.3 (a)–(c) | reworded; the filed need "TransferToTheTorus §1(c) (IsL)" moved: FunctionFieldLeadingTerms §1.26 |
| §4 (a)–(e) | 2.4 (a)–(e) | same |
| §5 Germ, (a)–(c) | 2.5 | same |
| §6 (a), (b) | 3.6 (a), (b) | same (an added Check corrected after F02) |
| §7 | 3.7 (a) | same |
| §8 (a), (b), Addition 1 | 3.8 (a), (b); DeligneWeightsAndPurity §4.8 | same; Addition 1 written at its filed home, the layer of DeligneWeightsAndPurity §4.3 (Layer DWP.4), as §4.8, with the filed statement and route reworded |
| §9 (a), (b) | 3.9 (a), (b) | reworded ("ResolutionInPositiveCharacteristic §3, §4(g)" are its §§8.1 and 9.4 (c)) |
| §10 | 4.10 | same; "the transfer class (TransferToTheTorus §1(e))" moved: 4.17 (b) |
| §11 | 4.11 | reworded ("DIV-III §3" is DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.3) |
| §12 (a)–(j), Addition 2 | 5.12 (a)–(j); SchemeAndStackFoundations §2.27 | reworded: the filed comparison of the formal library's `Ш` and Lie cohomology, restored after F01, kept; 5.12 (h) composite written in the direction of the pinned isomorphisms (C01); Addition 2 written at its filed home, the layer of SchemeAndStackFoundations §2.5 (Layer 2), as §2.27, with the filed statement and route |
| §13 | 5.13 | cited: DivisorClassesOnSurfacesOverFiniteFields §10.8 |
| §14 | 5.14 | reworded: the correspondences restored after F04 kept; "TransferToTheTorus §§2(f), 1(e)": SpreadKT and GmKT now name 4.17 (moved), VolumeTransfer names TransferToTheTorus without a section id |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- Sections 4.16 and 4.17, the notions moved down (statements of the filed TransferToTheTorus §1(d), (e), which
  the filed text takes as objects).
- The Lean file: the definitions `ghost`, `IsLead`, `shiftValue`, `lValue`, `Continuation`, `Leading`, `Germ`,
  `pointCount` and the four theorems; the README names them.
- The Summary paragraph on the two-main-terms theorem; the Conventions bullets "Citations" and "Families".
- In the units: the Checks of DeligneWeightsAndPurity §4.8 (elliptic curve) and of SchemeAndStackFoundations
  §2.27 (identity, open immersion, point sets); §2.27 recalls the Godement complex on both sites and the
  acyclicity of its terms in one sentence and its route, so that it stands on the supplier as it is on main
  (the filed addition relies on RankGapsOnThickCrosses' section for that construction, which is not yet on
  main), and names the pullback of Tau Ceti's `CategoryTheory.Sheaf.H.pullback` with `pullback_δ`.
- The general forms and Checks of the design (2.3 (d), 2.5 (d), 3.6 (c), 3.7 (b), 3.8 (c), (d), 3.9 (c),
  4.10 (j), 5.15), unchanged.

## Doubts about the filed text

1. **TransferToTheTorus as a supplier.** The filed text takes families, `KT(f)`, `lead(f, d)` and the two
   classes from TransferToTheTorus §1. That roadmap has no design and no place in the merge order, so the
   citation cannot stand; the notions moved down (4.16, 4.17; FunctionFieldLeadingTerms §§1.1, 1.3, 1.26,
   1.27). The statements are those of the filed TransferToTheTorus §1(d), (e) and of OAI26lib KT.lean.
2. **Addition 2 and the RankGapsOnThickCrosses section.** The filed addition says the étale Godement
   construction is not repeated; the unit recalls it in one sentence because the RankGapsOnThickCrosses
   section of SchemeAndStackFoundations Layer 2 is in an open pull request, not on main. If that pull request
   merges first, the recall could be shortened to a citation of its section (its id is contested between open
   heads).
3. Carried from the design report: Addition 2 is used by no statement made on the tree's own objects (it serves
   the formal library's passage from Godement cohomology, 5.12 (c), (h)); the status of 5.12 is T2 as filed.
