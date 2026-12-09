# Review of AutomorphyLiftingBeyondTaylorWiles (pull request #4856 at 34bb553)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `6efc72c`. The change closes the declared gap for localized H⁰/H¹ vanishing by citing ArithmeticLocallySymmetricSpaces ALS.6.5, which the same pull request adds. That section states what §2.8(2) used the gap for, at the same generality: the same two pairs (n, F), every level including non-neat ones, p > n unramified in F, a non-Eisenstein maximal ideal of Galois type, and the dual ideal m*. It uses the same Hecke-polynomial convention. Nothing blocks: there are no findings and no small corrections, and one format note is about untouched text. Nothing is left for a human to decide beyond the final approval.

## N01 — Untouched text: line-number locators remain throughout the README

This is carried over from the previous review and is not repaired. The README still has 86 locators of the form "CG18 line N", the same number as at the merge base; one example is the locator of §2.8 at line 758. They point at lines of a text extraction that a reader does not have; the theorem and the printed page next to each are enough. The locator of §5.9 (line 1263) would also read better as "§1, Theorems 1.2–1.3, pp. 301–302; §5.4, Theorem 5.11, p. 379", because only Theorem 5.11 is in §5. This is for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §2.8(2): H⁰ and H¹ vanishing at m now from ALS.6.5 | (n,F)=(3,ℚ); (2,ℚ(ζ₅)) | §2.8: d=5, (q₀,ℓ₀)=(2,1), degrees excluded {0,1,4,5}; d=6, (2,2), excluded {0,1,5,6}. ALS.6.5 covers degrees 0 and 1 for exactly these (n,F) | matches; duality supplies d−1 and d |
| p > n unramified ⇒ p ∤ #μ(F) (§2.8, ALS.6.5 Check) | ℚ(ζ₅) p=5; ℚ(ζ₁₂) p=3; ℚ(ζ₈) p=2 | μ₁₀, μ₁₂, μ₈: each p dividing #μ is ramified or ≤ n; ℚ(ζ₅) with p=3 or 7: p ∤ 10 | holds; ζ_p ∈ F forces p to ramify |
| ALS.6.5 first item: H⁰ eigensystems are Eisenstein | n=2 and n=3, trivial χ | T¹=1+q, polynomial (X−1)(X−q). n=3: [3,1]_q=[3,2]_q=1+q+q²; X-coefficient q·T²=q+q²+q³=e₂(1,q,q²); constant −q³T³=−q³ | reducible ⇒ Eisenstein, as §2.8 route (1)–(2) uses |
| Galois type and non-Eisenstein agree between §2.1 and ALS.4.10 | coefficient of X^{n−i} | §2.1: (−1)^i N(λ)^{i(i−1)/2}T_{λ,i}, unnormalized. ALS.4.10: (−1)^j q_v^{j(j−1)/2}T_v^j, unnormalized. Eisenstein means absolutely reducible in both | same predicate |
| Coefficients: B^van(a) (§2.3) is stated with O(ψ); ALS.6.5 uses trivial k | ψ=χ, an Iwahori character at R | §0.5(1): O(χ)⊗k ≅ k, Hecke-equivariant; ALS.6.5 uses k; dévissage (§2.6) gives O/ϖᵃ | consistent |
| Levels: "every level K′" | K′ ∈ 𝒦_Q: Iwahori at R, K₀/K₁ at Q, non-neat | ALS.6.5: every compact open K, neat or not, stabilizers retained, S ⊇ places where K is not hyperspecial (S_p ∪ R ∪ Q) | covered |
| Dual ideal m* | §2.8(2) hypothesis: B^gal and non-Eisenstein at m* | ALS.6.5: applies to 𝔪^∨ of ALS.5a.4 when Galois type and non-Eisenstein; §0.2 uses the same involution ι | matches |
| Connected real points (§2.8, ALS.6.5) | PGL₃(ℝ); PGL₂(ℂ)²; PGL₂(ℝ) | −I has det −1, so PGL₃(ℝ)≅SL₃(ℝ) is connected; PGL₂(ℂ)² connected; PGL₂(ℝ) has 2 components, outside scope | holds |
| KTheoryLowDegrees contract (changed sentence) | §11.6 on main | factors characters through the congruence quotient for the PGL₃/ℚ and CM-quartic PGL₂ lattices when p>n is unramified; one common neighbourhood for a finite-dimensional character space; imaginary quadratic SL₂ excluded | contract matches; the §2.8 Check gives the imaginary quadratic case without the congruence subgroup property |
| Scope sentence: single owner | KTheoryLowDegrees §11.6, ALS.6.5, closest roadmaps | §11.6 names ALS as the user for the H¹ statement; no other roadmap states the localized H⁰/H¹ vanishing | ALS.6.5 is the only owner |
| §2.8 locators (route unchanged) | CG18 line 4744; line 3235 | Remark 9.3: file page 119, printed p. 415, (q₀,ℓ₀)=(2,2),(2,1), congruence subgroup property. Lemma 5.9(1): file page 80, printed p. 376, H_i vanishes for i=0,3 | correct |
| §2.3 locator (B^van defined there, concluded in §2.8) | CG18 line 4706 | Conjecture B(4)(a)–(b), file page 118, printed p. 414 | correct |

- Previous review: no findings; its one format note (line-number locators) is not repaired and lies in untouched text (N01).
- Seeded sample: none of the sampled sections is in the changed passages, and the change alters none of their statements. Checked instead: the locators of §2.8 and §2.3, the passages the change rests on.
- Gap closure: the needs sentence of `gap:congruence-character-localized-h1` was compared clause by clause with ALS.6.5; every clause is stated there. The slug no longer occurs anywhere in the README. Ten declared gaps remain, each with its contract.
- Cross-roadmap citations resolved: ALS.6.5 at this head; ALS.4.10 and ALS.5a.4 at this head; KTheoryLowDegrees §11.6 on main. KTheoryLowDegrees cites no ArithmeticLocallySymmetricSpaces section, so there is no cycle.
- Dependency check (`--depcheck`, `--pr 4856`): `depcheck: 48 roadmaps, 192 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line. The same check for ArithmeticLocallySymmetricSpaces: 0 problems.
- Automatic checks: all pass on this head (re-run), apart from the scope check set aside below. The diff stat outside the 37 folders of this pull request is empty.
- `lake env lean` on `Suggested.lean`: exit 0, no output. The file is unchanged and declares nothing, so there was no `#check @name` comparison and no one-tactic probe.
- Pull-request text read against this folder's change: it is a revision of a roadmap on main that turns one gap into a citation of a new ALS unit, and the description says so. No sentence is contradicted; no heading, headline or declaration changes; no supplier is added (ArithmeticLocallySymmetricSpaces and KTheoryLowDegrees were already suppliers).
- Downstream use: not run, since this is an incremental review. The one clause the change re-points, H⁰/H¹ vanishing at m and m* in §2.8(2), is provided by ArithmeticLocallySymmetricSpaces ALS.6.5.
- Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, PotentialAutomorphyInfrastructurePartII, PotentialAutomorphyInfrastructure and GlobalGaloisDeformations (scope and a search for the object), and KTheoryLowDegrees §11.6. Shared object: localized H⁰/H¹ vanishing for PGL₃/ℚ and CM-quartic PGL₂, owned by ArithmeticLocallySymmetricSpaces ALS.6.5. Ownership against open pull requests: no open pull request changes this roadmap or drops an id it cites.
- Source independence: changed passages only; 5 passages (the §2.8 hypothesis sentence, §2.8 route (2), the scope sentence and the two contract sentences) compared with 1 source (CG18 Remark 9.3, Lemma 5.9), sharing at most two consecutive words ("the lattices"). Largest share CG18, 71 of 83 locators (CGH20 11, KT17 1). Contents were not compared, since the diff adds, removes or reorders no layer.
- Research link: §2.8 is the small-rank verification of Conjecture B(4)(a) in Calegari–Geraghty (2018), Remark 9.3. The headline targets are Calegari–Geraghty (2018) Lemma 8.2, Proposition 8.5, Lemma 9.6 and Theorem 9.19, applied in Theorem 5.16; §5.5 is the smooth case used by Calegari–Geraghty–Harris (2020). This rests on the README and on CG18 as read.

## Not verifiable

- none

Automatic checks set aside as false positives: a standalone re-run of the checks, which is not given the pull request's other roadmap folders, reports the 36 sibling README files as changes outside this folder; they belong to this pull request.

## Source issues

- **Misprint** in CG18 at Remark 9.3, published p. 415: the source says duality at m and m* gives vanishing of compactly supported cohomology in degree q₀ − 1; it should be degree d − 1 = q₀ + ℓ₀ + 1, the degree dual to H¹; affects nothing.

## For the human reviewers

- none
