# Review of MinimalModelProgramDictionary (pull request #6482 at 4bd8ed6)

**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the 71 lines changed since `a34d2ff`, and the one finding of the previous review is repaired. 9.3 (c1) now states its own hypotheses (flat of finite type, not necessarily proper) and asks properness only for "stable", which is KOL23 Definition 3.40. The five small corrections and two format notes are repaired as well, the repairs introduce no new problem, and there are no small corrections or format notes this round. Two questions of ownership remain for the human reviewers.

## Questions for the author

- 1.3 calls the closure of Eff(X/S) "the π-pseudo-effective cone" and points to LM22 Definition 5.10, which defines π-pseudo-effectivity on the generic fibre. Is agreement meant for every Noetherian S, including S with no ample sheaf? Carried from the previous review: I found neither an argument nor a separating example. The passage is unchanged.

## Previous findings

- R01 — repaired: (c1) reads "the basic set-up is not in force: f is flat of finite type, of pure relative dimension n, with demi-normal fibres, and need not be proper"; "stable when moreover f is proper".
- C01 — repaired: the `*Needs:*` paragraphs of 0.1, 1.1, 2.1 and 2.3 no longer name 2.4; a sentence of prose after each says which Checks use 2.4.
- C02 — repaired: 5.2 (c) reads "For a generic open Kulikov degeneration, AAB25 Remark 3.34 algebraizes the morphism from its total space to its affinization"; Restrictions adds Proposition 3.36.
- C03 — repaired: the last Check of 8.1 ends "although no reflexive power of its canonical sheaf is invertible"; HP10 Remark 2.3 is no longer cited there.
- C04 — repaired: a crepant dlt modification is defined by "(Y, Δ_Y) is dlt and K_Y + Δ_Y = f^*(K_X + Δ); nefness over X is not asked", and nefness is then proved.
- C05 — repaired: the description lists the eleven roadmaps on main cited by name and section, and AlgebraicFoliations §7.5 as the open supplier.
- N01 — repaired: the description's opening paragraph no longer ends "The notions are:".
- N02 — repaired: 6.3 reads "The proof of BW25 Corollary 5.2 records its contraction algebra ℂ[[y]]".

## Verified sound

| target | claim tested | values computed | result |
|---|---|---|---|
| 9.3 (c1), locally stable | agrees with KOL23 Definition 3.40 (KOL23 line 6844) | 3.40: flat, demi-normal fibres; proper only at (3.40.3). V(xy − t) → 𝔸¹_t, char 0: flat, nodal fibres, ω invertible; locally stable in both | holds |
| 9.3 (c1), stable | properness asked | 𝔸¹_k → Spec k: flat, slc fibre, ω ample on an affine scheme, not proper; not stable in (c1), not stable by (3.40.3) | holds |
| 9.3 (c1) ↔ 8.1 | set-up of 8.1 covers (c1) | 8.1 asks flat, finite type, (S₂) fibres of pure dimension n; demi-normal gives (S₂); no properness in 8.1 | holds |
| 9.3 (c1), Check on stable curves | still stable in (c1) | stable curves are proper; ω_(X/S) invertible and f-ample, M = 1 | holds |
| 9.3 (c2) | "basic set-up, which is proper (KOL23, 6.11 and 6.21.1)" | 6.11 (KOL23 line 11359): objects are proper morphisms of pure relative dimension n; 6.21.1 refers to 6.11; first three conditions define locally KSB-stable | holds |
| 9.2 Check, "Properness is not a local condition" | consistent with (c1) and (c2) | V(xy − c) is a locally stable pair; family V(xy − t) locally stable in (a) and now in (c1); (c2) concerns proper families only | holds |
| 3.2 | crepant dlt modification is a dlt modification | f^*(K_X + Δ)·C = 0 for C contracted, so nef over X. Blow-up of crossing point: 1 − 2 + 1 = 0. Blow-up of (𝔸², 0): (K_Y + E)·E = −2, not crepant: K_Y + E = f^*K + 2E | holds |
| 5.2 (c), Restrictions | AAB25 Remark 3.34 and Proposition 3.36 (AAB25 lines 1660, 1677) | 3.34: generic degenerations, X → X_can algebraizable as schemes over Spec ℂ[[t]]; 3.36: every quasi-projective one, proof in the formal set-up; both printed p. 35 | holds |
| 8.1, last Check | cone over (C₁, A) | K not ℚ-Cartier, so no ω^([N]) invertible at the vertex; Kollár's condition over Spec ℂ holds by flat base change | holds |
| 6.3, last Check | BW25 locator | ℂ[[y]] stands in the proof of Corollary 5.2, as 6.4 cites it | holds |
| 0.1, 1.1, 2.1, 2.3 ↔ 2.4 | no cycle among stated needs | needs of 2.4: 0.1, 0.2, 1.1, 2.1, 2.3; none of the four paragraphs names 2.4; layer Dependencies name no 2.4 for them | holds |

The rows for untouched statements stand as in the previous review, of `a34d2ff`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.7 | yes, main | yes | Cartier, ℚ- and ℝ-Cartier divisors and the curve pairing |
| 0.1 | SchemeAndStackFoundations §0.6, §3.4, §4.11 | yes, main | yes | Hartogs for reflexive sheaves; class groups; modifications and strict transforms |
| 1.1 | SchemeAndStackFoundations §4.11 | yes, main | yes | modifications and strict transforms |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §1.3, §1.7 | yes, main | yes | relative Picard number; ampleness |
| 2.1 | AlgebraicFoliations §7.5 | yes, open head | yes | canonical divisor of a foliation; named in the description as the open supplier |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.7, §1.5, §3.1 | yes, main | yes | curve pairing; relative nefness; contractions |
| 3.2 | AlgebraicModuliForArithmeticGeometryPartII §1.5 | yes, main | yes | nefness over X as degree ≥ 0 on contracted curves, which the new proof sentence uses |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1, §3.3 | yes, main | yes | §1.1 defines Num(X/S) and N¹(X/S)_ℚ for proper f; §3.3 defines f-semiample sheaves over a Noetherian base, as (a) and (b) use |
| 5.2 | SchemeAndStackFoundations §4.7, §4.8, §4.10 | yes, main | yes | formal spectra, completion, algebraization |
| 6.3 | McKaySkewGroup §7.3 | yes, main | yes | Checks only: its Check for C₃ gives two exceptional curves meeting in one point, so the A₂ resolution is not simple |
| 8.1 | SchemeAndStackFoundations §0.6, §0.17, §2.6, §2.19, §2.20 | yes, main | yes | reflexive sheaves, depth, cohomology, relative dualizing module |
| 9.3 | SchemeAndStackFoundations §0.17, §0.21, §2.19, §2.20, §2.21, §2.6, §4.15 | yes, main | yes | Serre's conditions, excellence, dualizing modules; stable curves for the Check |
| 9.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes, main | yes | relative ampleness, (iv) |

`depcheck: 31 roadmaps, 124 edges, 0 problem(s)`

- Source locators read against the text this round: 6 (KOL23 Definition 3.40, 6.11, 6.15, 6.21; AAB25 Remark 3.34, Proposition 3.36), all in changed passages of the seeded sample's 9.3 and of 5.2.
- Cross-roadmap citations of the changed sections resolved: 22 distinct section ids in 4 roadmaps (3 on main, AlgebraicFoliations at its open head).
- `Suggested.lean` is unchanged since `a34d2ff`; it elaborates with 3 warnings, one `sorry` per theorem.
- The automatic checks all passed on this head; nothing outside the folder changes; no open pull request changes this roadmap or drops an id it cites.
- Title and description read against this head: no sentence contradicted; the repairs remove or renumber no section and change no supplier.

Overlap check: read LogCalabiYauPairs, AlgebraicModuliForArithmeticGeometryPartII, MultiplierIdealsOfPairsAndPointSeparation, AlgebraicFoliations (open), AbundanceStatement (open); as in the previous review, discrepancies and klt, lc, dlt are shared: the narrower field and characteristic-zero forms are owned on main and named in Scope, the general form is owned here; the change touches none of them.

Source independence: changed passages only; 6 passages compared with 2 sources (KOL23, AAB25), none shared beyond forced hypotheses and standard names; largest share KOL23, as in the previous review; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: the vocabulary of BMP23 and HW23 (mixed and positive characteristic), LM22 (excellent and formal bases), AAB25 (Mori fans of Kulikov degenerations), KS25 (Mukai bundles on nodal Fano threefolds), DW16 and BW25 (contraction algebras), HP10 and KOL23 (ℚ-Gorenstein and KSB families); rests on the README's sources, read at their locators.

## Not verifiable

- KM98, REI83 and HL10: no legal text available; their locators are unchecked. No changed passage cites them.
- HW23 Corollary 4.7, cited by the unchanged first sentence of 3.2, was not opened in this round.

## Source issues

- none

## For the human reviewers

- 7.3 owns slope and Gieseker stability of torsion-free sheaves on normal projective varieties; no roadmap on main or open owns them in dimension above one. Whether a dictionary of the minimal model program is their owner is yours to decide.
- AbundanceStatement (open, #545) defines discrepancies and klt for projective varieties over a field with zero boundary; 0.3–0.4 here own the general form. The two do not cite each other.
