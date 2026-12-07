# Review of CongruencesOfTwistedThetaLifts (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/CongruencesOfTwistedThetaLifts/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 1587 changed lines since `c5393aa`. Accepted: the passages that the change rewrites on Selmer groups of classes (1.1, 1.2 (1), 1.3 (3), 1.5, 3.1, 3.5–3.7, 4.1, 4.2, 4.4, 6.1, 6.2, 6.4, 6.5 and 8.1–8.7) were recomputed, their supplier sections opened at this head, and no statement was found false, unsupported or removed; every layer and numbered section of the README on `main` is kept under its number. There is one small correction (the list of downstream consumers omits two new uses of 3.1 (2) and 8.5) and one format note, neither blocking. For the humans the scope question of earlier reviews remains, and the part of the description beyond the quoted text was not read.

## C01 — The list of downstream consumers omits that SelmerBoundsForAnticyclotomicTwists now takes the Ribet classes of 3.1 (2) and their description in 8.5 (a), (b).

A reader who wants to change 3.1 (2) or 8.5 looks under "Downstream consumers" (lines 2638–2642) and finds, for SelmerBoundsForAnticyclotomicTwists, only "§4.8 uses the local conditions of 1.1; its §§5.1 and 5.4 use main summands (1.3) and Selmer lengths …"; with the sentence "The route does not use this layer" of the opening of Layer 8 (line 2170) they would conclude that nothing outside this roadmap rests on 8.5. At this head SelmerBoundsForAnticyclotomicTwists §4.1 defines its Ribet classes as "those of CongruencesOfTwistedThetaLifts §3.1 (2)" and its *Needs* line names §3.1 and §8.5; the proof route of its §4.3 takes the universal class from §8.5 (b), and its *Needs* line names §3.1 (2) and §8.5 (a), (b). On `main` that roadmap cited only §3.1 (Ribet cocycles). No cycle arises (3.1 needs nothing, 8.5 needs 3.1).

The smallest change is one more clause in the bullet for SelmerBoundsForAnticyclotomicTwists: its §§4.1 and 4.3 use the Ribet classes (3.1 (2)) and their cocycles and universal class (8.5 (a), (b)).

## N01 — In 1.2 (3), line 361, "the form, with the sign `s(z)/z`" uses the wrong word: `s(z)/z` is a quotient, not a sign; "with the quotient `s(z)/z` (not its inverse)" would say what is meant.

## Previous findings

The previous report had no findings and no small corrections; its one format note is accounted for here.

- N01 of the previous report — not repaired: line 361 still reads "the form, with the sign `s(z)/z`"; raised again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.2 (1) criterion on traces | `R = ⊕_{e<t′} χ^e`; non-split extension of `χ` by `1` (8.1 Check) | sum: `R^∨⊗χ^{t′−1} = ⊕χ^{t′−1−e} ≅ R`; extension: traces `1+χ`, `tr(E₁₂X) = X₂₁ = 0` on upper triangular span | iff holds; trace-form clause needed | none |
| 1.2 Check with `cyc` | `t′ = 1, 2` | exponents `−(t′−1)−e`: `0` for `t′ = 1`; `{−1, −2}` against `{0, 1}` for `t′ = 2` | fails exactly for `t′ ≥ 2` | none |
| 1.3 (3) criterion (sampled) | semisimple `u`; non-semisimple `u` | semisimple: equal characters give an isomorphism (library theorem, characteristic `0`); non-split `u` has trace `1+χ`, `u ≇ 1⊕χ` | restriction to semisimple `u`, `R` is needed and stated | none |
| 1.4 (b) (sampled) | `n_m = k + m(t+1)`, `k = r+1−m` | `n_m = r + 1 + mt ≥ r + t + 1 > r_O + t_O = n_O` | `n_O ≤ 2n_m` | none |
| 1.5 (a) (sampled) | trivial `ρ`; character with `ρ − 1` generating `ℓO` | trivial: `(K_O/O)/ℓ^μ = 0`, map bijective; second: kernel `ℓ⁻¹O/O`, class of `(ρ−1)/ℓ` dies as coboundary of `ℓ⁻²` | kernel `H⁰/ℓ^μ` as stated | none |
| 2.1 (a) Checks | rank 1; constant form rank 2 | rank 1: `(−t₁)(−t₁⁻¹) = 1 = q⁰·1`; rank 2: `q·(−(1+q)) = q·(−(1+q))` | both sides agree | none |
| 2.8 (a) (sampled, headline 5) | constant form, `n = 2`, `t_{V′} = 1` | `−[X]H = 1 + q`; right side `q·(ν/ν′)·b + ν = q + 1` at `ν = ν′ = b = 1` | agrees | none |
| 3.1 (2), inclusion strict | `G` free on `γ, τ`, `ρ(γ) = −1`, `ρ(τ) = 4`, `B = ℤ/9` | `#H¹ = 81/9 = 9`; `ev_γ` in `B/2B = 0`; `ev_τ = 0` iff `c(τ) ∈ 3B`: 3 classes; zero restriction: 1 class | strict, as stated | none |
| 3.2 (b) (sampled) | `Λ = R = L`, `N = 1`, `y = 1`, `𝔞 = 0`, `b = sρ₀` | `P = b − sX`: `P(0) = b = det`, `P(ρ₀) = 0` | holds | none |
| 3.5 (sampled) | example of 3.1 with `B = ℚ₃/ℤ₃` | `ev_τ` in `B/3B = 0`, `ev_γ` in `B/2B = 0`: evaluation group is all of `H¹ ≅ B`, infinite length; restriction group `0` | hypothesis on `⟨γ, τ⟩` is the right one | none |
| 3.6 lemma (classes to cocycles) | `C′c = ∂y`, `ξ(γ) = 1`; `ξ ≡ 1` mod `p` | `(ξ(g)−1)(ξ(a)−1)y = 0` gives `(ξ(a)−1)C′c = 0`, so `Cc = 0`; trivial case `C′c = 0` | `len(Z₁/Z₁[C]) ≤ len(ℋ₁/ℋ₁[C′])` | none |
| 3.7 (b) (sampled) | hypotheses 4, 7 against 4.1 (3), 4.4 (b) | `(χ(g₀)^e−1)·C′_e = 4(χ(g₀)^e−1)²` divides `ℓ^h`; `C′_0 = C` | hypotheses met in 6.5 | none |
| 4.1 (1), restriction injective | kernel on `⟨c⟩`; `ℓ` odd | `N[2] → M_e⁺[2]` injective; `Z(g) = Z(gc) = (z(g)+z(g^c))/2`, `Z(c) = 0` | as stated | none |
| 4.2 (a), (b) (sampled) | action on `M_e^*`; real places; above `ℓ` | `cyc^e·cyc = cyc^{e+1}`, `c ↦ −1`; `H¹(⟨c′⟩, M_e) = M_e[2]`, index `≤ 2`: `2y` satisfies the conditions | reciprocity applies to `2y` | none |
| 4.2 (c) | `[F:ℚ] ≥ 4`; `ker cyc⁺` | `ℓ^{#x+[F:ℚ]−3} ≥ ℓ^{#x+1}`; `g = hc`, `cyc(h) = 1` gives `g ∈ G_ν c` | supplier hypotheses met | none |
| 4.3 (headline 4) | `J = {(e,g)}`, `#s ≤ y′²⁰`, `t′ < y′` | `#J + #s + 1 = t′#s + 1 ≤ y′²¹`; `4∏(u^e−u^k)`: `t′` factors, divides `ℓ^{t′h}` | bounds `y′h`, `y′²²h` hold | none |
| 4.4 (b) | `x^c = x` in `ℋ₁`; `e = 0` | `ev_{φ_j}x = −ev_{φ_j}x`; `2ev_{φ_j}x = 4ev_g x`; `4(χ(g₀)^e−1)x = 0`; `e = 0`: `ℋ₁ ⊆ Sha_0` | `ker θ ⊆ ℋ₁[C′_e]` | none |
| 5.2 (sampled) | constant form, rank 2 | `H = (X−1)(X−q)`: chain `(1, q, 1, 2)`, `S = 1`, `e(1) = 1` | consistent with Conventions Check | none |
| 5.5 (a) (sampled) | `J = ∅` | tied ideal `= ℓ^ν·tr[g]`; `2n!·ℓ^ν t` divisible by `ℓ^ν`, so `≡ 0`; `𝒩_∅ = Nm`, `Y_∅ = 1` | consistent with 5.4 (b) | none |
| 6.3 (sampled) | roots of `ℓ`-power order; count of places | `∏_{y ∈ μ_{ℓ^a}, y≠1}(1−y) = ℓ^a`, `a ≤ v_ℓ(n_GL)`; `4f` places × 2 signs | `8f·v_ℓ(n_GL) + 2ram` | none |
| 6.5 (headline 3) | bound of 3.7 (b) normalised; `O = ℤ₃[√3]` | `2t′(1+#s₀+2#J)+#J+1 ≤ (4t+1)(#J+#s₀+1)`; total `≤ sel+2t′ram+r′loc_ℓ+e_ℓ−2v_ℓ(n_GL)`; `4/2 = 2`, `2/2 = 1` | as stated, `h_Δ·v_ℓ(n_GL)` left over | none |
| 6.9 (b) (headline 2) | `ram = sel = e′_ℓ` | `β(O,e′,e′)+v_ℓ(n_GL) ≤ (1+2t)e′+r_O·loc_ℓ+e_ℓ+v_ℓ(n_GL) ≤ r_O·β_ℓ` | determinant bound holds | none |
| 7.1 (a) (sampled) | `a′ = 12`, `T = {2, 3}` | `2 log 2 + log 3 = log 12` | equality case | none |
| 7.2 (a) (sampled) | trivial character, `t′ = 1` | `t* = 0`, `R^c = R = R^∨`; jump `0` | type `(O, 1, {0}, X−1, ∅)` | none |
| 7.3 (b) (headline 1) | `γ_ℓ = β_ℓ log ℓ + v_ℓ(h_{U(1)}) log ℓ` | sum over `T` is the left side of 7.1 (d), `≤ B_den` | follows from 7.1, 7.2 | none |
| 8.1 (b), Check (sampled) | pairing; commuting matrices | `⟨·, R^c(g)v₂⟩ = χ^{t*}(g)⟨R(g)⁻¹·, v₂⟩`; `z(g)(χ(h)−1) = z(h)(χ(g)−1)` forces splitting | as stated | none |
| 8.5 (b), (c) | kernel of class map; three counterexamples | `∂n` Ribet iff `(I∩𝔨)n = 0`; ultrafilter limit obeys relations on finite supports; `ker ρ` not open; entry `t` not locally constant | each hypothesis needed | none |
| 8.7 (b) (sampled) | `ℓ` odd; `ℓ = 2` | `c` acts by `−1` on `M_e^*`: no fixed vector for `ℓ` odd; fixes `M_e^*[2] ≠ 0` for `ℓ = 2` | injectivity only for `ℓ` odd, as stated | none |
| C01: consumers of 3.1, 8.5 | SelmerBoundsForAnticyclotomicTwists §§4.1, 4.3 at this head and at `c5393aa` | head: *Needs* name §3.1 (2), §8.5 (a), (b); base: §3.1 (Ribet cocycles) only | consumer list incomplete | C01 |

- Record: the 8 layers and all numbered sections of the README at `c5393aa` are present under their numbers; 9 headings and Layer 4 are retitled (cocycles to classes) with the same subject, the former cocycle forms being kept in the method lines and in 8.4–8.7; no other roadmap links to a renamed heading anchor.
- Source locators: 3 cached texts opened for the attributions of 2.8, 3.2, 3.7 and 6.5 (`BellaicheChenevier2009` lines 1339–1511, Proposition 1.5.1 to Theorem 1.5.6; `Urban2001` lines 12, 96; `Minguez2008` lines 24, 88, Théorème 1); the sampled 1.3, 1.4, 1.5, 3.5, 5.2, 5.5, 6.3, 7.1, 7.2, 8.7 carry no source locator other than [ShortProof].
- Library declarations opened at the pin: 4 (`Representation.nonempty_equiv_of_character_eq_of_isSemisimpleRepresentation` in `TauCeti/RepresentationTheory/Semisimple.lean`; `Submodule.minorsIdeal` and `TauCeti.fittingIdeal_eq_minorsIdeal_ker` in `TauCeti/RingTheory/FittingIdeal/Basic.lean`; Mathlib `Representation.IsSemisimpleRepresentation` in `Mathlib/RepresentationTheory/Semisimple.lean`).
- Cross-roadmap citations resolved at this head or on `main`: 38 sections of 14 roadmaps, the statements read for GaloisRepresentationsOfUnitaryEigenforms §§2.1, 8.4, 9.2, 9.3, 10.7, IdelicReciprocityCountsAndCyclotomicClassGroups §§3.1, 3.2, 4.5, 4.6, 10.6, 10.7, SelmerBoundsForAnticyclotomicTwists §§4.1, 5.4, 6.1, CrystallineRepresentationsAndKisinModules §4.2 (c), ArithmeticGaloisRepresentations §7.4, IntegralHeckeAndGaloisDeterminants §1.4 and SelmerIwasawaCohomology §2.18; the others by heading.
- Section-level supply between this roadmap and SelmerBoundsForAnticyclotomicTwists followed in both directions (1.1, 1.3, 6.2, 7.3, 8.4 against its §§3.1, 4.1, 4.3, 4.7, 5.4, 6.1): no cycle.
- Dependency check: `depcheck: 48 roadmaps, 213 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` ends with no output; the file has a docstring and an empty namespace, so there is no declaration to probe and no signature to compare. The automatic checks all passed. No file outside the ShortGRH family is changed.
- Pull-request text: every sentence of the paragraph on this roadmap (1.2 (1), 1.3 (3), 8.1, the *Needs* lines of 1.1, 1.2, 1.3, 4.4, 6.2, 6.5, the Tau Ceti contract, 4.3, 6.5) agrees with the head.

Overlap check: read SelmerBoundsForAnticyclotomicTwists, GaloisRepresentationsOfUnitaryEigenforms, IdelicReciprocityCountsAndCyclotomicClassGroups and the ShortGRH index; Ribet classes: owner this roadmap (3.1 (2)), cited by SelmerBoundsForAnticyclotomicTwists §4.1; Selmer groups of classes, odd Selmer groups and the tame exponent: owner GaloisRepresentationsOfUnitaryEigenforms §§8.4, 9.2, cited here; relation settings and dual Selmer classes: owner IdelicReciprocityCountsAndCyclotomicClassGroups §4.5, cited here.

Source independence: changed passages only; 4 passages (the origins of 2.1, 2.8, 3.7 and the paragraph *In standard terms* of 6.5) compared with 3 sources, none shared; largest share of the locators [ShortProof], a code repository, not in the cache; largest published share BellaicheChenevier2009; no layer added, removed or reordered, so contents not compared.

Research link: 6.5 is Ribet's method bounded by Selmer lengths, after Bellaïche–Chenevier (2009) and Urban (2001); 2.1 and 8.1 compare with the conjugate self-duality of Galois representations of unitary groups (Chenevier–Harris 2013); 2.8 rests on Mínguez's explicit Howe correspondence (2008). Rests on README 2.1, 2.8, 6.5, 8.1 and BellaicheChenevier2009 §1.5.

## Not verifiable

- [ShortProof], the Lean repository the README follows: not in the sources cache, so the method lines and the statements "particular to this proof" were not compared with it.
- Darmon, Diamond and Taylor (1995), Theorem 2.19, and Gras and Munnier (1998), cited in the origin of 4.2 (untouched lines): not in the sources cache.
- Chenevier and Harris (2013), cited in 2.1 and 8.1: not in the sources cache.
- The description is quoted up to the middle of the paragraph on SecondMomentsOfPoincareSeries; its section "Selmer groups of cohomology classes in five roadmaps", which should state the retitled headings (Layer 4, 4.1, 4.2, 6.2, 6.4, 8.5, 8.6, 8.7) and the restated 1.5, 3.1, 3.5–3.7, 4.1–4.4, 6.1–6.5, was not read.

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the README's main reference is [ShortProof], a Lean repository at a fixed commit (README References), and its Summary opens with the Riemann hypothesis for Dirichlet `L`-functions.
- Not tested: the wording of the changed passages was not compared against [ShortProof], the source with the largest share of the locators, because it is not in the sources cache.
- Not tested: the description's section on Selmer groups of classes lies beyond the quoted text; whether it names the nine retitled headings of this folder was not checked.
