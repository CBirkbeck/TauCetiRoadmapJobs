# Review of ModularCurves (pull request #4687 at 35b48f9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 174 changed lines since `0a7d567`. Checked: the new §§0.10 and 10.5, the rewritten passages of §§0.2 and 10.1, the changed *Needs:* lines of §§10.3–10.4 and the Layer 10 dependency contract, against the README at the merge base, the pinned Tau Ceti and Mathlib declarations they name, Mazur's Eisenstein-ideal paper and Stacks 00R4; also the citations other roadmaps make of the moved material, the dependency check and the elaboration of `Suggested.lean`. Accepted with no finding. The cycles §0.2 ↔ §0.3 and §10.1 ↔ §10.2 are gone, and no id or statement is lost. On the author's question: naturality under `Scheme.Hom.normalizationMap` does give both compatibilities, because the compactified `X₁(N) → X₀(N)` and the diamond automorphisms are the maps it induces from morphisms over `ℙ¹_j`. There are two small corrections and one format note, none blocking. Left for the human reviewers: Katz–Mazur, the source cited most, could not be read.

## C01 — §0.10 points to the supplier contracts for Tau Ceti's affine fppf quotient, but the contracts do not list it

A reader who follows "(supplier contracts)" in §0.10 (line 1155) does not find any of the five declarations it names. The `### From Tau Ceti` bullet *Quotients and Hom-schemes over an affine base* (line 5620) names the §0.3 quotients only. It omits `TauCeti.CommHopfAlgCat.fppfQuotientSheaf`, `fppfQuotientProjection`, `isLocallySurjective_fppfQuotientProjection`, `isLimitFppfQuotientKernel` and `isPullback_fppfQuotientTorsor`. The paragraph *Already in the libraries and consumed* under Scope and ownership (line 4985) has no §0.10 entry either. All five exist at the pin, for any commutative ring and any normal Hopf ideal, in `TauCeti/Algebra/AlgebraicGroup/Fppf/Quotient/` (`Basic.lean`, `Projection.lean`, `Exact.lean`, `Torsor.lean`).

The same applies to Mathlib: the bullet for the relative normalisation (line 5145) lists §§9.5 and 10.1 as its users, but §10.5 now consumes `normalizationPullback` too. The fix is to add the five declarations, with their files and "(§0.10)", to that Tau Ceti bullet and to the Scope paragraph, and to add 10.5 to the Mathlib bullet.

## C02 — §0.10 does not say for which group schemes it claims a representable quotient

The item owns "representability of the quotient by a scheme under §0.3's hypotheses" for "a group scheme `G` as in §0.2" (lines 1151–1161). §0.3 states only two such hypotheses: an equivalence relation with finite locally free projections on an affine scheme (item 3, SGA 3 V 4.1), and a free action of a finite constant group with an invariant affine cover. Meanwhile §0.2 discusses both affine group schemes and arbitrary group schemes (their kernels).

For `G` affine over `S`, the first hypothesis applies to `G ×_S C ⇉ G`, whose projections are finite locally free, and the result glues over an affine cover of `S`. For an elliptic curve `E` and `C = E[N]` with `N` not invertible, neither hypothesis applies, which is why §2.2 builds `E/C` by its own route. An implementer therefore cannot tell which statement is the target. One clause would settle it, for example "for `G` affine over `S`", or whichever class is meant.

## N01 — A continuation line of the Layer 0 bullet in Scope and ownership is not indented

The line `closed finite locally free subgroups (§0.10);` (line 4973) starts at column 0, while its neighbours are indented two spaces. It renders the same, but would read better indented.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.2: `Qᴰ ≅ ker(Gᴰ → Cᴰ)` for a given exact `0 → C → G → Q → 0` | `C = 0`; `C = G`; `0 → μ_p → μ_{p²} → μ_p → 0` over `𝔽_p` | `Gᴰ = ker(Gᴰ → 0)`; `0 = ker(id)`; `ker(ℤ/p² → ℤ/p) = pℤ/p² ≅ ℤ/p = (μ_p)ᴰ` | holds | none |
| §0.10: fppf quotient by closed finite locally free normal `C`, exact sequence | `C = 1`, `C = G`; noncommutative `G`, non-normal `C`; Tau Ceti signatures | `G/1 = G`, `G/G` a point; group-sheaf exactness needs normality, which is assumed; Tau Ceti needs only `I.IsNormal` | holds | C02 (scope of representability) |
| §0.10 Check: `𝔾_m/μ_p ≅ 𝔾_m` by `t ↦ t^p` over `𝔽_p` | `p = 2`, `p = 3` | bases `{1, t}`, `{1, t, t²}`; kernel `𝔽_p[t]/((t − 1)^p)`, one point; quotient of points has degree 1, not `p` | true, separates | none |
| §0.10 pointer to the supplier contracts | `### From Tau Ceti` and Scope paragraph searched; pin files opened | 0 of 5 names in the contracts; all 5 at the pin | pointer leads nowhere | C01 |
| §10.1: `X_H` proper over `ℤ[1/N]`, being finite over `ℙ¹_j` | `N = 5`, `H = Δ`; `X_H ⊔ ℙ¹_j` | `X₀(5) → ℙ¹_j` finite of degree 6; finite then proper; disjoint copy also proper, no connectedness used | holds | none |
| §10.5: `X_H` smooth over `ℤ[1/N]` (interior §6.4, boundary §10.2) | `N = 5` (genus 0), `N = 11` (genus 1); fibre at `N` | Mazur p. 63: `M₀(N)` smooth over `ℤ[1/N]`; fibre at `N` two crossing `ℙ¹`, excluded | holds | none |
| §10.5: comparison `Norm_{ℙ¹_k}(Y_{H,k}) → X_{H,k}` iso, `char k ∤ N` | char 0; char `N`; `D(t) ↪ Spec k[t]` | `0 ∤ N`, char 0 included; char `N` excluded; `D(t)`: `∅ → Spec k`, complement not flat | hypotheses needed and present | none |
| §10.5: naturality under `normalizationMap` | `φ = id`; `Y₁(N) → Y₀(N)`; diamond automorphisms over `ℙ¹_j` | both composites agree after `toNormalization` and over `ℙ¹_k`; target integral over `ℙ¹_k`, so `normalization.hom_ext` applies; `normalizationMap_id` | holds | none |
| §10.5 Check 1: density of `Y_{H,k}` | `N = 5`; `V(t) ⊂ Spec k[t]` | `Cusps₀(5) = [∞] + 5[0]`, rank 6, flat; `k[t]/(t)` torsion, not flat; fibre of `D(t)` at 0 empty | true | none |
| §10.5 Check 2: normality of source and target | interior and cusp points | `Y_{H,k}` smooth so `Norm(Y_{H,k})` normal; a curve over algebraically closed `k` is normal iff smooth at cusps | true | none |
| §10.3 (sampled; now needs §10.5) | `N = 7, 11, 13`; Mazur Table 1, Def. 2.2, pp. 64–66 | `N = 7`: order 3 only; `N = 11`: none; `N = 13`: both; Mazur p. 66 uses smoothness of `X₀(N)` | agrees with source | none |
| §10.4 (now needs §10.5) | `N = 11, 13, 37`; Mazur Cor. 2.3, p. 67; Stacks 00R4 | `n = 5, 1, 3`; order of `H` 1, 6, 6; products 5, 6, 18 equal `(N − 1)/2` | holds | none |
| Headline: `X_H` smooth proper, reduced cusps finite étale of rank `(N − 1)/ord H` | `N = 5`, `H = 1` and `H = Δ` | ranks 4 and 2; supplied by §§10.1, 10.2, 10.5 | holds | none |
| Layer 10 order of proof | *Needs:* lines at the head | 10.1 ← 10.2 ← 10.5 ← 10.3 ← 10.4; §10.2 needs no smoothness (finite map normal to regular surface flat, Stacks 00R4) | acyclic | none |

- Source locators checked against the text: 6 (Mazur II §1 p. 63; II §2 Table 1 and Def. 2.2 p. 64, normalisers pp. 65–66, different p. 66, Cor. 2.3 p. 67; Stacks 00R4).
- Library declarations opened at the pins: 10 (Tau Ceti `Fppf/Quotient/` Basic, Projection, Exact, Torsor, Kernel; `Normalization/Basic.lean`; Mathlib `Normalization.lean`).
- Cross-roadmap citations resolved: Layer 10 citations on main, including ModularCurvesPartII's "Layer 10, item 1" (still §10.1); 0B/0C citations on main through §0.2's pointer to §0.10.
- Record: 11 layers at base and head, none removed or retitled; moved statements appear in full in §§0.10, 10.5, with pointers.
- Eight other open pull requests change ModularCurves; each head's README is identical to this head's.
- Automatic checks: all pass except the check for files changed outside the folder (set aside below). Dependency check output: `depcheck: 51 roadmaps, 228 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` (unchanged) exits 0; 32 warnings, all `declaration uses sorry`; no diamond action at the pins, as its docstring says.
- Wording: 7 changed passages compared with Mazur and Stacks 00R4; no shared runs.

Downstream use: `X_H` is a smooth proper relative curve over `ℤ[1/N]` for prime `N ≥ 5` and `H ≤ Δ`, 5 clauses: `X_H` → §10.1 (Mathlib `Scheme.Hom.normalization`); proper → §10.1 (Tau Ceti `projectiveLine`, `isFinite_fromNormalization_of_isJapanese`); smooth on `Y_H` → §6.4 through §10.5; smooth along the cusps → §10.2 through §10.5; `Y_H` with its `j`-map → §§6.2–6.5 (the diamond action is not at the pins, as the Lean docstring says).

Overlap check: read SchemeAndStackFoundations (on main and at its open heads), JacobianChallenge, PurityForFlatCohomology, and AbelianSchemesAndArithmeticModuli §A3.3, which has the same title as §0.10. Finite locally free group schemes and their scheme quotients under §0.3's hypotheses are owned by ModularCurves: SchemeAndStackFoundations names it as owner and PurityForFlatCohomology consumes §0.2. Quotients of abelian schemes are owned by AbelianSchemesAndArithmeticModuli §A3.3, and line bundles by JacobianChallenge. Nothing is newly shared by this change.

Source independence: changed passages only; 7 passages compared with 2 sources (Mazur 1977, Stacks 00R4), none shared; largest share KM, about 186 of about 430 source mentions; contents not compared (no layer added, removed or reordered).

Research link: Layer 10's compactified curves, cusps, ramification table and Shimura covering are the geometric inputs of Mazur, *Modular curves and the Eisenstein ideal* (1977), Ch. II §§1–2. Layers 0–9 build the moduli theory of Katz–Mazur (1985). This rests on the README's Summary and Mazur interface, and on the Mazur text read.

## Not verifiable

- Katz–Mazur, *Arithmetic Moduli of Elliptic Curves* (1985): Notes Added in Proof (pp. 508–509) and 8.5, cited in the text moved to §10.5. The book is not in the sources cache or the manifest, and has no open copy.

Automatic checks set aside as false positives: the check for files changed outside the roadmap folder flagged the seven files in the other roadmap folders this pull request changes (CyclotomicClassGroupsAndStickelberger, FiniteFlatGroupsAndIntegralPadicHodgeTheory, LFunctions, LubinTateFormalModulesAndQuasiCanonicalLifts, ShortGRH/ZeroFreeRegionsAndPrimesInShortWindows). Those folders are the pull request's own.

## Source issues

- none

## For the human reviewers

- Not tested: Katz–Mazur, the source with the largest share of the locators (about 186 of about 430 source mentions), could not be read legally. The changed passages that cite it (§10.5) were not compared with it.
