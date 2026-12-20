# Review of HopfBraidingAndDoubles (pull request #6892 at 578f68e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 215 changed lines since `c8907c2`. The previous review's one finding (two owners of the tensor structure on the native Lie-module categories) is repaired: that structure now has one owner, the new RepresentationTheory/LieHighestWeight §6.3, and §4.1 here only compares it with the coproduct tensor on enveloping modules; its six small corrections and its format note are repaired as well. The new Layer 4 (§§4.1–4.2), its scope, supplier and reference text and the four added Lean declarations were read in full, every formula and example recomputed, every library name opened at the pin and the file elaborated; no finding remains. Accepted, with two small corrections and two format notes, none blocking; one question is left for the human reviewers.

## C01 — The braiding §4.1 asks to construct on the Hopf-module carriers is the case `R=1⊗1` of §1.1, and §4.1 does not say so

§4.1 says "Cocommutativity of `U(L)` … makes the flip a `U(L)`-module map; construct that braiding on the Hopf-module carriers" (lines 264–267). §1.1 of this roadmap already constructs, for every R-matrix, the braiding `x⊗y ↦ Σ b_i y ⊗ a_i x` on all left modules and on finite modules. For `R=1⊗1` the axiom `Δᵒᵖ(h)=RΔ(h)R⁻¹` is cocommutativity, the two hexagon identities read `1⊗1⊗1=1⊗1⊗1`, and the braiding is the plain flip; the roadmap's own worked example uses this for group algebras. An implementer reading §4.1 alone would build a second braiding on `TauCeti.HopfModuleCat k (UniversalEnvelopingAlgebra k L)` beside the one §1.1 gives. A sentence in §4.1 saying that the braiding is that of §1.1 for `R=1⊗1` (with §1.1 added to the *Needs:* line), or that it is built directly and §1.1 for `R=1⊗1` must agree with it, settles which.

## C02 — The supplier contracts name LieHighestWeight §6.3 only inside the paragraph on Tau Ceti

Under "Exact supplier contracts", the roadmaps this text consumes each have a heading ("From QuantumGroups", "From HopfologicalAlgebra", …); the new supplier appears only in a clause of "From Tau Ceti" ("their `k`-linear and symmetric monoidal structure is LieHighestWeight §6.3", line 424), where a reader looking for what is taken from another roadmap does not look, and where it reads as if the pinned library had the structure (it has none: the four files of `TauCeti/Algebra/Category/LieModuleCat/` contain no monoidal or `Linear` instance). A short subsection "From RepresentationTheory/LieHighestWeight" stating what §4.1 and §4.2 take from §6.3 (the `k`-linear structure, tensor with the diagonal action, unit, flip symmetry, duals on the finite category, strict monoidal forgetful functors) would put it where the others are.

## N01 — The *Needs:* paragraph of §4.2

It ends with "The rational-integration remark above is not a need" (lines 325–326); a *Needs:* paragraph holds prerequisites only, so that sentence belongs outside it (the remark already says it is not a target). The statement of §4.2 also uses the symmetric monoidal structure of LieHighestWeight §6.3 on the Lie side ("strong symmetric monoidal"), which the line reaches only through §4.1; naming it there would be exact.

## N02 — The reference entry for Layer 4

The added entry (lines 473–479) opens a second bullet with `[EGNO]` and carries Humphreys inside it without a key; folding the three example numbers into the existing `[EGNO]` entry and giving Humphreys its own bullet and key would match the rest of the list.

## Previous findings

- R01 (two owners of the monoidal structure on `TauCeti.FGLieModuleCat`): repaired. §4.1 now reads "is owned by LieHighestWeight §6.3 … This section consumes that structure and does not construct a second one"; the scope paragraph and the *Needs:* line agree, and LieHighestWeight §6.3 at this head states the structure for every Lie algebra over every field.
- C01 (bare `ModuleCat` carrier): repaired; the monoidal comparison is stated on `TauCeti.HopfModuleCat` with the abelian-`L` warning and its example.
- C02 (fullness tied to injectivity): repaired; the Check now says faithful always, full along surjections, not full along `0→kx`, with the Jordan-block commutant.
- C03 (aliases with no statement): repaired; two theorems state the equivalences with the action pinned through `ι`.
- C04 (`G_a` comparison unowned): repaired; it is a labelled remark, not a target.
- C05 (wrong file for `polynomialEquiv`): repaired; `Polynomial.lean`, `Antipode.lean` and `Bialgebra.lean` are named with their declarations.
- C06 (ordering against the other open revision): repaired in the description (whichever merges second merges `main`).
- N01 (locators, Checks labels): repaired.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 4.1 equivalence `LieModuleCat k L ≌ HopfModuleCat k U(L)`, finite restriction | L=0; pin carriers; one-tactic probes | L=0: `U=k`, both sides `ModuleCat k`; `HopfModuleCat := ModuleCat.{u} H`; `simp`, `rfl`, `infer_instance`, `exact?` all fail on both theorems | holds; not padding | none |
| 4.1 abelian-`L` warning | `L=kx`, (k,1), (k,2) | tensor over `k[t]`: `k[t]/(t−1,t−2)`, `(t−1)−(t−2)=1`, so 0; Lie tensor: x acts by 1+2=3 | holds | none |
| 4.1 Hopf formulas, strong monoidal, symmetric | `Δ(ιx)`, flip on `x·(v⊗w)` | flip of `xv⊗w+v⊗xw` is `w⊗xv+xw⊗v = x·(w⊗v)`; `instIsCocomm` at pin | holds | none |
| 4.1 braiding on Hopf-module carriers | `R=1⊗1` in §1.1 | `Δᵒᵖ=Δ`; hexagons `1=1`; braiding = flip | same object as §1.1's | C01 |
| 4.1 duals, antipode | N=λ on k | dual −λ; `x·(φ⊗v)=(−λ+λ)φ⊗v ↦ 0`; `S²=id` so S bijective; `antipode_antipode`, `antipode_bijective` at pin | holds | none |
| 4.1 Checks | `L=kx`, k=ℚ; Jordan J | Hom((ℚ,λ),(ℚ,μ))=0 for λ≠μ; only invariant line `ker J`, no complement | holds | none |
| 4.1 `polynomialEquiv` | pin | `Polynomial R ≃ₐ[R] U`, `polynomialEquiv_X`: X ↦ `ι (b default)` | as stated | none |
| 4.2 restriction: monoidal, duals, faithful | `x↦cx`, c=0, f=id | `c(N⊗1+1⊗M)=cN⊗1+1⊗cM`; `−(cN)ᵀ=c(−Nᵀ)`; c=0 trivial action | holds | none |
| 4.2 Check on fullness | `kx→0`; `0→kx` with J on k² | surjective: every linear map intertwines N=0; commutant of J `{a+bJ}`, dim 2 < 4 | holds | none |
| 4.2 remark on `G_a` | N=J, N=id, char 0 | `exp(tJ)=1+tJ` polynomial; `exp(t)` not polynomial | holds; marked remark | none |
| `exists_equiv_lieRep_hopfModuleCat`, `exists_equiv_finiteLieRep_finiteHopfModuleCat` | `#check @` | binders `(k L : Type u) [Field k] [LieRing L] [LieAlgebra k L]` kept; `φ (ι k x • m) = ⁅x, φ m⁆` | matches README 4.1 | none |
| supplier contract for §6.3 | pin search | no `MonoidalCategory` or `Linear` on `LieModuleCat`/`FGLieModuleCat` at pin | structure is §6.3's, not the library's | C02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | HopfologicalAlgebra §2.1 | yes, on main ("The monoidal category of all `H`-modules") | yes | bialgebra suffices |
| 4.1 | QuantumGroups §8.5 | yes, on main | yes | `FiniteHopfModuleCat`, finiteness over `k`, duals with bijective antipode |
| 4.1 | LieHighestWeight §6.3 | yes, at this head (added by this pull request; the roadmap is on main) | yes | any field, any Lie algebra; `k`-linear, symmetric monoidal, rigid on the finite category, strict monoidal forgetful functors |
| 4.2 | (§4.1 only) | — | — | N01 |

- Source locators checked against the text: [EGNO] Example 2.3.5 (EGNO lines 1742–1750: both Lie categories, tensor formula, unit), Example 2.10.13 (EGNO lines 2567–2572: rigidity, dual action `−ρ(a)*`), Example 5.5.1 (EGNO lines 5175–5179: coproduct on `U(𝔤)`, tensor equivalence). The seeded sample of Layers 0–3 lies in untouched, unaffected text.
- Library declarations opened at the pin: `TauCeti.LieModuleCat`, `FGLieModuleCat`, `HopfModuleCat`, `FiniteHopfModuleCat` (full subcategory by finiteness over `k`), `asModule`, `isScalarTower_asModule`, `asLieRingModule`, `asLieModule`, `tensorAction_eq_representation`, `representation_dual`, `instHopfAlgebra`, `instCommRing`, `symmetricAlgebraEquiv`, `polynomialEquiv`, `polynomialEquiv_X`, `instIsCocomm`, `antipode_antipode`, `antipode_bijective`, `map_ι`, `map_id`, `map_comp`; no braided instance on the Hopf-module carriers at the pin.
- Record against the merge base: no layer or item removed, retitled or renumbered; Layer 4 added with a new id; the one deleted line is the rewrapped end of the summary.
- Dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against c8907c2789f9`. The repository's goal graph resolves the four needs of 4.1 (0.1, HopfologicalAlgebra 2.1, QuantumGroups 8.5, LieHighestWeight 6.3) and the one of 4.2.
- Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else. Fingerprint record: 14 editorial, 0 unclassified, 0 problems.
- The pull request's text against the head: title and description agree with the head (nine old sections kept, two targets and one supplier unit added, the two theorems stated, the order against the other open revision of this README stated).
- Ownership: searched roadmaps on main and the open heads for the Lie-module/enveloping-module equivalence and restriction functors; no other owner. `metadata.toml`: `math.QA`, `core = true`.
- Downstream use: the equivalence of §4.1, 4 clauses: Lie-module category → `TauCeti.LieModuleCat` (pin); enveloping modules → `TauCeti.HopfModuleCat k (U k L)` (pin); identity on vectors and action through `ι` → §4.1 with `asModule`, stated in Lean; monoidal structure on the Lie side → LieHighestWeight §6.3.

Overlap check: read QuasiHopfAlgebrasAndTwists, GenericQuantumGroupTensorCategories, NonsymmetricTannakaReconstruction, RepresentationTheory/LieHighestWeight and the open BGGCategoryO; the tensor structure on native Lie-module categories is owned by LieHighestWeight §6.3 and consumed here; nothing else shared.

Source independence: changed passages only; 5 passages compared with 1 source ([EGNO] Examples 2.3.5, 2.10.13, 5.5.1), none shared beyond the formulas the mathematics forces; Humphreys §17 could not be read; largest share [EGNO]; no layer reordered, Layer 4 draws on EGNO §§2.3, 2.10 and 5.5 after Layers 1–3 on its Chapters 7–8: independent.

Research link: Layer 4 is the cocommutative case `U(𝔤)` of the Hopf-algebra representation categories of Etingof–Gelaki–Nikshych–Ostrik (2015), Examples 2.3.5 and 5.5.1, the classical limit of the quantum-group categories the roadmap's consumers treat; rests on [EGNO] as read.

Scope: mainstream mathematics — the added Layer 4 is stated in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205 (2015), Examples 2.3.5, 2.10.13, 5.5.1, read in the authors' final version, title page verified; no manuscript of the pull request's author is cited; the carriers exist at the pin.

## Not verifiable

- J. E. Humphreys, *Introduction to Lie Algebras and Representation Theory*, §17: no legal copy read; the statements it is cited for were checked against [EGNO] Example 5.5.1 and the pinned declarations instead.

Automatic checks set aside as false positives: the check that nothing changes outside the roadmap folders flagged the fingerprint-classification record under `goals/fingerprint-changes/`, which the repository requires of any pull request that changes an existing section's fingerprint.

## Source issues

- none

## For the human reviewers

- Layer 4 (Lie-module categories against enveloping modules) is consumed by no other layer of this roadmap on Hopf braidings and doubles (README summary, lines 17–19); whether it belongs here or in a roadmap of its own is yours to decide.
