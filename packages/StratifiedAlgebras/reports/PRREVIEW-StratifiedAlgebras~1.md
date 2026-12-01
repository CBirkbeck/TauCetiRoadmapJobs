# Review of StratifiedAlgebras (pull request #3393 at 3041ee9)
Folder: `TauCetiRoadmap/RepresentationTheory/StratifiedAlgebras/`
**Verdict:** needs changes

**Summary.** Changes are needed, and both findings are in `Suggested.lean`; no mathematical error was found in the README. The Lean file states none of the roadmap's headline theorems although at least two are statable at the pins with the file's own definitions (the bound `gldim A ≤ 2|I| − 2` of S2.3 and the global-dimension-two theorem of S8.4), and it contains a `set_option`. The fixed-strata essential-order argument (S1.3, S4.4) was checked by hand and holds. There are two small corrections and four format notes; two points are left for the human reviewers (S4.4 rests on no refereed source, and several reference links point at third-party copies).

## R01 (P2) — `Suggested.lean` states no headline theorem, although headlines of S2.3 and S8.4 are statable at the pins with the definitions the file already makes

The file is the roadmap's acceptance test, and as it stands a finished library would be tested only against two trace lemmas and a closure lemma on arbitrary relations (see C01). Its docstring calls the contents "selected interface prototypes" and names no headline as not statable.

The file already defines `LabelledCovers`, `IsPrestandardlyStratified` and `IsQuasihereditary` with real bodies, and the pinned Tau Ceti has `TauCeti.globalDimension` for an arbitrary ring (`TauCeti/RingTheory/GlobalDimension.lean`, line 70) and Mathlib has `IsSemiprimaryRing`. In a scratch file importing the built module, both of the following elaborate (only `sorry` warnings):

```lean
theorem globalDimension_le_of_isQuasihereditary (K : Type u) [CommRing K] [IsArtinianRing K]
    {A : Type u} [Ring A] [Algebra K A] [Module.Finite K A] [Nontrivial A]
    {I : Type u} [Fintype I] [PartialOrder I]
    (D : LabelledCovers (A := A) I) (h : IsQuasihereditary D) :
    TauCeti.globalDimension.{u} A ≤ ((2 * Fintype.card I - 2 : ℕ) : WithBot ℕ∞) := by sorry

theorem exists_isQuasihereditary_of_globalDimension_le_two {A : Type u} [Ring A]
    [IsSemiprimaryRing A] (h : TauCeti.globalDimension.{u} A ≤ 2) :
    ∃ (I : Type u) (_ : Fintype I) (_ : PartialOrder I) (D : LabelledCovers (A := A) I),
      IsQuasihereditary D := by sorry
```

The smallest change: state the headlines that are statable (these two; the hereditary characterization of S8.3 by all total orders and the BGG reciprocity of S2.3 are candidates with the same carriers), each with `sorry`, and list in the module docstring the headlines that are not statable with the carrier each lacks (for instance Ringel duality of S5.1, which needs the characteristic tilting module, and the derived recollement of S7.3).

## R02 (P2) — `Suggested.lean` contains `set_option autoImplicit false` (line 29)

No `set_option` of any kind is admitted in a roadmap's Lean file. The line does nothing here: a scratch copy without it (and with the header of N02) elaborates with the same three `sorry` warnings. Delete the line.

## C01 — The four theorems of `Suggested.lean` ask an implementer for nothing

`moduleTrace_le_ker_iff` closes by `simp [moduleTrace, iSup_le_iff, LinearMap.range_le_ker_iff]` and `standardKernel_le_ker_iff` by the same call with `standardKernel` added (both run in a scratch file). `essentialLE_le` is about two arbitrary relations on an arbitrary type and closes by the three-line induction on `Relation.ReflTransGen`; `essentialLE_antisymm` is already proved from it in the file. None mentions a standard module, so the S4.1 statement "the essential order is contained in the given order" is not what is stated.

If they are kept as sanity checks on the definitions, say so in their docstrings (and prove the three that are sorried, since each is immediate); otherwise move them to the README as Checks of S0.2 and S4.1. The statement S4.1 stands for needs the supports of `Δ(λ)` and `∇̄(λ)`; if those are not statable, the docstring should say so.

## C02 — Four reference links point at copies that are not on a publisher's, a repository's or an author's page

A reader following the References is sent to a seminar page of a third person for [CPS88] and [KK] (the two `biu.ac.il/~margolis` links), to ResearchGate for [APT], and to CiteSeerX for [Fri07] (called an "author preprint"). Cite these four by DOI or journal locator alone (Crelle 391 for [CPS88], the SFB 343 preprint number for [KK]) and drop the links.

## N01 — The README writes its mathematics in LaTeX

Nearly every formula is in `$…$` or `$$…$$` with `\operatorname`, `\mathcal`, `\bar\nabla` and so on (lines 29 onward, including table cells). The repository's READMEs use Unicode with ASCII in code spans (`Δ(i) = P(i) / Σ_{j ≰ i} Tr_{P(j)} P(i)` as a code span or an indented block).

## N02 — Imports

The file opens with `module` and eight `public import Mathlib.<submodule>` lines. The form here is the single line `import Mathlib` followed by `import TauCeti.Algebra.Module.ProjectiveCover.Basic`; a scratch copy with that header and without `public section` elaborates unchanged.

## N03 — Smaller points of the Lean file

The `example` in section `SerreSupport` only applies `Abelian.isLocalization_isoModSerre_kernel_of_leftAdjoint`; a `#check` pins a library declaration. `hasFiniteFlag` and `IsQuasihereditary` have no docstring. None of the fifteen Lean names appears in the README, so a prose statement cannot be matched to its formal one; name the kept definitions where S0.2, S0.3, S1.2 and S2.2 introduce them.

## N04 — Wording in the README

"checked preprint v3" ([KR17], [ZC], [FM], [Ch], [Tsu]) and "The checked preprint's §2" ([Fri07]) describe the writing of the text; "Locators refer to v3" already says what is needed. [IZ] is listed in the References and cited nowhere. "the hypothesis ledger" (S2.4, line 164) is the table in Conventions and is not called that there.

## Questions for the author

- S1.1 bounds the relative resolution and coresolution lengths in `F(Θ)` by the number of preorder equivalence classes minus one, citing [MSX, §§3–5] without a theorem number. Which statement of [MSX] is this? The article could not be read (publisher returned 403); [AHLU, Proposition 1.8(i)] gives `n − 1` only for a total order on `n` simples.
- S6.3 states `gldim A ≤ n` with `n` the number of simple classes. [R10, §4, Proposition] bounds it by the number of layers of the layer function, which can be smaller. Is the weaker form intended?

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| S0.3 finite flags; Lean `FiniteFlag` | zero object; length 0, 1; Mathlib `Filtration` = functor to `MonoOver` | length 0 forces `M = 0`; steps are monos, so factors are honest quotients | sound; [ADL98, Defs 1.1–1.2] match | none |
| S0.4 Serre support | library names at pin | `IsSerreClass` Basic.lean:45, `isoModSerre` MorphismProperty.lean:66, `SerreClassLocalization.abelian` Localization.lean:416; Bousfield lemma applies in the file | sound; [APT] unread | none |
| S1.1 homological systems | one class with several labels; [BPS, Def 1.2] | all Ext¹ vanish, `F(Θ) = add Θ`, length 0 = 1 − 1; conditions equal BPS's | consistent; [MSX] unread | question |
| S1.2 prestandard stratification; Lean `IsPrestandardlyStratified` | `1→2` antichain; [BPS, Def 1.7] | `Δ(1) = L₁`, kernel `L₂` has no flag by `Δ(j)`, `j > 1`: not stratified, as S0.5 expects | sound; [Fri04] table unread | none |
| S1.3 reciprocity `d_j (P(i):Δ(j)) = d_i [∇̄(j):L(i)]` | `(ℝ 0; ℂ ℂ)`, `1 < 2` | `d₁ = 1, d₂ = 2`, `(P(1):Δ(2)) = 1`, `[I(2):L(1)] = 2`: `2·1 = 1·2` | sound; proof route steps (1)–(3) rechecked | none |
| S2.1 heredity chains | `Ae₁A` in `k(1→2)`; [GKP, Lemma 2.3, Cor 2.4] | `J = Ae₁`, `J² = J`, `e₁ rad e₁ = 0`, projective; Cor 2.4(ii) as restated | sound; [APT] Cor 5.3, 6.2 unread | none |
| S2.3 `gldim ≤ 2|I| − 2`; BGG | `|I| = 1`; `k[ε]/ε²`; real triangular algebra | simple artinian: `0 ≤ 0`; dual numbers not QH, gldim ∞; `1·2 = 2·1` | sound; statable (R01) | R01 |
| S2.4 field extension | `L/k` purely inseparable of degree `p` | `L ⊗ L ≅ L[x]/(x − a)^p`, local, not semisimple; `rad(A_K) = rad(A)_K` when `A/rad` separable | sound | none |
| S3.2 standardization | [ADL08, Prop 2.1, Thm 2.2] | conditions (1)–(3) without division `End`; Morita uniqueness; (4) gives QH | sound; [DR92, §3] unread | none |
| S4.2 equivalent structures | [FKR, Prop 2.9, Lemma 2.18] | six equivalent conditions; `◁m` unique minimal; order by `F(Δ₂) ⊆ F(Δ₁)` | sound | none |
| S4.4 fixed-strata essential order | `k × k` with one or two strata; minimality step; converse step | `K ⊆ K_e ⊆ K`; `ℓ Hom(P(i), C(j)) = d_i[C(j):L(i)] > 0` forces `Δ(j)` in the `≤′` kernel flag | proof route holds | none |
| S5.2 stratified Ringel duality | [AHLU, Thm 2.6(iii)–(vii)] | `F(∇̄_A) ≃ F(Δ̄_Γ)`, `F(Δ_A) ≃ F(∇_Γ)`, `Γᵒᵖ` standardly stratified, `A` recovered | sound; [Fri04] part unread | none |
| S5.3 two-step tilting | [FM, Thms 3, 5, 17, 18, 29]; side conventions | `B(A)ᵒᵖ` = `End_A(H)` ordinary composition; Ringel dual `Rᵒᵖ = Bᵒᵖ` | sound | none |
| S6.1 good filtration dimensions | [ZC, Def 1.2, Lemma 1.3, Prop 2.1, Thm 2.5, Thm 2.7, Cor 2.8–2.11] | four-term equality and `max ≤ gldim ≤ pd T + id T` as in source; Artin setting | sound | none |
| S6.2 `findim ≤ 2n − 2` | `n = 1` local algebra; [AHLUfd, Thms 2.1, 2.2, 3.1]; [ZC, Thm 2.10] | local: findim `0 = 2·1 − 2`; source over arbitrary field, right modules, both sides | sound | none |
| S6.3 strong quasiheredity | [R10, §4 Prop., A1, A2] | `pd Δ ≤ 1 ⇔ pd T ≤ 1 ⇔ F(∇)` quotient-closed; both sides ⇒ gldim ≤ 2; R-dual swaps sides | sound; `n` = layers in source | question |
| S6.4 strong heredity chains | [Tsu, Prop 3.7, 3.12, 3.16, Defs 3.11, 3.19, Thm 3.22]; side translation | source: `add eA` right rejective ⇔ `AeA` right-projective; left-module form as stated | sound | none |
| S7.1 quantifier example | `k(1→2)`, `1 < 2` | essential order `1 < 2` from `[∇(2):L(1)] ≠ 0`; `Ae₁A` heredity for `2 < 1` with `Δ(1) = P₁ ≠ L₁` | sound; [CK, Def 2.5, §3 (2)⇔(3)] | none |
| S7.2 recollement recognition | [KR17, Def 2.3, Lemma 3.2, Thm 3.4, Rem 3.5(3)] | chain, division rings `Γ_i`, `Δ_i` = left adjoint of `Γ_i`, `A_i = Serre(Δ₁..Δ_i)` | sound | none |
| S7.3 derived recollement | adjoints of `j^* = e(−)` | `Ae ⊗_D −` left, `Hom_D(eA, −)` right; `eAe` division at a primitive heredity step | sound; [KR17, Rem 3.5(4)] | none |
| S7.4 exceptional sequences | [KR17, Def 5.1, Thm 5.2, Lemma 5.5, Prop 5.7, Lemma 5.8, Ex 5.9–5.10] | vanishing for `i > j`, `p ≥ 0`; hypotheses of Thm 5.2 as restated | sound | none |
| Two-vertex calculation | basis of `B`; `S_k(2,2)`, char 2; [Stroppel, §5.1.1, p. 329] | `P₁ = ⟨e₁, i⟩`, `P₂ = ⟨e₂, p, ip⟩`; `dim End_D(k² ⊕ D) = 4+2+2+2 = 10`; corner 5; `Γ²` dim 3 = 2 + 1 | sound | none |
| S0.5 adapted orders, "or" versus "and" | chain argument on a maximal factor label | iterating top/socle subquotients gives a strictly increasing chain, so the two forms agree | sound; [Con16, 1.4.2], [RR, 2.2, 2.10] | none |
| Lean theorems | one-tactic probe | two close by `simp`; `essentialLE_le` by induction; fourth already proved | padding | C01 |
| Lean headers | copy with `import Mathlib` header, no `set_option` | three `sorry` warnings, no error | repairable | R02, N02 |

- Source locators checked against the text: about 50, in 17 sources (KR17, GKP, ZC, FKR, AHLU, AHLUfd, ADL98, ADL00, ADL08, ADL11, BPS, Tsu, R10, FM, CK, K21, Stroppel; Con16 and RR for S0.5).
- Library declarations opened at the pin: 11 (`Filtration` Filtration/Basic.lean:44; `IsSerreClass`; `isoModSerre`; `SerreClassLocalization.abelian`; the Bousfield lemma; `IsSemiprimaryRing` Semiprimary.lean:59; `TauCeti.IsProjectiveCover` Basic.lean:106; `TauCeti.exists_isProjectiveCover` Existence.lean:182; `extLeftOrthogonal`; `TauCeti.globalDimension` GlobalDimension.lean:70; `TauCeti.SchurAlgebra.basis`, `.finrank` SchurAlgebra.lean:58, 83).
- Cross-roadmap citations resolved on main: 12 (TiltingTheory T0.3, T1.4, T2.1, T2.2, T3.1, T4; ArtinAlgebras §7.2, §7.5; QuiverRepresentations §4.1; EtaleDualityAndPerverseSheaves §2.2; StablePeriodicCurved §2.7; DerivedModuleAlgebra §0.I.1); LieHighestWeight Layers 3 and 7, ReductiveGroups 10B/10D, SchurWeyl §8.1 exist.
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings. The elaborated types of all 15 declarations were compared with the README statements: the four binders reported as dropped (`[Abelian C]` on `flagStep`, `[Preorder I]` on `LabelledCovers`) are not needed by those declarations; nothing lost.
- Automatic checks: the `set_option`, the LaTeX and the import results are all real (R02, N01, N02); none set aside.
- Overlap check: read TiltingTheory, ArtinAlgebras, NoncommutativeFlatness; nothing shared. TiltingTheory's scope leaves characteristic tilting modules, Ringel duality, stratified finitistic bounds and strong heredity-chain recognition outside itself, and no roadmap on main or open states quasi-hereditary or stratified structures.
- Source independence: 16 passages compared with 13 sources, none shared; largest share Fri04, 11 of about 90 bracketed citations, text and contents not readable; contents compared with KR17 (8 citations, §§2–5 against S7.2–S7.4 only): independent.
- Research link: The targets are the theory of Cline–Parshall–Scott 1988, Dlab–Ringel 1989/1992 and Ringel 1991, with the stratified extensions of Ágoston–Happel–Lukács–Unger 2000 and Frisk–Mazorchuk 2006, and current work on essential orders and recollements (Krause 2017, Flores–Kimura–Rognerud 2022, Conde–Külshammer 2026); README references and the texts read.

## Not verifiable

- [Fri04] (S1.2 table, S1.3 weak proper stratification, S1.4, S5.2 preorder part, S5.3): the journal's host is in no licence class for the sources service.
- [MSX] (S1.1, S1.2): publisher page returned 403; conditions checked through their restatement in [BPS, Defs 1.2, 1.3, 1.7].
- [APT] (S0.4, S2.1, S2.3, S7.1): AMS page returned 403; the linked copy is on ResearchGate.
- [DR92] (S0.5, S2.2, S3.1, S3.2, S6.3): Cambridge Core, paywalled; the conditions of §3 were checked through [ADL08, §2].
- [DRQ89] and [R91]: the linked repository host is in no licence class.
- [CPS88], [KK]: linked copies are on a third person's page; [Fri07]: paywalled; [CPS96], [PS88], [Par], [C], [MPW], [Ch] beyond its setting: not in the sample, not opened.

## Source issues

- **Misprint** in ZC at the proof of Proposition 2.2, p. 5 of arXiv v3: the source says there is a module whose degree-`s` Ext group from `T` vanishes; it should be that this group is nonzero; affects nothing.

## For the human reviewers

- Scope: S4.4 (least order on fixed strata) and the Artin-algebra reciprocity of S1.3 are stated with a proof route of the README's own; the README says [Fri07] and [FKR] do not contain them. The route checks by hand.
- Licence: the References link copies of [CPS88] and [KK] on a third person's university page, [APT] on ResearchGate and [Fri07] on CiteSeerX (README lines 463, 466, 475, 484).
- Not tested: [Fri04] has the largest share of the citations (11) and could not be read; wording and arrangement were not compared with it.
- The description says the draft was adapted by OpenAI Codex from an AI-assisted draft and asks for subject-area review of S4.4 and the S8 recognition interfaces.
