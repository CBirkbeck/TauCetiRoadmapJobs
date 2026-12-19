# Review of AlgebraicCobordismAndDegreeFormulas (pull request #7211 at d9015e3)
**Verdict:** needs changes

**Summary.** Needs changes, for one finding (P2): the new Chern-number item of §4.1 pairs classes with the fundamental class of a stably complex manifold and uses the boundary identity for a null-bordism, and no cited section supplies either. All four findings and all six small corrections of the previous review are repaired. There are two small corrections and two format notes. For the humans: Levine–Morel, the most-cited source, could still not be read, and this folder can only merge after the pull request that adds MotivicHomotopyAndCobordismDictionary.

## R01 (P2) — The Chern-number item of §4.1 uses the fundamental class of a closed stably complex manifold, and the boundary identity for a null-bordism, with no supplier cited for either

The item (lines 866–883) is a target this roadmap owns, and both its statement and its route stand on homology classes that an implementer cannot find from the text. The statement pairs `c_α(ν_M)` with "the fundamental class `[M]` of the orientation its stably complex structure defines"; the route says that `[M]` "is the boundary of the relative fundamental class of `W`".

The `*Needs:*` line of §4.1 (lines 885–886) cites BordismFormalGroups §§2.1, 2.3, TangentialBordism §§2.2, 3.1, 5.4 and CharacteristicClasses §§3.2, 7.3. I opened each on main: none constructs a fundamental class or states the boundary identity. The owners exist. TangentialBordism §3.4 ("Orientation maps") builds `f_*[M, ∂M]` and proves that, for a compact oriented witness `W`, the boundary map sends `[W, ∂W]` to `[∂W]`, whose image in the homology of `W` vanishes; it takes the classes from AlgebraicTopology §6.3 ("Homological orientation and fundamental classes"). TangentialBordism §3.4 is stated for oriented and unoriented bordism, so the orientation underlying a stably complex structure has to be named as well (TangentialBordism §5.4 compares stably complex tangent and complex normal structures).

The smallest change: add TangentialBordism §3.4 and AlgebraicTopology §6.3 to the `*Needs:*` line of §4.1, to the Dependencies of Layer 4 (lines 1114–1116) and to the supplier contracts, with one clause in the item saying which section gives the orientation of a stably complex manifold.

## C01 — The Corollary of §1.3 is stated "given §2.4", and §4.1 uses it, but the `*Needs:*` line of §1.3 does not list §2.4

The basis of `ω_*(k) ⊗ ℚ` by products of projective spaces (lines 374–375) rests on `Ω_*(k) ≅ 𝕃`, and the new route of §4.1 takes its rational generators of `MU_{2*}` from it. The `*Needs:*` line (line 377) lists §§1.1, 1.2 and ResolutionOfSingularitiesCharacteristicZero §7.5 only, so the schedule read from those lines places the Corollary before the theorem it depends on. §2.4 needs §§1.1, 1.2, 2.1, 2.2, so adding §2.4 to line 377 creates no cycle.

## C02 — `metadata.toml` has the topic `math.AG` and no `core = true` line

The roadmap is algebraic geometry, a core area, and the content repository's README asks a core roadmap to say so after its topic (SchemeAndStackFoundations, also `math.AG`, has the line). Without it, workers that choose a roadmap for themselves pass this one over. Add `core = true` as the second line.

## N01 — The Chern-number item of §4.1 carries no source locator

The References already list Milnor–Stasheff §16 for the classes `s_d`; a locator for the bordism invariance of Chern numbers (there, or in Stong) at the item would let a reader check the statement without following the route.

## N02 — In the Check of §1.1 (lines 296–298) "two smooth fibres of a projective morphism `Y → X × ℙ¹`" leaves out that `Y` is smooth and that the fibres lie over regular values

The clause that follows ("zero schemes of transverse sections") fixes the meaning, but read literally the phrase admits `Y = E ⊔ ℙ¹` with one component over `0` and the other over `∞`. Levine and Pandharipande (§0.5) say "smooth over `0` and `∞`" with `Y ∈ Sm_k` of pure dimension; the same words would do.

## Questions for the author

- §3.2 cites Levine–Morel Theorem 4.4.23 for Rost's degree formula and §3.3 cites Theorem 4.4.24 for the higher degree formula. Haesemeyer and Weibel give "Thm. 4.4.23" at both places (proof of Theorem 8.9, and the sentence before Theorem 8.12; HaesemeyerWeibel lines 4552 and 4594). Which number does the higher degree formula carry in the version the References describe? I could not read Levine–Morel.

## Verified sound

Previous findings, at this head:

- R01 (two owners of oriented theories and of the construction of `Ω_*`): repaired. §§0.1, 0.2, 1.1 now say "are those of MotivicHomotopyAndCobordismDictionary §0.1", "From the dictionary: …", "the four steps of the construction in MotivicHomotopyAndCobordismDictionary §1.1"; the ownership list hands them over (lines 1154–1157). I read the dictionary's §§0.1–0.3 and 1.1 at its head 40a30eb: same axioms, same laws, same four steps, same conventions for `ℙ(E)` and the Lazard grading.
- R02 (Chern numbers of a stably complex manifold unsupplied): repaired as a target of §4.1 with a route (lines 866–883); the route's own missing supplier is R01 above.
- R03 (false Check in §1.1): repaired, "maps onto `Ω_*(X)` … The map is not injective in general" (lines 296–304); the elliptic-curve witness is correct (row below).
- R04 (headline without "holomorphic"): repaired, "compact complex manifolds with holomorphic `(ℤ/ℓ)^n`-actions" (line 51).
- C01–C06, N01: repaired. The two one-line theorems are gone from `Suggested.lean` and its docstring says why; the law's second variable is `w`; step 5 says "Landweber exact at `ℓ`"; the torsor attribution is gone; the docstring names the three missing carriers; the description no longer says "layers following"; §§3.2–3.3 name every Lean declaration.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 oriented theories, Borel–Moore functors | dictionary §0.1 at 40a30eb | axioms (D1), (D2), (A1), (A2), (PB), (EH) match the four listed here; `c₁ = s^*s_*(1)` | holds | none |
| 0.2 formal group law, K₀ Checks | ℙ¹; O(1), O(2) | `c₁(O(2)) = 2c₁(O(1)) − βc₁² = 2c₁(O(1))`; `π_*(1) = χ(O)β = β`; dictionary (iii)–(vi) match | holds | none |
| 1.1 Check, naive quotient | `X = Spec ℂ`, elliptic `E` | fibres over regular values diffeomorphic, so component count descends; `1` on `[E]`, `[E] = (1−1)[ℙ¹] = 0` | holds | N02 |
| 1.2 divisor and blow-up formulas | conic in ℙ² | `[C] = 2[ℙ¹] − [ℙ¹]`; `a₁₁ ↦ 2b₁`, `s₁(ℙ¹) = 2` | holds | none |
| 1.3 double point cobordism | conic pencil; genus drop | `[conic] = [ℙ¹]+[ℙ¹]−[ℙ¹]`; `(2−g)+1−2 = 1−g`; LP §§0.3–0.5, Thms 1–2, Cor. 3 read | holds; Corollary needs §2.4 | C01 |
| 2.1 localization (headline) | ℙ¹ ⊃ pt | `Ω_*(k) → Ω_*(k) ⊕ Ω_{*−1}(k) → Ω_{*−1}(k) → 0` | holds | none |
| 2.2 homotopy, bundle formula (headline) | ℙ^n, 𝔸^N | free on `ξ^j(1)`, `0 ≤ j ≤ n`; `Ω_m(𝔸^N) = 0` for `m < N` | holds | none |
| 2.3 universality (headline) | `K₀[β,β⁻¹]`, `Spec k` | `ϑ[Y] = χ(O_Y)β^{dim Y}`; `CH`: `deg(Y/f(Y))[f(Y)]` | holds | none |
| 2.4 `Ω_*(k) = 𝕃` (headline) | degree 2; hypersurface step | (9,3), (8,4): det 12; additive law gives `e[ℙ^n] = 0`, `[E_i] = b^r = 0` | holds | none |
| 2.5 Chow, K₀ (headline) | degree 0, ℙ^n | `𝕃_{>0}Ω_*` zero in degree 0; `[ℙ^n] ↦ β^n`, `↦ 0` in CH | holds | none |
| 3.1 general degree formula (headline) | point; ℙ¹; pointless conic | `I(pt) = 0`; `I(ℙ¹) = 𝕃`; `I(conic) = 2𝕃` | holds | none |
| 3.2 `s_d`, Rost (headline) | ℙ^d; degree-`e` hypersurface; `e = ℓ` | `d+1`; `e(d+2−e^d)`; `s/ℓ = ℓ^ν+1−ℓ^d ≡ 1`; Merkurjev 7.11, 8.2 read | holds | none |
| `sNumber` sign | `[ℙ¹] = −a₁₁` | `λ(x+y)` gives `a₁₁ ↦ 2b₁`; `−(−2) = 2 = s₁(ℙ¹)`; `c_{(d)}(−T) = −s_d` | holds | none |
| 3.3 `t_{d,r}`, higher formula (headline) | `ℓ=2,n=1`; `i=1` step; `X×X` | `[2](u) = vu²`; `t_{1,1}(ℙ¹) = −1 = 1`; closed point degree divides `deg h`; rational generic point | holds | none |
| `HeightHom`, five theorems | `n = 0`; `d ∤ i` | order `1` impossible in char `ℓ`, so `n ≥ 1` needed and assumed; `ψ(𝕃_i) = 0` kills decomposables of `𝕃_d` | holds | none |
| 4.1 realization, Chern numbers | ℂℙ^n; reversal | `s_n = n+1`; `−⟨s_d(ν),[M]⟩ = ⟨s_d(TM),[M]⟩`; two ring maps agree on `[ℂℙ^n]`, target torsion-free | holds; `[M]` unsupplied | R01 |
| 4.2 tom Dieck (headline) | `n=1` free; ℂℙ^{ℓ−1} | `ℓ ∈ (ℓ)`; kernel `([ℓ](x)/x)`, augmentation `ℓ`; `s_{ℓ−1} = ℓ`, not in `ℓ²ℤ`; Chern numbers `∏C(ℓ,α_i)` | holds | none |
| 4.3 fixed point equivalence (headline) | ℂℙ¹, torus, `ℓ=2` | 2 and 4 fixed points; `s₁ = 4, 0` both `≡ 0 mod 4`; `m/2 = g+1−2h ≡ 1−g` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | MotivicHomotopyAndCobordismDictionary §0.1 | yes, at the open head 40a30eb | yes | theories, morphisms, transversality, `c₁` |
| 0.1 | SchemeAndStackFoundations §5.4 | yes | yes | projective bundles |
| 0.2 | MotivicHomotopyAndCobordismDictionary §§0.2, 0.3 | yes | yes | (iii)–(vi); both examples over any field |
| 0.2 | SchemeAndStackFoundations §§5.4, 5.7 | yes | yes | Chern classes in Chow groups; `K₀` |
| 1.1 | MotivicHomotopyAndCobordismDictionary §1.1 | yes | yes | four steps with the operations on each |
| 1.2 | SchemeAndStackFoundations §§4.17, 5.5 | yes | yes | |
| 1.3 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | |
| 2.1 | ResolutionOfSingularitiesCharacteristicZero §§5.2, 6.2, 7.5 | yes | yes | |
| 2.2 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | |
| 2.3 | MotivicHomotopyAndCobordismDictionary §§0.1, 0.2 | yes | yes | |
| 2.3 | SchemeAndStackFoundations §5.5; ResolutionOfSingularitiesCharacteristicZero §§5.2, 7.5 | yes | yes | |
| 2.4 | SchemeAndStackFoundations §§5.4, 5.6, 5.8; ResolutionOfSingularitiesCharacteristicZero §§5.2, 7.5; WeakFactorizationOfBirationalMaps §8.5 | yes | yes | §8.5 read again: proper birational maps of regular quasi-excellent ℚ-schemes |
| 2.5 | SchemeAndStackFoundations §§5.1–5.3, 5.6–5.8; ResolutionOfSingularitiesCharacteristicZero §§5.2, 7.5 | yes | yes | |
| 3.1 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes | yes | read again: projective, birational, isomorphism over the regular locus |
| 3.2 | SchemeAndStackFoundations §§4.13, 5.4, 5.6, 5.7, 5.8 | yes | yes | Bertini, Chern classes, GRR for Merkurjev's route |
| 3.3 | BordismFormalGroups §§3.1, 3.2, 5.3 | yes, on main and at 40a30eb | yes | |
| 4.1 | BordismFormalGroups §§2.1, 2.3 | yes | yes | |
| 4.1 | TangentialBordism §§2.2, 3.1, 5.4 | yes | yes for what they are cited for | §3.1: inverses by reversal; §5.4: `Ω^U ≃ MU`; no fundamental class (R01) |
| 4.1 | CharacteristicClasses §§3.2, 7.3 | yes | yes | §7.3: `c(Tℂℙ^n) = (1+h)^{n+1}` |
| 4.2 | BordismFormalGroups §§2.1, 2.3, 5.3; TangentialBordism §§2.2, 5.4; CharacteristicClasses §3.0 | yes | yes | |
| 4.3 | TangentialBordism §§2.2, 3.1, 5.4 | yes | yes | |

- Downstream use: Rost's degree formula (NormVarietiesAndRostVarieties, lines 146 and 530), 6 clauses: characteristic zero → Layer 3 standing hypothesis; `W`, `X` smooth projective of dimension `ℓ^ν − 1` → Conventions, §3.2; `deg(f)` → Conventions; `s_d` → §3.2 with SchemeAndStackFoundations §§5.4, 5.6; zero-cycle hypothesis → Conventions; congruence → §3.2 via §§3.1, 2.4 and `TauCeti.LazardRing.lazardGcd_dvd_coeff_single_hurewicz`. Not statable in Lean at the pin (no Chern classes in the pinned Chow groups; no file of the Chow directory mentions them).
- Downstream use: higher degree formula (NormVarietiesAndRostVarieties, line 530), 6 clauses: tower → §3.3; generic-fibre zero-cycles → Conventions; `ψ` → `HeightHom`; `t_{d,r}` → `HeightHom.tNumber`; `I(X)` → §3.1; `ψ(I(X)) = 0` → §3.3 route.
- Downstream use: equality of `t_{d,r}` for fixed point equivalent varieties over a field of characteristic zero (NormVarietiesAndRostVarieties, lines 47, 144, 1116), 5 clauses: `G = (ℤ/ℓ)^n` → §4.3; fixed point equivalence → §4.3 definition; realization → §§4.1, 4.3; `[X] − [Y] ∈ I_n` → §4.3 ← §4.2; the `s_d` corollary → §3.3 property 3. MotivicSteenrodOperations (lines 748, 927, 990) uses `s_d(Y)` of §3.2 over any field → §3.2 items 1–4.
- Overlap check: read MotivicHomotopyAndCobordismDictionary, BordismFormalGroups, StringOrientation, VirtualFundamentalClassPartII. Oriented cohomology theories, their formal group laws, `CH^*`, `K₀[β, β⁻¹]` and the construction of `Ω_*`: owner MotivicHomotopyAndCobordismDictionary, cited here. The Lazard ring and height ideals: Tau Ceti and BordismFormalGroups, cited here. Nothing else is shared; the dictionary's §1.1 cites localisation, universality and `Ω_*(k) = 𝕃` without proving them, and they are owned here.
- Source locators checked against the text: Haesemeyer–Weibel 14 (Theorem 8.9 and its proof, Remark 8.9.1, Construction 8.10, Definition 8.11, Theorem 8.12 and proof, Lemmas 8.13, 8.14, Definition 8.15, Theorem 8.16, Corollary 8.17, and its citations of Levine–Morel 2.5.11, 3.2.7, 4.3.7, 4.4.2, 4.4.4, 4.4.19, 4.4.22(3), 4.5.1); Levine–Pandharipande 7 (§§0.1, 0.3, 0.4, 0.5, Theorems 1 and 2, Corollary 3); Haution 14 (2.3.1–2.3.3, 2.3.8, 2.3.15, 3.1.3, 5.1.1, 5.1.3, 5.1.5, 6.1.4, 6.1.5, 6.1.10, 6.2.4, 6.2.6, 7.1.3); Merkurjev 6 (7.5, 7.7, 7.8, 7.9, (7.10), 7.11, 8.2).
- Library declarations opened at the pin: `FormalGroup.IsLandweberRegular` (`Height/Regular.lean`, quantified over all primes, as the README now says), `lazardGcd_dvd_coeff_single_hurewicz`, `coeff_single_hurewicz_generator`, `coeff_single_hurewicz` (`LazardRing/Hurewicz.lean`), `FDRep.scalar_product_char_eq_finrank_equivariant` and `FDRep.char_iso` (Mathlib `RepresentationTheory/Character.lean`), `MonoidAlgebra.Submodule.exists_isCompl` (`Maschke.lean`); the other 14 cited names found in the files the contracts give.
- Cross-roadmap citations resolved: 21 rows above, to 7 roadmaps (6 on main, 1 at its open head), plus the consumer citations in NormVarietiesAndRostVarieties and MotivicSteenrodOperations at this head.
- Automatic checks: dependency check `depcheck: 50 roadmaps, 175 edges, 0 problem(s)`. Section check: six lines, all for MotivicHomotopyAndCobordismDictionary (set aside below); no cycle, no section without needs. No change outside the pull request's own roadmap folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else. The eight elaborated signatures match §§3.2–3.3 (all binders explicit in each declaration). One-tactic probe on a copy of the file: `simp`, `simp [HeightHom.tNumber]`, `infer_instance` and `aesop` close none of the five theorems.

Source independence: 16 passages compared with 4 sources (Haesemeyer–Weibel Theorems 8.9, 8.12, 8.16, Lemma 8.14, Definitions 8.11, 8.15; Levine–Pandharipande §§0.3, 0.4, 0.5; Haution 2.3.2, 5.1.3, 6.1.10, 6.2.6; Merkurjev 7.7, 7.11, 8.2), none shared beyond definitional phrases of about a dozen words (the double point degeneration); largest share Levine–Morel, about 75 of about 140 locators, text and table of contents not read; contents compared with Haesemeyer–Weibel Chapter 8: Layers 3–4 use its §§8.2–8.4 in the order §3.1 → §3.2 → §3.3 → §4.3 that the needs force, Layers 0–2 have no counterpart: independent as far as checked.

Research link: Layers 3–4 are the degree formulas and the fixed-point theorem that Haesemeyer–Weibel (2019, Chapter 8) use in their Theorem 10.12 and Proposition 10.14 to show that norm varieties are `ν_{n−1}`-varieties, in the proof of the norm residue theorem of Rost and Voevodsky; this rests on the opening of their Chapter 8, which I read, and on the README.

Scope: mainstream mathematics — headline targets in Levine–Morel (Springer Monographs in Mathematics, 2007), Haesemeyer–Weibel (Annals of Mathematics Studies 200, Princeton, 2019), Levine–Pandharipande (Invent. Math. 176, 2009, Springer record), Merkurjev (Contemp. Math. 300, AMS, 2002), tom Dieck (Topology 9, 1970); listings checked by search; no cited author is the pull request's author.

## Not verifiable

- Levine–Morel, *Algebraic Cobordism* (Springer, 2007): paywalled, and no legal copy of the book or of the preprint the References describe was found (arXiv math/0304206 is Levine's survey). About 75 locators are unchecked, including those of the sample's 0.1, 0.2, 1.2, 2.1–2.5 and 3.1–3.3. Eight of its numbers were cross-checked against Haesemeyer–Weibel's citations (listed above); Theorem 4.4.24 could not be (see the question).
- tom Dieck's two papers (Topology 9, 1970), Floyd (Topology 10, 1971): paywalled; the theorem of §4.2 was checked through Haesemeyer–Weibel Lemma 8.14 and Haution Theorem 7.1.3 and Proposition 6.2.6.
- Quillen 1971, Milnor–Stasheff, Ravenel, Landweber 1970: background citations outside the sample, not fetched.

Automatic checks set aside as false positives: the section check reports the six citations of MotivicHomotopyAndCobordismDictionary (README lines 161, 194 twice, 289, 501 twice) as naming no roadmap. It reads main, where that roadmap is not yet; it is added by the open pull request #6633 of another author, it stands directly before this roadmap in the merge order, and §§0.1–0.3 and 1.1 exist at its head and state what is used. The search for Lean names lists the five `HeightHom.*` names of §3.3 as found in no library; they are this roadmap's own and `Suggested.lean` declares them.

## Source issues

- **Error** in HaesemeyerWeibel at the proof of Theorem 8.12, p. 108 (authors' version of 27 June 2018): the source says the degree of the closed point η equals deg(f_i); it should be that deg(η) divides deg(f_i), since Z may map onto its image with degree greater than one; affects nothing.
- **Gap** in HaesemeyerWeibel at the proof of Lemma 8.14, p. 109: the source takes I(n) generated by ℓ and any manifolds M_i of dimension ℓ^i − 1 generating MU_* modulo decomposables; the M_i must also have all Chern numbers divisible by ℓ (Haution, 2.3.1 and Proposition 2.3.8) to generate the invariant ideal; affects nothing.

## For the human reviewers

- Not tested: Levine–Morel, *Algebraic Cobordism* (about 75 of about 140 locators, the largest share) could not be read legally; wording and arrangement were not checked against its text or its table of contents.
- Merge order: this README cites MotivicHomotopyAndCobordismDictionary §§0.1–0.3, 1.1, added by the open pull request #6633. The description's prose says that pull request merges first; its generated merge-order block says no open pull request must.
