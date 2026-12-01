# Review of StratifiedAlgebras (pull request #3393 at 3d490e8)
Folder: `TauCetiRoadmap/RepresentationTheory/StratifiedAlgebras/`
**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired (three headline theorems are now stated in `Suggested.lean`, and the `set_option` is gone), and no false statement was found in the README or the Lean file; the three Lean headlines, the fixed-strata essential-order argument (S1.3, S4.4) and the two-vertex and `S_k(2,2)` calculations were recomputed by hand. There are three small corrections and one format note, none blocking. Left for the human reviewers: S4.4 and the Artin form of the reciprocity in S1.3 rest on the README's own argument, three reference hosts could not be classified, and [Fri04] could not be read.

## C01 — The duality-rigidity theorem of S4.3 is cited at an outlook paragraph, not at the theorem

S4.3 cites "[C, §4.3.1, specialized to finite posets]" for uniqueness of the highest weight structure under a simple-preserving duality over a field. In the source, §4.3.1 (C line 578) is a three-sentence remark that the theorem extends to upper finite highest weight categories; the theorem for finite-dimensional algebras over a field is Theorem 2.1.1 (C line 222), and it is the statement S4.3 makes. An implementer who opens §4.3.1 finds no proof. Cite [C, Theorem 2.1.1] (and, if wanted, §1.2.7 for the reciprocity (1.1) it uses); [MPW, Theorem 2] is the corresponding locator for the stratified analogue, where the README gives only "§2".

## C02 — The module docstring of `Suggested.lean` leaves several of the summary's results unaccounted for, and one of them is statable

The docstring names four results that are not stated (BGG reciprocity, the essential order, Ringel duality, the derived recollement) and what each needs. The README's summary also announces the stratified Ringel duality and two-step construction (S5.2–S5.3), the exceptional-sequence comparison (S7.4), the recognition criteria (S8.1–S8.2) and the bound `findim A ≤ 2n − 2` (S6.2); the docstring is silent on these, so a reader cannot tell whether they were judged not statable or overlooked.

The bound of S6.2 is statable with the file's own definitions: in a scratch copy, the statement "for a field `k`, a nonzero finite-dimensional `k`-algebra `A`, a `LinearOrder` on `I`, `D : LabelledCovers I` with `IsPrestandardlyStratified D`, every finitely generated `M` with `projectiveDimension M < ⊤` has `projectiveDimension M ≤ 2 * Fintype.card I − 2`" elaborates with only the `sorry` warning. The README calls these bounds "additional finite targets", so this is offered, not required: the author would either state it, or add one sentence to the docstring saying which of the remaining results are not statable and what each lacks (for S5.2–S5.3 the characteristic tilting module, for S7.4 the bounded derived category of an exact category, for S8.1–S8.2 Verma and Weyl modules).

## C03 — The pull request description describes the Lean file of the earlier head

"Its two trace-kernel criteria and the essential-order closure bound have admitted proofs." At this head those four statements are proved in the file (`simp` and an induction), and the admitted statements are the three new headline theorems, which the description does not mention: `globalDimension_le_of_isQuasihereditary` (S2.3), `globalDimension_le_one_iff_forall_linearOrder` (S8.3) and `exists_isQuasihereditary_of_globalDimension_le_two` (S8.4). Text that would be right: "`Suggested.lean` states three targets with `sorry`: the bound `gldim A ≤ 2|I| − 2`, the hereditary characterization by all total orders, and existence of a quasihereditary order in global dimension at most two. The trace-kernel and closure lemmas are proved sanity checks of the definitions."

## N01 — Imports

The file opens with four `import Mathlib.<submodule>` lines. The form here is the single line `import Mathlib` followed by the two `TauCeti.*` modules; the `module`/`public import` header of the earlier head is already gone.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Lean `globalDimension_le_of_isQuasihereditary` (S2.3) | `|I| = 1`; `k[ε]/ε²`; non-total partial order; zero ring | one label: `Δ = P`, `End P` division ⇒ `A` simple artinian, `0 ≤ 0`; dual numbers: `End Δ = A` not division; refinement to total order keeps `K(i)` | true; `ℕ`-subtraction harmless since `|I| ≥ 1` | none |
| Lean `globalDimension_le_one_iff_forall_linearOrder` (S8.3) | zero ring; semisimple; `k[ε]/ε²`; `k(1→2)` both orders | zero ring: `⊥ ≤ 1`, `I` empty, right side vacuous; dual numbers: gldim ∞, not QH; `1→2`: QH for `1<2` and `2<1`, gldim 1 | true; [GKP, Cor 3.1] (GKP line 411) | none |
| Lean `exists_isQuasihereditary_of_globalDimension_le_two` (S8.4) | zero ring; Artin versus semiprimary | zero ring: `I = PEmpty`; finite Δ-flags suffice only in the Artin case, as the README says (Add-flags for semiprimary) | true; Artin restriction deliberate | none |
| Lean `IsQuasihereditary` versus [FKR, Def 2.11] | `End Δ(i)` division ⇔ `[Δ(i):L(i)] = 1` | `Hom(P(j), Δ(i)) = 0` for `j ≰ i`, so maps `P(i) → rad Δ(i)` factor through `Δ(i)`; both directions hold | definition is the intended object | none |
| One-tactic probe on the three `sorry` theorems | `simp`, `rfl`, `infer_instance` | all three stay open | no padding | none |
| S0.1 semiprimary covers | library at pin | `TauCeti.exists_isProjectiveCover` (Existence.lean:182) needs only `[IsSemiprimaryRing R]`, any module; `IsProjectiveCover.finite` Basic.lean:154; uniqueness Basic.lean:185 | as stated | none |
| S0.2 trace quotients | `k(1→2)` antichain and both orders; [MPW, §2.1] | antichain: `Δ(1) = L₁`, `Δ̂(1) = P₁`; `1<2`: `Δ(1) = L₁`; `2<1`: `Δ(1) = P₁`; MPW line 81 same quotient | sound; Lean `standardKernel` matches | none |
| S0.5 pseudostandards iff adapted | antichain on `k(1→2)`; total order | not adapted and `Δ̂ ≠ Δ`; total: `{j > i} = {j ≰ i}`; [RR, Lemma 2.10] RR line 542; [FKR, Lemma 2.2] FKR line 252 | sound | none |
| S1.3 reciprocity `d_j (P(i):Δ(j)) = d_i [∇̄(j):L(i)]` | `(ℝ 0; ℂ ℂ)`, `1 < 2` | `dim_ℝ P(1) = 3`, `rad P(1) = L(2)`; `I(2)` of real dimension 4 = `2·L(1) + L(2)`; `2·1 = 1·2` | sound; steps (1)–(3) of the route rechecked | none |
| S2.1 ring formulation | `Ae₁A` in `k(1→2)`; [GKP, Cor 2.4, Lemma 2.3] | `Ae₁A = Ae₁`, projective, `e₁ rad e₁ = 0`; GKP lines 385–391: `Ae` right, `eA` left good filtrations; line 370 | sound | none |
| S4.2 equivalent structures | [FKR, Prop 2.9, Lemma 2.18] | FKR lines 332–335 (`◁m` unique minimal), 429–436 (six conditions), 451 (order by `𝓕(Δ₂) ⊆ 𝓕(Δ₁)`) | sound, Artin generality | none |
| S4.3 duality rigidity | [C], [MPW, §2] | theorem is C Theorem 2.1.1 (line 222), field, finite-dimensional; §4.3.1 (line 578) is the upper-finite remark; MPW Theorem 2 line 137 | statement supported; locator off | C01 |
| S4.4 fixed-strata essential order | `k × k` one or two strata; minimality; converse | `K ⊆ K_e ⊆ K`; `(P(i):Δ(j)) > 0 ⇒ [C(j):L(i)] > 0 ⇒ ρ(i) <_e ρ(j)`; competing order has the same kernel `K(i)`, multiplicities unique | proof route holds | none |
| S5.2 stratified Ringel duality | [AHLU, Thm 2.6] | AHLU lines 441–453: (iii), (iv) the two equivalences, (v) `Γᵒᵖ` standardly stratified, (vii) `A` recovered; line 48–51 arbitrary field | sound; [Fri04] part unread | none |
| S5.3 two-step tilting | [FM, Thms 3, 5, 17, 18, 29, Props 9, 14, 30] | FM lines 265–268, 315–317, 448, 496–499, 574–576, 599–600, 868–873, 929; `B(A)ᵒᵖ` SSS with Ringel dual `Rᵒᵖ`; local strata: findim 0 | sound; [Fri04] part unread | none |
| S5.4 tensor products | [Ch, §2, Prop 4]; `X = T` | Ch lines 184–193: product order, `X(x₁,x₂) = X₁ ⊗ X₂` for `P, L, Δ, ∇, T`; line 18 algebraically closed, as the README says | sound | none |
| S6.1 good filtration dimensions | `k[ε]/ε²`; [ZC] | dual numbers: `T = A`, `pd T = 0`, every module `L`-filtered, all four values 0; ZC lines 119–128, 144, 222–228, 246–299; Artin, line 56 | sound | none |
| S6.2 `findim ≤ 2n − 2` | `n = 1` local; [AHLUfd, Thms 2.1, 3.1] | local: `0 = 2·1 − 2`; AHLUfd lines 102–103, 174–175, right modules line 31; statable in Lean (probe elaborates) | sound | C02 |
| S6.3 height bound | semisimple; `k(1→2)` | rank-`r` simple: `pd ≤ max(1, r − 1 + 1) = r`; semisimple `0 ≤ 1`; path algebra `1 ≤ 2` | sound | none |
| S7.1 essential-order truncation | `k(1→2)`, `1 < 2` | `∇(2) = I(2) = P₁`, so `1 <_ess 2`; `Ae₁A` heredity for `2 < 1`, where `Δ(1) = P₁ ≠ L₁`; [CK, Def 2.5, Thm 3.6 (2)⇔(3)] CK lines 227, 349–355, 540–545 | sound | none |
| S8.1 recognition from Verma flags | trace argument | kernel flagged by `M(ν)`, `ν > λ` ⇒ kernel ⊆ trace; support `≤ λ` ⇒ trace ⊆ kernel; so `M(λ)` is the trace standard | sound as a criterion; [CPS88] unread | none |
| S8.2 recognition from Weyl flags | Hom/Ext directedness of the `W_λ` | `Hom(W_λ, W_μ) ≠ 0 ⇒ λ ≤ μ`; `Ext¹ ≠ 0 ⇒ λ < μ`; [K21, Thm 8.6.6, Lemma 8.6.15] K21 lines 11355, 11475 | sound | none |
| Two-vertex calculation | basis of `B`; `S_k(2,2)`, char 2; Stroppel | `P₁ = ⟨e₁, i⟩`, `P₂ = ⟨e₂, p, ip⟩`, `rad P₂ ≅ P₁`; `4+2+2+2 = 10 = C(5,2)`; corner `1+1+1+2 = 5`; `dim Γ² = 3 = 2 + 1`; Stroppel line 347–351: vertex 1 projective Verma, `(2→1)∘(1→2) = 0` | sound | none |
| S8.4 global dimension two | [Tsu, Thm 4.1, Lemma 4.2, Ex 4.3] | Tsu lines 716–725 (both one-sided structures), 729–731, 785–794 (no chain strong on both sides) | sound; [DRQ89] unread | none |

- Source locators checked against the text: 41, in 13 sources (GKP, FKR, C, MPW, AHLU, AHLUfd, FM, Ch, ZC, CK, Tsu, Stroppel, K21), plus RR for S0.5.
- Library declarations opened at the pin: 12 (`TauCeti.globalDimension` GlobalDimension.lean:70 and `globalDimension_eq_bot_iff` :96; `CategoryTheory.Filtration` Filtration/Basic.lean:44; `TauCeti.IsProjectiveCover` Basic.lean:106, `.finite` :154, `.exists_linearEquiv` :185; `TauCeti.exists_isProjectiveCover` Existence.lean:182; `IsSemiprimaryRing` Semiprimary.lean:59; `IsSerreClass` SerreClass/Basic.lean:45; `SerreClassLocalization.abelian` Localization.lean:416; the Bousfield lemma, by `#check`; `TauCeti.SchurAlgebra.basis`, `.finrank` SchurAlgebra.lean:58, 83). No quasihereditary or heredity-ideal declaration exists at either pin.
- Cross-roadmap citations resolved on main: 13 (TiltingTheory T0.3, T1.4, T2.1, T2.2, T3.1, T4; ArtinAlgebras §7.2, §7.5; QuiverRepresentations §4.1; EtaleDualityAndPerverseSheaves §2.2; StablePeriodicCurved §2.7; DerivedModuleAlgebra §0.I.1; GrothendieckEulerForms), and LieHighestWeight Layers 3 and 7, ReductiveGroups 10B/10D, SchurWeyl §8.1 exist.
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes only the two files of the folder.
- Elaboration: `Suggested.lean` elaborates with three `sorry` warnings and nothing else. The elaborated types of all 18 declarations were compared with the README: `[Abelian C]` on `flagStep` and `[Preorder I]` on `LabelledCovers` are dropped and not needed there; the three theorems keep the Artinian, algebra and finiteness binders through `include`. Nothing changed.
- Previous review: R01 repaired (headlines at lines 136–153, docstring lines 12–21); R02 repaired (no `set_option`); C01 repaired (the four lemmas are proved and marked as checks); C02 repaired ([CPS88], [KK], [APT], [Fri07] carry no third-party link); N01 repaired (no LaTeX); N02 partly (N01 above); N03, N04 repaired; both questions answered in the text (S1.1 now cites [MSX, Lemma 5.1]; S6.3 bounds by the number of layers).
- Automatic checks: the only failures are the three import-form checks, all real and one issue (N01).
- Overlap check: read TiltingTheory, ArtinAlgebras, NoncommutativeFlatness, QuiverRepresentations; nothing shared. TiltingTheory's scope excludes characteristic tilting modules, Ringel duality, stratified finitistic bounds and strong heredity-chain recognition; no roadmap on main or at an open head states quasihereditary or stratified structures. The open pull requests touching ArtinAlgebras and QuiverRepresentations are revisions and are cited as on main.

Source independence: 14 passages compared with 14 sources, none shared; largest share KR17 and Fri04, 8 each of about 90 locators; contents compared with KR17 (§§2–5 against S7.2–S7.4 only, three of some thirty-five targets): independent; Fri04 could not be read.

Research link: The targets are the theory of Cline–Parshall–Scott 1988, Dlab–Ringel 1989/1992 and Ringel 1991, its stratified extensions (Ágoston–Happel–Lukács–Unger 2000, Frisk–Mazorchuk 2006) and current work on essential orders and recollements (Krause 2017, Flores–Kimura–Rognerud 2022, Conde–Külshammer 2026); README references and the texts read.

## Not verifiable

- [Fri04] (S1.2 table, S1.3 weak proper stratification, S1.4, preorder parts of S5.2 and S5.3): the journal's host is in no licence class for the sources service.
- [MSX] (S1.1, S1.2): the linked page could not be confirmed as an author's page; the publisher copy is paywalled.
- [DRQ89] (S8.3, S8.4) and [R91]: the linked repository host is in no licence class; S8.3 was checked through [GKP, Corollary 3.1] and S8.4 through [Tsu, Theorem 4.1].
- [CPS88] (S8.1), [APT] (S0.4, S2.1, S2.3, S7.1), [DR92], [Fri07]: publisher pages not readable; S8.1's criterion was checked by hand.
- [CK]: read in the arXiv version 2503.10461v2; the README cites the published article by definition and section number only, and Definition 2.5 and §3 agree.

## Source issues

- **Misprint** in ZC at the proof of Proposition 2.2 (ZC line 177): the source says there is a module whose degree-`s` Ext group from `T` vanishes; it should be that this group is nonzero; affects nothing.

## For the human reviewers

- Scope: S4.4 (least order on fixed strata) and the Artin-algebra reciprocity of S1.3 rest on a proof route of the README's own; the README says [Fri07] and [FKR] do not contain them (README lines 122, 416, 420). The route checks by hand.
- Licence: the References link [DRQ89] and [R91] on `noah.nrw`, [Fri04] on the journal's own host, and [MSX] on a page described as author-hosted (README lines 397, 408, 414, 415); none of the three hosts could be classified.
- Not tested: [Fri04] shares the largest count of locators (8, with KR17) and could not be read; wording and arrangement were not compared with it.
- The description says the text was adapted by OpenAI Codex from an AI-assisted draft and asks for subject-area review of S4.4 and the S8 recognition interfaces.
