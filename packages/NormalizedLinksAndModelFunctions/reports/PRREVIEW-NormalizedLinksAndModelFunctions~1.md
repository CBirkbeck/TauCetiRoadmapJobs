# Review of NormalizedLinksAndModelFunctions (pull request #4796 at f2761f7)

**Verdict:** needs changes

**Summary.** Needs changes. No stated result, Check or route was found false: the sampled locators are at their numbers and the nine Lean statements say what the README says. The three findings are about fidelity and citations. The filed Layer 5 (e) homotopy-type theorems, which the filing lists among what the roadmap gives the library, and de Felipe's Proposition 5.1 are sent to a Part II that no roadmap states (P1). The filed statements in Thuillier's and Fantini's analytic language survive only as topological statements about schemes (P2). Two supplier citations of AdicCoefficientsAndComparisonsPartII use ids that roadmap does not define (P2). There are two small corrections and no format notes. A human decides whether the board's earlier move of the homotopy-type results to a Part II stands.

## R01 (P1) — The filed homotopy-type theorems (filed Layer 5 (e)) and de Felipe's Proposition 5.1 (filed Layer 2 (h)) are not carried; the README hands them to a Part II that no roadmap states.

The filing of board issue 26497 states, in Layer 5 (e), Thuillier's contraction `H` of `(X°)^ℶ` onto a skeleton with `𝔖 ∩ T(X, D) ≅ |Δ(D)| × (0, ∞)` (Th Théorème 3.26, Corollaire 3.27, Proposition 4.7), the homotopy equivalences of `T(X, D)` and of `NL(X, D)` with `|Δ(D)|` (Fa Remark (3.18)), and Th Théorèmes 4.8 and 4.10. Its "Why it matters" lists the retraction onto `(0, ∞) × |Δ|` among the results the roadmap gives the library. Once these are dropped, nobody owns them. ToroidalEmbeddings on main (Scope and ownership, line 1593) leaves Thuillier's retraction to the skeleton roadmaps that this roadmap names among its consumers. This roadmap's consumer bullet promises those roadmaps only Layers 1–2 and 5.2–5.3. A consumer that needs the homotopy type of a link finds nothing to cite.

"Outside this roadmap" (lines 1406–1411) sends "the contraction of Th Théorème 3.26 and Corollaire 3.27", Proposition 4.7, Théorèmes 4.8, 4.10, Fa Remark (3.18) and "de Felipe Proposition 5.1" to "NormalizedLinksAndModelFunctionsPartII, which no roadmap states". No section of Layers 1–5 states a homotopy or a deformation retraction: 5.3 and 5.6 give only the retractions `ρ`. Filed Layer 2 (h) also states dF Proposition 5.1: at a normal point of a surface, the largest Hausdorff quotient of `RZ(X, x)` maps homeomorphically onto `NL(X, x)`. It holds as printed (dF §5: a continuous bijection from a compact space onto a Hausdorff one). The board's triage moved 5 (e) because its proof goes through Thuillier's toric skeleta (Th §§2–3), which the filing's "Not in scope" defers for general toroidal embeddings. The design moved Proposition 5.1 because it rests on the surface theory. But the filing asks for exactly the strict-normal-crossings case here, and no repair corrected these statements after a finding.

The smallest change has three parts:

- Add a section 5.8 that states filed Layer 5 (e) as filed: `k` perfect, `X` of finite type, `D` with strict normal crossings in the sense of Th Définition 4.1, `X` regular near `Supp D`, with the six locators above. Its Needs are 5.1–5.3, 2.2 and the toric charts its proof uses (the strict case of Th §3, or ToroidalEmbeddings where it states them).
- Add a bullet to 2.6 for dF Proposition 5.1.
- Name both in `Suggested.lean`'s docstring as not statable (or state them), and take them out of the Part II bullet.

## R02 (P2) — The filed statements in Thuillier's and Fantini's analytic language are carried only as statements about topological spaces attached to schemes.

A reader who needs one of the filed statements finds a weaker statement or none, for example that `T(X′, f⁻¹Z) → T(X, Z)` is an isomorphism of `k`-analytic spaces, or that the normalized space `T_𝔜` of a special formal scheme that is not a completion of a scheme is compact. The route of 1.2 (line 156) says so: "The analytic structure is stated in prose only; it plays no role in the statements of this roadmap." The phrase "special formal" does not occur in the README. Filed item against what the README states:

- Layer 1 (b): `X^ℶ` is a `k`-analytic space and the support map is a morphism of locally ringed spaces. 1.2 states only that `X^ℶ` is the underlying set of Thuillier's space, with the same topology.
- Layer 1 (d): `f^ℶ` is a morphism of `k`-analytic spaces, and `Y^ℶ → X^ℶ` is a closed immersion for closed `Y`. 1.4 states only continuity and a homeomorphism onto `s⁻¹(Y)`.
- Layer 2 (a), (b): `T(X, Z)` is a `k`-analytic space determined by the completion `𝔛` and functorial for adic morphisms, and `f^ℶ` restricts to an isomorphism of `k`-analytic spaces. 2.1 and 2.2 state homeomorphisms; the identification with `𝔛_η` appears only in the route of 2.1.
- Layer 1 (e) and Layer 2 (d), for every special formal `k`-scheme `𝔜` (Fa 2.5):
  - the free action on `𝔜*`, equivariant for adic morphisms (Fa 3.3–3.5, 3.11);
  - `T_𝔜` Hausdorff and compact (Fa 3.11, 5.7);
  - the centre map to the reduction of `𝔜` anticontinuous, and onto when `𝒪_𝔜 → c_*𝒪_{𝔜*}` is injective (Fa 2.28, 3.15, 4.21).

  The README treats schemes, and the spectrum of a Noetherian adic ring in the route of 2.1.
- Layer 2 (g): for a special formal `k[[t]]`-scheme, the Berkovich space over `k((t))` with `|t| = r` is isomorphic as a `k((t))`-analytic space to `{|t| = r}` in `𝔜^ℶ`. The README has only a Check of 2.4 (line 476), for models of finite type and as a homeomorphism. A filed statement does not become a Check.

The smallest change is one section, 2.7 say, that states these as filed with the filed locators. Each would be said to refine the scheme-level target of 1.2, 1.4, 1.5 or 2.1–2.4, which stay as the general statements. State them in `Suggested.lean` where the pins allow, and otherwise name them in its docstring.

## R03 (P2) — The citations "AdicCoefficientsAndComparisonsPartII §PA.1.3" and "§PA.1.7" name no section of that roadmap, so the needs of 2.2 and 2.6 do not resolve.

Two needs, of 2.2 (line 389) and of 2.6 (line 529), point at nothing in the supplier. The content repository's section check reports both as unresolved, and that blocks. In AdicCoefficientsAndComparisonsPartII on main the two items are labelled `1.3` ("Valuative points of a pointed scheme") and `1.7` ("Absolute Riemann–Zariski spaces and centres") inside Layer PA.1. Their content is what 2.2 and 2.6 use: valuative points of quasi-compact quasi-separated pointed schemes with their centres, and `Val_K` with `Val_K(X)′`. On a copy of the README with `§1.3`, `§1.7` and `§§1.3, 1.7` at lines 380, 389, 513, 529 and 557–558, the section check reports no unresolved need.

The smallest change is those replacements, and the same at line 1346 and lines 1546–1547. This is the section the filing cites as "PA.1.7", written with the id its label carries, so it is no departure.

## C01 — The description says ToroidalEmbeddings "is not an open pull request … it must reach main first"; it is on main.

The paragraph on dependencies says: "ToroidalEmbeddings, the supplier of 5.5's blow-ups of strata, comes before this roadmap in the merge order but is not an open pull request, so the lists below do not show it; it must reach main first." ToroidalEmbeddings is on main (784cd2c), as are LocalUniformization, ConeComplexesAndSubdivisions and IntegralClosureOfIdealsAndReductionsPartII. It could read: "All the roadmaps the README cites as suppliers, ToroidalEmbeddings included, are on main."

## C02 — At main's Tau Ceti pin, three statements about the pinned library are out of date.

The branch's manifest pins Tau Ceti `2fd255d9`, where the text is right. Main, into which it merges, pins `f98bd9c3`. There:

- (a) `AlgebraicGeometry.Scheme.IdealSheafData.isEffectiveCartier_comap_blowupToBase` is in `TauCeti/AlgebraicGeometry/Blowup/EffectiveCartier.lean` (line 90), not in `Blowup/ExceptionalDivisor.lean` (contracts, line 1470).
- (b) `AlgebraicGeometry.Scheme.SNCData`, `SNCData.IsTransverse` and `IdealSheafData.IsStrictNormalCrossings` exist (`TauCeti/AlgebraicGeometry/NormalCrossings/Strict.lean`, lines 74, 147, 428). The docstring's reason "neither pinned library has strict normal crossings divisors on a scheme" (`Suggested.lean`, line 40) becomes false. Log resolutions and monomial valuations are still missing, so 5.1–5.7 stay unstatable.
- (c) `TauCeti.Spectrum` with `instCompactSpace`, `instT2Space` and `comap` (`TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.lean`, lines 82, 247, 253, 260) realise the TropicalAndBerkovichArithmetic §§0.1, 0.3, 0.7–0.9 that 1.1's route applies to the trivial norm.

Once the branch is brought up to main, change the path and the docstring sentence. Name the declarations of (b) beside SchemeAndStackFoundations §4.17 in the Conventions, and those of (c) in 1.1's route and the From Tau Ceti contracts.

## Verified sound

| Target | Inputs | Expected | Computed | Result |
|---|---|---|---|---|
| 1.1 (C02) | `M₁(ℤ)`; trivial norm on `A` | `|·|₂` in, `|·|_∞` out; `M₁(A)` is the spectrum | `|2|_∞ = 2 > 1`; `‖a‖ = 1` for `a ≠ 0` makes dominated seminorms exactly `p ≤ 1` | holds |
| 1.2 `CentredSeminorm`, `compactSpace` | doubled origin; infinitely many origins; Lean topology | Hausdorff; no quasinet | twins: second origin's ideal has value `< 1` at one, `1` at the other; `⨆ U, coinduced (induced …)` is the final topology | holds |
| 1.4 `CentredSeminorm.map` | `u ↦ u²`; `Spec A/I → Spec A` | `x_r ↦ x_{r²}`; image `s⁻¹(Y)` | `|u²|(x_r) = r²`; `p` vanishes on `I` exactly when `I` lies in the support prime | holds |
| 1.5 scaling | `x_r`; `|·|_∞` on `ℤ`; `ℚ₂`, `a = 2` | `x_{r^t}`; non-archimedean needed | `|1 + 1|² = 4 > 2`; `|2|`: `1/2 → 1/4`, no self-map; `p^t = p`, `t ≠ 1` forces values `{0, 1}` | holds |
| 1.6 `absIdeal`, `t2Space` | `(u², uw)` at `(1, 2)`; equal centres | `v = 2`; `(f) + 𝔪^N` separates | `min(2, 3) = 2`; `v_x = min(v_x(f), N·v_x(𝔪)) > v_y(f)` for large `N` | holds |
| 1.7 `i_X` | `⊔_ℕ Spec k`; `𝔸¹`; `ℙ¹` | bijective, not proper; image `{|u| ≤ 1}` | `p(λ)p(λ⁻¹) = 1` forces trivial; `e^{deg}` centred at `∞` on `ℙ¹` | holds; Th 1.10 (2) wrong |
| 2.1 `puncturedTube` | `(𝔸¹, 0)`; `k[u] → k[[u]]`; `Z = ∅`, `Z = X` | `T = {x_r}`; unique extension | `p ≤ qⁿ` on `Iⁿ`, `q = max p(f_i) < 1`; generic trivial point (`|u| = 1`) outside | holds |
| 2.2 `exists_homeomorph_puncturedTube_of_isProper` | blow-up of `0` in `𝔸²`; `𝔸² ∖ {(1, 0)} → 𝔸²` | `(1, √2) ↦ (1, √2 − 1)`; properness needed | `v(w/u) = √2 − 1 > 0`; points centred at `(1, 0)` have no preimage | holds |
| 2.3 `NormalizedLink`, `exists_homeomorph_slice` | slices by `𝔪`, `(u, w²)`; `𝔞 = ⊤`, `⊥` | `(2, 1) ↦ (1, 1/2)` | value `min(2, 2) = 2`, rescaled value `1/2` on `𝔪`; `|⊤| = 1`, `|⊥| = 0`: empty slice, empty link | holds |
| 2.4 generic fibre | `R[x]`; `R[x, y]/(xy − ϖ)`; model `X` itself | disc; annulus; empty | `|x||y| = e⁻¹`, both `≤ 1`, so `e⁻¹ ≤ |x| ≤ 1`; empty special fibre gives empty tube | holds |
| 2.5 links (dF Lemma 2.8, Proposition 2.9) | `(ℙ¹, ∞)`; closed point | NL a point; normalized semivaluations | `|1/u| = e^{−t} < 1` at `∞`; sign reversed gives `e^t > 1`; extension to `𝒪̂` by truncated limits | holds |
| 2.6 RZ map (R01) | lexicographic height-two `ν` on `𝔸²`; `(1, √2)` | `j = 2`; own class | `π(ν) = ord_w` on `𝒪/(u)`, value `1` on `𝔪`; dF 5.1: continuous bijection compact → Hausdorff | holds |
| 3.2 functions of ideals | `(x, ϖ)` on `R[x]`; `ϖ⁻¹𝒪` | `max(log|x|, −1)`; constant `1` | after blow-up `N_E = 1`, value `−1` at `x_E`; `log|ϖ⁻¹| = 1` | holds |
| 3.3 `le_idealIntegralClosure_iff_forall_mem_puncturedTube` | `(u², w²)` with `uw`, `u`; `k[u, w]/(uw)`, `Z = V(u)`, `J = (w)` | `uw ∈ Ī`, `u ∉ Ī`; right side holds, `w ∉ Ī` | `a + b ≥ 2 min(a, b)`; `1 < 2` at `(1, 1)`; `w` survives modulo `(u)` | holds |
| 4.1 `exists_approx_log_absIdeal` | `(𝔸², 𝔪)` slice; separation | `log|u| = −a`; maximum `−1` | `v(𝔟 + 𝔞^N) = min(v(𝔟), N)` separates; closure of the `ℚ`-span is an `ℝ`-vector lattice | holds |
| 4.2 `FlagIdeal.exists_approx_eval` | `𝔟 + (ϖ)`; constants; truncations | `max(log|𝔟|, −1)`; `c` | `𝔞_l = 𝒪` (`l ≤ −m`), `𝔟` (`−m < l ≤ 0`), `0` (`l > 0`) gives `max(log|𝔟|, −m)` | holds |
| 4.3 model functions (not statable) | blown-up node, fibre `E₁ + E₂ + 2E` | `φ_{𝒳_k}(x_E) = 1` | `0 + 0 + 2·½ = 1`; `div x = E₁ + E` gives `½ = v(x)`; BFJ16 2.2 proof labels swapped | holds |
| 5.1 dual complex | chain `D₁–D₂–D₃`, two orders | non-isomorphic, same realization | `1<2<3`: vertex 2 is a `d₀` and a `d₁`; `2<1<3`: none is | holds; Th 4.4 (2) wrong |
| 5.3 retraction | `(u, w − u)`, weights `(1, 2)`, `D = V(uw)` | `ρ = Mon(1, 1)` | `v(w) = min(2, 1) = 1`; `1 < 2` on `w − u`; BdFFU's `≥` would give `1 ≥ 2` | holds |
| 5.5 log resolutions | `(𝔸²_ℚ, 𝔪)` blown up twice; point of `𝔸³` off `Z` | segment to `Mon(1, 2)`; no log resolution | `ord_{E′}(u) = 1`, `ord_{E′}(w) = 2`; not an isomorphism over `X ∖ Z` | holds |
| 5.6 limit theorem | `(1, √2)` on `𝔸²_ℚ`; regular curve | `ρ_π(ν) = ord_E`; one point | centre on `E` since `ν(w/u) = √2 − 1 > 0`; `ord_E(w) = 1 ≤ √2` | holds |
| 5.7 JM limit theorem | `X = Spec ℚ` | divisorial density fails | `Val_X` is the trivial valuation, no prime divisor over `X`; README requires `dim X ≥ 1` | holds |
| description (C01) | dependency paragraph | ToroidalEmbeddings open | on main at 784cd2c | small correction |

- Filed text: 28 sections compared (Layers 1–5, items (a)–(h), and the General pairs paragraph); departures: R01, R02. The filing's ReesValuationsAndNormalizedBlowUps is the text the board renamed IntegralClosureOfIdealsAndReductionsPartII, so that citation is carried.
- Source locators checked against the text: about 120, in Th, Fa, dF, BBT, MN, BFJ08, BFJ16, BJ, JM, BdFFU and HS, each at its stated number. The venues of all eleven were confirmed (Th from its first page, the rest by Crossref).
- Library declarations opened at main's pins (Mathlib `9a422c5b`, Tau Ceti `f98bd9c3`):
  - Mathlib: `RingSeminorm.lean:307`, `StoneWeierstrass.lean:163`, `ContinuousMap/Algebra.lean:757`, `IdealSheaf/Basic.lean:65, 328`, `Stalk.lean:63`, `Normalization.lean:123`, `ValuativeCriterion.lean:232, 320, 331`, `CompactOpen.lean:656`, `Pow/Continuity.lean:191`, `Valuation/LocalSubring.lean`.
  - Tau Ceti: `Valuation/Center.lean:77–99`, `Blowup/IdealSheaf.lean:125, 214`, `Blowup/EffectiveCartier.lean:90`, `Scheme/Normal.lean`, `Normalization/Finite.lean:127`, `NormalCrossings/Strict.lean`, `BerkovichSpectrum.lean`.
  - At the branch's pin, `Blowup/ExceptionalDivisor.lean:184`.
- Cross-roadmap citations: every cited section of TropicalAndBerkovichArithmetic, IntegralClosureOfIdealsAndReductionsPartII, LocalUniformization, ConeComplexesAndSubdivisions, ToroidalEmbeddings, SchemeAndStackFoundations, ResolutionOfSingularitiesCharacteristicZero, ArakelovGeometryAndAbelianHeightsPartII, LocalFieldsRamificationPartII and EtaleCohomologyFoundations exists on main with the content the contracts give. The two AdicCoefficientsAndComparisonsPartII ids do not resolve (R03).
- Elaboration of `Suggested.lean` at the branch's pins: nine `sorry` warnings and nothing else. The elaborated types of the 24 declarations keep every binder. On reading, none of the nine theorems closes by one tactic: each needs compactness, separation or a constructed homeomorphism.
- Dependency check: `depcheck: 66 roadmaps, 239 edges, 0 problem(s)`, with no upward or cyclic line. Section check on main with this folder: `0 CYCLE, 2 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG` (R03). Nothing outside the folder changes.

Downstream use: `NL(X, Z)` is Hausdorff, compact for Noetherian `X`, homeomorphic to `S_𝔞` and unchanged by proper modifications off `Z` (Summary, 2.2–2.3), 9 clauses:
- locally Noetherian or Noetherian `X` → Mathlib `IsLocallyNoetherian`, `IsNoetherian`;
- `Z` closed → `IsClosed`;
- `X^ℶ` with its topology → 1.2 `CentredSeminorm`;
- support → 1.3 `CentredSeminorm.support`;
- `T(X, Z)` → 2.1 `puncturedTube`;
- orbits → 1.5 `SameOrbit`;
- `NL` → 2.3 `NormalizedLink`;
- `𝔞` with `V(𝔞) = Z` and `S_𝔞` → Mathlib `IdealSheafData.support`, 1.6 `absIdeal`, 2.3 `slice`;
- `f` proper and an isomorphism over `X ∖ Z` → Mathlib `IsProper`, `IsIso (f ∣_ U)`, with 2.2 and the Mathlib valuative criteria.

Downstream use: the integral-closure criterion (Summary, 3.3), 6 clauses:
- locally Noetherian `X` → `IsLocallyNoetherian`;
- `Z` closed and nowhere dense → `IsClosed`, `interior Z = ∅`;
- coherent `I`, `J` with `V(I) ⊆ Z` → `IdealSheafData`, `support`;
- `Ī` on each affine open → `idealIntegralClosure`, as in IntegralClosureOfIdealsAndReductionsPartII;
- `v(J) ≥ v(I)` on `T(X, Z)` → 1.6, 2.1;
- the proof → IntegralClosureOfIdealsAndReductionsPartII §§5.1, 5.2, 7.1 (c), 7.3 (c), with 1.3.

Downstream use: `S_𝔞 ≅ lim |Δ(D_π)|` along the retractions (Summary, 5.6), 8 clauses:
- Noetherian quasi-excellent `ℚ`-scheme → SchemeAndStackFoundations §0.21;
- `X ∖ Z` regular and dense → the regular locus of ResolutionOfSingularitiesCharacteristicZero §7.5;
- `V(𝔞) = Z` → `IdealSheafData`;
- log resolutions, directed, projective ones cofinal → 5.5 with ResolutionOfSingularitiesCharacteristicZero §§7.5, 7.7 and SchemeAndStackFoundations §4.12;
- strict normal crossings → SchemeAndStackFoundations §4.17 (Tau Ceti `SNCData` at main's pin);
- dual complexes → 5.1 with ConeComplexesAndSubdivisions §§1.1–1.3;
- monomial points → 5.2 with LocalUniformization §1.2;
- retractions and limit → 5.3, 5.6.

In Lean it is named as not statable (no log resolutions or monomial valuations at the pins).

Overlap check: read AdicCoefficientsAndComparisonsPartII (main and #7211), MinimalModelProgramDictionary (#6482's head), ResolutionOfSingularitiesCharacteristicZero, SchemeAndStackFoundations, LocalUniformization, ToroidalEmbeddings and ToroidalSemistableReduction, and by object LogCalabiYauPairs and TropicalAndBerkovichArithmetic. Owners of the shared objects:
- Valuative points and `Val_K`: AdicCoefficientsAndComparisonsPartII, cited (R03).
- MinimalModelProgramDictionary §0.4 resolves pairs `(X, Δ)` with a boundary, a different object from 5.5's resolutions of `(X, 𝔞)`.
- Resolution and principalization: ResolutionOfSingularitiesCharacteristicZero, cited.
- Strict normal crossings, modifications and Nagata: SchemeAndStackFoundations, cited.
- Monomial valuations: LocalUniformization, cited.
- The cone complex of a regular strict normal crossings pair: ToroidalEmbeddings §3.4; 5.1 extends it to `Y` regular only along `D` and identifies the two.
- Skeleta of models after base change: ToroidalSemistableReduction leaves them to this roadmap.
- Dual and cone complexes over a field: LogCalabiYauPairs §§3.1–3.3, compared in the common range.
- The Berkovich spectrum and analytification: TropicalAndBerkovichArithmetic, cited.

Source independence: about 120 locator passages were compared with 10 English sources by shared eight-word runs. Only titles and forced phrases are shared, such as "a log smooth pair over X". Th, being in French, was not machine-compared. Six passages were compared by hand, none shared: 1.1 with dF Lemma 2.5; 2.2 with BBT Proposition 4.5.1; 2.5 with dF Lemma 2.8 and Proposition 2.9; 4.2 with BJ Lemma 2.3; 4.3 with BFJ16 Proposition 2.2; 5.2 with BdFFU §2.2. The largest share is BFJ16, 19 of about 121 locators (Fa 18). Contents compared with BFJ16 (models and dual complexes, model functions, skeleta, metrics) and with Fa: independent. Layers 1–3 have no BFJ16 counterpart, and Layer 4 before Layer 5 is forced by 5.4's need of 4.3.

Research link: Layers 1–3 build the spaces of Thuillier 2007 and Fantini 2018. Layers 4–5 are the density and limit theorems used by Jonsson–Mustaţă 2012, Boucksom–de Fernex–Favre–Urbinati 2015, Mustaţă–Nicaise 2015 and Boucksom–Favre–Jonsson 2016 for valuative multiplier ideals, Kontsevich–Soibelman skeleta and non-archimedean Monge–Ampère theory, and by Boucksom–Jonsson 2022 for pluripotential theory. This rests on the README and on the sources as read.

Scope: mainstream mathematics — Thuillier, manuscripta math. 123 (2007); Fantini, Trans. AMS 370 (2018); Jonsson–Mustaţă, Ann. Inst. Fourier 62 (2012); Boucksom–Favre–Jonsson, J. Algebraic Geom. 25 (2016); Mustaţă–Nicaise, Algebraic Geometry 2 (2015); Boucksom–Jonsson, Ann. Fac. Sci. Toulouse 31 (2022); venues verified by Crossref, Th from its first page.

## Not verifiable

- Elaboration at main's pins (Mathlib `9a422c5b`, Tau Ceti `f98bd9c3`): only the branch's pins (`1b1ccf4b`, `2fd255d9`) were elaborated. The worktree's package link no longer resolves, so the one-tactic probe was decided by reading the definitions.
- ZS2 Chapter VI §17 is uncertified and cited only in the scope paragraph; it was not read.

Automatic checks set aside as false positives: 31 of the section check's 33 hits, which say "no roadmap has that name" for IntegralClosureOfIdealsAndReductionsPartII, ConeComplexesAndSubdivisions and LocalUniformization. The branch's base predates their merge to main; run on main with this folder, the check finds every cited section of the three. Separately, the review tools' name lookup reported `CentredSeminorm.absIdeal` and `FlagIdeal.exists_approx_eval` as declared nowhere, although both are declared in this folder's `Suggested.lean`.

## Source issues

- **Error** in Th at Proposition 1.10 (2), p. 399: the source says `i_X` is an isomorphism onto `X^an` exactly when the locally algebraic `X` is proper; it should be restricted to `X` of finite type, since an infinite disjoint union of rational points is a counterexample; affects a stated result.
- **Error** in Th at Définition et Proposition 4.4 (2), p. 444: the source says the incidence simplicial set does not depend on the total order up to canonical isomorphism; it should say this of its realization only, since a chain of three components gives non-isomorphic simplicial sets; affects a stated result.
- **Error** in BdFFU at Proposition 2.4 (b), p. 6: the source says the retraction does not decrease `ν(𝔞)`; it should be the reverse inequality, which its own proof (`ν(f) ≥ ν_w(f)`) gives; affects a stated result.
- **Misprint** in BdFFU at the proof of Proposition 2.4, p. 6: the source says `ν(𝔞)` is convex on a face; it should say concave, as a minimum of affine functions and statement (a) give; affects nothing.
- **Error** in BdFFU at §2.2, after Definition 2.2, p. 5: the source says `ν_w` is normalized exactly when `Σ w_j ord_{E_j}(N) = 1`, for every good resolution; it should assume `I_N·𝒪` invertible, since `I_N = xy·(x, y)` with the identity fails; affects a stated result.
- **Gap** in JM at Remark 3.3, p. 20 (arXiv v3): the source extends `(W, D_W)` to a log-smooth pair assuming only `W` regular and birational over `X`; it should also assume `W → X` an isomorphism off `D_W`, without which `D` cannot contain the exceptional locus; affects the proof.
- **Error** in JM at Corollary 4.10, p. 27 (arXiv v3): the source asks for a pair "adapted to `v`", which Definition 3.5 defines only for quasi-monomial `v`; it should drop that clause, which the proof never uses; affects a stated result.
- **Error** in JM at Remark 4.11, p. 27 (arXiv v3): the source says divisorial valuations are dense in `Val_X`; it should require `dim X ≥ 1`, since for `X = Spec ℚ` only the trivial valuation exists; affects a stated result.
- **Misprint** in BFJ16 at the proof of Proposition 2.2, p. 10: the source assigns `φ_{mA}` to `log|𝔞|` and `φ_{D+mA}` to `log|𝔟|`, with `𝔞` and `𝔟` the pushforwards of `𝒪(D + mA)` and `𝒪(mA)`; the two labels should be exchanged; affects nothing.
- **Error** in HS at Theorem 6.8.3 (3), p. 140: the source says the rank-one discrete valuation rings over each `R/P` suffice for Noetherian `R`; it should admit `κ(P)` as well, since for `R` a field, `I = 0`, `r = 1` none exists; affects nothing.

## For the human reviewers

- Should filed Layer 5 (e) (Thuillier's contraction and the homotopy types of punctured tubes and normalized links) and dF Proposition 5.1 stay out of this roadmap? The board's triage and design moved them to a proposed Part II because their proofs pass through Thuillier's toric skeleta. That move would need the filing changed; otherwise they are restored here (R01).
- Every source's licence class is recorded as "Unknown" in the filing; all texts were read from arXiv, the journals' open copies or the authors' pages.
