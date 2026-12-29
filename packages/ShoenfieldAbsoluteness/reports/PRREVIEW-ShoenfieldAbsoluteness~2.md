# Review of ShoenfieldAbsoluteness (pull request #10161 at b33a251)
**Verdict:** needs changes

**Summary.** Changes are needed, for one finding: the forcing-relation form of §3.1 ("for every condition `p`") is false for conditions incompatible with the condition `o` from which the check names are built, because Tau Ceti's coded preorders have no weakest condition. The four findings of the previous review are repaired, and Layers 0–2 and the three Lean theorems of Layer 3 survived the adversarial pass. There are three small corrections (the first: the article cited for Mostowski's theorem is not at the cited place) and two format notes; one point is left for the human reviewers (no cited text could be read).

## R01 (P2) — The forcing-relation form of §3.1 fails for a condition incompatible with `o`: it needs `p ≤ o`

An implementer who states the second check-name form of §3.1 as written states a false theorem. The setup fixes "a condition with `o ∈ G`" and assigns the names `checkCode o` to the parameters; item 2 (lines 576–578) then says "for every condition `p : P.Cond`, `p` forces the translated `Σ¹₂` or `Π¹₂` formula at check names if and only if the formula already holds in `M`", and the second Check (lines 590–592) says the same of "any coded preorder".

At the pin a `CodedPreorder` has a carrier, an order, reflexivity and transitivity, and no greatest element, and `TauCeti.Forcing.checkCode o y` consists of pairs whose second entry is `o` only; its valuation is `y` only at a set of conditions containing `o` (`TauCeti.Forcing.CodedPreorder.mk_val_decodeName_checkCode` has the hypothesis `q ∈ G`). Take a countable transitive `M ⊨ ZFC` and the preorder in `M` with two incomparable conditions `o`, `p`. The only coded coinitial set is `{o, p}`, so `{p}` is a generic filter, and it is the only one through `p`. At `G = {p}` every `checkCode o y` has valuation `∅`. So for the sentence `a(0) = 0` (padded with dummy real quantifiers to level 2) the names of `a = fun _ => 0` and of `a' = fun _ => 1` have the same valuation in every generic extension through `p`, hence `p` forces the translated sentence at one iff at the other; but it holds in `M` at `a` and fails at `a'`. Whatever the translation of §1.3 is, one of the two equivalences fails.

Smallest change: in item 2 take `p ≤ o` (every generic filter through `p` then contains `o`, and the argument through Forcing §4.7 goes through), or assume that `o` is a greatest element of `P.Cond`; word the second Check accordingly ("no condition below `o`"); and the two-condition preorder would make a good negative-control Check. The Summary's sentence is true once the check names are understood this way. The Lean theorem `shoenfield_forcing_extension_absoluteness` is not affected: it does not mention `o`.

## C01 — The article cited for Mostowski's theorem is not at the cited place

§2.1 cites "Mostowski 1959" and the references give "On various degrees of constructibility", *Fundamenta Mathematicae* 46 (1959), 259–270. The journal's own contents pages for volume 46 show pages 259–270 inside W. Słowikowski, "A theory of extensions of map-systems I" (pp. 243–275), and no article by Mostowski in issues 2 or 3; the constructibility paper of that volume is J. W. Addison's (pp. 337–357). A reader cannot find the source. Give the paper in which the theorem appears, with its real volume and pages, or cite the theorem by Jech, Theorem 25.4 alone, which §2.1 already does.

## C02 — Two named statements say less in Lean than under the same name in the README

§2.3 gives `shoenfield_sigma12_rel` as "every `Σ¹₂` and `Π¹₂` formula … has the same truth value in `C` and `D`"; the Lean theorem quantifies over `φ : Sigma12 r n` only. §0.2 gives `wellFounded_iff_internal` as a three-way equivalence (well-founded in `V`, internally well-founded, a rank function in `C`); the Lean theorem has the first two. Nothing is false (the `Π¹₂` half follows by `ProjectiveFormula.realize_neg`, the third clause from `exists_exact_rank_surj` and the easy converse), but a prose statement cannot be matched to its formal one. Either state both halves in Lean, as `shoenfield_same_rank_models` does, or say in each bullet which part the named theorem is.

## C03 — The `Σ¹₂` number-quantifier contraction inside `C` is credited in §1.1 to §1.2, which does not give it

§1.1 says that inside a class `C ⊨ ZF` "`Σ¹₁`/`Π¹₁` and `Σ¹₂` number-quantifier contraction holds without Choice via leftmost branches and Kleene trees in §1.2". For `Σ¹₁` and `Π¹₁` that is right. For `Σ¹₂` one must choose, for each `n`, a real in a nonempty `Π¹₁` set, and a `Π¹₁` set is not the projection of a tree on `ω`; the choice comes from the leftmost branch of the Shoenfield tree on `ω × ω₁^C` (§2.2). The *Needs:* line of §1.1 lists §0.1 only. Move the `Σ¹₂` clause to §2.2 as a bullet, or drop it from §1.1; nothing later uses it.

## N01 — Form of `Suggested.lean`

The header imports all of Mathlib and the `Suggested` modules of two other roadmaps (TransitiveModelsAndAbsoluteness, SecondOrderArithmetic); the file is meant to import only Mathlib and Tau Ceti modules. As it stands every class-level theorem resolves `C ⊨ Theory.zf` through the instance `instStructureClass` of the other roadmap's file, and `levy_sigma1_absoluteness` and `omegaModelOfClass` use its `hereditarilyLT` and `omegaModel`, so the file does not elaborate against the pinned libraries alone. Three lines (122, 264, 294) exceed 100 characters.

## N02 — Four names in code font are declared nowhere

`IsFinSeq` and `finSeqs` in §0.1, and `tr_φ` and `checkAssign` in §3.1. Write them as proposed names in prose, as the rest of the README now does.

## Questions for the author

- The references give Kanamori §13 the title "Descriptive Set Theory" and cite it for Lévy `Σ₁`-absoluteness. Is §13 not "`Π¹₁` Sets and `Σ¹₂` Sets", with §12 carrying that title? I could not open a legal copy.
- §2.4 cites "Kunen 1980, Chapter IV, Theorem 7.15" for `H_κ ≺_{Σ₁} V`. Is there a theorem of that number in §7 of Chapter IV, and does it state this? No legal copy found.
- Jech's Theorem 25.20 is, as I recall it, stated for inner models of `ZF + DC`. The roadmap states it for `ZF` alone; its own route (leftmost branches on well-ordered carriers, §0.3) supports that and I found no gap, but would the text say at §2.3 that the cited statement assumes more than is used here? I could not open Jech to confirm the hypothesis.

## Verified sound

Previous findings at this head:

| previous | passage at this head | status |
|---|---|---|
| R01 ZF grounds | Conventions: "Layer 3 works over transitive `ZFC` grounds (`[M ⊨ Theory.zfc]`)"; Lean has `[M ⊨ Theory.zfc]` | repaired |
| R02 Cohen/collapse re-planned | §3.2: "Consume the ground-coded Cohen and collapse forcing constructions from Forcing §§8.3 and 8.5" | repaired |
| R03 sharpness claim | Summary: "failure of `Σ¹₃` forcing absoluteness depends on an extra hypothesis on the ground"; Remark in §3.2 | repaired |
| R04 existential translation | `shoenfield_forcing_extension_absoluteness` states both halves on `PName.extension P.groundNames G` | repaired |
| C01 docstring | three headlines named with what each lacks | repaired |
| C02 *Needs:* of §2.4 | §2.3 dropped; third bullet's needs separated | repaired |
| C03 locators | every section has one (chapter-level in §§1.1, 1.3, 3.2) | repaired |
| N01 undeclared names | four remain | partly (N02) |
| N02 Lean form | docstrings added; imports unchanged | partly (N01) |

Adversarial pass:

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 `natToZF`, `realGraph`, `MemReal`, `prefixGraph` | `n = 0`; `X = ∅`; `C = Set.univ`; countable `M` | `prefixGraph f 0 = ∅`; `IsFunc ∅ ∅ ∅` true; `MemReal univ f` true; `ℕ → ℕ` uncountable, some `f ∉ M` | Checks true | none |
| 0.2 `wellFounded_iff_internal` | `A = ∅`; `R = {(n, n+1)}`; reversed | both true; both true, rank `n`; `m` minimal iff no `m+1`: both false | sound; Lean has 2 of 3 clauses | C02 |
| 0.2 `exists_exact_rank_surj` | `A = ∅`; successor relation; `A` countable in `C` | `γ = 0`, `ρ = ∅`, `IsSurjFunc ∅ ∅ ∅` true; `γ = ω`; composite `ω → A → γ` in `C` | sound | none |
| 0.3 `tree_hasBranch_iff_hasBranchIn` | `T = ∅`; `T = {∅}`; `X = ∅`; decreasing sequences | no branch both sides (`prefixGraph f 1 ∉ {∅}`); root rank `sup(n+1) = ω`, range `ω + 1` | sound | none |
| 1.1 syntax, `neg`, semantics | level 0; `C = univ`; `∀x∃y x<y`; `∀n` of `Σ¹₂` in `C` | `arith` same both polarities; `RealizeC univ = RealizeV`; witness `x+1`; needs choice from `Π¹₁` sets, not a tree on `ω` | sound; one misattributed clause | C03 |
| 1.2 Kleene trees | `∃x, 0=0`; `∃x, 0=1` | full tree, constant branch; `k = 0 < 1` fails, no node of length 1 | Checks true | none |
| 1.3 translation | `Sigma11 0 0`, `∃x, x(0)=1` | sentence true in every `C ⊨ ZF` (constant-1 real in `C`) | sound | none |
| 1.4 `sigma11_realizeV_iff_analyticSet` | `A = ∅`; `A = univ`; closed `[T]` | `∃y, 0=1`; `∃y, 0=0`; `∀n x↾n ∈ T` with `T` a parameter | sound; bridge to HigherRecursionTheory §1.2 | none |
| 1.4 `omegaModelOfClass` | `C = univ` | sets `= Set.univ`, equals `stdModel` up to the nonemptiness proof | sound | none |
| 2.1 Mostowski `Σ¹₁`, `Π¹₁` | `r = 0`; countable `M`; minimal model for the converse | tree on `ω` in `C`, leftmost branch in `C`; "a countable transitive model exists" is `Σ¹₂`, true in `V`, false in it | sound | C01 (citation) |
| 2.2 `IsKappaSuslin`, Shoenfield tree | `κ = 0`; `γ = 0, 1`; restriction `m' ≤ m` | only `A = ∅`; tree on `ω × ∅` has no branch, `S_T(1)` has one for `T_y = {∅}`; conditions at `m'` are a subset | sound; `0 < γ` needed | none |
| 2.3 `shoenfield_sigma12/pi12_absoluteness` | inner model; `ω₁ ≤ rank M`; witness `y ∉ C` | all ordinals in `C`; `Ord ∩ M = rank M`; rank `γ' < ω₁`, branch of `S_T(γ')` moves into `C` | sound, without DC | question |
| 2.3 `shoenfield_sigma12_rel` | `γ = 0`; `D = univ`; `Π¹₂` half | no surjection `ω → ∅`, `0 ∈ C` anyway; reduces to `ω₁` form; Lean lacks it | sound | C02 |
| 2.3 `shoenfield_same_rank_models` | `α ∈ N` ordinal | `α = rank α < rank N ≤ rank M = Ord ∩ M` | sound | none |
| 2.4 `levy_sigma1_absoluteness` | `κ = ℵ₀`; `κ = ℵ_ω`; `Π₂` "all sets countable" | inductive-set sentence true in `V`, false in `V_ω`; `{ω_n}` not in `H_{ℵ_ω}`, hull argument needs no regularity; true in `H_{ℵ₁}`, false in `V` | sound | none |
| 3.1 `shoenfield_forcing_extension_absoluteness` | trivial preorder; uncountable `M` | extension `= M`; no generic may exist, statement vacuous but true | sound | none |
| 3.1 forcing-relation form, item 2 | two incomparable conditions `o`, `p`; `a = 0`, `a' = 1` | at `G = {p}` both check names have valuation `∅`; `M ⊨ a(0)=0`, `M ⊭ a'(0)=0` | false as written | R01 |
| 3.2 Cohen, collapse | finite `l`; `l = 0` | finite positive `l` is countable in `M`, so excluded; no surjection onto `∅`, `0 < l` needed | sound | none |
| 3.2 `sigma13_upward_and_pi13_downward_same_rank` | witness `x ∈ M` | `Π¹₂(x)` passes from `M` to `N` by §2.3 | sound | none |

Supplier citations of the sections (all are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | TransitiveModelsAndAbsoluteness §§0.1, 1.4, 2.1 | yes | yes | class structure; recursion; `ZFSet.omega ∈ C` from Infinity |
| 0.2 | TransitiveModelsAndAbsoluteness §1.4 | yes | yes | absoluteness of well-foundedness |
| 1.3 | TransitiveModelsAndAbsoluteness §§0.1, 1.3 | yes | yes | `Δ₀` formulas for pairs, functions, `ω` |
| 1.4 | HigherRecursionTheory §§1.2–1.3 | yes | yes | `IsSigma11`; halting trees |
| 1.4 | SecondOrderArithmetic §0.1 | yes | yes | `omegaModel`, `stdModel` |
| 2.3 | TransitiveModelsAndAbsoluteness §§1.4, 2.4 | yes | yes | `(rank x).toZFSet ∈ M`; `IsInnerModel` |
| 2.4 | TransitiveModelsAndAbsoluteness §§0.3–0.4, 1.1–1.2, 4.1–4.2 | yes | yes | `V_θ`; `hereditarilyLT`; `Σ_n`-elementary maps; collapse |
| 3.1 | Forcing §§4.5–4.7, 5.1–5.6 | yes | yes | truth lemma; ground inclusion, transitivity, equal ordinals, rank bounds (§5.1); ZFC for a ZFC ground (§5.6) |
| 3.2 | Forcing §§4.7, 5.6, 8.3, 8.5 | yes | yes | generic real not in `M`; surjection `ℕ → λ` for infinite `λ` (covers `l` uncountable in `M`) |

Downstream use: Shoenfield absoluteness for a class, 5 clauses: transitive class with ZF → TransitiveModelsAndAbsoluteness §0.1 and Tau Ceti `Theory.zf`; countable ordinals in `C` → Mathlib `Cardinal.aleph`, `Ordinal.toZFSet`; `Σ¹₂` formula → §1.1; parameters in `C` → §0.1; the two semantics → §1.1.

Downstream use: forcing invariance, 6 clauses: ZFC ground → Tau Ceti `Theory.zfc`; coded preorder → Tau Ceti `CodedPreorder`; generic filter → `CodedPreorder.codedDenseSets`; extension → `PName.extension`; extension satisfies ZF with the ground's ordinals → Forcing §§5.1, 5.6; truth in the extension → §1.1. The check-name form adds one clause, the relation of `p` to `o`, with no provider (R01).

Downstream use: Lévy's theorem, 4 clauses: `ℵ₀ < κ` → Mathlib; `H_κ` → TransitiveModelsAndAbsoluteness §0.4; `Δ₀` → Tau Ceti `IsDeltaZero`; realization in a set → Tau Ceti `ZFSet.instStructureCoe`.

Overlap check: read TransitiveModelsAndAbsoluteness, Forcing, MeasurableCardinalsAndUltrapowers, ConstructibleUniverse, AdmissibleSets, FineStructureOfL; absoluteness of well-foundedness is owned by TransitiveModelsAndAbsoluteness §1.4 (cited; §0.2 is the carrier-indexed variant); Cohen and collapse forcing by Forcing §§8.3, 8.5 (cited); boldface `Σ¹₁` = analytic by HigherRecursionTheory §1.2 (§1.4 here is the bridge to this roadmap's syntax); nothing else shared.

- Source locators checked against the text: 0 of 30 (no cited text readable legally); one bibliographic entry checked against the journal's contents pages (C01).
- Library declarations opened at the pin: 9 (`CodedPreorder`, `CodedPreorder.Cond`, `checkCode`, `CodedPreorder.mk_val_decodeName_checkCode`, `CodedPreorder.codedDenseSets`, `CodedPreorder.exists_mem_isGeneric_codedDenseSets`, `PName.extension`, `PName.Forces`, `ZFSet.IsSurjFunc`); the files named in the Tau Ceti contract exist.
- Cross-roadmap citations resolved: 9 rows above, against the roadmaps on main.
- Elaboration: `Suggested.lean` elaborates with 17 `sorry` warnings and nothing else; the file has no `variable` block, so each signature carries its own binders; one tactic (`rfl`, `simp`, `infer_instance`, `tauto`) closes none of the 17.
- Automatic checks: dependency check `0 problem(s)`; section check `0 finding(s)`; no supplier gap; no fingerprint change; no change outside the folder; `metadata.toml` has `math.LO` and `core = true`. The one form check that failed (imports) is N01.
- Pull request text: title and description agree with the head (a new roadmap, four layers, four suppliers on main, 17 open theorems, ZFC grounds in Layer 3); no correction.
- Filed text: none found.

Source independence: 0 passages compared with 0 sources (no cited text could be read); largest share Jech 2003, 13 of 30 locators; contents not compared with Jech 2003: its text and contents page were not read.

Research link: Mostowski, Shoenfield (1961) and Lévy (1965) absoluteness are the standard tools by which `Σ¹₂` statements are shown invariant under forcing and between inner models, as presented in Jech 2003, Chapter 25 and Kanamori 2009; this rests on the README's reference list, not on a text read.

Scope: mainstream mathematics — Shoenfield, Mostowski and Lévy absoluteness: Jech, *Set Theory* (Springer, 2003); Kanamori, *The Higher Infinite* (Springer, 2009); Lévy, Mem. Amer. Math. Soc. 57 (1965). Venues as the previous round verified by DOI registrants; texts not read. No source is the author's own. Lowest rung: Tau Ceti's ZF model theory and forcing files at the pin.

## Filed text

Filed text: none found.

## Not verifiable

- Jech 2003 (Chapters 12, 25; Lemma 25.3; Theorems 25.4, 25.20; Lemma 25.25): paywalled; the publisher's page asked for a login.
- Kanamori 2009, §13: paywalled.
- Kunen 1980, Chapter IV §§3–5, Theorem 7.15, Chapter VII: no legal copy found.
- Lévy 1965, Theorem 36: no legal copy found.
- Shoenfield 1961: a book chapter with no online copy found.
- Moschovakis 2009, Chapters 1–2: not opened.
- Mostowski 1959: the sources service found no legal copy; the journal's contents pages show no such article at the cited place (C01).
- The Martin–Solovay theorem quoted in the Remark of §3.2 is checked from memory of the literature only.

## Source issues

- none

## For the human reviewers

- Not tested: Jech 2003 carries the largest share of the locators (13 of 30) and neither its text nor its contents page could be read, so the wording and the arrangement of the README were not compared with any source.
