# Review of WeaklyGroupTheoreticalBraidImages (pull request #6700 at c047a2a)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings. The determinant bound of 0.2 (block determinants of order dividing |G|D² after a gauge) is false for the trivial group and C = Rep(C₃), where the block is the flip with determinant −1 and |G|D² = 9, and the claim that the determinant data form a braided G-crossed pointed category fails on the same instance; 1.2 derives its kernel bound from it. One supplier citation of 0.1 points at sections that do not state what is used. There are five small corrections and three format notes; the human reviewers are asked to look at one item (a second error in the main source, beyond the one the roadmap already repairs).

## R01 (P1) — The block-determinant bound of 0.2 fails for the trivial group and C = Rep(C₃), and with it the claim that (a_C, m, v, b) is a braided G-crossed pointed category

Section 1.2 bounds the scalar kernel through "§0.2's block determinant bound", so an implementer who follows the plan must prove a statement that has a counterexample, and the bound `|G|D^{n+2}` of 1.2 is left without a derivation.

The instance: G trivial (a boundary the Check of 1.2 itself includes), C = Rep(C₃) with its symmetric braiding, so D = 3 and R is the regular representation. All simples have dimension 1, so `det_C` is the ordinary determinant on the underlying vector space. The induced object of R is R, and the induced-object crossing of 0.2 (lines 125–129) is `c_{R,R}`, the flip of V⊗V with dim V = 3. The flip is −1 on Λ²V, of dimension 3, so `det_C(c_{R,R}) = −1`, and `(−1)^{|G|D²} = (−1)⁹ = −1`. This is an honest automorphism of R⊗R, so no choice of regular-word comparison and no crossed gauge changes it: its order is 2, which does not divide 9. On the same instance `b_{e,e} = det_C(c_{R,R})^{D²} = −1`, while on Vec over the trivial group the two hexagons give b = a(e,e,e) and the cocycle condition gives a(e,e,e) = 1; so either "normalized 3-cocycle" in 0.1 or "these and a_C define a braided G-crossed pointed category" in 0.2 (lines 111–112) fails. The cause is general: the identifications `R_f⊗R_g ≅ D R_fg` reorder summands, and a permutation π of the copies of mR has `det_C = sgn(π)^D`, which disappears only when D is even. [GN] Corollary 4.7 and the sentence after its (29) have the same defect; the roadmap corrects the exponent of Remark 4.6 but inherits this one.

The smallest change: state the coherence equations of the determinant data with the sign cochains that the comparison maps produce (or restrict the sign-free statement to even D), state the block bound with the exponent those corrected equations give (the instance shows it must be even here; `2|G|D²` is the natural candidate, which I did not verify in general), change the bound of 1.2 to match (finiteness of the kernel needs only some exponent depending on |G|, D and n), and add Rep(C₃) over the trivial group as a negative-control Check in 0.2.

## R02 (P2) — 0.1 cites PivotalSpherical §§6.1–6.3 for split simple families and FP dimensions, which those sections do not state

The `*Needs:*` line of 0.1 (line 95) and the supplier contract (lines 317–318, "PivotalSpherical §§6.1–6.3 supplies split simple families and FP dimensions") send an implementer of `det_C` to the wrong place. On main, PivotalSpherical §6.1 is squared norms without a pivotal structure, §6.2 the global dimension, §6.3 pseudo-unitarity over ℂ; none constructs the finite simple family or the FP dimension of an object. Split simple families are PivotalSpherical §3.3; Frobenius–Perron dimensions of a finite tensor category are FiniteTensorAndExactModuleCategories §0.5 (and, for the based ring, BasedRingsAndFusionGradings Layer 1, which FusionArithmeticAndLifting §0.1 already transports). Cite those in the Needs line and in the contract; keep §6.3 only where the canonical positive structure is actually used (2.2, through BraidedFusionAndModularData §4.2).

## C01 — The Check of 1.2 says "the permutation kernel is still the pure subgroup" for G = 1, but the kernel of π is then all of Bₙ

Lines 200–201 read as a statement about ker(π), which for G = 1 acts on a one-point set and so is Bₙ; lines 178–179 say exactly that. What is meant is K = ker(π) ∩ Pₙ. Write "K is the pure subgroup, although ker(π) is all of Bₙ".

## C02 — The reference to EGNO §8.27.11 for braid-image questions should be §8.27.8

In the references (line 348), EGNO §8.27.11 is "Modular invariants"; the finiteness of braid-group images is §8.27.8 (the section BraidImageFiniteness cites). §§3.5 and 9.8 are right.

## C03 — The two theorems of `Suggested.lean` are short linear algebra on free variables and carry hypotheses they do not need

`scalarImage_pow_eq_one` has a four-line proof at the pin (`ρ g = a • id`, `LinearMap.det_smul`, `LinearMap.det_id`, `pow_mul`), and that proof uses neither `[Nontrivial V]` nor `hN` (for V = 0 the exponent is 0). `finite_scalarImage` needs both, and follows from the first by finiteness of roots. Neither mentions an object of the roadmap, so as an acceptance test they ask little; the headline theorem is correctly declared not statable. Would you mark them in the module docstring as the auxiliary step of 2.2 rather than headlines, drop the two unused hypotheses from the first, and name `scalarImage` in 2.2 so the prose and the Lean can be matched?

## C04 — 2.1 applies 1.1, which needs C_e nondegenerate, but names no source for that

BraidedFusionWittAndCores §4.3 gives Z(B) ≃ C^G with C_e pointed, the grading faithful and C integral; nondegeneracy of C_e comes from Z(B) being nondegenerate and TensorGroupActionsAndEquivariantization §3.2 (nondegenerate iff faithful grading and nondegenerate neutral component). Add that section to the Needs line of 2.1 (line 221–223) and say so in the sentence at line 214.

## C05 — The reverse crossed category C^rev is used in 1.1 and 2.1 but is specified only in a Conventions bullet

Lines 55–57 define C^rev by de-equivariantizing (C^G)^rev and ask for "the required underlying graded-category comparison" without saying what is to be proved. What 1.1 and 1.2 use is: C^rev is an integral braided G-crossed category on the same grading group, its neutral component is (C_e)^rev with the same G-action, and (C^rev)^G ≃ (C^G)^rev as braided categories. State these in 1.1 with the locator [GN] §3.4 and Proposition 3.9, which the reference list omits.

## N01 — TeX-style subscripts and superscripts stand outside code spans

Twenty-one places (for example the displays at lines 65 and 107–109, `R_{…}` at line 48, `D^{n+2}` at line 188) use `_{…}` or `^{…}` in running text. Put the displays in indented code blocks and the inline ones in code spans or Unicode.

## N02 — Pull-request numbers and process words in the README and the Lean docstring

Lines 290, 309 and 321 name pull requests by number and call suppliers "proposed"; the module docstring says the author has not run Lean on this head. Cite suppliers by roadmap and section only and drop the status sentence (the file elaborates, with `sorry` the only warning).

## N03 — The three declarations of `Suggested.lean` have no docstrings

Each of `scalarImage`, `scalarImage_pow_eq_one` and `finite_scalarImage` would carry a one-line docstring stating its mathematics; the module docstring's title would follow the "<title>: target signatures" form.

## Questions for the author

- Is the normalized-cocycle claim for `a_C` in 0.1 intended for one specified convention of the distributivity maps? For C = Rep(C₃) over the trivial group, the copy-permutation `(a, s) ↦ (a, s − a)` on the nine copies of R is even, while the convention that also swaps the two copy indices is odd and gives a_C(e,e,e) = −1. I could not decide the claim because the README leaves the convention open ("specified distributivity maps").
- Does the bound `λ^{|G|D^{n+2}} = 1` of 1.2 survive for K ⊂ Pₙ without the block bound? For G = 1 it does (pure braids are products of conjugates of squares, so the signs cancel); I did not settle general G.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 `det_C` and its identities ([GN] §4, Prop. 4.2) | λ·id on X; Vec_H^ω graded by H/N | det(λ id) = λ^(Σ dim Hom(Z,X)·FPdim Z) = λ^FPdim X; a_C = ∏ω^\|N\| over cosets, matches [GN] Ex. 4.4 | holds | none |
| 0.1 a_C normalized cocycle ([GN] Prop. 4.3) | G = 1, C = Rep(C₃), two distributivity conventions | copy permutation even → a = 1; with index swap odd → a = (−1)^9 = −1 | convention-dependent | question |
| 0.2 exponent D⁴ ([GN] Rem. 4.5–4.6) | Vec_C3^δq ⊠ Rep(C₂), q(1,1) = 2 | D = 2; a_C = (δq)^16; t = q⁻¹ gives 1; t = q⁻⁸ gives (δq)^−112 = 2^112 at (1,1,2) | README's correction right; source wrong | none |
| 0.2 block bound ([GN] Cor. 4.7) | G = 1, C = Rep(C₃); sVec; semion; C(ℤ/3,q) | Rep(C₃): det flip = −1, (−1)^9 = −1 ≠ 1; sVec: det 1; semion: (−i)^4 = 1; C(ℤ/3,q): −1 | false at D = 3 | R01 |
| 0.2 crossed pointed structure | G = 1, C = Rep(C₃) | b = −1, m = 1; hexagons force b = a = 1 | false | R01 |
| 1.1 Lagrangian diagonal ([GN] Def. 6.1, Lemma 6.3, Prop. 6.4) | C_e = C(A,q) | q(a)·q(a)⁻¹ = 1 on a⊠a; FPdim = \|A\|, \|A\|² = FPdim(C_e⊠C_e^rev); (\|G\|D)² = \|G\|²D² | holds | C05 |
| 1.2 paired transfer ([GN] Prop. 7.1) | G = 1, n = 2; \|G\| ≥ 2 | G = 1: ker π = B₂ ⊄ P₂; \|G\| ≥ 2: g_i = 1 tuples give faithful Sₙ action, ker π ⊂ Pₙ; (λ, λ⁻¹) ↦ id | transfer holds; bound's derivation fails | R01, C01 |
| 2.1 integral case ([GN] Thm 7.2, Prop. 3.10) | chain of hypotheses | Z(B) integral (forgetful functor preserves FPdim); §4.3 gives pointed, faithful, integral; nondegeneracy via TGAE §3.2 | holds | C04 |
| 2.2 square-class reduction ([GN] Thm 7.2) | Ising; Vec; zero Hom space | √2·√2 = 2; det on Hom(Z, X₁⊗⋯⊗Xₙ) kills [I,I], λ^(N·dim) = 1; zero block excluded | holds; ordinary determinant replaces the irrational exponent correctly | none |
| `scalarImage_pow_eq_one` | V = 0; N = 0 | V = 0: exponent 0, true; proved in 4 lines without `Nontrivial`, `hN` | true | C03 |
| `finite_scalarImage` | V = 0; N = 0 with Γ = kˣ | V = 0: image is k, infinite; N = 0: image kˣ, infinite; both hypotheses needed | true | C03 |
| PivotalSpherical §§6.1–6.3 citation | sections opened on main | 6.1 squared norms, 6.2 global dimension, 6.3 pseudo-unitarity; split simple families at 3.3 | not what is used | R02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | BasedRingsAndFusionGradings §2.1 | yes (open pull request) | yes | positive dimension vector of an irreducible module |
| 0.1 | BasedRingsAndFusionGradings §3.1 | yes (open pull request) | yes | equal dimensions of faithful components |
| 0.1 | FusionArithmeticAndLifting §0.1 | yes (open pull request) | yes | transport to categories, faithful stages |
| 0.1 | PivotalSpherical §§6.1–6.3 | yes (main) | no | R02 |
| 0.2 | CohomologyOfGroups §6.1 | yes (main) | yes | normalized cochains |
| 0.2 | TensorGroupActionsAndEquivariantization §§0.1, 1.1, 3.1 | yes (main) | yes | conventions agree: tensorator, compositor, crossed braiding directions |
| 0.2 | ConcreteFusionCategories §0.1 | yes (main) | yes | change of associator by a cochain |
| 0.2 | BraidImageFiniteness §1.1 | yes (open pull request) | yes | μ_m-valued 3-cocycle representative; degree 3 only |
| 1.1 | FiniteTensorAndExactModuleCategories §0.4 | yes (main) | yes | Deligne product |
| 1.1 | TensorGroupActionsAndEquivariantization §§1.1–1.2, 3.1–3.2 | yes (main) | yes | induction, crossed braiding on C^G, nondegeneracy criterion |
| 1.1 | ConcreteFusionCategories §§2.1–2.2 | yes (main) | yes | pre-metric groups, isotropic subgroups |
| 1.1 | FusionArithmeticAndLifting §1.1 | yes (open pull request) | yes | Lagrangian recognition, Tannakian required |
| 1.1 | BraidedFusionAndModularData §§0.1, 1.2 | yes (main) | yes | centralizers, nondegeneracy |
| 1.2 | BraidImageFiniteness §§0.1–0.2 | yes (open pull request) | §0.1 yes | summand, pure-to-full and transport comparisons are all in §0.1; §0.2 (monomial groups) is not used |
| 1.2 | TensorGroupActionsAndEquivariantization §1.1 | yes (main) | yes | induction I(X) = ⊕ T_g(X) |
| 2.1 | BraidedFusionWittAndCores §4.3 | yes (open pull request) | yes | pointed neutral component, faithful, integral; not nondegeneracy (C04) |
| 2.1 | FusionArithmeticAndLifting §§0.2–0.3 | yes (open pull request) | yes | closure under centres |
| 2.1 | TensorMoritaAndCentres §§3.1–3.2 | yes (main) | yes | centre and transport |
| 2.1 | BraidImageFiniteness §§0.1, 2.1 | yes (open pull request) | yes | restriction to a full braided subcategory; group-theoretical theorem |
| 2.2 | BasedRingsAndFusionGradings §3.3 | yes (open pull request) | yes | square-class grading |
| 2.2 | FusionArithmeticAndLifting §§0.2–0.3 | yes (open pull request) | yes | closure under products and subcategories |
| 2.2 | BraidedFusionAndModularData §§4.1–4.2 | yes (open revision only) | yes | finite-order double braidings for all objects; canonical positive structure |
| 2.2 | BraidImageFiniteness §§0.1–0.2 | yes (open pull request) | §0.1 yes | pure tuples to full images on direct sums |

- Source locators checked against the text: 11 of [GN] (Prop. 3.10, 4.2, 4.3, Rem. 4.5, 4.6, Cor. 4.7, Def. 6.1, Lemma 6.3, Prop. 6.4, Prop. 7.1, Thm 7.2; GN lines 411–700), 3 of Natale (Thm 1.1, 4.1, 4.2; lines 80, 590, 625), 3 of EGNO (§§3.5, 8.27.11, 9.8), ERW's bibliographic data against [GN]'s reference list.
- Library declarations opened at the pin: `TauCeti.BraidGroup`, `permHom`, `pureSubgroup` (TauCeti/GroupTheory/SpecificGroups/Braid/Basic.lean); `LinearMap.det_smul`, `LinearMap.det_id` (used in the probe). No group-theoretical, equivariantization or crossed-braiding carrier exists in Tau Ceti at the pin, so the headline theorem is not statable.
- Cross-roadmap citations resolved: 23 rows above, on main or at the open heads.
- Dependency check: `depcheck: 38 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (two); `#check`-level comparison of the three elaborated types with the file shows no lost binder. One-tactic probe (`simp`, `rfl`, `infer_instance`, `simp_all`, `exact?`) closes neither theorem.
- No change outside the folder. Description read against the head: it says the pull request adds the roadmap, names both supplier pull requests and the six sections; nothing contradicted.
- Downstream use: [GN] Theorem 7.2 (README Summary and 2.2), 4 clauses: braided fusion category over algebraically closed characteristic-zero k → Conventions and the library suppliers; weakly group-theoretical → FusionArithmeticAndLifting §0.2; braid representation and property F → BraidImageFiniteness §0.1; every object and strand count → 2.2. Not statable in Lean at the pins (no carrier for the second and third clauses), as the module docstring says.
- Overlap check: read BraidedFusionWittAndCores, FusionArithmeticAndLifting, BraidImageFiniteness, ConcreteFusionCategories, FusionExtensionsAndBrauerPicard, TensorGroupActionsAndEquivariantization; pointed-core presentation → BraidedFusionWittAndCores §4.3; finite-root 3-cocycle gauge and the group-theoretical theorem → BraidImageFiniteness; crossed fibre products, integral determinants and the weakly group-theoretical theorem are owned only here (BraidImageFiniteness's scope excludes the [GN] extension).

Source independence: 8 passages compared with 2 sources ([GN], Natale), none shared beyond forced formulas; largest share GN, 11 of 18 locators; contents compared with GN (§4 ↔ Layer 0, §6 and Prop. 7.1 ↔ Layer 1, Thm 7.2 ↔ Layer 2; §§2, 3, 5 are in suppliers): the order is forced by the Needs lines 1.2 → 0.2, 1.1 and 2.1 → 1.2, 2.2 → 2.1: independent.

Research link: The headline is Green–Nikshych (2019), Theorem 7.2: property F for weakly group-theoretical braided fusion categories, a case of the Naidu–Rowell conjecture, extending Etingof–Rowell–Witherspoon (2008) and using Natale's core theorem; rests on the README's references and the [GN] text read.

## Not verifiable

- none

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in GN at Remark 4.6, p. 12: the source says a 2-cochain t with t^D = r changes the determinant cocycle by d(r); it should be t^(D⁴) = r, by the source's own Remark 4.5; affects the proof.
- **Error** in GN at Corollary 4.7 and the sentence after (29), p. 12: the source says the determinant functions form a crossed structure on a pointed category, so block determinants become |G|D²-th roots of unity; it should allow the signs of summand permutations (trivial G, Rep(ℤ/3): determinant −1, exponent 9); affects the proof.
- **Error** in GN at §7, before Proposition 7.1, p. 14: the source says the kernel of the action on G^(2n) lies in the pure braid group; it should exclude trivial G or intersect with the pure braid group; affects nothing.

## For the human reviewers

- Licence/attribution: the README's last line and the Lean module docstring credit two AI tools ("Muse Spark and Codex"); the docstring also says the author did not run Lean on this head (it elaborates).
- Scope: the roadmap asserts an error in a published source ([GN] Remark 4.6) and this review finds a second one ([GN] Corollary 4.7); no published erratum was found or claimed. The main theorem itself is not put in doubt by either.
