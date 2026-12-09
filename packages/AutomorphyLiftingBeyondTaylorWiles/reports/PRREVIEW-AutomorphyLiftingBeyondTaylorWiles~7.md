# Review of AutomorphyLiftingBeyondTaylorWiles (pull request #4856 at 70e094a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `6efc72c`. The change replaces the declared gap for localized H⁰/H¹ vanishing in §2.8(2) by a citation of ArithmeticLocallySymmetricSpaces ALS.6.5, which the same pull request adds; that section was read against §2.8 clause by clause and states what the gap asked for, at the same generality and with the same Hecke-polynomial convention. There are no findings; one small correction (the description does not say how the conflict with #4867 in this README is ordered) and one format note about untouched text, neither blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — The description does not name #4867, whose head conflicts with this one in this README

Whoever merges second has to resolve a conflict the description does not announce. #4867 also revises this README (it adds §3.9 and turns `gap:nonsemisimple-two-scalar-taylor-wiles` and `gap:cht-big-image` into citations of LocalGaloisDeformationRings §2.33 and ArithmeticGaloisRepresentations §7.14). Both pull requests rewrite the Dependencies line of Layer 2 (line 769): #4867 replaces the gap token there by "2.33", this pull request appends "and ALS.6.5" to the ArithmeticLocallySymmetricSpaces list. The description's notes for review list the conflicts with #4172, #4352, #4629, #3027 and #4811 but not this one. The targets changed are otherwise disjoint: #4867 leaves §2.8, the scope sentence and the two contracts as they are on `main`.

A sentence in the notes for review would settle it, for example: "AutomorphyLiftingBeyondTaylorWiles is also edited by #4867, on the Layer 2 dependencies line; whichever merges second keeps both edits to that line (§2.33 in the LocalGaloisDeformationRings list and ALS.6.5 in the ArithmeticLocallySymmetricSpaces list)."

## N01 — Untouched text: line-number locators remain throughout the README

Carried over from the previous review, not repaired, and in text this change does not affect. The README still gives locators of the form "CG18 line N" beside the theorem and printed page (for example the locator of §2.8, line 758). They point at lines of a text extraction a reader does not have; the theorem number and the printed page next to each suffice. For a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §2.8(2): H⁰, H¹ vanishing at m from ALS.6.5 | (n,F)=(3,ℚ); (2, CM quartic) | d=8−3=5, ℓ₀=1, q₀=2, excluded {0,1,4,5}; d=6, ℓ₀=2, q₀=2, excluded {0,1,5,6}. ALS.6.5 gives degrees 0,1 for exactly these (n,F) | matches; duality gives d−1, d |
| ALS.6.5 Hecke polynomial of H⁰ eigensystems | n=2; n=3, χ trivial | ∏(1+qʲt): n=2 gives 1+(1+q)t+qt²; n=3 gives 1+(1+q+q²)t+q(1+q+q²)t²+q³t³; equals Σ q^{i(i−1)/2}[n,i]_q tⁱ | (X−1)(X−q)(X−q²): reducible, Eisenstein |
| p>n unramified ⇒ p∤#μ(F) | ℚ(ζ₅): p=5; p=3,7. ℚ(ζ₁₂): p=3 | #μ=10: 5 ramifies, 3,7∤10. #μ=12: 3 ramifies, 2≤n | holds |
| Levels and coefficients | K′ non-neat; O(χ)⊗k | ALS.6.5: K neat or not, stabilizers kept, trivial k; §0.5(1) gives O(χ)⊗k≅k; §2.6 passes to O/ϖᵃ | covered |
| Dual ideal m* | hypothesis of §2.8(2) | §2.8 assumes B^gal and non-Eisenstein at m*; ALS.6.5 applies to 𝔪^∨ of ALS.5a.4 under the same two conditions | matches |
| Connected real points | PGL₃(ℝ); PGL₂(ℂ)²; PGL₂(ℝ) | det(−I₃)=−1 so PGL₃(ℝ)≅SL₃(ℝ), connected; PGL₂(ℂ) connected; PGL₂(ℝ) has 2 components, not in scope | holds |
| KTheoryLowDegrees contract sentence | §11.6 on main | finite central kernel C, p∤#C: characters factor through the congruence quotient; common neighbourhood for a finite-dimensional space; H¹ statement left to ALS | contract matches |
| §2.8 locators (seeded sample) | CG18 line 4744; line 3235 | Remark 9.3: file p. 119 = printed 415, (q₀,ℓ₀)=(2,2),(2,1), both m and m*. Lemma 5.9(1): file p. 80 = printed 376, i=0,3 | correct |
| §2.3 locator (cited by §2.8; seeded sample) | CG18 line 4706 | Conjecture B(4)(a) range [q₀, q₀+ℓ₀], (b) boundary; file p. 118 = printed 414 | correct |

- Previous review (same folder text; no change since the head it read): no findings; its format note on line-number locators is not repaired and lies in untouched text (N01).
- Seeded sample: of the fifteen sampled sections only §2.8 falls in the changed passages, and §2.3 is cited by it; both locators read in CG18. The other thirteen are untouched and not affected by the change.
- Source locators checked against the text: 3 (CG18 Remark 9.3, Lemma 5.9(1), Conjecture B(4)).
- Cross-roadmap citations resolved: ALS.6.5, ALS.4.10, ALS.5a.4, ALS.6.2 at this head (ALS.6.5 is not on `main`; this pull request adds it); KTheoryLowDegrees §11.6 on `main`. The slug `congruence-character-localized-h1` no longer occurs in the README; ten declared gaps remain, each with its contract.
- Record: 0 headings removed or added; no layer, item or declaration removed.
- Dependency check (`--depcheck`, `--pr 4856`): `depcheck: 47 roadmaps, 189 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed on this head. The diff outside the 37 folders of this pull request is empty. `lake env lean` on `Suggested.lean`: exit 0, no output; the file is unchanged and declares nothing, so no `#check @name` comparison and no one-tactic probe applied.
- Pull-request text: this folder's change is a revision of a roadmap on `main` turning one gap into a citation of a new ALS unit; the description says so (ALS.6.5 is in its table of new units, KTheoryLowDegrees is named as newly cited by ArithmeticLocallySymmetricSpaces). No sentence is contradicted by this folder; C01 is the one omission.
- Downstream use: not run (review of a change). The one clause re-pointed, H⁰/H¹ vanishing at m and m* in §2.8(2), is provided by ArithmeticLocallySymmetricSpaces ALS.6.5.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, PotentialAutomorphyInfrastructure, GlobalGaloisDeformations (searched for the object) and KTheoryLowDegrees §11.6; shared object: localized H⁰/H¹ vanishing for PGL₃/ℚ and CM-quartic PGL₂, owner ArithmeticLocallySymmetricSpaces ALS.6.5 (no other roadmap, open or on main, states it). #4867 changes this roadmap and conflicts on one line (C01); it drops no id cited here.

Source independence: changed passages only; 5 passages (the §2.8 hypothesis sentence, route (2), the scope sentence, the two contract sentences) compared with 1 source (CG18 Remark 9.3 and Lemma 5.9), none shared beyond two consecutive words; largest share CG18; contents not compared, since the diff adds, removes or reorders no layer.

Research link: §2.8 is the small-rank verification of Conjecture B(4)(a) of Calegari–Geraghty (2018), Remark 9.3; the roadmap's headline targets are the conditional modularity-lifting theorems of that paper (§9, Theorem 9.19), used by Calegari–Geraghty–Harris (2020). Rests on the README and on CG18 as read.

## Not verifiable

- none

## Source issues

- **Misprint** in CG18 at Remark 9.3, published p. 415: the source says duality at m and m* gives vanishing of compactly supported cohomology in degree q₀ − 1; it should be degree d − 1 = q₀ + ℓ₀ + 1, the degree dual to H¹; affects nothing.

## For the human reviewers

- none
