# Review of FiniteQuadraticModuleWittTheory (pull request #6418 at 772865c)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: the folder has no `Suggested.lean`, although its headline theorems (the comparison of anisotropic representatives, transitivity of Witt equivalence, the metabolic criterion) are statable today on the pinned `TauCeti.FiniteQuadraticModule` carriers. The mathematics of the README was recomputed and found sound: the dyadic and odd generators, the two Lagrangian witnesses, the signs and the DGNO/DMNO locators all check. There are two small corrections and three format notes, none blocking, and one point for the human reviewers.

## R01 (P2) — The folder has no `Suggested.lean`, yet its headline theorems are statable at the pins

A roadmap's acceptance test is its Lean file; without one nothing fixes what "the Witt group is built" will mean, and the consumer BraidedFusionWittAndCores §3.2 has no signature to write against. The folder holds only `README.md` and `metadata.toml`, and the description says of this roadmap "No new Lean declarations … are added by it". That would be right if the carriers were missing, but they are not: `orthogonalQuotient`, `IsIsotropic`, `IsMetabolic`, `Isometry`, `prod`, `neg`, `gaussSign` and `dyadicCyclic`/`oddCyclic` all exist at the pin.

I checked this by elaborating a scratch file against the pinned library (imports `TauCeti.LinearAlgebra.FiniteBilinearModule.Quadratic.Quotient`, `.Metabolic`, `.GaussSum`; `sorry` the only warnings). One definition with a real body suffices:

```lean
def WittEquivalent (A : FiniteQuadraticModule.{u}) (B : FiniteQuadraticModule.{v}) : Prop :=
  ∃ (H : AddSubgroup A) (hH : A.IsIsotropic H) (K : AddSubgroup B) (hK : B.IsIsotropic K),
    Nonempty (Isometry (A.orthogonalQuotient H hH) (B.orthogonalQuotient K hK))
```

With it the following elaborate, each with `sorry`: for nondegenerate `A` and two maximal quadratic-isotropic subgroups `H`, `K`, `Nonempty (Isometry (A.orthogonalQuotient H hH) (A.orthogonalQuotient K hK))` (§0.1, DGNO Lemma A.31); transitivity of `WittEquivalent` across three universes for nondegenerate forms (§1.1); and `WittEquivalent A B ↔ (A.prod B.neg).IsMetabolic` for nondegenerate `A`, `B` (§1.1, the form of "[A]=0 exactly when A is metabolic" that is not true by unfolding). Add `Suggested.lean` with these, in `namespace TauCetiRoadmap.FiniteQuadraticModuleWittTheory`. For §2.1 a relation-level statement would also be available (two nondegenerate p-primary forms are Witt equivalent exactly when their `gaussSign` agree and the product of their orders is a square, which is DGNO Proposition A.36 read through `IsNondegenerate.gaussSum_eq`); offered, not required. The quotient type itself needs the transitivity proof inside its definition, so it and the homomorphism to `ZMod 8` stay README targets: the module docstring should say so, and likewise that §2.2 waits for a `k×`-valued metric-group carrier.

## C01 — §2.2 does not say what a "finite metric group" is, nor how its Witt group is obtained

In §2.2 (lines 153–160) the inverse construction, the "bijection on isometry classes" and "the isomorphism between the two Witt groups" are about finite metric groups over `k`, but the section never states the definition (a finite abelian group with `Q : A → k×`, `Q(−x) = Q(x)` and nondegenerate polar bicharacter, DGNO §§2.11.1–2.11.3), and the second Witt group is constructed nowhere: a reader cannot tell whether it is built by repeating §§0.1–1.1 for `k×`-valued forms or defined by transport along `ε`. The two readings give isomorphic groups, so no result changes, but under the second the isomorphism is a definition. State the definition in one sentence and say which construction is meant. ConcreteFusionCategories §2.1 on main defines the pre-metric group `(A, q)` with the same two axioms, and BraidedFusionWittAndCores §3.2 compares with exactly those; naming it as the place the object also appears would help, and creates no cycle.

## C02 — The first Check of §0.1 needs nondegeneracy

"The diagonal subgroup of A⊕(−A) is quadratic Lagrangian" (line 54) is stated for a bare A. For A = ℤ/2 with q = 0 the pairing vanishes, so the orthogonal complement of the diagonal is all of A⊕(−A), of order 4, and the diagonal is not Lagrangian. In general the complement is `{(y, z) : y − z ∈ rad A}`. The section's A is nondegenerate, so the intended statement is true; write "for nondegenerate A".

## N01 — `FiniteQuadraticWittGroup` is a proposed name in code font

In §§1.1–1.2 `FiniteQuadraticWittGroup` and `FiniteQuadraticWittGroup →+ ZMod 8` are declared nowhere, so a reader cannot tell them from the native names beside them. Say they are proposed names, or write them in prose.

## N02 — File locations in the supplier contracts

`Metabolic.lean` and `GaussSum.lean` (lines 203–205) read as if they sat in `Quadratic/` like the preceding item; they are in `TauCeti/LinearAlgebra/FiniteBilinearModule/`. The native names are also given without their namespace `TauCeti.FiniteQuadraticModule` after the first mention.

## N03 — BraidedFusionAndModularData §4.1 is added by two open pull requests

This pull request and #6773 both add a §4.1 to BraidedFusionAndModularData; the second to merge renumbers its addition and its citations. This README does not cite that section.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 maximal ⇔ anisotropic quotient | H ≤ H′ isotropic; cyclic ⟨x̄⟩ with q(x̄)=0 | H′ ⊆ H′⊥ ⊆ H⊥; q(nx)=n²q(x)=0 so ⟨x̄⟩ isotropic | true; DGNO A.7.1 (DGNO line 3791) | none |
| 0.1 comparison of two maximal quotients | DGNO Lemma A.31 proof read | H₁∩H₂=0 ⇒ b: H₁×H₂ nondegenerate, G = C ⊕ C⊥; non-commuting triangle noted in source | README matches; no cocycle claimed | none |
| 0.1 Check, ℤ/2 with x²/4, two copies | q(1)=1/4; q(1,1)=1/2; b((1,1),(1,1))=1/2+1/2=0 | bilinear-isotropic, not quadratic | true; native `isLagrangian_zmultiples_and_not_isMetabolic_zmodStandard_two_prod` | none |
| 0.1 Check, diagonal of A⊕(−A) | A nondegenerate; A=ℤ/2, q=0 | Δ⊥=Δ; resp. Δ⊥ of order 4 ≠ Δ | true only for nondegenerate A | C02 |
| 1.1 [A]=0 ⇔ metabolic | B=0 in the definition | H⊥/H trivial ⇔ H=H⊥ | true | none |
| 1.1 universal property | DGNO Lemma A.35 proof | A⁻⊕(H⊥/H) and A⁻⊕A have Lagrangians H⊥, A | true; "hyperbolic" there = has a Lagrangian (DGNO line 3084) | none |
| 1.2 surjectivity | `zmodStandard 2`: 1 + e^{2πi/4} | 1+i = √2·ζ₈, sign 1 | true; `gaussSign_zmodStandard_two` | none |
| 1.2 Check ℤ/5, x²/5 | Σ e^{2πi x²/5}; native formula k²(1−p)+4kη with θ=2 (non-residue) | √5; (1−5)+4=0; θ=1 would give 4 | sign 0, order 5 not a square; "parameter 2, not 1" correct | none |
| 2.1 generators a, b | Σ_{ℤ/4} e^{2πi x²/8} | 1+ζ₈−1+ζ₈ = 2ζ₈, sign 1; b−a sign 0, order 8 | a order 8, b−a ≠ 0 | none |
| 2.1 Check 2b−2a | u=(1,1,1,0), v=(0,2,1,1) | q(u)=2/8−1/4=0; q(v)=4/8−2/4=0; b(u,v)=2/4−1/2=0; ⟨u,v⟩ order 4·2=8; 8²=64 | Lagrangian | none |
| 2.1 Check 8a | span of 11110000, 11001100, 10101010, 11111111 | rank 4, weights 0, 4, 8; 16²=256 | Lagrangian | none |
| 2.1 W(p) groups | C_p/p^ℤ of DGNO A.38; image of (sign, v_p of order mod 2) | p=2: (1,1),(1,0) span ℤ/8×ℤ/2; p≡1: (0,1),(4,1); p≡3: (2,1) of order 4 | ℤ/8⊕ℤ/2, (ℤ/2)², ℤ/4 as stated; DMNO §5.3 agrees | none |
| 2.1 odd parameter 2r | oddCyclic q = θ(m+1)x²/(2m), θ=2r | r(p+1)x²/p ≡ r x²/p | true | none |
| 2.2 Q(nx)=Q(x)^(n²), finite order | n = order of A | Q(x)^{n²}=Q(0)=1 | true; DGNO Remark 2.37(i) | C01 |
| 2.2 ε with image the torsion | μ_n(k), (ℚ/ℤ)[n] | both of order n | injective ε is onto torsion | none |
| R01 headline statements | scratch file, 4 statements | elaborates, `sorry` warnings only | statable at the pins | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 (text), supplier contracts | IntegralLattices 1G/1H | yes, on main | yes: 1G records `primaryDecomposition`, `IsMetabolic`, generators; 1H the native `gaussSign` and its vanishing | IntegralLattices names this roadmap as its successor in its scope table |
| Scope | BraidedFusionWittAndCores §3.2 | yes, in this pull request | consumer; its Needs cite §§1.1, 2.1–2.2 here | no reverse edge |
| Scope | ConcreteFusionCategories | yes, on main (§2.1) | owner of pointed braided categories and pre-metric classification | not consumed; see C01 |

Downstream use: IntegralLattices' successor row (Witt group; orthogonal sum; metabolic reduction; Gauss-sign map to ℤ/8; trivial class ⇔ Lagrangian), 5 clauses: group → §1.1; sum → §1.1 with native `prod`; reduction → §0.1, §1.1; sign → §1.2 with native `gaussSign`; trivial class → §1.1.
Downstream use: BraidedFusionWittAndCores §3.2 (arithmetic quotient, prime-primary relations, dictionary to `k×`-valued metric groups), 3 clauses: quotient → §1.1; relations → §2.1; dictionary → §2.2 (metric-group definition unstated, C01). In Lean: none stated (R01).

- Source locators checked against the text: 13 (DGNO §§2.11.1–2.11.3, Remark 2.37, §A.7.1, Lemmas A.31, A.32, A.35, Definition A.33, Remark A.34, §A.7.2, Propositions A.36, A.38; DMNO §5.3, Proposition 5.17; EGNO §8.27.1).
- Library declarations opened at the pin: `FiniteQuadraticModule`, `Isometry`, `IsIsotropic`, `IsLagrangian`, `prod`, `neg`, `shrink`, `shrinkIsometry` (Quadratic/Basic.lean); `orthogonalQuotient` and its API (Quadratic/Quotient.lean); `IsMetabolic` (Metabolic.lean); `gaussSign`, `Isometry.gaussSign_eq`, `gaussSign_prod`, `gaussSign_neg`, `gaussSign_eq_zero_of_isMetabolic`, `gaussSign_zmodStandard_two` (GaussSum.lean); `primaryDecomposition`, `oddCyclic`, `dyadicCyclic`. No Witt group, maximal-isotropic or anisotropic declaration exists there.
- Cross-roadmap citations resolved: 3 (table above).
- Dependency check: `depcheck: 36 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: one failure (the folder lacks its Lean file), real, raised as R01. Elaboration: no `Suggested.lean` to build; the scratch statements elaborate.
- No change outside the pull request's own folders.

Overlap check: read IntegralLattices (main and open revision), BraidedFusionAndModularData (main and open revisions), FusionExtensionsAndBrauerPicard, WeaklyGroupTheoreticalBraidImages, UnipotentCharacterSheavesAndModularPackets; the Witt group of finite quadratic modules is owned here (IntegralLattices names it as successor), pre-metric groups by ConcreteFusionCategories §2.1, the categorical injection by BraidedFusionWittAndCores §3.2; nothing shared.

Source independence: 7 passages compared with 2 sources (DGNO, DMNO), none shared; largest share DGNO, 12 of 17 locators; contents compared with DGNO Appendix A.7 (two subsections against five sections whose order the Needs lines 0.1 → 1.1 → 1.2 → 2.1 force): independent.

Research link: The Witt group of metric groups of Drinfeld–Gelaki–Nikshych–Ostrik (2010, Appendix A.7), which Davydov–Müger–Nikshych–Ostrik (2013, Proposition 5.17) embed in the Witt group of nondegenerate braided fusion categories; on the lattice side, Nikulin's discriminant forms via IntegralLattices. Rests on the README's sources, both read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Licence.** The README's last line (line 225) gives a contributor's personal email address and credits two AI tools; whether an email address belongs in a published roadmap is yours to decide.
