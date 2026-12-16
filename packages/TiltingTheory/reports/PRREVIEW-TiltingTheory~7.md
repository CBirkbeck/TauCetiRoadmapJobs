# Review of TiltingTheory (pull request #6445 at 180d73c)
Folder: `TauCetiRoadmap/RepresentationTheory/TiltingTheory/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 62 lines changed since `520e356` finds no finding. The one blocking point of the previous review is repaired: T3.0c now states and proves the K-flat tensor criterion for one-sided DG modules itself, and the argument was recomputed step by step; the Brenner–Butler source torsion pair is now stated over a left Noetherian ring only, which was checked by hand and in the elaborated signature. One format note, not blocking; the three questions for the human reviewers stand, one of them updated.

## N01 — The `*Needs:*` line of T3.0c names a Mathlib fact without its declaration

"Mathlib exact filtered colimits of modules" (README line 263) is the instance `AB5 (ModuleCat R)` of `Mathlib/Algebra/Category/ModuleCat/AB.lean`; naming it would let an implementer find it.

## Previous findings

- R01 — repaired: "For the converse, prove the following tensor criterion here. Over a DG `R`-algebra `D`, call a right DG module `M` **K-flat** if `M ⊗_D N` is acyclic for every acyclic left DG module `N`."
- C01 — repaired: the description now says "`Suggested.lean` uses `public import Mathlib`. This revision removes 15 local declarations now covered by the pinned Tau Ceti library" and names the dropped and added supplier sections.
- C02 — repaired: `brennerButler_torsion` now takes only `(T : FGModuleCat A)`, `IsClassicalTilting T.obj` and `HasProjectiveDimensionLE T.obj 1`, over the section's `[Ring A] [IsNoetherianRing A]`.
- N01 — repaired: [AI] v3 (2011), [Ch] v1, [HKM] v1, [MPT] v1 and the Parra–Saorín text v3 now carry their versions.
- N02 — repaired: no line of `Suggested.lean` exceeds 100 characters.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| T3.0c tensor criterion: `f ⊗_D N` is a quasi-isomorphism for K-flat `M`, `M′` | square `M ⊗ Q → M′ ⊗ Q` over `M ⊗ N → M′ ⊗ N`, `Q → N` semi-free; `D = k`, `N` acyclic | `cone(M ⊗ g) = M ⊗ cone(g)`, acyclic for `M` K-flat; `cone(f) ⊗ Q` acyclic for `Q` K-flat; three sides quasi-isomorphisms, hence the fourth | holds | none |
| T3.0c semi-free modules are K-flat | filtration with graded-split steps, quotients sums of shifts of `D`; `N` acyclic | quotients of the tensor filtration: sums of shifts of `D ⊗_D N = N`, acyclic; steps exact by the graded splitting; union a filtered colimit | holds | none |
| T3.0c right K-flatness of `U` over `C` and of `X = U ⊗_C B` over `B` | `U` semi-free over `A ⊗_R Cᵒᵖ`; `N` acyclic over `C`, then over `B` | `(A ⊗_R C) ⊗_C N = A ⊗_R N`, acyclic for `A` flat over `R` (no flatness of `C` used); `X ⊗_B N = U ⊗_C B ⊗_B N = U ⊗_C Res N` | holds; `U → U ⊗_C B` is `U ⊗_C (C → B)`, a quasi-isomorphism by the criterion's first step | none |
| T3.6 `brennerButler_torsion` over a left Noetherian ring | `A = ℤ`, `T = ℤ`; zero ring; general `A` with `0 → A → T₀ → T₁ → 0` | `Ext¹(T₁, M) = 0` gives `Hom(T₀, M) → M` onto, so `M` is its trace; trace `tM` finitely generated, quotient of `Tⁿ`; `Hom(T, M/tM) → Ext¹(T, tM) = 0`, lifts land in `tM`, so `Hom(T, M/tM) = 0`; over `ℤ`: classes (all, zero) | holds with `A` left Noetherian alone; both orthogonality equalities checked inside finitely generated modules | none |
| Summary table row and T3.6 closing sentence | the two-sided equivalences against the source pair | the equivalences need `B`-modules `Hom_A(T, M)`, `Ext¹_A(T, M)` finitely generated: both rings Noetherian; the source pair involves `A` only | consistent | none |

The rows for untouched statements stand as in the previous review, of `520e356`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| T3.0c | DGAInfinity §1.3 | yes | yes | DG modules and bimodules |
| T3.0c | DGAInfinity §5.1 | yes | yes | derived tensor through semi-free resolutions; T3.0c compares the ordinary tensor with it |
| T3.0c | DGAInfinity §6.3 | yes | yes | Morita equivalences by invertible bimodules |
| contract, From DerivedModuleAlgebra | DerivedModuleAlgebra §0.2 | yes | yes | K-flat laws over a commutative ring, cited as the commutative analogue only |
| T3.6 | NoncommutativeFlatness §0.7 | yes | yes | unchanged use |

- Source locators checked against the text: 6. Ke94 §6.3 Lemma (b) (composition `LT_X LT_Y ≅ LT_Z`, Ke94 lines 686–700, printed p. 21) and §§9.1–9.2 (Ke94 lines 957–994, printed pp. 29–31); Parra–Saorín arXiv:2001.08638v3 Proposition 2.9 on its page 10; MPT v1 display before Proposition 1.2 (MPT lines 112–119, printed p. 4) and Definition 1.5 (MPT lines 179–181, printed p. 6), both as the README's new reading note says.
- Library declarations opened at the pin: `AB5 (ModuleCat R)` in `Mathlib/Algebra/Category/ModuleCat/AB.lean`; `IsClassicalTilting` and `miyashitaExtClass` in the file (no Artin hypothesis in either).
- Seeded sample: none of its eight targets lies in a changed passage; the [HKM] entry gained only its version, the one read in the previous review.
- Elaboration: `Suggested.lean` elaborates with 19 `sorry` warnings and nothing else. `#check @brennerButler_torsion` gives `{A} [Ring A] [IsNoetherianRing A] (T : FGModuleCat A) → IsClassicalTilting T.obj → HasProjectiveDimensionLE T.obj 1 → …`, the README's generality. One-tactic probe on it: `rfl`, `simp`, `infer_instance` all fail.
- Dependency check output: `depcheck: 36 roadmaps, 139 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed on this head. Changes outside the folder: none.
- Pull request text: read against this head; it states the K-flat criterion of T3.0c, the Noetherian hypothesis of the source pair, the 15 removed declarations, the import and the supplier changes; nothing contradicted.
- Record: the diff adds, removes or renames no layer, heading or Lean declaration; `brennerButler_torsion` keeps its name with fewer hypotheses.
- Overlap check: read RealizationAndSimpleMindedCollections, LocalizationOfDGCategories, StratifiedAlgebras, ArtinAlgebras, NoncommutativeFlatness, DGAInfinity, DerivedModuleAlgebra; the K-flat criterion for one-sided DG modules over a DG algebra is stated by none of them (DerivedModuleAlgebra §0.2 has the commutative case, cited) and is owned here in T3.0c; otherwise as in the previous review, nothing else shared.

Source independence: changed passages only; 3 passages compared with 2 sources (Ke94 §6.3, MPT §1), none shared (the K-flat argument of T3.0c uses the idea of Ke94 §6.3 in its own words and setting); largest share K21, as in the previous review; no layer is added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 3 states Rickard's derived Morita theorem (1989) and Miyashita's equivalences (1986), the Chen–Ye (2016) and Chen (2023) pseudo-identity factorizations, and the negative answers to Rickard's 1991 question by Hu–Xi–Zhang and Jinbi Zhang (arXiv 2026); Layer 2 is Auslander–Reiten (1991). Rests on the README's references and the texts read.

## Not verifiable

- [AH] Definition 3.2 and Remark 3.3: the host of the symposium text is in no licence class of the sources service (untouched).
- [KeT] §6.1: an image scan read through OCR; its printed pages could not be confirmed (untouched).
- [Ri], [Ri91], [Miy86], [BB], [HRS], [AR], [AS], [Bass], [W94], [Ha88], [CPS86]: publisher pages, untouched citations, as in the previous review.

## Source issues

- **Misprint** in MPT at Section 1, the displayed definitions before Proposition 1.2, printed p. 4: the source places the class killed by `Hom_A(T, −)` in `B-Mod` and the class killed by `Tor₁ᴮ(T, −)` in `A-Mod`; it should be `A-Mod` and `B-Mod` respectively; affects nothing.
- **Misprint** in MPT at Definition 1.5, printed p. 6: the costatic condition is written with `Ext` over `B` and `Tor` over `A`; it should be `Extⁱ_A(T, Torⱼᴮ(T, N))`; affects nothing.

## For the human reviewers

- **Scope.** The headline T3.0e rests on two arXiv preprints of 2026, [HXZ] (2608.09062v2) and [JZ] (2608.15031v1), not yet refereed; HXZ's acknowledgements say an AI system suggested the condition of its Lemma 4.3. The obstruction computation was rechecked in the previous review.
- **Licence.** [AH] is linked on `www.mathsoc.jp` (README reference list), a host the sources service does not classify; the text was not read.
- **Not tested.** [Ke94] is an image scan on the author's page, read through OCR: §6.3 and §§8.2–9.2 were legible enough to compare, but several lines of the proof of the lemma in §6.3 were not.
