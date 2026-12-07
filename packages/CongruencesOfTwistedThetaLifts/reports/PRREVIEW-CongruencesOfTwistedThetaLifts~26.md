# Review of CongruencesOfTwistedThetaLifts (pull request #3533 at 619b15a)
Folder: `TauCetiRoadmap/ShortGRH/CongruencesOfTwistedThetaLifts/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 274 changed lines since `c5393aa`. The folder is identical to the head the previous review read, so I rechecked the changed passages against the sections they cite as those now stand (CrystallineRepresentationsAndKisinModules §3.1 was rewritten since, and its Layer 7 is back): the definitions and trace criteria of 1.2 (1) and 1.3 (3), the tame exponent of 1.2 (3), the new paragraphs of 3.1, 4.3 and 6.5, the shortened 8.1 (a), and the routes of 8.1, 8.3 and 8.4. They hold and every citation resolves. There are no findings; two small corrections, both carried over from the previous review and not yet made (one of them now smaller), and one format note. For the humans only the scope question of earlier reviews remains.

## C01 — The new paragraph of 3.1 says the character cocycles are used only with `e ≠ 0`, but 4.4 (b) and 6.5 use them with `e = 0` as well

A reader who sets the paragraph beside 3.7 finds the trivial character among those whose cocycle modules need a triangle cost, and cannot tell whether the paragraph covers it. In the paragraph *In standard terms* of 3.1 (line 864): "In their use (4.4 (b), 6.5) the coefficients are the Tate twists `(O/ℓ^ν)(−e)`, `e ≠ 0`". But 3.7 (7) asks for a triangle cost "for each `e`", with `ξ_0 = 1` (3.7 (1)); 6.5 takes it from 4.4 (b), which is stated for every `e < t′` (line 1220) and for `e = 0` is bounded through `Sha_0(O, ν)` (4.1 (1)). For `e = 0` every coboundary is `0`, so the remaining sentences of the paragraph, which are about `e ≠ 0`, stay true. Suggested text: "the coefficients are the Tate twists `(O/ℓ^ν)(−e)`, `0 ≤ e < t′`; for `e = 0` there are no coboundaries, and for `e ≠ 0` the coboundaries vanish at the tame generators …".

## C02 — The description says the move of identifications into the defining sections "is done for one roadmap", and does not mention that this roadmap made it for two notions

A reader of the description expects this roadmap's definitions to be those of `main`. They are not: 1.2 (1) now defines conjugate self-duality as "continuous and semisimple" with `R^c ≅ R^∨ ⊗ χ^{t*}`, and 1.3 (3) defines lift trace as the isomorphism `u ≅ (R ⊗ ψ) ⊕ ⊕ χ^e`; in both the trace form of the formal proof becomes a criterion to prove, and 8.1 is retitled, its (a) keeping only `χ^{t*} = cyc^{1−t′}` and a pointer to that criterion. The description's sentence is "That step is done for one roadmap, CrystallineRepresentationsAndKisinModules". It also leaves out that 4.4 gains a *Needs* entry on CrystallineRepresentationsAndKisinModules §4.2 (c), that 1.1, 1.2, 1.3, 6.2 and 6.5 gain entries on GaloisRepresentationsOfUnitaryEigenforms §2.1 (and 1.2 on its §8.4), and that the Tau Ceti contract gains `Representation.nonempty_equiv_of_character_eq_of_isSemisimpleRepresentation`. Suggested addition: "CongruencesOfTwistedThetaLifts: 1.2 (1) and 1.3 (3) define conjugate self-duality and lift trace as the standard isomorphisms, with the trace forms as criteria proved there; 8.1 is retitled under its number and its (a) refers to the criterion of 1.2 (1); 4.4 now needs CrystallineRepresentationsAndKisinModules §4.2 (c)." The part of this remark that concerned Layer 7 of CrystallineRepresentationsAndKisinModules no longer applies: that layer is present at this head with its six sections, as the description says.

## N01 — In 1.2 (3), line 350, "the form, with the sign `s(z)/z`" uses the wrong word: "with the quotient `s(z)/z` (not its inverse)" would say what is meant.

## Verified sound

Previous review's remarks at this head: C01 (3.1, `e ≠ 0`) not repaired, raised again as C01; C02 (description) partly settled, Layer 7 of the supplier being restored, the omission of this roadmap raised again as C02; N01 not repaired, raised again.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.2 (1) definition | rank 1, `R = χ^a`, `t′ = 2k + 1` | `R^c = χ^a`; `R^∨ ⊗ χ^{t*} = χ^{2k−a}`; equal iff `a = k` (χ of infinite order) | separates `a` | none |
| 1.2 (1), degenerate | `n = 0`; `R = 1`, `t′ = 0` and `1` | rank 0: both sides zero; `t* = 0` in both: `1^c = 1 = 1^∨` | holds | none |
| 1.2 (1) criterion, ⇒ | `R = 1 ⊕ χ`, `t′ = 2` | span diagonal, Gram matrix of `tr(XY)` on `E₁₁, E₂₂` is `I`; `1 + χ(g) = χ(g)(1 + χ(g)⁻¹)` | true | none |
| 1.2 (1) criterion, negative control | non-split extension of χ by 1, `t′ = 2` | traces `1 + χ` satisfy the relation; span upper triangular; `tr(E₁₂X) = 0` for all `X` | excluded by the trace-form clause | none |
| 1.2 Check, `cyc` variant | `t′ = 1`, `t′ = 2` | `t′ = 1`: exponents `{0}` both sides; `t′ = 2`: `{0, 1}` against `{−1, −2}` | holds for 1, fails for 2 | none |
| 1.2 (1) route, cited sections | GaloisRepresentationsOfUnitaryEigenforms §2.1 (a), (b), (d), (f), (g) | (a) `r∘f`, normal image: `g ↦ g^c` is an automorphism; (f) any field; (g) characteristic 0; (b) equal traces ⇒ conjugate | each step supported | none |
| 1.2 (3) tame exponent via `κ_A` | `π′ = uπ`, `z′ = u^{1/(Q−1)}z`, `s ∈ I_A` | `s(z′)/z′ = s(z)/z`, inertia fixing `u^{1/(Q−1)}` (`Q − 1` prime to `p`) | agrees with §8.4's presentation there | none |
| 1.3 (3) criterion, negative control | `R` of rank 0, `t′ = 2`, `u` non-split extension of χ by 1 | `tr u = 1 + χ = tr(1 ⊕ χ)`, `u ≇ 1 ⊕ χ` | needs `u` semisimple, as stated | none |
| 1.3 (3), every use | 1.3 (4), 2.8, 6.5, 6.6 (b), 6.7 (a), 8.3 | `u` of a type or attached ⊗ character (semisimple); `R` a main summand (1.2 (1)) | criterion applies | none |
| 3.1 new paragraph | coboundary `(χ^e(g) − 1)m` at `τ_j`, at `φ_j ∈ G_ν`; `e = 0` | `χ(τ_j) = 1`; `χ^e(φ_j) ≡ 1 mod ℓ^ν` (4.1 (a)); `e = 0`: all coboundaries `0` | true for `e ≠ 0`; `e = 0` also used | C01 |
| 4.3 new sentence (sample) | PotentialAutomorphyInfrastructurePartII §4.1; `t_V = 1` | §4.1: `r̄|G_F` absolutely irreducible; `t_V` odd (1.4), so `(R ⊗ ψ) ⊕ ⊕χ^e` has an invariant line | residually reducible, as said | none |
| 4.4 new need | CrystallineRepresentationsAndKisinModules §4.2 (c), `a = e`, `e = 0` | "acts through `χ^{−a}`, `a ≥ 0` … `ρ(s) = 1` … Weil pair in case `a = 0` ⇒ `c(s) = 0`" | as cited | none |
| 6.5 new paragraph (sample) | `ℓ = 3`, `t′ = 3`, `(e, e′) = (0, 2)`; `ℓ = 2` | `x² ≡ 1 mod 3` on `ℤ₃^×`; `x ≡ 1 mod 2` on `ℤ₂^×`; `ℓ ≤ t′` ⇔ `ℓ − 1 < t′` | true | none |
| 6.5, suppliers' hypotheses | IntegralHeckeAndGaloisDeterminants §1.4, Layer 6; BellaicheChenevier2009 §1.5; Urban2001 Thm 1.1 | "split multiplicity-free residual law"; DKSW standing hypotheses; Def. 1.4.1, Prop. 1.5.1, Thm 1.5.5 (`Ext¹` bound); `ρ̄₁ ≠ ρ̄₂` | supported | none |
| 6.2, 6.5 new needs | `R′` with nondegenerate trace form; `R` with `ψ′R₀` spanning `M_{r′}(O)` | `R′` semisimple (§2.1 (f)); `R` absolutely irreducible; equal traces ⇒ conjugate (§2.1 (b)) | supported | none |
| 8.1 (a), (b) (sample) | `t′ = 1, 2, 3`; `φ(v₂) = ⟨·, v₂⟩` | `χ^{t*} = cyc^{0}, cyc^{−1}, cyc^{−2}`; `⟨v₁, R(g^c)v₂⟩ = χ(g)^{t*}⟨R(g)⁻¹v₁, v₂⟩` | (a) by unfolding; `φ` intertwines | none |
| 8.1 Check | `[[1, a], [0, x]]`, `[[1, b], [0, y]]` | products' upper-right entries `b + ay`, `a + bx`; commute iff `a(y − 1) = b(x − 1)` | as stated | none |
| 8.3 route (b) | main summands `R`, `R′` | `ψ·tr R + Σχ^e = ψ·tr R′ + Σχ^e` ⇒ `tr R = tr R′`; semisimple ⇒ `R ≅ R′` | true | none |
| 8.4 route, new citations | CrystallineRepresentationsAndKisinModules §3.1 (b), §3.5 (e), (f) as rewritten | (b): potential crystallinity "preserved and reflected" under `E ⊆ E′ = ℚ̄_p`; (e): near-`1` condition ⇔ crystalline over some `L`; (f): decomposition groups through `j` | supports the step | none |
| Conventions: attachment | GaloisRepresentationsOfUnitaryEigenforms §1.5, §2.1 (f), (g) | §1.5: "continuous and semisimple"; nondegenerate trace form ⇔ semisimple in characteristic 0 | true | none |
| Tau Ceti contract | `Representation.nonempty_equiv_of_character_eq_of_isSemisimpleRepresentation` | `[CharZero k]`, both finite-dimensional and semisimple, equal `character` ⇒ `Nonempty (ρ.Equiv σ)`, monoid `G` | matches the README | none |
| Samples 2.5, 6.7, 8.8 (affected) | quadratic relation; lift trace in 6.7 (a); split `v`, `ṽ | v` | tame exponents via §8.4; `N_x` normalised, semisimple; `q_ṽ = Nv ≡ 1 mod ℓ^ν` | consistent with 1.2 (3), 1.3 (3), 4.3 | none |

- Sample: 4.3, 6.5, 8.1 (changed) and 2.5, 6.7, 8.8 (affected) checked; 2.6, 3.2, 3.3, 3.5, 3.6, 6.1, 6.4, 8.5, 8.6 untouched and unaffected. Source locators: BellaicheChenevier2009 Def. 1.4.1, Prop. 1.5.1, Thm 1.5.5 (lines 1198, 1339, 1455–1463) and Urban2001 Thm 1.1 (lines 183–190), read for the 6.5 paragraph; no other changed passage carries a source locator.
- Record: 71 headings and 130 numbered or lettered item lines at the merge base and at this head; the only heading that differs is 8.1 (retitled under its number), whose old anchor nothing on main or in this pull request links to.
- Library at the pins: Mathlib `Representation.IsSemisimpleRepresentation` (`Mathlib/RepresentationTheory/Semisimple.lean`: `ComplementedLattice (Subrepresentation ρ)`); Tau Ceti `Representation.nonempty_equiv_of_character_eq_of_isSemisimpleRepresentation` (`TauCeti/RepresentationTheory/Semisimple.lean`); Tau Ceti `TauCeti.inertiaKummerCharacter`, `coe_inertiaKummerCharacter_apply`, `inertiaKummerCharacter_eq_of_isUniformizer` (`TauCeti/NumberTheory/LocalField/Tame/Character.lean`). No crystalline period ring and no forms on adelic unitary groups at either pin, so the docstring of `Suggested.lean` stands.
- Cross-roadmap citations resolved in changed text: GaloisRepresentationsOfUnitaryEigenforms §§1.5, 2.1 (a), (b), (d), (f), (g), 8.4, 10.4 and CrystallineRepresentationsAndKisinModules §§3.1 (b), 3.5 (e), (f), 4.2 (c) at this head; IntegralHeckeAndGaloisDeterminants §1.4 and Layer 6, PotentialAutomorphyInfrastructurePartII §4.1, ArithmeticGaloisRepresentations §7.4 on main. The tool's list of citations found nowhere holds only `New.` names of [ShortProof].
- Dependency check: `depcheck: 51 roadmaps, 252 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged; a docstring and an empty namespace) exits 0 with no output; there is no declaration to probe or `#check`. The worker's checks passed.
- Headlines: the five of the Summary (7.3, 6.9, 6.5, 2.8, 4.3) are each named in the module docstring as not statable, with the missing carriers; unchanged by this pull request.
- Ownership: conjugate self-duality with a twist and lift trace are defined only here, as on main; the only other texts that name them are siblings of the family citing §§1.2, 1.3. Ownership against the open pull requests was checked with the search over their heads.

Overlap check: read SelmerBoundsForAnticyclotomicTwists, GaloisRepresentationsOfUnitaryEigenforms, the ShortGRH index, LengthBoundsInPadicFamilies and CrystallineRepresentationsAndKisinModules; nothing shared (semisimplicity and the tame exponent are owned by GaloisRepresentationsOfUnitaryEigenforms §2.1 and §8.4 and cited here; polarisations by ArithmeticGaloisRepresentations §7.4).

Source independence: changed passages only; 3 passages compared with 2 sources (the new 6.5 paragraph against BellaicheChenevier2009 lines 1336–1345 and 1455–1463 and Urban2001 lines 183–190), none shared beyond standard terms; largest share of the locators [ShortProof], a code repository, not in the cache; largest published share BellaicheChenevier2009; no layer added, removed or reordered, so contents not compared.

Research link: 6.5 is Ribet's method bounded by Selmer lengths, after Bellaïche–Chenevier (2009) and Urban (2001); 2.1 and 8.1 compare with the conjugate self-duality of Galois representations of unitary groups (Chenevier–Harris 2013); 2.8 rests on Mínguez's explicit Howe correspondence (2008). Rests on README 2.1, 2.8, 6.5, 8.1 and BellaicheChenevier2009 §1.5.

## Not verifiable

- [ShortProof], the Lean repository the README follows: that `New.Selmer.IsConjSelfDual` and `New.Selmer.HasLiftTrace` state the trace forms that 1.2 (1) and 1.3 (3) now call criteria was not checked; the repository is not in the sources cache.
- Chenevier and Harris (2013) and Shin (2011), named without locators in the reworded *Origin* of 2.1: no text in the cache, so the wording was not compared.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside its roadmap folder, when run on this folder alone, lists 34 files in the other ShortGRH folders and the family index; all belong to roadmap folders this same pull request revises, and nothing outside the family is changed.

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the README's main reference is [ShortProof], a Lean repository at a fixed commit (README References), and its Summary opens with the Riemann hypothesis for Dirichlet `L`-functions.
- Not tested: the wording of the changed passages was not compared against [ShortProof], the source with the largest share of the locators, because it is not in the sources cache.
