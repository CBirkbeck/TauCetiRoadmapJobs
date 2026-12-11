# Review of AutomorphicBundles (pull request #3027 at a918dfc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 149 changed lines since `d2ef351`. I checked the two new sections, 5.3a (invariant metrics are good relative to the canonical extension) and 5.3b (Hirzebruch–Mumford proportionality), now stated for `J` unitary on `K_∞¹ = K_∞ ∩ G(ℝ)¹`, the passages rewritten around them, every supplier citation they make, and every Mumford and Milne locator against the texts. The statements, the sign, the normalisation of `v` and the Checks hold on every case I computed, so there is no finding and the folder is accepted. There is one small correction (the family roadmap changed in the same pull request still describes 5.3a as the `K_∞` form) and one format note, neither blocking; nothing new is left for the human reviewers.

## C01 — DiscreteSeriesCoefficientsAndAutomorphicMetrics §§10.1–10.2 still describe AutomorphicBundles §5.3a–5.3b as the form "for `J` unitary on `K_∞`"

A reader who goes from the family roadmap to this one is told that the `K_∞¹` form is not here, and finds that it is. In `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/DiscreteSeriesCoefficientsAndAutomorphicMetrics/README.md`, the `*Origin:*` line of 10.1 (line 498) reads "(AutomorphicBundles §5.3a, for `J` unitary on `K_∞`); the form for `J` unitary on `K_∞¹` … [is] this roadmap's own formulation", and its `*Corollary of:*` line (lines 509–514) says that the representations unitary on `K_∞¹` and not on `K_∞`, "among them the one giving `ω` on a modular curve", "are not cases of it"; 10.2 says the same of §5.3b (lines 529–531 and 548–553), and line 34 of its overview repeats it. At this head, 5.3a (line 1611 of this README) asks only for unitarity on `K_∞¹ = K_∞ ∩ G(ℝ)¹`, and the Check of 5.3b computes `deg ω` directly from it.

Nothing in this folder needs to change. The smallest repair is in the family roadmap: its `*Origin:*` and `*Corollary of:*` lines of 10.1 and 10.2 would say that AutomorphicBundles §§5.3a–5.3b state the theorem for `J` unitary on `K_∞¹`, in the setting of §5.3, so that only the general-data clause (through §6.1), the value `κ_K` of the constant, the several-bundle polynomials and the flag bundles remain its own.

## N01 — The gloss of ShimuraData Layer 2 in 5.3a names a subject the layer's title does not

5.3a (line 1651), the Dependencies of Layer 5 and the table of suppliers cite "ShimuraData Layer 2 (the Hermitian symmetric domain)"; that layer is titled "uniqueness of the complex structure", and what 5.3a uses (the centraliser `K^h`, the decomposition `k^h_ℂ ⊕ pPlus ⊕ pMinus` and the holomorphic tangent space) is its §2.2. Citing §2.2 would let a reader land on it.

## Previous findings

The previous review raised no finding. Its remarks, against this head:

- C01 — repaired: 5.3a now reads "whose restriction to `K_∞¹ = K_∞ ∩ G(ℝ)¹` is unitary" (line 1611), 5.3b takes the same `J`, and the Check of 5.3b computes `deg ω = (−1)·v·(−1)` directly.
- N01 — settled by the rewrite: the sentence (lines 1613–1614) now defines `h_J` from a chosen `K_∞¹`-invariant inner product, "a hermitian metric `h_J` …: the `G(ℝ)¹`-invariant metric", so the article refers to the metric of that choice. Not kept.

## What was checked

All automatic checks passed on this head; the dependency check reports `depcheck: 28 roadmaps, 147 edges, 0 problem(s)`, with no UPWARD or CYCLE line. `Suggested.lean` elaborates with `sorry` (line 82) as its only warning; only its module docstring changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3a | ArakelovGeometryAndAbelianHeights §5.1a | yes | yes | Poincaré growth along a normal crossings divisor on a smooth projective variety |
| 5.3a | ArakelovGeometryAndAbelianHeights §5.1b | yes | yes | good forms; `d[η] = [dη]`; products |
| 5.3a | ArakelovGeometryAndAbelianHeights §5.1c | yes | yes | good metric: (i) `|H_ij|`, `(det H)^(−1) ≤ C(Σ|log|z_i||)^m`, (ii) `H^(−1)∂H` good; uniqueness of the extension |
| 5.3a | ShimuraCompactifications §1.1 | yes | yes | mixed boundary datum of a rational boundary component |
| 5.3a | ShimuraCompactifications §1.3 | yes | yes | boundary torsors |
| 5.3a | ShimuraCompactifications §2.3 | yes | yes | arithmetic toroidal gluing, `ToroidalSpace` |
| 5.3a | ShimuraCompactifications §2.6 | yes | yes | `ToroidalSpace.smooth_normalCrossings`: normal crossings in the local sense, which is what 5.3a asks |
| 5.3a | ShimuraCompactifications §2.7 | yes | yes | `ToroidalSpace.algebraization` |
| 5.3a | ShimuraCompactifications §6.7 | yes | yes | `UniversalDegeneration` |
| 5.3a | ShimuraCompactifications §7.12 | yes | yes | `IntegralToroidalModel.logKodairaSpencer`, used for the PEL remark only |
| 5.3a | ShimuraData Layer 2 | yes | yes, in §2.2 | N01 |
| 5.3a | ShimuraVarieties §2.1 | yes | yes | rational boundary components and their normalisers |
| 5.3b | ArakelovGeometryAndAbelianHeights §5.1b | yes | yes | as above |
| 5.3b | ArakelovGeometryAndAbelianHeights §5.1d | yes | yes | Chern forms of a good metric are good and represent `c_k(V)`; transgression against a smooth metric |
| 5.3b | CharacteristicClasses C4.1 | yes | yes | invariant polynomials, Chern–Weil forms, transgression |
| 5.3b | CharacteristicClasses C4.2 | yes | yes | Chern forms and their comparison with Chern classes |

The description of the pull request: the part available to me does not reach its sentence on this roadmap (see Not verifiable).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 5.3a: `h_J` is well defined from a `K_∞¹`-invariant inner product | `GL₂`; general `G` | `G(ℝ)/G(ℝ)¹ ≅ ℝ_(>0)^r`, `r` = `ℚ`-split central rank, covered by `A_G(ℝ)⁰ ⊂ Z(ℝ) ⊂ K_∞`; `χ(Γ) ⊂ ℤ^× = {±1}`; so `G(ℝ)×^(K_∞)J = G(ℝ)¹×^(K_∞¹)J`, `Γ ⊂ G(ℝ)¹` | holds |
| 5.3a: `K_∞¹` for `GL₂` | `K_∞ = ℝ^×·SO(2)`, `G(ℝ)¹ = {det = ±1}` | intersection `{±1}·SO(2) = SO(2)`; character of `ω`: `t ↦ t^(±1)` on scalars, `1` on `SO(2)` | unitary on `K_∞¹`, not on `K_∞`; Check true |
| 5.3a: reduction to Mumford's setting | `G^der(ℝ)⁰` | transitive on `X⁺` (onto `G^ad(ℝ)⁺`); stabiliser `K_∞ ∩ G^der(ℝ)⁰` compact as `Z ∩ G^der` finite; `χ|G^der = 1` so inside `G(ℝ)¹` | holds |
| 5.3a: goodness for `ω` on `X(N)` | canonical frame `e`, `q = e^(2πiτ/N)` | `‖e‖² = c·Im τ = −c′log|q|`; `(det H)^(−1) = 1/(c′|log|q||) ≤ C`; `θ = dq/(2q log|q|)`, Poincaré growth | holds |
| 5.3a Check: `Ω¹` on `X(N)` | frames `dq/q`, `dq` | `‖dq/q‖² = (2π/N)²(Im τ)² = (log|q|)²`; `θ = 2∂log(−log|q|)`; `‖dq‖² = |q|²(log|q|)²`, inverse exceeds every `C|log|q||^m` | Check true |
| 5.3a: `(𝔤_ℂ/Lie P_H)^∨` meets the hypotheses | `Lie P_H = 𝔨_ℂ ⊕ 𝔭⁻` | `[𝔭⁻, 𝔭⁺] ⊂ 𝔨_ℂ`: radical acts by `0` on the quotient; centre acts trivially, `K_∞/Z(ℝ)` compact | holds |
| 5.3a against Mumford77 | Main Theorem 3.1, p. 256; p. 242 | source: representation of compact `K`, extended to kill `P₊`; unique extension with `h` good; (i) bounds `|h_ij|`, `(det h)^(−1)` by `C(Σ log|z_i|)^(2n)` | matches, with the stated reduction |
| 5.3a against Milne90 | V §6 Theorem 6.1, pp. 90–91 | functor unique from (a) restriction, (b) tensor, (c) differential operators; irreducible case referred to Mumford 1977 | supported |
| 5.3b: formula | `X(3)`: `g = 0`, 4 cusps, `J` of `Ω¹` | left `2g − 2 + 4 = 2`; right `(−1)·v·(−2) = 2v`; `v = 1 = area/4π = 4π/4π` | holds |
| 5.3b Check: `deg ω` | `X(3)`; `ω ↔ O(−1)` as `ω²` is `O(−2)` up to `det` | `(−1)·v·(−1) = v = 1`; independently `[PSL₂(ℤ):Γ(3)]/12 = 12/12 = 1` | true |
| 5.3b: sign | Mumford77 pp. 262–263 | `c_k(E,h)(e) = (−1)^k c_k(Ě,ȟ)(e)`; weight `dim X` gives `(−1)^(dim X)`; source formula has `(−1)^(dim X)·K` | holds |
| 5.3b: dependence on `J` only through `K_∞ ∩ G^der` | curvature at base point | `Θ(X,Ȳ) = ∓ρ([X,Ȳ])`, `[𝔭⁺,𝔭⁻] ⊂ 𝔨_ℂ ∩ 𝔤^der_ℂ`; `X̌ = G_c/K_c`, so `V̌(J)` sees `J|K_c` only | `K_∞¹` form holds |
| 5.3b: `dim X = 0`; trivial `J` | point; unit coefficient | `Q = c`: `c = (+1)·1·c`; trivial `J`, `dim X > 0`: `0 = 0` | holds |
| 5.3b route, product step | `Q = c₁²`; Mumford77 pp. 241, 243 | `c_k(h) − c_k(h*) = d(tr P)`, `tr P` good; good forms a differential graded algebra; `d[η] = [dη]` | holds |
| 5.3b Check: sign cannot be dropped | `X(3)` | without it `2 = −2v` with `v > 0` | true |
| Sampled 0.9, 3.2, 5.9, 11.14 (untouched; Milne90) | III Proposition 3.5, p. 58; III Theorem 5.1, p. 61; V Theorem 6.2, p. 91 | each statement stands at its printed page | locators hold |

- Source locators checked against the text: 10. Mumford77: Main Theorem 3.1, p. 256 (line 681); Proposition 3.4 a), p. 264 (line 993); Proportionality Theorem 3.2 and proof, pp. 262–263 (lines 902–935); Theorem 1.4 and proof, pp. 242–243 (lines 170–185); Proposition 1.2, p. 241 (line 122); the remark on the differential graded algebra, p. 241 (line 120); the definition of a good metric, p. 242 (lines 144–151); the Siegel-domain charts, pp. 255–256. Milne90: V §6 Theorem 6.1 and proof, pp. 90–91 (lines 4369–4394); Theorem 6.2, p. 91.
- Seeded sample: none of the fifteen targets is changed or affected. Those citing Milne90 (0.9, 3.2, 5.9, 11.14) were read at their locators; the rest are under Not verifiable.
- Cross-roadmap citations resolved: 16 (table above), all in roadmaps on `main` or changed by this pull request; internal: 0.5, 0.7, 3.2, 5.1, 5.2, 5.3.
- The README at the merge base against the head: 13 layers, none removed or retitled; no heading removed; new ids 5.3a and 5.3b; the 11 deleted lines are rewrites that keep every earlier item.
- Pinned libraries: no good metrics, Chern classes of holomorphic bundles or toroidal compactifications in Mathlib or Tau Ceti at the pins (searched by object); 5.3a–5.3b are not statable there and the module docstring says so.
- Elaboration: one warning, `sorry` at line 82; the three elaborated types unchanged from `main`; no `set_option`; the one-tactic probe was not repeated, since no declaration changed.
- Headline theorems of the change: 5.3a and 5.3b, both named in the docstring as not statable. Downstream use: 5.3b, 6 clauses: smooth projective `S_Σ` with normal crossings boundary → ShimuraCompactifications §§2.6–2.7; `V(J)^can_Σ` → 5.3; `J` trivial on the radical, unitary on `K_∞¹` → 5.3a; Chern numbers → CharacteristicClasses C4.2 with ArakelovGeometryAndAbelianHeights §5.1d; `V̌(J)` on `X̌` → 0.5; the volume `v` → the normalisation stated in 5.3b.
- No file outside the pull request's own roadmap folders changed.

Overlap check: read ShimuraCompactifications, HodgeTateAndCanonicalSubgroups, PerfectoidShimuraVarieties (main) and DiscreteSeriesCoefficientsAndAutomorphicMetrics §§10.1–10.2 (this pull request); good forms and good metrics: ArakelovGeometryAndAbelianHeights §§5.1a–5.1d; goodness of invariant metrics and proportionality for one bundle: AutomorphicBundles §§5.3a–5.3b, with the family roadmap citing them as a corollary (C01 on its wording); nothing else shared. The ids that two open pull requests add to ReductiveGroups, ZerosOfLFunctions and AutomorphicLFunctionsAndLocalFactors are not cited from this folder.

Source independence: changed passages only; 8 passages compared with 2 sources (Mumford77, Milne90): the statement of 5.3a, its reduction paragraph, its route, its `Ω¹` clause, the Milne clause of its source line, the statement of 5.3b, its product step, its duality step with the normalisation of `v`; none shared beyond formulas and standard terms; largest share in the changed text Mumford77, 9 of 10 locators; arrangement not compared, since no layer is added, removed or reordered.

Research link: 5.3a–5.3b are Mumford's extension (1977) of Hirzebruch's proportionality theorem to non-compact arithmetic quotients, on the canonical extensions of Milne (1990, V Theorem 6.1); they give Chern numbers and volumes of Shimura varieties and Mumford's dimension asymptotics for cusp forms. Rests on README §§5.3a–5.3b and the two texts read.

## Not verifiable

- The description's sentence on this roadmap: the copy of the description available to me stops before it, so I could not read whether it states the `K_∞¹` form and the new suppliers.
- Sampled targets 0.3, 0.7, 1.4, 1.9 (its Milne88 part), 3.9, 5.4, 5.10, 9.3, 11.6, 12.5, 12.23: their sources ([CS], [BCGP], [HarrisBundles], [AG], [LanIntro], [HLTT], [LanHigher], [LLZ], [LanPEL], [FC90]) were not opened; the passages are unchanged and the change does not affect them.

## Source issues

- none

## For the human reviewers

- none
