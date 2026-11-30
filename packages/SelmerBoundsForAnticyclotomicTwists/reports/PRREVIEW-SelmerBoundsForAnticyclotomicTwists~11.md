# Review of SelmerBoundsForAnticyclotomicTwists (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/SelmerBoundsForAnticyclotomicTwists/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 404 changed lines since `30bd232`. The new Layer 6 (6.1 Selmer modules of cocycles against Bloch–Kato Selmer groups, 6.2 cup-orthogonality against the local Tate pairing, 6.3 classes of lattices against inertial types) and the new "In standard terms" paragraphs in 3.1, 4.1, 4.6, 4.7, 4.8 and 5.4 were checked statement by statement on small cases, together with the rewritten Summary and the notes on names in 1.1, 2.3, 3.1 and 3.2. Every supplier section they cite was read on `main` or at this head, and none of them is false or unsupported. No layer or item of the README on `main` is removed. Accepted, with one small correction and one format note, neither blocking; one question for the author, and a scope fact for the human reviewers.

## C01 — The list of downstream consumers does not mention the uses of Layer 6 that this pull request adds in CongruencesOfTwistedThetaLifts

A reader looking for who relies on 6.1 finds no consumer. At this head, CongruencesOfTwistedThetaLifts §1.1 ("In standard terms") cites 6.1 (a). Its §8.4 has 6.1 (b) on its *Needs:* line, and its Layer 8 introduction and scope cite this roadmap's Layer 6. The bullet under "Downstream consumers" (line 1728) still lists only §§1.1, 1.3, 6.1, 6.2, 6.4 and 7.3 of that roadmap, and only for Layers 3–5. Add a clause such as "its §1.1 and §8.4 use the comparison of crystalline relations with the Bloch–Kato conditions (6.1 (a), (b))".

## N01 — The *Origin* of 6.1 names Bloch and Kato (1990) with no locator

The References entry has none either. The sections that 6.1 rests on give one: SelmerIwasawaCohomology §4.9 and PadicHodgeRegulators §1.1 cite §3.7, (3.7.1)–(3.7.3), for the definition of `H¹_f`. Citing the same place here would let a reader find it.

## Questions for the author

- The *Origin* lines of 6.1, 6.2 and 6.3 say that [ShortProof] states no such comparison. The repository's file tree at the pinned commit has a folder `Lib/PadicHodge/BlochKato` (with `BlochKato.lean` and `CocycleContinuity.lean`). Do these files compare crystalline cocycles for `B_max` with an `H¹_f` defined through `B_cris`? If they do, the *Origin* lines would cite them. I read only the file tree, not the files.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 6.1 (a), forward | `X = ℤ_p(1)` over `ℚ_p`, `B = ℤ/p`; `X = 0` | jump `−1`: `rk Z_f = 1 + 1 = 2` = coboundaries (1) + `H¹_f` (1), matching 7.5 (b); `X = 0`: both sides 0 | holds, no potential crystallinity needed (7.5 (a), 4.1 (a)) |
| 6.1 (a), converse | `Z_f(X) = 0`; `B = Frac(O)/O` | relation `f(g) = id` forces `z(g) = 0`; locally constant `z` lands in `ℓ^{−k}X/X ≅ X/ℓ^k` | holds; finite `F` with injective evaluation exists since `Z_f/ϖ` is finite |
| 6.1 (b) | `ℓ = 3, ζ = −1`; `ζ = 1`; `ℓ = 2, ζ = −1` | `ζ−1 = −2` is a unit for `ℓ = 3`: kernel 0; `ζ = 1` and `ℓ = 2` excluded by the unit hypothesis | hypothesis needed and present |
| 6.1 (c) | `γ_*` at a place of `S_T`, `Q` auxiliary for `S₀` | `(Q ∪ Q̄) ∩ S₀ = ∅`, so `ψ(γ_*) = 1`; `ζ_* − 1` divides the unit `ζ_*² − 1`; `ψ = 1` on `D_w`, `w | ℓ` | holds; length bound via injectivity |
| `H¹_{f,S}` definition | `v ∉ S`, `ρ` unramified | SelmerIwasawaCohomology §2.15 (iv): `H¹_f = H¹_ur` for `T`, `W`; `W_M` image of `H¹_f(T)` | agrees |
| 6.2 (a) | `Y = L = ℤ_p` trivial, `ψ = 1` | `gψ − ψ = (χ(g)−1)ψ`: pairing mod `p^m` iff `μ_{p^m} ⊂ K_Γ`; `c = p^{−m}(gψ−ψ)` = coboundary of `p^{−m}⊗ψ` | holds |
| 6.2 (b) | `m = 0`; general `m` | `H²(K, ℤ/1) = 0`: both sides trivial; `H¹(K, ℚ̄^×) = 0` makes `H²(μ_{p^m}) → Br(K)` injective | holds |
| 6.2 (c) | `𝒬 = ∅` | `L^{⊥∅}` = all maps, `δ = 0`; `H¹_f^{⊥} = H¹_f`, length 0 | holds |
| 6.2 (d) | `Y = ℤ_p`, `L = ℤ_p(1)`, `ψ = id` | unramified class ∪ Kummer class of a unit has invariant `v(u)·χ(Frob) = 0`; `H²(K, ℤ_p(1)) ≅ ℤ_p` torsion-free | holds (PadicHodgeRegulators §1.6, de Rham) |
| 6.3 (a) | `V` crystalline | `r_V|_I = 1`, `β_s = 1`; `K(s,Q) ⇒ Q(1) = 0 ⇒ Q(β_s) = 0` | holds; filters `⊤`, `⊥` read as in 3.1 |
| 6.3 (b) | `[L₀:ℚ_p]` components | `φ` is `σ`-semilinear, commutes with inertia, and permutes components cyclically; inertia fixes `L₀` | kills on one component iff on all |
| 6.3 (c) | `K_Γ = ℚ_p`, `d = 1` and `d = 2` niveau 2 | `d=1`: type `(p,1,1)`, `q = X − [y]`; `d=2`: eigenvalues `y, y^p`, orbit 2, `e = p²−1`, min. poly degree 2 ≤ 4 | holds; `(p, f_Γd, f_Γd²)` correct |
| 3.1 tame-type note | literature definition | `τ: I_K → GL_n` with open kernel, extends to `W_K`, trivial on wild inertia | correct |
| 2.3 Stickelberger note | `m = 3` | `θ = ⅓σ₁ + ⅔σ₂^{−1}`, the standard element `Σ_{(a,m)=1}{a/m}σ_a^{−1}` | correct |
| 3.2 Kisin note | CrystallineReps §5.6 and Summary at head | both say `N(L)` is not identified with Breuil–Kisin modules | consistent |
| 4.1 In standard terms | 6.1 (a) at `D_v` | continuous cocycle into discrete `Bⁿ` = locally constant cocycle | holds |
| 4.6 In standard terms | `K_Γ` | fixed field of `{g : g|e(E) = id}` is `ℚ_ℓ·e(E)`, the completion | holds; `L_x^∨(1)` pot. crys. by CrystallineReps §3.6 (c) |
| 4.7 (method sentence, In standard terms) | 6.1 (a) with `B = R/ℓ^m` | obeying the relations is equivalent to being a reduction of `Z_f(L)`; the old sentence said "weaker" | correction right |
| 4.8 In standard terms | 6.3 (a), CrystallineReps 7.4 (c) | `P` kills `s` iff `P(r_D(s)) = 0` | holds |
| 5.4 In standard terms | main summand (Congruences 1.3 (2)) | level `∅`: good (unramified) off `M`, `ℓ`; finite type = pot. crys. above `ℓ`; `S = {w | ℓp₀p₁} ∪ Q ∪ Q̄` | 6.1 (b) equality applies |
| 5.1 (sample, relied on) | `S_T`, local relations | `S_T` = places above `ℓp₀p₁`; local relations = all crystalline relations | consistent with 5.4 note |
| 2.7 (sample, relied on) | "places where the twist ramifies" | 2.7 (a): every `ψ^j` ramified at every place of `Q`, anticyclotomic, so also at `Q̄` | consistent with Summary |
| Sample 3.1, 3.2, 4.7, 4.8, 5.4, 6.1 | changed passages | no new literature locator; supplier sections resolved (below) | sound |

- Sample targets outside the change (1.4, 2.1, 2.2, 2.6, 3.5, 4.5, 5.3) are unchanged text and were not re-reviewed; 2.7 and 5.1 were read because the new text relies on them.
- Cross-roadmap citations resolved: 28. On `main`: SelmerIwasawaCohomology §§2.1, 2.5, 2.9, 2.15, 4.9; PadicHodgeRegulators §§1.1, 1.6; PadicHodgeTheory §5.3; ProfiniteCohomology §9.6; ClassFieldTheory §5.1; ArithmeticGaloisDuality §§R02.1.2, R02.1.3; ArithmeticGaloisRepresentations §2.3. At this head: CrystallineRepresentationsAndKisinModules §§3.6 (c), 4.1 (a) (d), 4.2 (a), 5.6, 7.2 (b)–(e), 7.3 (d), 7.4 (a)–(c), 7.5 (a) (b); GaloisRepresentationsOfUnitaryEigenforms §10.7 (a) (b); IdelicReciprocityCountsAndCyclotomicClassGroups §1.3; CongruencesOfTwistedThetaLifts §§1.1–1.3.
- Merge base against head: 0 layers removed, 0 retitled, 1 added (Layer 6). The 23 removed lines are rewraps of the Summary, Conventions, 3.1, 3.2 and supplier list, plus the corrected method sentence of 4.7. No item is lost.
- Library: no crystalline period ring (`B_cris`, `B_max`) and no Bloch–Kato condition in the pinned Mathlib or Tau Ceti, so the headlines in their Bloch–Kato form are not statable either. The module docstring's conclusion stands.
- Dependency check: `depcheck: 45 roadmaps, 391 edges, 0 problem(s)`. No UPWARD or CYCLE line. Every added supplier is on `main`, apart from layers that this pull request adds to sibling roadmaps on `main`.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output, exit 0. The file declares nothing, so there are no signatures to `#check`.
- Automatic checks: the worker's run passed everything. My rerun passed every check except one, which is set aside below.
- Overlap check: read SelmerLengthBoundsAndLocalLifting, CongruenceModulesOfThetaLifts, LengthBoundsInPadicFamilies (open); CongruencesOfTwistedThetaLifts, CrystallineRepresentationsAndKisinModules (on `main`, and at this head); ShortGRH index. Shared objects and owners:
  - comparison of crystalline relations with the Bloch–Kato conditions: this roadmap (6.1); CongruencesOfTwistedThetaLifts §8.4 cites it;
  - `Z_f` against `H¹_f`: CrystallineRepresentationsAndKisinModules §7.5, cited here;
  - Selmer modules against classes: GaloisRepresentationsOfUnitaryEigenforms §10.7, cited here.
  - Nothing else is shared.

Source independence: changed passages only. I read 12 passages of the change against what they cite: the Summary, the notes in 1.1, 2.3, 3.1 and 3.2, the six "In standard terms" paragraphs, and Layer 6. The only literature they cite is Bloch–Kato (1990), not readable here. CEGS2022, the one cached text, is not cited by the change. The formula in 2.3 is the standard Stickelberger element and is forced. No shared wording was found. The largest share of locators is [ShortProof], 44 of about 57 literature locators. The added Layer 6 is organised by object (Selmer groups, Tate pairing, inertial types) and has no counterpart in [ShortProof]: independent.

Research link: the bounds feed Ribet's method (CongruencesOfTwistedThetaLifts) for a zero-free half-plane. The new Layer 6 states them for Bloch–Kato Selmer groups (Bloch–Kato 1990). Nearest published results: Bertolini–Darmon (1994) on auxiliary primes; Mazur–Rubin (2005), Nekovář (2006) on Selmer presentations; Caraiani–Emerton–Gee–Savitt (2022) §3.1. This line rests on the README.

## Not verifiable

- Bloch–Kato (1990), cited without locator in 6.1 and 4.4: not in the manifest, and the published volume is paywalled; not opened.
- [ShortProof] files: only the repository's file tree at the pinned commit was read (public GitHub API), not file contents. The negative claim in the *Origin* lines of Layer 6 is therefore unchecked (see the question above).

Automatic checks set aside as false positives: the check that a pull request changes no file outside the roadmap folder under review (an edit elsewhere would escape this review) flagged, in my rerun, the READMEs of the 21 other ShortGRH roadmaps, because the rerun was not told which folders the pull request owns. This pull request revises all 21 of them, each under a review of its own, so none of those changes lies outside the pull request's folders.

## Source issues

- none

## For the human reviewers

- Scope: 44 of about 57 literature locators point to [ShortProof], an unpublished Lean repository (github.com/lsernau/grh-lean at a pinned commit). The *Origin* lines mark most route results "particular to this proof", and no refereed source states them.
- Not tested: [ShortProof], the source with the largest share of locators, was read only as a file tree. The wording and arrangement checks against it were not made; the changed passages cite no [ShortProof] locator.
