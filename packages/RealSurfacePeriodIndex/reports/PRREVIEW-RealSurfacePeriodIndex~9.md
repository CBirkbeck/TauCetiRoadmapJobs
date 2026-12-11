# Review of RealSurfacePeriodIndex (pull request #5304 at 2c3a763)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `88b1f7a`. Accepted. The folder's text is the one the previous review read; what moved underneath it is the supplier section it cites, MotivesAndAlgebraicCycles §7.20, which now states the torsion-free divisor cokernel over every real closed field, the generality of Benoist–Wittenberg I, Proposition 2.9, and so still covers the three uses over ℝ in §§5.6, 5.8 and 8.9. There is no finding. There are two small corrections and one format note, none blocking, all carried over from the previous review; what is left for the human reviewers is unchanged.

## C01 — The ownership list in "Scope and ownership" does not name the new supplier section

A reader who asks who owns the torsion-free cokernel finds, in the bullet "Equivariant and real-locus cohomology" (line 2682), the MotivesAndAlgebraicCycles sections §§7.6a–7.6b, §7.8, §7.10 and §0.5b, but not the section that §§5.6, 5.8 and 8.9 now cite; it appears only in the supplier contracts (line 2755). One clause at the end of that bullet's list would do, for example "the torsion-freeness of the cokernel of cl : Pic(X) → H²_G(X(ℂ), ℤ(1)) is §7.20".

## C02 — Two supplier gaps inherited from `main` are still declared

`gap:real-artin-comparison` stands in §§1.2, 1.3 and 8.2, in the Dependencies of Layers 1 and 8 and in the contract at line 2771; `gap:at2-stratified-pair-transport` stands in §§6.11 and 6.12, in the Layer 6 Dependencies and in the contract at line 2761. Through §8.2 the obstruction half of Theorem 0.5 still rests on the first.

The repair is the one this change applied to the cokernel: state the real étale–equivariant comparison (SCH94, Corollary 15.3.1) as a new section at the end of ComplexComparisonPartII Layer C6, and the existence of invariant, f-compatible control data as a new section at the end of AlgebraicTopologyPartII Layer 16; cite both and drop the two contracts. This does not block.

## N01 — Untouched text: "QuadraticFormInvariantsPartII §6.0, Corollary 2.5" reads as that roadmap's own numbering

In §0.3 (line 108), §0.5 (line 165) and §7.5 (line 1904). "Corollary 2.5" is a number of the lecture notes that §6.0 cites, not of §6.0; "the statement §6.0 takes from Kuhlmann's Corollary 2.5" would let a reader find it. For a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| MotivesAndAlgebraicCycles §7.20 as it stands at this head (R real closed, X smooth separated of finite type, coker of cl : Pic(X) → H²_G(X(C), ℤ(1)) torsion-free) | Spec R; Spec C over R; ℙ¹_R; anisotropic conic | Spec R: Pic 0, H²(G, ℤ(1)) = 0 (invariants of the sign module 0). Spec C: H² of a point = 0. ℙ¹: ℤ → ℤ, cl(O(1)) = 1. Conic: H²_G ≅ ℤ ↦ 2ℤ, cl(O(1)) generates | coker 0 in all four; with target H²(ℤ(1))^G the conic gives ℤ/2; matches BW20 Prop. 2.9 (real closed R, smooth variety) | none |
| §5.6 step 4 (line 1443) | general; α̃ = 0 | p_*(β restricted) = 2η + 2p_*γ₀ + cl(p_*φ₀) against 2δ + cl(θ₁) on V; α̃ = 0: all terms 0, μ = O | 2(δ − η − p_*γ₀) = cl(p_*φ₀ − θ₁) on V; V open in smooth projective S over ℝ lies in §7.20 | none |
| §5.8 step 4, (b) ⇒ (c) (line 1480) | general; Enriques example of the §5.5 Checks | 2δ + cl(θ₁) − 2p_*γ = cl(θ) gives 2(δ − p_*γ) = cl(θ − θ₁); Enriques: c_Ψ = h₁ + h₂ = cl_R(L) | division by 2 is the torsion-free cokernel on S; consistent with the Check φ_Ψ = L | none |
| §8.9 step 2 (line 2279) | n = 2; n = 4 | p_*(p*η − ψ(ζ)) = nη − 0 = n·p_*γ + cl(p_*ϕ); n = 4: ψ of (1,0,0,0) is (−3,1,1,1), trace 0 | n(η − p_*γ) = cl(p_*ϕ); U₀ smooth open over ℝ lies in §7.20 | none |
| Contract entry for §7.20 (line 2755), "for X smooth over ℝ" | supplier's generality against the uses | supplier: any real closed R; uses: V, S, U₀ over ℝ; no cokernel use in Layer 9 | the entry states the case R = ℝ of the supplier's statement; true | none |
| Headline `index_dvd_two_mul_orderOf_of_isRealClosed` (file unchanged) | Albert's biquaternion class over ℝ(x,y); (−1,−1) | per 2, ind 4: 4 ∣ 4 and 4 ∤ 2; per 2, ind 2: 2 ∣ 4 | the factor 2 is needed; untouched by the change | none |
| Headline: obstruction half of Theorem 0.5 (§8.10; not statable, named in the docstring) | dependency chain | §8.9 rests on §7.20; §8.2 on `gap:real-artin-comparison` | one inherited gap on the route (C02) | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.6 | AlgebraicTopologyPartII §15.2 | yes, heading at line 1036 | yes: trace-zero permutation operator ψ | gives p_*b = 2η |
| §5.6 | AlgebraicTopologyPartII §15.3 | yes, line 1057 | yes: trace-quotient lifting criterion | |
| §5.6 | AlgebraicTopologyPartII §15.4 | yes, line 1071 | yes: corrected integral lift b = p*η − ψ(ζ) | n = 2 |
| §5.6 | MotivesAndAlgebraicCycles §7.20 | yes, heading at line 1799 at this head (added by this pull request) | yes: smooth separated finite type over real closed R, not necessarily proper | covers the open V over ℝ |
| §5.6 | SchemeAndStackFoundations §3.4 | yes, line 6385 | yes: Picard excision, Pic(X) → Pic(U) onto | through §1.9 |
| §5.8 | MotivesAndAlgebraicCycles §7.8 | yes, bold label at line 1561 | yes: real Lefschetz (1,1) | used by a Check |
| §5.8 | MotivesAndAlgebraicCycles §7.20 | yes | yes, on smooth projective S | |
| §8.9 | MotivesAndAlgebraicCycles §7.20 | yes | yes, on the open U₀ | |
| §8.9 | MotivesAndAlgebraicCycles §7.6b | yes, bold label at line 1532 | yes: cl, cl_R, real-locus components, proper pushforward | |

- Previous review (at bcc3230, accepted): no finding to repair. Its C01, C02 and N01 are not repaired, the folder being unchanged since; they are C01, C02 and N01 here.
- Record: between `88b1f7a` and this head no layer, heading, item or Lean declaration of the folder is removed, retitled or renumbered (0 headings and 0 declarations removed or added); the only text removed is the gap contract "What MotivesAndAlgebraicCycles must provide", replaced by the §7.20 entry.
- Source locators checked against the text: 1 (BW20 Proposition 2.9, printed p. 34, BW20 lines 1361–1392: real closed R, smooth variety, no properness for the first sentence), with the convention "variety = separated scheme of finite type" (BW20 lines 307–308).
- Cross-roadmap citations resolved: 9 (table above). The supplier section changed since the previous review only by passing from ℝ to a real closed field; its consumer line naming §§5.6, 5.8 and 8.9 is true. No other open pull request adds a §7.20 to MotivesAndAlgebraicCycles, changes this roadmap, or drops an id it cites.
- Dependency check, run at this head: `depcheck: 28 roadmaps, 137 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed at this head; the only note is the bare `import Mathlib`, never a finding. No file outside the pull request's own roadmap folders changed.
- Elaboration: `lake env lean` on `Suggested.lean` gives 8 warnings, all `sorry`, and no error. The file is unchanged since the merge base, so the signature comparison and the one-tactic probe of the earlier full reviews stand.
- Pull request's text: for this folder it says that RealSurfacePeriodIndex's declaration is closed by MotivesAndAlgebraicCycles §7.20, which the head confirms.

Overlap check: read PositivstellensatzAndHilbertSeventeenth (open), QuadraticFormInvariantsPartII, LogicAndDefinabilityInNumberTheoryPartII and RealRootCountingAndIsolation (main); the object the change touches, the torsion-free divisor cokernel, is shared with none of them, and its single owner is MotivesAndAlgebraicCycles §7.20.

Source independence: changed passages only; 4 passages compared with 1 source (the three proof steps and the contract entry against BW20 Proposition 2.9), none shared beyond "the cokernel … is torsion-free", which the statement forces; largest share B19, about 131 of 250 locators; no layer added, removed or reordered, so the contents were not compared again.

Research link: the headline targets are Benoist's 2019 theorems on period and index over function fields of real surfaces (B19), beside de Jong's period-index theorem and Pfister's bound u ≤ 4; the changed steps use Benoist–Wittenberg's real integral Hodge theory (BW20, Proposition 2.9). Rests on the README's summary and sources and on BW20 §2.3.

## Not verifiable

- The seeded sample (§§0.5a, 1.6, 2.3, 2.6, 2.9, 4.6, 4.9, 5.5, 7.4, 7.9, 7.12, 8.3, 8.6, 9.2, 9.5) lies outside the changed and affected passages, so it was not checked this round.
- BCR, ARA75, SPR55, EL73, BRO80, DK96, DIK00, CTP90, SCH94, SER06, GG73, BRE97 and DIM85 are cited by locator only; none is touched by the change.

## Source issues

- none

## For the human reviewers

- Arrangement: the roadmap is built on one article (B19, about half of the locators); Layers 3, 5, 4, 8 and 9 have the scope of its §§3, 4, 5, 7 and 8, in an order the Dependencies force. Unchanged here.
- Scope: de Jong's theorem is planned in characteristic zero only (§2.9; `[CharZero k]` in `Suggested.lean`), although B19 Theorem 0.1 covers every algebraically closed field.
- Not tested: thirteen sources cited by locator without their text (BCR, ARA75, SPR55, EL73, BRO80, DK96, DIK00, CTP90, SCH94, SER06, GG73, BRE97, DIM85); the wording was not compared with them.
- The roadmap asserts that B19 Proposition 4.4 is false as printed and gives a real Enriques counterexample (§5.5 Checks); the claim concerns a published theorem.
