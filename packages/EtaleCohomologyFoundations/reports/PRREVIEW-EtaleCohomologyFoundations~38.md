# Review of EtaleCohomologyFoundations (pull request #9832 at 0baf534)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 100 changed lines since `8c4420f`. I read both added sections (§F.0.A3, specialization maps and the criterion for finite locally constant sheaves; §F.9, compact support on a curve as a fibre over the henselian local fields) and the added References entry against Stacks Section 59.75, Milne's *Arithmetic Duality Theorems* II §2, the pinned libraries, the supplier sections they cite and the consumers that cite them, and checked each remark of the previous review against this head. The previous finding (the false clause of the third Check of §F.9) is repaired, as are three of its small corrections; no finding remains, so the folder is accepted. There is one small correction, on untouched text, and no format note; nothing is left for a human to decide.

## C01 — Untouched text: `README.md`, the *Needs:* line of §F.0.1 (line 152), lists SchemeAndStackFoundations sections after a singular sign

The line reads "SchemeAndStackFoundations §1.1 (`sheaf_stack`, for étale descent of sheaves), §§2.1, 2.9". The tools that read these lines could take `2.9` for this roadmap's own id if the roadmap ever gains a section of that number, and the supplier edge would be lost. The line is the same at the merge base, so this pull request did not write it; it belongs in a separate pull request. "SchemeAndStackFoundations §§1.1 (`sheaf_stack`, for étale descent of sheaves), 2.1, 2.9" would do.

## Previous review

- R01 — repaired: the third Check of §F.9 now ends "the third term would contain the independent Kummer classes of all `T − a`, so it would be infinite" (lines 1388–1390), true for every separably closed `k` (the classes of `T − a`, `a ∈ k`, are independent in `k(T)^×/ℓ` by their valuations, and `k` is infinite).
- C01 — not repaired: deferred (D01).
- C02 — repaired: `## References` gains "J. S. Milne, *Arithmetic Duality Theorems*, second edition, BookSurge, 2006, II, Proposition 2.3 (d) and Lemma 2.4, pp. 166–167" (line 2539); edition, publisher, year and pages agree with the book's title page and running heads.
- C03 — repaired: line 688 now says "for affine `X = Spec R`, with `s` given by an algebra map `R → Ω`, this is Tau Ceti `TauCeti.StrictHenselization.neighbourhoodLimitConeIsLimit`, and in general it follows after restricting to an affine open neighbourhood `W`", which is the declaration's generality; the cofinality claim holds (for an étale neighbourhood `(V, v)`, an affine open of `V ×_X W` containing `v` refines it).
- C04 — repaired: the list of properties to prove now includes compatibility with pullback, "for a morphism `g : X' → X`, a geometric point `s'` of `X'` and a geometric point `t'` of `X'^sh_(s')` …" (lines 695–699), with Stacks, Lemma 59.75.4 (Tag 0GJ6), whose statement it matches.
- C05 — not repaired: untouched text, carried as C01 above.

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| §F.0.A3 sp on a constant sheaf | constant sheaf on a set `S`, any pair `(s, t)` | `F_s = S`, `F_t = S`, sp is `id_S` | as stated | none |
| §F.0.A3 sp under pullback (new clause) | `g = id`; `g` an étale neighbourhood `V → X`; `F` constant | `g = id`: same map; `V → X`: `V^sh_v = X^sh_s`, sp of `F|V` is sp of `F`; constant: `id_S` both sides | agrees with Stacks 59.75.4 | none |
| §F.0.A3 limit over neighbourhoods (changed clause) | `X = Spec R`; `X` non-affine, `W` affine open at `s` | affine: Tau Ceti declaration for `R → Ω`, `Ω` separably closed field; general: `V ×_X W` contains `v`, affine opens cofinal | as stated | none |
| §F.0.A3 Check 1 | `j_!(ℤ/2)`, `j : 𝔾_m → 𝔸¹`, `s` over `0`, `t` generic | `F_s = 0`, `F_t = ℤ/2`; sp `0 → ℤ/2` not bijective; not locally constant | both sides of the criterion false | none |
| §F.0.A3 Check 2 | `X = Spec k`, finite discrete `G_k`-set `M` | `O^sh = k^sep`, one point; sp bijective; `M` trivial over a finite separable `L` | both sides true | none |
| §F.0.A3 Check 3 | constant sheaf on `ℕ` | sp bijective, stalks infinite; locally constant, not finite locally constant | finiteness needed | none |
| §F.0.A3 criterion for `Λ`-modules | `Λ = 0`; `Λ = ℤ`, constant `ℤ`; `Λ = ℤ/ℓ`, `j_!Λ` | zero sheaf: both true; `ℤ`: both true; `j_!Λ`: both false | agree | none |
| §F.0.A3 route: `E = V` | `V` affine étale over `X`, components not through `v` removed | each remaining point lies on a component through `v`; its generic point generizes `v`, the point specializes it | `E = V` | none |
| §F.9, `r = 0` (Check 1) | `U = X` proper | fibre of `RΓ(X,F) → 0` is `RΓ(X,F)`; `RΓc = RΓ` by lowerShriekIso | agree | none |
| §F.9, `𝔸¹ ⊂ ℙ¹`, degree 0 (Check 2) | `F = ℤ/ℓ` | `ℤ/ℓ → ℤ/ℓ` identity, kernel `0`; `H⁰(ℙ¹, j_!ℤ/ℓ) = 0` | agree | none |
| §F.9 Check 3, degree 2 | `k` separably closed, `ℓ ≠ char k` | `H¹(𝔸¹) = H²(𝔸¹) = 0`; `K^h×/ℓ = ℤ/ℓ` (units `ℓ`-divisible); `H²c = ℤ/ℓ`; duality `ℤ/ℓ(−1)` | agree | none |
| §F.9 Check 3, last clause (changed) | `k = k̄`; `k = 𝔽_p(s)^sep` | `k(T)^×/ℓ = ⊕_π ℤ/ℓ` over monic irreducibles; the `T − a` span an infinite subgroup, proper when `k` is imperfect | "contains … infinite" true in both | none |
| §F.9, `𝔾_m ⊂ ℙ¹`, `k = k̄` | `F = ℤ/ℓ`, ends `0`, `∞` | diagonal `ℤ/ℓ → (ℤ/ℓ)²`; `T ↦ (1, −1)`; `H¹c = H²c = ℤ/ℓ`; Euler characteristic `0` | agrees with duality | none |
| §F.9 route | triangle of §0.7 for `K = Rj_*F`; henselian pair `(O^h, m)`; limit of affine étale neighbourhoods | `j^*Rj_*F = F`; `R^q j_*F` torsion; `Spec O^h ×_X U = Spec K^h` (DVR) | each step has its supplier | none |
| §F.9 against Milne | ADT II §2: `k` finite, `K_v` from `O^h_v`; 2.3 p. 166, 2.4 p. 167 | README says `k` finite there and the fibre is the definition | match | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §F.9 | SchemeAndStackFoundations §2.11 | yes, on main | yes: `finite_pushforward_exact` (finite `f`: `f_*` exact, `R^q f_* = 0` for `q > 0`), used for `i : Z → X` | unchanged by this pull request |
| §F.9 | SchemeAndStackFoundations §2.15 | yes, on main | yes: `gabber_affine_proper_base_change` (henselian pair, torsion abelian sheaf) and `etale_cohomology_limits` (qcqs, affine transition maps) | applied to `(O^h, m)` and to the affine étale neighbourhoods of `x_i` |

Downstream use: AbelianDualityOnTori §1.13 (`H^i(C(F)) ≅ H^i_c(U_p, F_U)`), 4 clauses: complement of `0, ∞` in proper `ℙ¹` with DVR local rings → §F.9 hypotheses; `F_U` torsion → §F.9's torsion stalks; `H^i_c` → §F.2.5; fibre over `K^h_v` → §F.9.
Downstream use: AbelianDualityOnTori §1.2 (lisse sheaves on a locally noetherian scheme through specialization maps), 3 clauses: locally noetherian `X` → §F.0.A3's hypothesis; finite stalks → first criterion; bijective sp → first criterion.

Overlap check: read ClassicalAdicEtaleCohomology, EtaleDualityAndPerverseSheaves, LefschetzPencilsAndVanishingCycles; nothing shared. Stacks tags 0GJ7 and 0GKC are cited only here and by the consumer AbelianDualityOnTori; the fibre description of compact support is stated only here (ArithmeticGaloisDuality and FunctionFieldLeadingTerms cite it). The pinned Mathlib and Tau Ceti have no specialization maps of étale stalks. The one shared id is D01.

- Changed lines read: 100 (100 insertions, 0 deletions); since the head the previous review read, 18 insertions and 10 deletions, all in §F.0.A3, the third Check of §F.9 and the References. All 8 layers keep their ids and titles; no item is removed; `Suggested.lean` and `metadata.toml` (`core = true`) are unchanged. Of the seeded sample (0.5–0.11) only §0.7 is touched by the change, as a citation of §F.9; it states the triangle `j_!j^*K → K → i_*i^*K` for every closed `i` and any ring `Λ`.
- Added list line (References, line 2539): true, names only the book §F.9 cites, with its locator; no statement, instruction or gap. No hidden text in the added lines.
- Source locators checked against the text: 7. Stacks Section 59.75 (0GJ2), Remark 59.75.3 (0GJ5), Lemma 59.75.4 (0GJ6), Lemmas 59.75.5 (0GJ7) and 59.75.6 (0GKC) (`stacks-0F1P` lines 6174–6262); Milne ADT II Proposition 2.3 (d), p. 166, and Lemma 2.4, p. 167 (`MilneADT` lines 6177–6213); second edition, BookSurge 2006 (`MilneADT` lines 6–28).
- Library declarations opened: Tau Ceti `TauCeti.StrictHenselization.neighbourhoodLimitConeIsLimit` (`TauCeti/AlgebraicGeometry/Sites/Etale/PointedAffine/Basic.lean`, for `R`, `Ω` with `[IsSepClosed Ω] [Algebra R Ω]`); Mathlib `AlgebraicGeometry.Scheme.isConservative_pointSmallEtale` (`Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean`).
- Cross-roadmap citations resolved: SchemeAndStackFoundations §§2.11, 2.15 on main; own §§0.7, F.0.1, F.2.5; consumers AbelianDualityOnTori and ArithmeticGaloisDuality at this head, FunctionFieldLeadingTerms at its open head.
- Automatic checks: every check passed. `depcheck: 168 roadmaps, 1147 edges, 0 problem(s)`; `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD block)`; no supplier gap; no fingerprint of an existing unit changes.
- Elaboration: `Suggested.lean` elaborates with 6 `sorry` warnings and nothing else; the added sections declare nothing and name no backticked declaration of this roadmap's own.
- Pull request text: the description names §F.0.A3 and §F.9 with their subjects, the one References entry for Milne's book, that nothing else in this folder changes, and the other §F.9 of the TwistedBundlesAndHermitianPencilsPartIV pull request; the head agrees. Nothing changes outside the pull request's three folders. Filed text: none found.

Source independence: changed passages only: 8 passages compared with 2 sources (Stacks Section 59.75, Milne ADT II §2), none shared. The proof sketch of §F.0.A3 follows the order of steps of Stacks' proof of Lemma 59.75.5, which the argument forces, in its own words; the route of §F.9 differs from Milne's (localization triangle and Gabber's theorem against excision). No layer is added, removed or reordered, so the contents were not compared.

Research link: the roadmap builds the étale cohomology of SGA 4 (Artin, Grothendieck, Verdier, 1972–73) and SGA 4½ (Deligne, 1977) behind the Weil conjectures. The added §F.9 puts Milne's compact support (*Arithmetic Duality Theorems*, 1986; 2006, II §2) in scheme form, which AbelianDualityOnTori uses toward the Birch–Swinnerton-Dyer formula over function fields. This rests on the README and Milne II §2.

Scope: mainstream mathematics — headline targets in SGA 1 (Springer LNM 224, 1971; SMF re-edition) and SGA 4; the added sections rest on Milne, *Arithmetic Duality Theorems* (Academic Press 1986; BookSurge 2006) and Stacks 0GJ7/0GKC. Venues of SGA 1 and Milne read on cached title pages; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Milne's pages 166–167 were read in the author's electronic second edition; the printed BookSurge volume was not opened.

## Source issues

- none

## For the human reviewers

- none
