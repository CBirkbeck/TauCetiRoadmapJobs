# Review of RealSurfacePeriodIndex (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `88b1f7a`. Accepted. The change replaces the supplier gap for the torsion-free divisor cokernel with citations of the new MotivesAndAlgebraicCycles §7.20 in §§5.6, 5.8 and 8.9, in the Dependencies of Layers 5 and 8 and in the supplier contracts. §7.20 states exactly what those three proofs use, at the generality they use it, and agrees with Benoist–Wittenberg I, Proposition 2.9. There is no finding. There are two small corrections and one format note, none of them blocking: the ownership list in the scope section does not yet name §7.20; two supplier gaps inherited from `main` remain; and one untouched locator still reads ambiguously. What is left for the human reviewers is unchanged from the earlier reviews.

## C01 — The ownership list in "Scope and ownership" does not name the new supplier section

A reader looking for who owns the torsion-free cokernel finds the MotivesAndAlgebraicCycles sections listed in the bullet "Equivariant and real-locus cohomology" (line 2682): §§7.6a–7.6b, §7.8, §7.10 and §0.5b. The section that §§5.6, 5.8 and 8.9 now cite is not among them. It appears only in the supplier contracts (line 2755). The fix is one clause at the end of the bullet's MotivesAndAlgebraicCycles list, for example "the torsion-freeness of the cokernel of cl : Pic(X) → H²_G(X(ℂ), ℤ(1)) for X smooth over ℝ is §7.20".

## C02 — Two supplier gaps inherited from `main` are still declared

`gap:real-artin-comparison` is still declared in §§1.2, 1.3 and 8.2, in the Dependencies of Layers 1 and 8 (the Layer 8 line is one the change rewrites, though not this token), and in the contract at line 2771. `gap:at2-stratified-pair-transport` is still declared in §§6.11 and 6.12, in the Layer 6 Dependencies and in the contract at line 2761. Through §8.2, the obstruction half of Theorem 0.5 still rests on the first.

Neither supplier states either one at this head. ComplexComparisonPartII Layer C6 compares étale and Betti cohomology only over ℂ. AlgebraicTopologyPartII §16.1c gives control data compatible with f, but not data invariant under the involution, which is what §16.2 assumes.

The repair is the one this change applied to the cokernel: state the real étale–equivariant comparison (SCH94, Corollary 15.3.1) as a new section at the end of ComplexComparisonPartII Layer C6. State the existence of σ-invariant, f-compatible control data as a new section at the end of AlgebraicTopologyPartII Layer 16. Then cite both and drop the two contracts. This does not block.

## N01 — Untouched text: "QuadraticFormInvariantsPartII §6.0, Corollary 2.5" still reads as that roadmap's own numbering

This is in §0.3 (line 108), §0.5 (line 165) and §7.5 (line 1904). "Corollary 2.5" is a number in the lecture notes that §6.0 cites, not a number in §6.0 itself. "the statement §6.0 takes from Kuhlmann's Corollary 2.5" would let a reader find it. This is carried over from the previous review and lies outside this change.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| MotivesAndAlgebraicCycles §7.20 as cited (coker of cl : Pic(X) → H²_G(X(ℂ), ℤ(1)) torsion-free, X smooth separated finite type over ℝ) | Spec ℝ; Spec ℂ over ℝ; ℙ¹_ℝ; anisotropic conic | Spec ℝ, Spec ℂ: H²_G = 0. ℙ¹: H²_G = ℤ, cl(O(1)) = 1. Conic: H²_G ≅ ℤ = ⟨cl(O(1))⟩; invariant target gives ℤ/2 | coker 0 in all four; the equivariant target is essential; matches BW20 Prop 2.9 at R = ℝ ("variety" = separated finite type) | none |
| §5.6 step 4 (line 1443) | general; α̃ = 0 | p_*(β\|T_V) = 2η + 2p_*γ₀ + cl(p_*φ₀) = 2δ\|_V + cl(θ₁\|_V); α̃ = 0: every term 0, μ = O | 2(δ\|_V − η − p_*γ₀) = cl(p_*φ₀ − θ₁\|_V) ✓; V open in projective S is within §7.20 | none |
| §5.8 step 4, (b) ⇒ (c) (line 1480) | general; real Enriques surface of the §5.5 Checks, Θ = N₁ ⊔ N₂, cl_R(L) = h₁ + h₂ | 2δ + cl(θ₁) − 2p_*γ = cl(θ) ⇒ 2(δ − p_*γ) = cl(θ − θ₁); c_Ψ = cl_R(θ₂) − cl_R(μ) on Ψ; Enriques: c_Ψ = h₁ + h₂ = cl_R(L) | the torsion-free step applies on smooth projective S; consistent with the Check (φ_Ψ = L) | none |
| §8.9 step 2 (line 2279) | n = 2; n = 4 example of the Layer 8 Examples | p_*(p*η − ψ(ζ)) = nη − 0 = n·p_*γ + cl(p_*ϕ); ψ[(1,0,0,0)] = (−3,1,1,1), trace 0 | n(η − p_*γ) = cl(p_*ϕ) ✓; U₀ smooth open, so within §7.20; extension to S by §1.9 | none |
| Contract line §7.20 (line 2755) and the generality of the uses | Layers 5 and 8 over ℝ; Layer 9 over real closed fields | uses: V, U₀, S over ℝ (Conventions: real closed only in Layer 0, §2.10, Layer 9); no cokernel use in Layer 9 | ℝ-generality covers every use; narrowing below BW20's real closed R is the supplier's matter | none |
| Dropped citations of MotivesAndAlgebraicCycles §7.8 (§5.6, §8.9, Layer 8 Dependencies) | text of §5.6 and Layer 8 | §5.6 uses only torsion-freeness; Layer 8's only "§7.8" is ResolutionOfSingularitiesCharacteristicZero §7.8; §5.8 and Layer 5 keep §7.8 for the real Lefschetz Check | no use left uncited | none |
| Headline: norm bound, `index_dvd_two_mul_orderOf_of_isRealClosed` (file unchanged) | Albert's class (x,x)+(y,xy) over ℝ(x,y); (−1,−1) | per 2, ind 4: 4 ∣ 4, 4 ∤ 2; per 2, ind 2: 2 ∣ 4 | factor 2 needed; statement unaffected by the change | none |
| Headline: obstruction half of Theorem 0.5 (§8.10, not statable; docstring) | dependency chain through §8.9 | §8.9 now rests on §7.20, not a gap; §8.2 still on `gap:real-artin-comparison` | one gap remains on the route (C02) | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.6 | AlgebraicTopologyPartII §15.2 | yes, README line 1036 | yes: ψ with Tr ψ = 0, ψ mod n = p*φ | gives p_*b = 2η |
| §5.6 | AlgebraicTopologyPartII §15.3 | yes, line 1057 | yes: a = η mod n − φ(ζ) on V where p is finite and R^q p_*ℤ = 0 | V is the finite-flat part |
| §5.6 | AlgebraicTopologyPartII §15.4 | yes, line 1071 | yes: b = p*η − ψ(ζ), Tr b = nη | n = 2 |
| §5.6 | MotivesAndAlgebraicCycles §7.20 | yes, line 1799 at this head (added by this pull request) | yes: smooth separated finite type over ℝ, not necessarily proper | covers the open V |
| §5.6 | SchemeAndStackFoundations §3.4 | yes, line 6385 | yes: `picard_excision_sequence`, Pic(X) → Pic(U) onto for X locally factorial | used through §1.9 |
| §5.8 | MotivesAndAlgebraicCycles §7.8 | yes, bold label at line 1561 | yes: real equivariant Lefschetz (1,1), surjectivity when H²(O) = 0 | used by a Check |
| §5.8 | MotivesAndAlgebraicCycles §7.20 | yes | yes, on smooth projective S | |
| §8.9 | MotivesAndAlgebraicCycles §7.20 | yes | yes, on the open U₀ | |
| §8.9 | MotivesAndAlgebraicCycles §7.6b | yes, bold label at line 1532 | yes: Krasnov's cl, cl_R and the real-locus components, proper pushforward | |

- Previous review: no finding and no small correction. Its one format note (Corollary 2.5) is not repaired and is N01 here, as untouched text.
- Record: no layer, heading, item or Lean declaration was removed, retitled or renumbered between `88b1f7a` and this head. The only text removed is the gap contract "What MotivesAndAlgebraicCycles must provide", replaced by the §7.20 entry. `main` has not changed this roadmap, MotivesAndAlgebraicCycles, AlgebraicTopologyPartII or SchemeAndStackFoundations since the merge base.
- Source locators checked: BW20 Proposition 2.9 (printed p. 34 of arXiv v3; BW20 lines 1361–1392) and the BW20 convention that a variety is a separated scheme of finite type (BW20 line 308).
- Cross-roadmap citations resolved: 9 (table above). §7.20 is a new id in MotivesAndAlgebraicCycles: on `main` the README has no 7.20, and no roadmap on `main` cites "MotivesAndAlgebraicCycles §7.20". No open pull request adds a §7.20 there. The supplier's added consumer line (§§5.6, 5.8, 8.9) is true.
- Automatic checks: run again at this head. All substantive checks pass, including the dependency check, for which no UPWARD, CYCLE or moved line appears for this roadmap: `depcheck: 30 roadmaps, 154 edges, 0 problem(s)`. The outside-folder check is set aside (below). The only note is the bare `import Mathlib`, which is never a finding.
- Elaboration: `lake env lean` on `Suggested.lean` gives 8 warnings, all `sorry`, and 0 errors. The file is unchanged since the merge base, so the signature comparison and the one-tactic probe of the earlier reviews stand.
- Ownership: the torsion-free divisor cokernel was searched by object (the phrases "divisor cokernel" and "cokernel of cl") on `main` and at the open heads. It is stated only in MotivesAndAlgebraicCycles §7.20 and used in §7.8 there.

Overlap check: read PositivstellensatzAndHilbertSeventeenth (open), QuadraticFormInvariantsPartII, RealRootCountingAndIsolation and LogicAndDefinabilityInNumberTheoryPartII (main). The object the change touches, the torsion-free divisor cokernel, is shared with none of them; its single owner is MotivesAndAlgebraicCycles §7.20. No other open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 4 passages compared with 1 source: the three proof steps and the contract line, against BW20 Proposition 2.9. The text shared beyond the formula is only "the cokernel … is torsion-free", which the statement forces. The largest share of locators is B19, 131 of about 250. No layer was added, removed or reordered, so the comparison of contents with B19 stands as in the earlier reviews: independent.

Research link: the headline targets are Benoist's theorems of 2019 on period and index for function fields of real surfaces (B19), with de Jong's theorem and Pfister's u ≤ 4 in transcendence degree 2. The changed steps rest on Benoist–Wittenberg's real integral Hodge theory (BW20, Proposition 2.9). This rests on B19 §0 and the README's "Downstream consumers".

## Not verifiable

- The seeded sample lies outside the changed and affected passages (§§5.6, 5.8 and 8.9, two Dependencies lines and one contract line), so it was not checked again this round. The earlier full reviews checked it.
- The quoted description was cut off after its table of declarations not closed. The rest was read on the pull request page as it now stands, whose head is later than bcc3230. Nothing in it concerns this folder beyond the line "RealSurfacePeriodIndex (§7.20)", which is true.
- BCR, ARA75, SPR55, EL73, BRO80, DK96, DIK00, CTP90, SCH94, SER06, GG73, BRE97 and DIM85 are paywalled and cited by locator only. None is touched by the change.

Automatic checks set aside as false positives: run by hand on this head, the check for changes outside the folder flags 24 READMEs. All of them are in the other roadmap folders this pull request revises, and each has a review of its own. No file outside this pull request's own folders changed.

## Source issues

- none

## For the human reviewers

- Arrangement: the roadmap is built on one article (B19, about half of the locators). Layers 3, 5, 4, 8 and 9 have the scope of its §§3, 4, 5, 7 and 8, in an order the Dependencies force; this is unchanged here.
- Scope: de Jong's theorem is planned in characteristic zero only (§2.9; `[CharZero k]` in `Suggested.lean`), although B19 Theorem 0.1 covers every algebraically closed field.
- Not tested: thirteen sources cited by locator without their text (BCR, ARA75, SPR55, EL73, BRO80, DK96, DIK00, CTP90, SCH94, SER06, GG73, BRE97, DIM85); the wording was not compared with them.
- The roadmap asserts that B19 Proposition 4.4 is false as printed and gives a real Enriques counterexample (§5.5 Checks, correction E3); the claim concerns a published theorem.
