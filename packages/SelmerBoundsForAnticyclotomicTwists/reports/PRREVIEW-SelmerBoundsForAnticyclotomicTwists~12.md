# Review of SelmerBoundsForAnticyclotomicTwists (pull request #3298 at 2e0177e)
Folder: `TauCetiRoadmap/ShortGRH/SelmerBoundsForAnticyclotomicTwists/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 404 changed lines since `30bd232`. The new Layer 6 (6.1 modules of cocycles against Bloch–Kato Selmer groups, 6.2 cup-orthogonality against the local Tate pairing, 6.3 classes of lattices against inertial types), the "In standard terms" paragraphs of 3.1, 4.1, 4.6, 4.7, 4.8 and 5.4, the rewritten Summary and the notes on names in 1.1, 2.3, 3.1 and 3.2 were recomputed statement by statement on small cases, and every supplier section they cite was opened on `main` or at this head; no statement is false or unsupported, and no layer or item of the README on `main` is removed. The folder is unchanged since the previous review, which had no findings; its small correction and its format note still stand. Accepted, with two small corrections and one format note, none blocking; one question for the author, and two facts for the human reviewers.

## C01 — The list of downstream consumers omits the uses of Layer 6 that this pull request adds in CongruencesOfTwistedThetaLifts

A reader who looks up who relies on 6.1 finds nobody. At this head CongruencesOfTwistedThetaLifts §1.1 ("In standard terms", README line 273) cites 6.1 (a), and its §8.4 applies 6.1 (b) in its proof route and names 6.1 on its *Needs:* line (lines 1936 and 1974). The bullet under "Downstream consumers" (line 1728) lists only §§1.1, 1.3, 6.1, 6.2, 6.4 and 7.3 of that roadmap, for Layers 3–5. A clause such as "its §1.1 and §8.4 use the comparison of the crystalline relations with the Bloch–Kato conditions (6.1 (a), (b))" would complete it.

## C02 — The pull request's description does not say that this roadmap gains suppliers

The description lists the suppliers gained by twelve of the 22 roadmaps, and names this roadmap only in the closing list. A reader therefore cannot tell that Layer 6 and the "In standard terms" paragraphs make six roadmaps new suppliers of this one, none of which the README at the merge base mentions: SelmerIwasawaCohomology (§§2.1, 2.5, 2.9, 2.15, 4.9), PadicHodgeRegulators (§§1.1, 1.6), PadicHodgeTheory (§5.3), ProfiniteCohomology (§9.6), ClassFieldTheory (§5.1) and ArithmeticGaloisDuality (§§R02.1.2, R02.1.3), all on `main`. The new text also cites one more section of two existing suppliers (ArithmeticGaloisRepresentations §2.3, IdelicReciprocityCountsAndCyclotomicClassGroups §1.3) and the layers this pull request adds to CrystallineRepresentationsAndKisinModules (Layer 7) and GaloisRepresentationsOfUnitaryEigenforms (Layer 10).

A bullet of the same form as the others would be right, for instance: "SelmerBoundsForAnticyclotomicTwists gains six suppliers, all on main and named only by its Layer 6 and the paragraphs that refer to it: SelmerIwasawaCohomology (§§2.1, 2.5, 2.9, 2.15, 4.9), PadicHodgeRegulators (§§1.1, 1.6), PadicHodgeTheory (§5.3), ProfiniteCohomology (§9.6), ClassFieldTheory (§5.1) and ArithmeticGaloisDuality (§§R02.1.2, R02.1.3)."

## N01 — The *Origin* of 6.1 names Bloch and Kato (1990) with no locator

The References entry has none either. The sections 6.1 rests on give one: PadicHodgeRegulators §1.6 cites §3.7, (3.7.1)–(3.7.3), and Proposition 3.8, and SelmerIwasawaCohomology §4.9 cites §3.7 and Proposition 3.8, pp. 352–359. Citing the same place in 6.1 (and Proposition 3.8 in 6.2) would let a reader find it.

## Questions for the author

- The *Origin* lines of 6.1, 6.2 and 6.3 say that [ShortProof] states no such comparison. CrystallineRepresentationsAndKisinModules §§4.1 and 4.2 give `Lib/PadicHodge/BlochKato.lean` as the file of the crystalline cocycles for `B_max`. Does any file of the repository relate these cocycles to an `H¹_f` defined through `B_cris`, or to cohomology classes? If one does, the *Origin* lines would cite it. The repository's files were not read for this review, so the negative claim is unchecked.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 6.1 (a), forward | `X = ℤ_p(1)` over `ℚ_p`; `X = ℤ_p`; `B = Frac(O)/O` | `rk Z_f = 1 + 1 = 2` = coboundaries 1 + `H¹_f` 1; `ℓ^k c ∈ Z_f(X)`, relation passes to `V` since `X` torsion-free | holds; needs no potential crystallinity |
| 6.1 (a), converse | `X = ℤ_p` trivial, `B = ℤ/p`; `X = 0`; `a` a unit | obeying maps are `ā·deg mod p` = unramified homs = image of `H¹_ur(ℤ_p)`; `X = 0`, `B = 0`: both sides 0 | holds; potential crystallinity used for continuity and finite generation (7.5 (a), 4.2 (a)) |
| 6.1 (a), summand step | `Z_f` free of rank `r`, finite `F` | evaluation injective mod `ϖ` ⇒ injective, image a summand `S`; `aX^F ∩ S = aS`; so `c` unique mod `a·Z_f` | route sound |
| 6.1 (b) | `ζ = 1`; `ℓ = 2`, `ζ = −1`; `ℓ = 3`, `ζ = −1` | coboundary of `x` at `γ` is `(ζ−1)x`: kernel `Bⁿ` if `ζ = 1`, `Bⁿ[2]` if `ℓ = 2`, `0` if `ℓ = 3` | unit hypothesis needed and present |
| 6.1 (b), places | `v ∉ S`; infinite places | `H¹(I_v, Bⁿ) = Hom(I_v, Bⁿ)`: class unramified iff cocycle zero on `I_v`; `E` CM: complex, no condition | equality as stated |
| 6.1 (c) | `γ_*` at `S_T`, `Q ∩ S₀ = ∅`; `O ⊂ O′` | `ψ(γ_*) = 1`, `ψρ(γ_*) = ζ_*`, `ζ_* − 1 \| ζ_*² − 1`; `Z_f(ρ ⊗ O′) = Z_f(ρ) ⊗ O′` coordinatewise | holds; length bound by injectivity |
| `H¹_{f,S}` definition | `v ∉ S`, `ρ` unramified | `H¹_ur(T) = T/(F−1) ↠ (T/a)/(F−1) = H¹_ur(T/a)`; SelmerIwasawaCohomology §2.15 (iv) and next sentence say the same | agrees with §§2.9, 2.15, 4.9 |
| 6.2 (a) | `Y = L = ℤ_p` trivial, `ψ` a generator; `m = 0` | `gψ − ψ = (χ(g) − 1)ψ`: pairing mod `p^m` iff `μ_{p^m} ⊂ K_Γ`; `c` = coboundary of `p^{−m} ⊗ ψ`; `m = 0`: every `ψ` | holds |
| 6.2 (b) | `m = 0`; general `m` | `H²(K, ℤ/1) = 0` both sides; `H¹(K, ℚ̄^×) = 0` gives `H²(μ_{p^m}) ↪ Br(K)` | holds |
| 6.2 (c) | `𝒬 = ∅`; `L = ℤ_p`, `Y = ℤ_p`, `μ_p ⊂ K`, `m = 1` | `δ = 0`, quotient 0; two unramified classes cup to 0 (through `H²(K^ur/K) = 0`), so `δ = 0` | holds; uses `Z_f ↠ H¹_f` (7.5 (b)) |
| 6.2 (d) | `Y = ℤ_p`, `L = ℤ_p(1)`, `ψ = id` | unramified class ∪ Kummer class of a unit `u`: invariant `v(u)·a = 0`; `H²(K, ℤ_p(1)) ≅ ℤ_p` torsion-free | holds (PadicHodgeRegulators §1.6, de Rham `V`) |
| 6.3 (a) | `V` crystalline; `K = ⊥` | `r_V\|_I = 1`: `K(s, Q) ⇒ Q(1) = 0`; `near 1 ⊔ ⊤ = ⊤`, `near 1 ⊔ ⊥ = near 1` | holds; filters read as in 3.1 |
| 6.3 (b) | `[L₀ : ℚ_p]` components | inertia fixes `L₀`, so is linear; `φ` commutes with it and permutes components cyclically | kills on one iff on all (matches CrystallineReps 7.4) |
| 6.3 (c) | `d = 0`; `d = 1`; `d = 2`, niveau 2, `f_Γ = 1` | `d = 0`: `e = 1`, `q = 1`; `d = 1`: `q = X − y`, type `(p, f, f)`; `d = 2`: orbit `{y, y^p}`, degree `2 ≤ f d² = 4` | holds; 4.8 (a) with `N = d`, `r = f_Γ d` gives `(p, f_Γ d, f_Γ d²)` |
| 3.1 tame-type note; "In standard terms" | literature definition; `𝒞(⊤, ⊥, U)` | type = `I_K → GL_n` with open kernel, extending to `W_K`, trivial on wild inertia | correct; consistent with 6.2, 6.3 |
| 3.7 (affected by the 3.1 note) | its hypothesis on `K` | `K(s, ·)` a tame type for every inertial `s`, class `𝒞(F, K, U)`; CEGS2022 line 813 is §3.1 | consistent |
| 1.1 note | 6.1 (c); SelmerIwasawaCohomology §2.1 | §2.1: global module, local modules, localisation maps, conditions | matches |
| 2.3 Stickelberger note | `m = 3` | `θ = ⅓σ₁^{−1} + ⅔σ₂^{−1}`, the standard element | correct |
| 3.2 Kisin note | CrystallineReps §5.6 at head | §5.6 says no section identifies `N(L)`, `M(L)` with Breuil–Kisin modules | consistent |
| 4.1 In standard terms | 6.1 (a) at `D_v`, `B = O/a` | every obeying map is a reduction of `Z_f`, hence locally constant | holds |
| 4.6 In standard terms | `K_Γ` | fixed field of the stabiliser of `e(E)` is `ℚ_ℓ·e(E)`, its completion; `L_x^∨(1)` pot. crystalline by CrystallineReps 3.6 (c) | holds |
| 4.7 method sentence and note | 6.1 (a), `B = R/ℓ^m` | obeying the relations ⇔ reduction of `Z_f(L)`; the sentence on `main` said "weaker" | correction right; intro of Layer 6 covers non-Galois `R` |
| 4.8 In standard terms | CongruencesOfTwistedThetaLifts §1.2 (2) | level `S`: good, so crystalline, above `ℓ` off `M`; finite type at `M` | holds through 6.3 (a), CrystallineReps 7.4 (c) |
| 5.4 In standard terms | main summand, level `∅` | unramified off `ℓM`; potentially crystalline above `ℓ`; `S = {w \| ℓp₀p₁} ∪ Q ∪ Q̄`; all crystalline relations imposed | 6.1 (b) equality applies |
| Summary, first paragraph | 2.7 (a), 5.1 | every `ψ^j` ramified at each place of `Q`, anticyclotomic so also at `Q̄`; 5.1: local relations = the crystalline relations | consistent |

- Seeded sample: 3.1, 4.1, 4.7, 4.8, 5.4, 6.1, 6.2 lie in the change and were reviewed in full; 3.7 is affected by the note in 3.1 and was read. 2.6, 3.3, 3.3a, 3.5, 3.6, 4.2 and 5.2 are untouched, cite only [ShortProof], and were not re-reviewed.
- Source locators checked against the text: 1 (CEGS2022 line 813, §3.1, for 3.7). The changed passages add no locator into a readable source.
- Cross-roadmap citations resolved: 30. On `main`: SelmerIwasawaCohomology §§2.1, 2.5, 2.9, 2.15, 4.9; PadicHodgeRegulators §§1.1, 1.6; PadicHodgeTheory §5.3; ProfiniteCohomology §9.6; ClassFieldTheory §5.1; ArithmeticGaloisDuality §§R02.1.2, R02.1.3; ArithmeticGaloisRepresentations §2.3. At this head: CrystallineRepresentationsAndKisinModules §§3.6 (c), 4.1 (a) (d), 4.2 (a), 5.6, 7.2 (b)–(e), 7.3 (d), 7.4 (a)–(c), 7.5 (a) (b); GaloisRepresentationsOfUnitaryEigenforms §10.7 (a) (b); IdelicReciprocityCountsAndCyclotomicClassGroups §1.3; CongruencesOfTwistedThetaLifts §§1.1–1.3, 8.4.
- Merge base against head: 0 layers removed, 0 retitled, 1 added (Layer 6). The 23 removed lines are rewraps of the Summary, Conventions, 3.1, 3.2 and the supplier list, and the corrected method sentence of 4.7; no item is lost. No route section has Layer 6 on its *Needs:* line.
- Library: no `B_cris`, `B_max` or Bloch–Kato condition in the pinned Mathlib or Tau Ceti (searched by object), so the module docstring's claim that neither headline is statable stands, also in the Bloch–Kato form.
- Dependency check: `depcheck: 43 roadmaps, 367 edges, 0 problem(s)`; no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: no output, exit 0; it declares nothing, so there is no signature to compare and no one-tactic probe to run.
- Automatic checks: the worker's run on this head passed every check; the pull request changes no file outside the ShortGRH roadmap folders.
- Overlap check: read SelmerLengthBoundsAndLocalLifting, CongruenceModulesOfThetaLifts, LengthBoundsInPadicFamilies (on `main`, family RiemannHypothesisForDirichletLFunctions); CongruencesOfTwistedThetaLifts, CrystallineRepresentationsAndKisinModules (on `main` and at this head); the ShortGRH index. Comparison of crystalline relations with Bloch–Kato conditions and Selmer groups: owned here (6.1), cited by CongruencesOfTwistedThetaLifts §§1.1, 8.4. `Z_f` against `H¹_f`: CrystallineRepresentationsAndKisinModules §7.5, cited here. Selmer modules against classes: GaloisRepresentationsOfUnitaryEigenforms §10.7, cited here. SelmerLengthBoundsAndLocalLifting states its bounds on classes directly and shares no object with Layer 6. Nothing else shared.

Source independence: changed passages only; 12 passages compared (the Summary, the four notes on names, the six "In standard terms" paragraphs, Layer 6) with what they cite, which is supplier roadmaps and Bloch–Kato (1990), not readable here; CEGS2022, the one cached text, is not cited by the change; none shared. Largest share [ShortProof], 38 of about 47 locator places, not read. The added Layer 6 is arranged by object (Selmer groups, Tate pairing, inertial types) and has no counterpart in [ShortProof] by the README's own *Origin* lines: independent.

Research link: the bounds feed Ribet's method in CongruencesOfTwistedThetaLifts; Layer 6 restates them for Bloch–Kato Selmer groups (Bloch–Kato 1990). Nearest published results the README names: Bertolini–Darmon (1994), Mazur–Rubin (2005), Nekovář (2006), Caraiani–Emerton–Gee–Savitt (2022) §3.1. Rests on the README.

## Not verifiable

- Bloch–Kato (1990), named without locator in 6.1 and 4.4: not in the manifest and not opened; the statements taken from it were checked against SelmerIwasawaCohomology §4.9 and PadicHodgeRegulators §§1.1, 1.6 instead.
- [ShortProof]: its files were not read, so the sentence "[ShortProof] states no such comparison" in the *Origin* lines of 6.1–6.3 is unchecked (see the question above).

## Source issues

- none

## For the human reviewers

- Scope: about 38 of 47 locator places point to [ShortProof], an unpublished Lean repository at a pinned commit; the *Origin* lines mark most route results "particular to this proof", and no refereed source states them.
- Not tested: [ShortProof], the source with the largest share of locators, was not read; wording and arrangement were not compared with it. The changed passages cite no [ShortProof] locator.
