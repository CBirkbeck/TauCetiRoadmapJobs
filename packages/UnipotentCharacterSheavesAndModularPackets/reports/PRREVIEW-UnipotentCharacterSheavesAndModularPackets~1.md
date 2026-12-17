# Review of UnipotentCharacterSheavesAndModularPackets (pull request #6721 at 31eb8d8)

**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons: `Suggested.lean` defines `comultiplication` with `sorry` as its body; the Fourier–Deligne transform, its inversion, its convolution comparison and the Artin–Schreier sheaf are built again in 1.1 and 3.1 although FourierDeligneTransform on main owns them for vector groups; and FiniteTensorAndExactModuleCategories §§1.1–1.2 is cited for finite tensor interfaces that those sections do not state. The mathematics of the seven sections agrees with Boyarchenko–Drinfeld (v3), Deshpande and Datta at every locator read, and the three calibrations of 3.1 recompute correctly. There are five small corrections and three format notes, none blocking; one fact is left for the human reviewers.

## R01 (P2) — `comultiplication` is a definition whose body is `sorry`

`Suggested.lean` line 41 declares `def comultiplication … : e ≅ e ⊗ e := by sorry`, and `comultiplication_hom` (line 45) is a statement about that admitted datum. A `sorry` in data is not a statement to be proved later: any isomorphism `e ≅ e ⊗ e` would fill it, and the theorem after it then constrains an object the file never fixes.

The body is available at the pins. This elaborates with no warning:

```lean
noncomputable def comultiplication {e : C} (p : ClosedIdempotentArrow e) : e ≅ e ⊗ e :=
  (λ_ e).symm ≪≫ @asIso _ _ _ _ (p.arrow ⊗ₘ 𝟙 e) p.left_isIso
```

With that body `comultiplication_hom` closes by `rfl`, so it then asks an implementer for nothing: mark it as a sanity check or leave it out. `expansion_eq` (Boyarchenko–Drinfeld Lemma 2.10) is a real target: neither `simp` nor `monoidal` closes it.

## R02 (P2) — The Fourier–Deligne transform and the Artin–Schreier sheaf already have an owner on main, which 1.1 and 3.1 do not cite

Section 1.1 (lines 149–150) says "Construct the Fourier–Deligne transform using the universal local system, its inverse and convolution comparison on the supplied derived categories", and the first calibration of 3.1 uses "a multiplicative Artin–Schreier line L" on `G_a`. FourierDeligneTransform on main states these for vector groups: kernel transforms and their composition (§§1.1–1.2), Artin–Schreier sheaves and their multiplicativity (§2.5), the transform on a vector bundle (§3.2), inversion (§3.4), and `FT(K₁ * K₂) ≅ FT K₁ ⊗ FT K₂[−r]` (§3.6). For `H` a perfect vector group, `H* ≅ H` and the universal local system is the Artin–Schreier sheaf of the pairing, so 1.1 as written plans the same transform, inverse and convolution comparison a second time; neither the `*Needs:* ` lines of 1.1 and 3.1 nor the supplier contracts name FourierDeligneTransform. It is earlier in the merge order.

The smallest change: in 1.1 build the transform for `H × H*` as a kernel transform of FourierDeligneTransform §§1.1–1.2 with the universal local system as kernel, cite §2.5 for the Artin–Schreier sheaf and §§3.4, 3.6 for the vector-group case, and say in one clause what is new here (a Serre dual that need not be a vector group, noncommutative `H`, and the image subcategory of Boyarchenko–Drinfeld Theorem 3.16(b)). Add the citations to the `*Needs:*` lines of 1.1 and 3.1 and a `From FourierDeligneTransform` entry to the supplier contracts.

## R03 (P2) — FiniteTensorAndExactModuleCategories §§1.1–1.2 does not state the finite tensor interfaces it is cited for

Section 2.2's `*Needs:*` (line 264) and the supplier contracts (lines 380–381: "FiniteTensorAndExactModuleCategories §§1.1–1.2 supplies finite tensor interfaces") point at §1.1 "Actions and equivalences" and §1.2 "Algebra-object modules" of that roadmap, which are about module categories over a tensor category. What 2.2 uses (finite linear categories, exactness of the tensor product, rigid duality, in the proof that the shifted packet is rigid fusion) is in its Layer 0: §0.1 for finite categories and §0.2 "Tensor and duality". An implementer following the citation finds module functors and nothing about the tensor category itself. Cite §§0.1–0.2 in both places, or, if module categories are in fact used in 2.2, say where.

## C01 — In 1.2 the averaging functor is written with a pullback

Line 166 says "Define Av by pr₂* under its inverse, and av by pr₂!". In the README's own notation a superscript star is a pullback (`α*M`, `i*`) and pushforward is written `i_*`, so this reads as the pullback along `pr₂`, which goes from `D_G(X)` to `D_G((G/G′)×X)`, the wrong way. Boyarchenko–Drinfeld (1.5) has the direct image `(pr₂)_*`; write `pr₂_*`.

## C02 — "The isotropic subquotient" in 3.1 should be the anisotropic one

Line 293 says "the isotropic subquotient is trivial in even image dimension and the anisotropic norm form on F_(p²) in odd image dimension". Datta's Theorem 1(b) and the remark after it concern the Witt class: the subquotient `I^⊥/I` by a maximal isotropic subgroup `I`, which is anisotropic. "The Witt class is trivial …" or "the anisotropic subquotient is trivial …" says what is meant.

## C03 — Several locators name the wrong kind of item or an item that is not there

A reader with arXiv v3 open will not find these as cited. In 0.1: "Definitions 1.3–1.4" (1.4 is a remark; convolution is Definition 1.7) and "Appendix A §§A.1–A.5 and A.10–A.12" (Appendix A has subsections A.1–A.6 only; A.10 is a lemma, A.11 an example, A.12 remarks). In 0.2: "Definitions 1.6/1.9" (weak and closed idempotents, Hecke subcategories and minimality are Definitions 1.11; 1.6 defines `D_G(G)` and 1.9 is a remark), "Lemmas 2.14–2.18" (2.16 is a corollary, 2.17 a definition), and "Appendix A §A.12" (the Hecke subcategories of Grothendieck–Verdier categories are §A.6). In 1.2: "Definitions 1.35/1.37/1.51" (1.35 is a lemma, 1.37 a remark; the averaging and induction functors are Definitions 1.36 and 1.38). In the References, Datta's title is "Metric groups attached to skew-symmetric biextensions".

## C04 — Three results cited to Boyarchenko–Drinfeld are only quoted there; the proofs are in a paper the README does not list

Lemma 1.32 (2.1: the Heisenberg idempotent is closed and minimal weak), Proposition 3.3 for noncommutative `H` (1.1: the Serre dual) and Lemmas 5.1–5.2 (1.2: induction preserves weak idempotents and is an equivalence of Hecke categories) are stated in Boyarchenko–Drinfeld with the proof referred to M. Boyarchenko, *Characters of unipotent groups over finite fields*, Selecta Math. 16 (2010): Propositions 8.1(a)–(b), §A.12, and Proposition 5.11, Theorem 5.12, Corollary 5.13 there, as Boyarchenko–Drinfeld quote them. An implementer needs that paper for these three steps. Add it to the References and name it beside the three citations. (I did not open that paper; the numbers are the ones Boyarchenko–Drinfeld give.)

## C05 — The description is out of date about BraidedFusionAndModularData and silent on the Lean file's admitted definition

The description says "BraidedFusionAndModularData is the proposed dependency in #6418". That roadmap is on main now, with the cited §§0.1–0.2, 1.2, 3.1 and 3.3; the sentence can say so. It also says "Bodies are admitted", which covers a definition as well as two theorems; after R01 it would read "the two theorems are admitted; the comultiplication has its body".

## N01 — Lean file form

The namespace is `UnipotentCharacterSheavesAndModularPackets`, not `TauCetiRoadmap.UnipotentCharacterSheavesAndModularPackets`; the README never names the four declarations, so a reader cannot match 0.2 to its formal statements; the module docstring says which sections are construction targets but not, in so many words, that the packet theorem, the exhaustion theorem and the Gauss-sum theorem are not statable at the pins because the equivariant derived category `D_G(G)` with convolution has no carrier there.

## N02 — Wording that is not timeless

"Deliver the seven sections in order" and "This roadmap and admitted signatures are not completed Lean proofs" (Scope and ownership) describe the work rather than the mathematics. The `*Needs:*` line of 0.2 lists "idempotent-monad APIs" of Mathlib; the pinned Mathlib has reflective adjunctions (`CategoryTheory.Reflective`) but no declaration named for idempotent monads.

## N03 — The calibrations of 3.1 would read well as Checks, with one more

The three calibrations are true and discriminating. A fourth that pins the sign: the norm form on `F_9` takes the values 0, 1, 2 with multiplicities 1, 4, 4, so its Gauss sum is `1 + 4ζ + 4ζ² = −3`; on `F_4` it is `1 − 3 = −2`. Both are `−p`, the value the odd case of the theorem requires, including `p = 2`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 morphism square `ψ∘α*ν = pr₂*ν∘φ` | types of `φ:α*M→π*M`, `ψ:α*N→π*N` | README composite `α*M→α*N→π*N` and `α*M→π*M→π*N`: typed. BD Def 1.3 printed `φ∘α*ν`: ill-typed | README right; source misprint | none |
| 0.1 braiding via `ξ(g,h)=(g,g⁻¹hg)`, `τ` | any g,h; S₃ | `μξ(g,h)=g·g⁻¹hg=hg=μτ(g,h)`; matches BD Def A.43 (bd3 line 3244) | holds | none |
| 0.1 full faithfulness only for connected G | G=C₃ constant | equivariant structures on δ₁ = characters of C₃: 3 ≠ 1, so not full for disconnected G | README's restriction needed | none |
| 0.2 idempotent arrow, both conditions; `expansion_eq` | unit object with identity arrow; BD Remark 2.13 one-sided example | unit: both tensorings iso (probe elaborates). One-sided: `P∘ε` iso, `ε∘P` not | both conditions needed; Lean = BD Def 2.8, Lemma 2.10 | none |
| 0.2 minimality `e⊗e′ ∈ {0, e}` | e=0; C fusion with simple unit | e=0 excluded by `e≠0`; in a fusion category the unit is the only nonzero closed idempotent | matches BD Def 1.11(3) | C03 locator |
| 1.1 admissible pair, three conditions | G=H=G_a; G=C₃, H=1 | G_a: G′=G, G′⁰/H=1, isogeny of trivial group. C₃: G′=G, G′⁰=1 | matches BD Def 1.30 (bd3 line 533) incl. `(H∩Hᵍ)⁰`, `Hᵍ=g⁻¹Hg` | none |
| 1.1 Serre dual: `H*` may be disconnected; dimension preserved for commutative H | BD §3.2 (5)–(7) | `dim H* = dim H^ab`; `(H^ab)*` = neutral component | holds | C04 |
| 1.1 Fourier–Deligne transform | H = perfect G_a | `H*≅H`, kernel = Artin–Schreier sheaf of the pairing: FourierDeligneTransform §§3.2, 3.4, 3.6 | duplicate for vector groups | R02 |
| 1.2 Av, av, adjunctions | d=dim(G/G′); G′=G | BD Lemma 1.35: Av=`(pr₂)_*∘(…)⁻¹` right adjoint; `av[2d](d)` left adjoint. d=0: av=Av=id | adjunctions right; Av written as pullback | C01 |
| 1.2 induction theorem `n_f=n_e−d`, `d_f=d_e+d` | `d_e=(dim G′−n_e)/2` | `d_f=(dim G−n_e+d)/2=(dim G′+2d−n_e)/2=d_e+d` | holds; BD Thm 1.52 | none |
| 2.1 `n_{e′}=dim H`; neutral component pointed on (K,q) | G_a: H=G | `L[2](1)[−1]=L[1](1)` perverse, n=1=dim H; K=0, packet Vec | matches BD Thm 1.41(b), De Cor 4.10 | none |
| 2.2 packet theorem, `0≤n_f≤dim G`, `n_f=dim H−dim(G/G′)` | G_a; C₃ | G_a: 1−0=1 ≤ 1. C₃: 0−0=0 | matches BD Thms 1.15, 1.41, 1.49 | R03 citation |
| 3.1 Gauss sum `εp^m`, `m≥0`, ε by integrality of `d_e` | G_a; C₃; F₉, F₄ norm forms | G_a: τ=1, d_e=0, m=0. C₃: Σζ^{ab}=3, d_e=0, m=1. F₉: −3. F₄: −2 | holds; m=0 occurs, so "positive" (Datta intro) is wrong | N03 |
| 3.1 `L*L=L[−2](−1)` on G_a | compact-support fibre integration | `μ_!(L⊠L)=L⊗RΓ_c(G_a)=L[−2](−1)`; `e*e=L[4](2)[−2](−1)=e`; `L[1]*L[1]=L` not perverse | holds | none |
| 3.1 `τ⁺(M)=|Γ|τ⁺(M₁)` | Γ=C₃, M₁=Vec | 3·1=3 = centre of Vec_{C₃} | holds; BD §7.10 (bd3 line 2596) | none |
| 3.1 Witt class | dim f(G) even / odd | Datta Thm 1(b): 0 / norm form on F_{p²}; `dim(G′⁰/H)=2d_e` | holds; wording | C02 |
| `comultiplication` | body `(λ_ e).symm ≪≫ asIso (π ⊗ₘ 𝟙 e)` | elaborates; `comultiplication_hom` by `rfl` | sorry'd data | R01 |

Supplier citations of the sections (all are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | EnhancedDerivedSheaves §§0.1–0.4, E1.3–E1.4 | yes | yes | enhanced categories, tensor/Hom, derived functors |
| 0.1 | EtaleCohomologyFoundations §§F.0.4, F.2.4, F.2.7, F.4.5, F.5–F.6 | yes | yes | topological invariance, lower shriek, Künneth, rational realization, duality, purity |
| 0.1 | EtaleDualityAndPerverseSheaves §§2.1, 2.7–2.8 | yes | yes | heart, smooth morphisms, products |
| 0.1 | GroupSchemesOverABase §§4.1, 4.5–4.6 | yes | yes | quotients, reduced subgroup, identity component |
| 0.1 | SchemeAndStackFoundations §§0.24, 1.21 | yes | yes | perfection; quotient stacks |
| 0.1 | SheafTheoreticSmithTheory §7.3 | yes | partly | discrete Γ acting on a category only; the README says the algebraic-action comparison is its own |
| 1.1 | GroupSchemesOverABase §§4.1, 4.5–4.6 | yes | yes | |
| 1.1 | EtaleCohomologyFoundations §§F.0.2–F.0.4, F.4.5, F.5–F.6 | yes | yes | |
| 1.1 | (FourierDeligneTransform §§1.1–1.2, 2.5, 3.4, 3.6) | yes | yes, not cited | R02 |
| 1.2 | EtaleCohomologyFoundations §§F.2.4, F.2.7, F.4.5, F.5–F.6 | yes | yes | |
| 1.2 | EtaleDualityAndPerverseSheaves §§2.7–2.8 | yes | yes | |
| 2.1 | TensorGroupActionsAndEquivariantization §§1.1, 3.1–3.2 | yes | yes | equivariantization, crossed braiding, nondegeneracy iff faithful grading and nondegenerate neutral part |
| 2.1 | ConcreteFusionCategories §§2.1–2.2 | yes | yes | pre-metric groups, twist = q |
| 2.1 | BraidedFusionAndModularData §§0.1–0.2, 1.2 | yes | yes | centralizers, factorizability |
| 2.1 | EtaleDualityAndPerverseSheaves §§2.7–2.8, 2.10 | yes | yes | §2.10 covers Q̄ℓ as a colimit |
| 2.2 | EtaleDualityAndPerverseSheaves §§2.1, 2.10 | yes | yes | |
| 2.2 | FiniteTensorAndExactModuleCategories §§1.1–1.2 | yes | no | module actions; R03 |
| 2.2 | PivotalSpherical Layer 10 | yes | yes | ribbon |
| 2.2 | BraidedFusionAndModularData §§0.1, 1.2 | yes | yes | |
| 3.1 | BraidedFusionAndModularData §§3.1, 3.3 | yes | yes | Gauss sums; §3.3 over algebraically closed characteristic zero |
| 3.1 | ConcreteFusionCategories §§2.1–2.2 | yes | yes | |
| 3.1 | TensorGroupActionsAndEquivariantization §3.2 | yes | yes | de-equivariantization |
| 3.1 | EtaleCohomologyFoundations §§F.2.7, F.4.5, F.5–F.6 | yes | yes | |

Headline theorems: the packet theorem (2.2), exhaustion by admissible pairs (2.2), the induction equivalence (1.2), the Gauss-sum theorem (3.1). None is statable at the pins (no carrier for `D_G(G)` with convolution); the file states the idempotent-arrow lemma of 0.2 only.

Downstream use: packet theorem (BD Thm 1.15), 6 clauses: perfect unipotent G → 0.1 with SchemeAndStackFoundations §0.24, GroupSchemesOverABase §4; `D_G(G)` with convolution, braiding, twist → 0.1; minimal closed idempotent, Hecke category → 0.2; perverse subcategory and shift `n_f` → 2.2 with EtaleDualityAndPerverseSheaves §§2.1, 2.10; fusion, ribbon, modular → 2.2 with PivotalSpherical Layer 10, BraidedFusionAndModularData §1.2 (finite tensor interface: R03); `Dᵇ(M^perv) ≃ fD_G(G)` → 2.2.
Downstream use: Gauss-sum theorem (BD Thm 1.24), 4 clauses: `τ⁺` → BraidedFusionAndModularData §3.1; `d_e` → 3.1; Heisenberg case → 2.1 and 3.1 (metric group, Witt class); transport through induction → 1.2.
Downstream use: admissible-pair construction used by UnipotentCharacterSheavesOverFiniteFields (open), 3 clauses: Serre dual and admissible pair → 1.1; Heisenberg idempotent → 2.1; induction and Mackey → 1.2.

Overlap check: read UnipotentCharacterSheavesOverFiniteFields (open; consumer, cites §§0.1–3.1 here, owns only the arithmetic side), FusionExtensionsAndBrauerPicard, TensorGroupActionsAndEquivariantization, ConcreteFusionCategories (main; the last two cited, nothing shared with the first), and FourierDeligneTransform (main): the Fourier–Deligne transform on vector groups and the Artin–Schreier sheaf are shared, owner FourierDeligneTransform (R02).

Dependency check output: `depcheck: 38 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.

- Source locators checked against the text: 41 in Boyarchenko–Drinfeld v3, 6 in Deshpande v2, 5 in Datta v2, 1 in EGNO (§8.27.12 exists, on character sheaves).
- Library declarations opened: none match; the pinned Mathlib and Tau Ceti have no closed-idempotent or idempotent-arrow declaration (searched `CategoryTheory/Monoidal`, `CategoryTheory/Monad`, Tau Ceti by name).
- Cross-roadmap citations resolved: 23 rows above, 11 roadmaps, all on main.
- Elaboration: `Suggested.lean` elaborates, three `sorry` warnings (one on the definition). `#check` types compared with 0.2: no binder lost (the universe-`v` category instance is present in all four).
- One-tactic probe: `expansion_eq` survives `simp` and `monoidal`; `comultiplication_hom` is `rfl` once the definition has its body.
- Changes outside the folder: none.

Source independence: 14 passages compared with 3 sources, none shared beyond formulas and standard names; largest share Boyarchenko–Drinfeld, about 41 of 55 locators; contents compared with Boyarchenko–Drinfeld (§§1–7, Appendices A–C): independent (Layer 0 draws on Appendices A, C and §2; Layer 1 on §§3, 5, 6; Layer 2 on §§4, 7 and Deshpande; Layer 3 on §§1.6–1.7, 7.10–7.13 and Datta).

Research link: The headline targets are Theorems 1.15, 1.24, 1.41, 1.49, 1.52 of Boyarchenko–Drinfeld (arXiv 2008, v3 2013), with the Heisenberg case from Deshpande (2009) and Datta (2008); EGNO §8.27.12 names them as a source of modular categories. Rests on the README's sources, read.

## Not verifiable

- Boyarchenko, *Characters of unipotent groups over finite fields*: not opened; C04 gives its numbers as Boyarchenko–Drinfeld quote them.
- DGNO §§4.4, 6.2 (Theorem 6.16, Proposition A.3): not opened; the README consumes them through supplier sections, and the values they give were recomputed by hand.
- Ownership against open pull requests was checked only for UnipotentCharacterSheavesOverFiniteFields and by a search of main; the other open heads were not read.

## Source issues

- **Misprint** in Boyarchenko–Drinfeld (arXiv:0810.0794v3) at Definition 1.3, p. 5: the source says a morphism ν satisfies φ∘α*(ν) = π*(ν)∘ψ, which does not compose; it should be ψ∘α*(ν) = π*(ν)∘φ; affects nothing.
- **Misprint** in Datta (arXiv:0809.5082v2) at the Introduction, item 2, p. 1: the source says the packet category is the perverse category shifted by [−n_e]; it should be shifted by [n_e], since e[−n_e] is perverse; affects nothing.
- **Error** in Datta (arXiv:0809.5082v2) at Conjecture 1(ii), p. 2: the source says the exponent n of the Gauss sum is a positive integer; it should be n ≥ 0 (the packet of G_a is Vec, with Gauss sum 1); affects nothing; corrected in print at Boyarchenko–Drinfeld Theorem 1.24.

## For the human reviewers

- The README (last line) and the module docstring of `Suggested.lean` carry an author line with a personal email address and the words "aided by Muse Spark and Codex"; whether such a line belongs in the published files is yours to decide.
