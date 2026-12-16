# Review of PadicFamilies (pull request #6704 at 8118a5d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 29 changed lines since `2eed295`. The change adds §1.7a and extends the ownership sentence. §1.7a was checked against Hida (1986) at its locators. Its identities were recomputed: the isomorphisms, the conductor, the finite length, `Ann_A(𝔠_ξ) = 𝔠_{1−ξ}`, the split case and all four Checks. They are correct, at the stated generality. The one finding is about ownership. `LengthBoundsInPadicFamilies` §1.7a on `main` already states this module and claims it as its own, and the handover to PadicFamilies is written only in #3027. So once this pull request merges, `main` has two owners of the same object. There is also one small correction to the description and one format note; nothing is left for the human reviewers.

## R01 (P2) — Once this pull request merges, `main` has two owners of the congruence module of a commutative finite free `O`-algebra along an idempotent of its generic fibre

An implementer would find this module stated, and claimed, by two roadmaps on `main`. Their ownership sentences would contradict each other until #3027 merges, and #3027 changes 41 family roadmaps besides.

`LengthBoundsInPadicFamilies` (under `RiemannHypothesisForDirichletLFunctions`) on `main` already states it, in §1.7a (2) and the first clause of (3):

- `𝔞_e := A ∩ e(A ⊗ K)` for commutative `A` torsion-free over `O`;
- `Ann_A(𝔞_e) = 𝔞_{1−e}`;
- `Ψ_e(A) ≅ A/(𝔞_e + 𝔞_{1−e})`, "the raw annihilator construction of PadicFamilies §1.7 with `𝔞_e` in place of `ker λ`";
- `𝔞_{e_Y} = 𝔞_{X∖Y}` in the split case.

Its paragraph after (4′) says that the congruence module along a central idempotent, "with (1) and (2), is this roadmap's". Its ownership paragraph claims "congruence modules along a central idempotent and relative to a set of points of a split finite flat algebra". The new §1.7a is the case `M = A` of those statements, with `𝔠_ξ = 𝔞_ξ`. The ownership sentence this pull request changes (line 2970) now claims the same object for PadicFamilies. The handover exists only at the head of #3027. There, `LengthBoundsInPadicFamilies` narrows its ownership to "congruence modules of modules". Its "Not owned here" paragraph assigns to PadicFamilies §1.7a "the case `M = A`, `A` commutative, of 1.7a (1) without its last clause, of (2) and of the first clause of (3)". The description says that this part merges first.

The owner should be PadicFamilies. `LengthBoundsInPadicFamilies` extends it and cites its §§1.7–1.8, so PadicFamilies cannot defer to it; the citation has to come from the consumer. The smallest repair is to carry #3027's change to the `LengthBoundsInPadicFamilies` README into this pull request: the "Not owned here" sentence naming PadicFamilies §1.7a, the narrowed ownership sentence, and the matching sentences in its Layer 1 opening and in its supplier contract for PadicFamilies. That is what the pull request already does for the citations of PhiGammaModulesAndIwasawaCohomology §6.4a in WachLatticesOverTheCyclotomicTower. Then say so in the description.

## C01 — The description gives §1.7a a wider generality than the section has

The description says "PadicFamilies §1.7a covers any algebra finite and free over a discrete valuation ring". The section assumes `A` commutative (line 1145, and the hypothesis paragraph at line 1147). Commutativity is also the dividing line #3027 draws between this section and the module version for non-commutative algebras in `LengthBoundsInPadicFamilies`. A correct version: "PadicFamilies §1.7a covers any commutative algebra finite and free over a discrete valuation ring."

## N01 — The supplier contracts do not list the Tau Ceti declarations §1.7a uses

§1.7a uses Tau Ceti's `Subalgebra.supportedIdeal`, `Subalgebra.relCongruenceSubmodule` and `Subalgebra.eq_top_of_separatesPoints`, but `### From Mathlib and Tau Ceti` under `## Exact supplier contracts` does not list them. One sentence there would complete the record.

## Verified sound

Previous findings: the previous review, of #5277 at `e68a414`, raised no finding, small correction or format note, so none is carried.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.7a, `Ψ_ξ(A) = ξA/𝔠_ξ ≅ C(A; ξ)` | `A = {(a,b) ∈ O²: a ≡ b mod ϖⁿ}`, `ξ = (1,0)`; `ξ = 1` | `ξA = O×0`, `𝔠_ξ = ϖⁿO×0`, `Ψ = O/ϖⁿ`; `C = O²/A ≅ O/ϖⁿ` by `(u,v) ↦ u−v`; `ξ=1`: both `0` | holds | none |
| §1.7a, kernel of `A → Ψ_ξ(A)` is `𝔠_ξ ⊕ 𝔠_{1−ξ}`; symmetry | non-reduced `A = O × O[t]/(t²)`, `ξ = (1,0)`; `A = O[t]/(t²)`, `ξ = 1` | first: `𝔠_ξ = O×0`, `𝔠_{1−ξ} = 0×O[t]/(t²)`, `Ψ = 0 = Ψ_{1−ξ}`; second: `𝔠_1 = A`, `Ψ = 0` | holds; reducedness not needed, as stated | none |
| §1.7a, annihilator of `C(A; ξ)` is the conductor `𝔠_ξ ⊕ 𝔠_{1−ξ}` (Hida p. 254) | the `ϖⁿ`-glued algebra | conductor `{a: a·(1,0), a·(0,1) ∈ A} = ϖⁿO × ϖⁿO = 𝔠_ξ ⊕ 𝔠_{1−ξ}` | holds; Hida's remark before (3.12) says the same | none |
| §1.7a, finite length, killed by `ϖ^N` | glued algebra, `N = n`; `n = 0` | `ϖⁿξ = (ϖⁿ,0) ∈ A`, length `n`; `n = 0`: `A = O²`, length `0` | holds | none |
| §1.7a, `Ann_A(𝔠_ξ) = 𝔠_{1−ξ}` | glued algebra; `A = O × O[t]/(t²)`; `O/ϖ` (not free) | `Ann(ϖⁿO×0) = 0×ϖⁿO`; `Ann(O×0) = 0×O[t]/(t²)`; for `O/ϖ`, `A[1/ϖ] = 0`, so 𝔠 = A and `Ann = 0 ≠ A` | holds; freeness needed and assumed | none |
| §1.7a, raw construction of §1.7 with `𝔠_ξ` | `J = 𝔠_ξ` and `J = 𝔠_{1−ξ}` | `A[J] + A[A[J]] = 𝔠_{1−ξ} + 𝔠_ξ` in both cases | holds (symmetric, so it agrees with Check 1's `𝔠_{1−ξ} = ker λ_x`) | none |
| §1.7a, split case: `A[1/ϖ] = K^𝒳`, `𝔠_{ξ_𝒴}` = functions vanishing on `𝒳∖𝒴` | `A = O·1 ⊆ O²` (not separating) | `A[1/ϖ] = K ≠ K²`, `ξ_{1} ∉ A[1/ϖ]`; with separation, Tau Ceti's finite Stone–Weierstrass gives `K^𝒳` | the hypothesis is needed and stated | none |
| §1.7a Check 1 (one point) | `𝒴 = {x}` | `𝔠_{1−ξ} = ker λ_x`, `𝔠_ξ = Ann(ker λ_x) = I_λ`; `λ_x` onto since `O·1 ⊆ A` | equals `Ψ_{λ_x}(A)` of §1.7 | none |
| §1.7a Check 3 (`A = O × O`) | `𝒴 = {1}` | `𝔠_ξ = O×0`, `Ψ = 0`; wrong index gives `0×O` | holds, and separates the two readings | none |
| §1.7a Check 4 (`O[t]/(t² − ϖ^{2n})`) | odd residue char.; `O = ℤ₂`, `n = 1` | `ξ² = (2 + 2t/ϖⁿ)/4 = ξ`; image `{u ≡ v mod 2ϖⁿ}`, `Ψ ≅ O/ϖⁿ`; over `ℤ₂`: image `u ≡ v mod 4`, `Ψ = ℤ/4 ≠ ℤ/2` | holds; the odd-residue hypothesis is needed | none |
| Ownership sentence, line 2970 (R01) | `LengthBoundsInPadicFamilies` on `main`, §1.7a and ownership paragraph; same at #3027 head | `main`: both claim the case `M = A`; #3027: only PadicFamilies does | two owners between the merges | R01 |
| Description sentence on §1.7a's generality (C01) | README line 1145 | README: commutative; description: "any algebra" | wider than the section | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.7a | §1.7 (this roadmap) | yes, line 1110 | yes: `Ψ_λ(M) = M/(M[𝔭_λ] + M[I_λ])`, `I_λ = Ann_A(𝔭_λ)`, `λ` surjective | Check 1 needs `λ_x` surjective, which holds |
| ownership sentence (line 2970) | IntegralIwasawaTheory §9.0 | yes, on `main` | yes: rational ordinary towers and specialization | unchanged clause |
| ownership sentence (line 2970) | ModularSymbolsPadicLFunctions §3.0 | yes, on `main` | yes: critical eigensymbols and local analytic families | unchanged clause |

Downstream use: §1.7a, 7 clauses: DVR `O` → Mathlib `IsDiscreteValuationRing`; `A` finite free → `Module.Finite`, `Module.Free`; `A[1/ϖ]` → `Localization.Away`; `ξ` → `IsIdempotentElem`; `𝔠_ξ` → `Ideal.comap` of `Ideal.span {ξ}`; annihilator → `Module.annihilator`; length → `Module.length`; split case → Tau Ceti `Subalgebra.supportedIdeal`, `Subalgebra.eq_top_of_separatesPoints`. A scratch file states `Ann_A(𝔠_ξ) = 𝔠_{1−ξ}` and the finite length with exactly the README's hypotheses; it elaborates with `sorry` only.

- Source locators checked against the text: 3. Hida, §0, p. 232: the module `C(f)` is the direct sum of the projected images modulo `h` (hida lines 59–62). §3, (3.11a)–(3.11b), p. 254: Hecke algebras over `O_K`, with `F_k` the factor of the `d` forms of a component (hida lines 899–909). The conductor remark before (3.12), p. 254 (hida lines 925–927). Printed pages were read from the running heads.
- Seeded sample: no target falls in a changed or affected passage. §1.7, which §1.7a cites, was checked only for agreement with §1.7a's Check 1.
- Library declarations opened at the pins: `IsIdempotentElem` (Mathlib `Algebra/Group/Idempotent.lean`), `Module.length` (`RingTheory/Length.lean`), `Module.annihilator` (`RingTheory/Ideal/Maps.lean`), `Submodule.torsionBySet` (`Algebra/Module/Torsion/Basic.lean`); Tau Ceti `Subalgebra.supportedIdeal` and `Subalgebra.eq_top_of_separatesPoints` (`Algebra/Algebra/Subalgebra/Pi.lean`), `Subalgebra.relCongruenceSubmodule` (`RingTheory/CongruenceModule/RelativeLength.lean`). Tau Ceti has the split-case quotient but not the decomposition by an idempotent, so §1.7a restates nothing the pin proves.
- Cross-roadmap citations resolved: §1.10 (Hida's (3.9), line 1240); §2.7a; IntegralIwasawaTheory §9.0; ModularSymbolsPadicLFunctions §3.0. `LengthBoundsInPadicFamilies` §1.7a was read on `main` and at #3027's head. #3027's §1.7a of PadicFamilies is word for word the one here.
- The record: no layer or item of the README at `2eed295` is removed, retitled or renumbered. One unit is added and one line is changed. `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 38 roadmaps, 165 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/PadicFamilies/Suggested.lean`: three `sorry` warnings (lines 58, 94, 120) and nothing else.
- Overlaps: #3027 adds the same §1.7a text and changes no other line of this README in conflict; #5417 merges cleanly. No id this README cites is dropped, and this pull request drops none.

Overlap check: read ModularSymbolsPadicLFunctions, OrdinaryAutomorphicFormsAndModularityLifting, AutomorphicGaloisRepresentations, and for the new object also DeformationAndDerivedPatchingAlgebra, IntegralHeckeAndGaloisDeterminants and LengthBoundsInPadicFamilies. The congruence module along an idempotent is shared with LengthBoundsInPadicFamilies on `main`; its owner should be PadicFamilies (R01). Nothing else is shared.

Source independence: 6 passages compared with 1 source (changed passages only). They are §1.7a's definition, its conductor sentence, its hypothesis paragraph, its route, its Checks and the changed ownership sentence, compared with Hida §0 p. 232 and §3 pp. 254–255. Nothing is shared beyond standard terms ("module of congruences", "conductor", "algebra direct sum"). Largest share: Hida, 38 of 179 linked citations. Contents not compared: no layer was added, removed or reordered.

Research link: §1.7a is Hida's module of congruences of a decomposition of a Hecke algebra (Hida 1986, §0 and (3.11)). It measures congruences between eigensystems and lies behind Hida's Λ-adic congruence modules in §1.10 and the comparison with the congruence modules of Iyengar–Khare–Manning in §1.7. Based on the README's sources, with Hida read.

## Not verifiable

- #3027 was read only for the READMEs of LengthBoundsInPadicFamilies and PadicFamilies, through the board's roadmap tool; its other folders were not read.

Automatic checks set aside as false positives: the anchor on the line before the heading of §4.0 (line 2316) is the former anchor of a retitled heading, kept for links to it and already on `main`. A rerun of the checks also flagged as changes outside the folder the edits to the other roadmap folders this pull request carries; those folders are the pull request's own and are reviewed separately.

## Source issues

- none

## For the human reviewers

- none
