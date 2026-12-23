# Review of TypeAFusionReconstruction (pull request #6695 at f341d9f)

**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired and no finding remains. The recovery step of §2.1 now uses the four weights and is correct; two sentences added with it are loosely scoped (the even-N recovery holds for a fixed spherical structure, and the three-weight failure for odd N occurs only when 4 | N+k). There are three small corrections and two format notes, none blocking. For the humans: the ribbon classification still rests on an unrefereed preprint of December 2026, and the 1993 Kazhdan–Wenzl paper was not read.

## C01 — "For even N the twists determine s" holds only once the spherical structure is fixed

§2.1 (lines 237–245) recovers the braiding parameter from the twists first and the spherical sign from dim(X) afterwards, and says in between "For even N the twists determine s". In that order the spherical sign is not yet known, and the Check of the same section says what then happens: replacing s by −s and changing the spherical sign preserves every twist (N = 2, k = 2: exponents 3 and 8 with degrees 1 and 0, so `(−s)³·(−1) = s³` and `(−s)⁸ = s⁸`). [CGY] Proposition 2.3.1(i) compares two twist matrices in one convention, and the sentence after Theorem 2.5.2 with Table 1 says that for even N a given twist leaves the two braidings c(s) and c(−s), told apart by the dimension of ω₁.

The recognition theorem is unaffected. Would read correctly as: "For even N and a fixed spherical structure the twists determine s; without it they determine s up to the simultaneous change s ↦ −s and of the spherical sign, which dim(X) resolves."

## C02 — The three weights ω₁, 2ω₁, ω₂ fail for odd N only when 4 | N+k

Line 242: "The first three weights alone do not suffice for odd N". They determine s⁴ (the gcd of N²−1, 2N²+2N−4, 2N²−2N−4 is 4 for odd N), and the other candidate i·s = exp(πi(v + Nu/2)/(Nu)) is a parameter of the family only when Nu/2 is an integer and v + Nu/2 is coprime to u, that is when 4 | u. At N = 3, k = 2 (u = 5) the three twists do determine s². The instance of the Check (u = 8) is right. Add "when 4 | u" to the sentence.

## C03 — The supplier contracts have no entry for TypeAHeckeAlgebras

§1.1 now cites TypeAHeckeAlgebras §§1.1, 1.4, 2.1–2.2 and the scope section names it as the owner, but `## Exact supplier contracts` lists every other supplier and not this one, and nothing compares the two normalizations. TypeAHeckeAlgebras fixes `T * T = (q − q⁻¹) • T + 1`, eigenvalues q and −q⁻¹; §1.2 here has c_X,X with eigenvalues s⁻¹q and −s⁻¹q⁻¹, so the generator of the supplier's algebra maps to s·c_X,X. One sentence under "From the remaining algebraic and categorical suppliers" naming the four sections and this rescaling completes it.

## N01 — The scope section speaks of "open … proposals" and of which roadmap "merges first"

Lines 376–380 describe the state of two other roadmaps at the time of writing. A timeless form: "the scalar cyclic cocycle ωη and its pentagon are stated once; SLTypeTensorReconstruction and SUTypeUnitaryReconstruction use the same cocycle".

## N02 — The reference entries for [CGY] and [FMR] are behind the published record

[CGY] has a second arXiv version (9 December 2026) with every cited number unchanged; the README pins the first. The bibliography of [CGY] gives [FMR] as J. Algebra 635 (2023), 436–458, which the entry could add beside the arXiv version it cites.

## Previous findings

- R01 — repaired: "from the twists of ω₁, 2ω₁, ω₂ and, for N ≥ 3, ω₁+ω₂ … for odd N they determine s²", with the N = 3, k = 5 Check; two added sentences are loosely scoped (C01, C02).
- R02 — partly repaired: the *Needs:* line of §1.1 cites TypeAHeckeAlgebras §§1.1, 1.4, 2.1–2.2 and the scope section names it as owner; the supplier contracts have no entry and no convention comparison (C03).
- R03 — repaired: §0.1 cites PivotalSpherical §3.3 and `TauCeti.SplitK0.simpleBasis`, `TauCeti.fusionCoeff`; §1.2 cites BraidedFusionAndModularData §§0.2, 1.2; the contracts say the same.
- C01 — repaired: "For the N roots s of q, construct the R-matrix braidings c(s) and their reverse braidings, prove that these 2N braidings are distinct".
- C02 — repaired: "for even N and k ≥ 1 there are two".
- C03 — repaired: "the case N = 2, where ω₂ denotes 0, stated separately".
- C04 — repaired: the functor (Y,h) ↦ Y ⊗ h is stated for braided C; for unbraided C the equivalence is built from §1.1 and the splitting of H³(ℤ/N, ℂ×).
- C05 — repaired: §2.1 lists PivotalSpherical Layers 9 and 10 and `TauCeti.PivotalCategory.characterEquiv`; §2.2 lists BraidedFusionAndModularData §§1.1–1.2; the contracts describe §4.3 as Weyl filtrations.
- C06 — repaired: the file elaborates with the two `sorry` warnings only.
- C07 — repaired: the docstring of `cyclic_crossing_unit` marks it as a sanity check.
- C08 — repaired: the module docstring names the statements of 1.1, 1.2, 2.1, 2.2 and 3.1 and the missing carriers.
- C09 — repaired: the scope section says the cocycle is held by one roadmap and cited by the others (wording: N01).
- N01 — repaired: no `^{…}` or `_{…}` remains outside code spans.
- N02 — repaired: the three process sentences are gone from the README and the docstring.
- N03 — repaired: every declaration has a docstring; the README names four of the five.
- N04 — not repaired: the README pins [CGY] v1 (N02).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | QuantumGroupsAtRootsOfUnity §§0.3–0.4, 2.2–2.3, 9.2–9.5 | yes | yes | unchanged citation; as read at 4e36205 |
| 0.1 | PivotalSpherical §3.3 | yes | yes | `IsSplitSimpleFamily`, scalar endomorphisms, Hom-orthogonality |
| 0.2 | CohomologyOfGroups §6.1 | yes | yes | unchanged citation |
| 0.2 | ConcreteFusionCategories §§0.1, 2.1 | yes | yes | unchanged citation |
| 0.2 | PivotalSpherical §8.1 | yes | yes | unchanged citation |
| 1.1 | TypeAHeckeAlgebras §§1.1, 1.4, 2.1–2.2 | yes | yes | algebras and tower; semisimple quotient when `∏ [r]_Q = 0`; Ocneanu trace; finite trace radicals |
| 1.1 | QuantumGroupsAtRootsOfUnity §§4.3, 9.3–9.5 | yes | yes | Weyl filtrations; contracts now say so |
| 1.1 | TemperleyLieb §7.1 | yes | yes | unchanged citation |
| 1.1 | ConcreteFusionCategories §§0.1–0.2 | yes | yes | unchanged citation |
| 1.2 | BraidedFusionAndModularData §§0.2, 1.2 | yes | yes | §1.2: `C' ≃ Vec_k` iff the functor of §0.2 is a braided equivalence |
| 1.2 | QuantumGroupsAtRootsOfUnity §§2.2–2.3, 3.4 | yes | yes | unchanged citation |
| 1.2 | QuantumGroupModularData §§1.1–1.2 | yes | yes | unchanged citation |
| 2.1 | PivotalSpherical Layers 9 and 10 | yes | yes | Layer 9: universal grading group, `characterEquiv`; Layer 10: balanced, ribbon |
| 2.1 | ConcreteFusionCategories §§2.1–2.2 | yes | yes | unchanged citation |
| 2.1 | QuantumGroupModularData §§1.1–1.2, 4.1 | yes | yes | unchanged citation |
| 2.2 | QuantumGroupModularData §§2.1–2.2, 4.1 | yes | yes | unchanged citation |
| 2.2 | BraidedFusionAndModularData §§1.1–1.2 | yes | yes | §1.2 gives the transparent-centre criterion |
| 3.1 | ConcreteFusionCategories §§2.1–2.2 | yes | yes | unchanged citation |
| 3.1 | FiniteTensorAndExactModuleCategories §0.4 | yes | yes | unchanged citation |
| 3.1 | BraidedFusionAndModularData §§0.2, 1.1 | yes | yes | unchanged citation |

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.1 exponents N(λ,λ+2ρ) at ω₁, 2ω₁, ω₂, ω₁+ω₂ | general N; N = 3 | (N−1)(N+1); (N−1)(2N+4); 2(N−2)(N+1); 5N−9+N(3N−5) = 3N²−9; at N = 3: 8, 20, 8, 18 | sound; agrees with [CGY] Prop. 2.3.1 proof | — |
| 2.1 odd N: four twists give s² | N odd | N²−1 ≡ 0 mod 8, 3N²−9 ≡ 2 mod 4, difference of 3(N²−1) and 3N²−9 is 6, no common factor 3: gcd 2 | sound; s² = exp(2πiv/(Nu)) fixes v mod Nu | — |
| 2.1 even N: twists determine s | N = 2, k = 2, (s,+) vs (−s,−) | (−s)³·(−1) = s³, (−s)⁸ = s⁸: equal twists; dim X = √2 vs −√2 | true for fixed spherical structure only | C01 |
| 2.1 three weights fail for odd N | N = 3, k = 5 (u = 8); N = 3, k = 2 (u = 5) | u = 8: i⁸ = i²⁰ = 1, i¹⁸ = −1, −q² of order 8; u = 5: Nu/2 not an integer, i·s not a parameter | fails only when 4 ∣ u | C02 |
| 2.1 Check N = 3, k = 5 | s = exp(πi/24), x = exp(13πi/24) | q² = exp(πi/4), x⁶ = exp(5πi/4), both order 8; gcd(13,8) = 1; 13 ≢ 1 mod 24 | sound | — |
| 2.1 two spherical structures, even N, k ≥ 1 | k = 0; k = 1 | k = 0: grading support {0}, one structure; k = 1: characters of ℤ/N with values ±1: two | sound | — |
| 1.2 2N braidings c(s), reverses | [CGY] Prop. 2.4.3 | reverse of c(s) is c(s⁻¹); N roots × 2 = 2N; N = 2, k = 2: 4 per fusion category | sound | — |
| 3.1 unbraided factorization | N = 6, k = 3; N = 4, k = 2 | m = 2, n = 3: H³(ℤ/6) = ℤ/2 × ℤ/3; m = 1: P trivial, M = C | sound | — |
| 1.1 Hecke convention against §1.2 | eigenvalues | supplier: q, −q⁻¹; c_X,X: s⁻¹q, −s⁻¹q⁻¹; ratio s⁻¹ | consistent after rescaling by s | C03 |
| `cyclic_crossing_unit` | `simp [cyclicCrossing]` | closes; docstring marks it a sanity check | as intended | — |

The rows for untouched statements stand as in the previous review, of `4e36205`.

- Source locators checked against the text: 6, in [CGY] v2 (Proposition 2.3.1, Proposition 2.4.3, Theorems 2.5.1–2.5.2, Corollaries 2.5.3–2.5.4, Table 1); the bibliography of [CGY] for the venues of [FMR], [EGNO] and Kazhdan–Wenzl.
- Library declarations opened at the pin: `TauCeti.SplitK0.simpleBasis`, `TauCeti.fusionCoeff` (`TauCeti/CategoryTheory/Semisimple/GrothendieckRing.lean`), `TauCeti.PivotalCategory.characterEquiv` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Grading.lean`); `TauCeti/CategoryTheory/Semisimple/Rigid.lean` exists; no Kac–Walton ring, tilting quotient or Verlinde ring in the pinned Tau Ceti.
- Cross-roadmap citations resolved on main: 20 rows above; the five changed ones read at their sections.
- Dependency check: `depcheck: 103 roadmaps, 448 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration of `TauCetiRoadmap/TypeAFusionReconstruction/Suggested.lean`: succeeds; two `sorry` warnings, nothing else. The five elaborated types compared with §0.2: no binder lost.
- Automatic checks: all passed at this head. Nothing changed outside the folder; `metadata.toml` gained `core = true` (fusion categories: algebra).
- The pull request's text against this head: seven sections, the suppliers named, the pins (Lean v4.37.0-rc1, Tau Ceti f98bd9c, Mathlib 9a422c5) and the build claim agree with the head.
- Filed text: none found.

Overlap check: read TypeAHeckeAlgebras, BraidedFusionAndModularData, PivotalSpherical (main) at the sections the change cites; SUTypeUnitaryReconstruction, SLTypeTensorReconstruction, FiniteTypeAVOARealization, G2TensorCategoryReconstruction (open), QuantumGroupModularData and FusionExtensionsAndBrauerPicard (main) stand as read in the previous review, and AffineLieAlgebraTensorCategories (open) was not read; Hecke tower and root-of-unity quotient: TypeAHeckeAlgebras, now cited; the scalar cyclic cocycle: stated here and in two open siblings, as the scope section now says; nothing else shared.

Source independence: changed passages only; 5 passages compared with 1 source ([CGY] §§2.3–2.5), none shared beyond formulas; largest share [CGY] and [FMR], 10 each of 23 locators; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 1–2 are the Kazhdan–Wenzl (1993) classification and its ribbon refinement by Creutzig–Gannon–Yang (2026); Layer 3 is Feng–Ming–Rowell (2022). The open roadmap FiniteTypeAVOARealization uses §§1.1–2.2 for the VOA reconstruction of [CGY] §4. Rests on the README's references and the two texts read.

Scope: mainstream mathematics — reconstruction: Kazhdan–Wenzl, Adv. Soviet Math. 16 (AMS, 1993); braidings and factorization: Feng–Ming–Rowell, J. Algebra 635 (2023); notions: EGNO, AMS Surveys 205 (2015); venues read in [CGY]'s bibliography. Ribbon classification: [CGY], arXiv preprint (2026), counted with these. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Kazhdan–Wenzl, *Reconstructing monoidal categories* (1993): no legal copy found; the README cites it only through [CGY] Theorem 2.1.2 and [FMR] Theorem 5.1.
- The venues of Kazhdan–Wenzl and of [FMR] were read in the bibliography of [CGY], not on the publishers' pages (the AMS page refused the request; the arXiv page of [FMR] lists no journal reference).
- [CGY] v1: the text read is v2; that v1 carries the same numbers was not checked.

## Source issues

- **Misprint** in FMR at §5.1, p. 10: the source says the sign-twisted braiding multiplies c(Y,Z) by s to the sum of the two degrees; it should be s to the product of the degrees, as in the proof of its Proposition A.1; affects nothing.
- **Error** in FMR at Proposition 3.1 (proof), p. 6: the source solves im + jn = ℓ and treats the power jn of g as having degree jn; it should use the degree k of g, im + jnk = ℓ, solvable since gcd(m, nk) = 1; affects the proof.
- **Error** in CGY at the paragraph after Theorem 2.5.2, p. 10: the source says s is determined by the twists at ω₁, ω₂, 2ω₁; it should add ω₁+ω₂ for N > 2 as in the proof of Proposition 2.3.1 (N = 3, ℓ = 5: v = 1, 13 agree on the three); affects nothing.
- **Error** in CGY at Theorem 2.1.2, p. 5: the source says q, with q² of order ℓ+N, is unique up to inversion; it should allow q ↦ −q as well, with the change of class its own Corollary 2.1.3(ii) gives; affects a stated result.

## For the human reviewers

- Scope: §§1.2, 2.1, 2.2 rest on [CGY], arXiv:2611.41450, an unrefereed preprint first posted 30 November 2026; Layers 1 and 3 also on [FMR] (J. Algebra 635, 2023, per [CGY]'s bibliography) and Kazhdan–Wenzl (1993).
- Not tested: the 1993 Kazhdan–Wenzl paper was read by neither the author (pull request description) nor this review; §1.1 relies on two later restatements, which differ in the range of q.
- Licence: the pull request description states that the text was prepared with AI tools; no formalisation the Lean file could be adapted from was found.
