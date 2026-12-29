# Review of ShoenfieldAbsoluteness (pull request #10161 at f8bec28)
**Verdict:** needs changes

**Summary.** Changes are needed: four findings, all in Layer 3 and its Lean statement; Layers 0–2 (well-foundedness and tree-branch absoluteness, Mostowski, the Shoenfield tree, Shoenfield and Lévy absoluteness) survived the adversarial pass as stated. Layer 3 forces over grounds satisfying only ZF, while the Forcing roadmap it cites states the truth lemma interface and the preservation theorem for ZFC grounds; §3.2 plans again the ground-coded Cohen and collapse constructions that Forcing §§8.3 and 8.5 own; "sharpness over an arbitrary countable transitive model" is claimed and is neither proved here nor true; and the forcing headline is stated in Lean through an existentially quantified translation although it is statable directly. There are three small corrections and two format notes, and one point for the human reviewers (no cited text could be read, so wording and arrangement were not compared with the sources).

## R01 (P2) — Layer 3 forces over grounds satisfying only ZF, but the Forcing sections it cites give the generic extension its axioms only over a ZFC ground

§3.1 takes "a transitive set model of `ZF`" and rests on "preservation of `ZF` in `PName.extension P.groundNames G` (Forcing §§5.1–5.6)" (lines 579–580); §3.2 builds `N = M[G] ⊨ ZF` over "an arbitrary countable transitive set model `M ⊨ ZF` (zero Choice in `M`)"; the supplier contract (line 719) lists "preservation of `ZF` in `M[G]`". An implementer who follows the citation finds no such statement. Forcing §5.6 packages "preservation of the concrete ZFC sentence theory" and says "The public endpoint is conditional on a supplied transitive ZFC ground"; Forcing §4.5, on which the truth lemma for filters generic over the coded dense sets rests, says "The principal interface specializes to ZFC grounds; useful weaker assumptions may be exposed only as named, explicitly proved corollaries". The word ZF without Choice does not occur in the Forcing README, and the pinned Tau Ceti has the truth lemma only for filters meeting the truth tests of the formula (`TauCeti.Forcing.PName.realize_toExtension_iff_exists_forces`), with no statement that the extension satisfies `Theory.zf`. So the same-rank Shoenfield theorem of §2.3, which needs `[N ⊨ Theory.zf]` for the extension, cannot be applied in §3.1 or §3.2 from what is cited, and the three Lean theorems of Layer 3 with `[M ⊨ Theory.zf]` rest on it.

The mathematics is true (forcing over a transitive model of ZF gives a model of ZF), so the repair is one of ownership. Either add to Forcing, in this pull request, a section at the end of its Layer 5 (it would be §5.7) stating that for a transitive ground satisfying `Theory.zf` and a filter generic over the coded dense sets, the truth lemma holds and the extension satisfies `Theory.zf`, and cite it in §§3.1–3.2 and in the supplier contract; or state Layer 3 over transitive ZFC grounds, as Forcing §§4.5 and 5.6 do, and drop "zero Choice in `M`" from Layer 3 and from the forcing bullet of the Summary.

## R02 (P2) — §3.2 plans again the ground-coded Cohen and collapse forcings that Forcing §§8.3 and 8.5 own

Two roadmaps would then build the same objects, with different hypotheses. §3.2 constructs "the ground-coded preorder `Fn(ω, X) : CodedPreorder M`" (lines 608–613), proves that the Cohen instance adds a real `c` with `¬ MemReal M c`, and that the instance at `X = κ` gives a surjection `ω → κ` in the extension. Forcing §8.3 already has: "For a transitive ZFC ground, construct its canonical finite binary forcing presentation and its generic-real names. Prove that an `M`-generic real on `ℕ` is not in `M`"; Forcing §8.5 already has the ground's finite partial functions from `ℕ` to a ground ordinal `λ`, density of the range requirements, and "a surjection from `ℕ` onto the ground `λ` in the extension". The *Needs:* line of §3.2 (line 636) cites Forcing §§1.3–1.4 and 4.7 only, and the scope paragraph leaves to Forcing only "the chain-condition/automorphism theory" of these forcings.

Cite Forcing §§8.3 and 8.5 for the coded presentation, the new real and the generic surjection, and keep as this roadmap's own what is new: that the resulting extension has the same `Σ¹₂` and `Π¹₂` truths as the ground (the last clause of each of the two Lean theorems). If a carrier `X ∈ M` that is not an ordinal, or a ZF ground, is wanted, that generalization belongs with the section of R01 in Forcing, or is stated here as a variant that says in one clause how it differs from Forcing §§8.3 and 8.5.

## R03 (P2) — Sharpness at level 3 is claimed "over arbitrary countable transitive `M ⊨ ZF`", but no target exhibits a `Σ¹₃` statement that changes truth value, and over an arbitrary ground none exists

The Summary says "Non-vacuity and sharpness are witnessed over arbitrary countable transitive `M ⊨ ZF` by Cohen forcing …, collapse forcing …, and upward `Σ¹₃` / downward `Π¹₃` absoluteness at the exact level-3 boundary where forcing absoluteness fails" (lines 45–49), and §3.2 opens "Prove that §3.1 is genuinely non-vacuous and sharp at level 2 of the projective hierarchy, working over an arbitrary countable transitive set model" (lines 605–606). What §3.2 proves is: a new real, a collapsed set (neither is a projective statement), and one-way absoluteness at level 3. The only statement of failure is the conditional sentence of lines 631–634, whose hypothesis (a `Σ¹₂` predicate true of every real of `M` and false of the Cohen real in `M[G]`) is the whole content: with `RealizeM` unfolded, "`∀ z, P(z)` holds in `M` and fails in `M[G]`" is that hypothesis restated, so the sentence asks an implementer for nothing. The one instance offered, `z ∈ L` over a model of `V = L`, is placed outside the roadmap by the scope section (lines 678–679). And the unconditional claim is false: over a ground in which every set has a sharp, `Σ¹₃` statements with ground parameters are absolute for every set forcing (Martin–Solovay), so over such an `M` there is nothing at level 3 to witness.

Smallest change: in the Summary and in the first sentence of §3.2 claim non-vacuity (Cohen, collapse) and one-way absoluteness at level 3 over an arbitrary ground, and say that failure of `Σ¹₃` absoluteness is shown only under a stated hypothesis on the ground, for example `M ⊨ V = L`, which this roadmap does not prove; mark the conditional sentence as a remark, not a target. The layer title "sharpness at the `Σ¹₃` / `Π¹₃` boundary" would then read better as "the `Σ¹₃` / `Π¹₃` boundary".

## R04 (P2) — The forcing headline is stated in Lean through an existentially quantified translation, and only for `Σ¹₂`, although it is statable directly at the pins

`exists_projective_toSetFormula_forcing_invariant` (lines 338–357 of `Suggested.lean`) asserts that there is some family of maps `tr` into `Language.set.Formula` which is faithful on every transitive class satisfying ZF and whose values at `Σ¹₂` formulas agree between `M` and a set `ext` with the members of the extension. A reader cannot use it as forcing invariance: `tr` is unknown, and to learn what `tr φ` means in `ext` from the first conjunct one must already have `[ext ⊨ Theory.zf]`, which the statement does not provide. The `Π¹₂` half of the README's headline is absent. The README (§3.1, lines 574–580) states a different sentence, about realization at check names in the structure `PName.extension P.groundNames G`.

None of this is needed: `PName.extension P.groundNames G` is a `Language.set.Substructure ZFSet`, so it coerces to a class and the class semantics of §1.1 applies. This statement elaborates against the pinned libraries and the file's own definitions (I checked it in a scratch copy):

```lean
theorem shoenfield_forcing_extension_absoluteness {M : ZFSet.{u}} (hM : M.IsTransitive)
    [M ⊨ Theory.zf] (P : CodedPreorder M) (G : PFilter P.Cond)
    (hG : G.IsGeneric P.codedDenseSets) {r n : ℕ} {a : Fin r → ℕ → ℕ}
    (ha : ∀ i, MemReal (M : Set ZFSet.{u}) (a i)) (env : Fin n → ℕ) :
    (∀ φ : Sigma12 r n, φ.RealizeM M a env ↔
        φ.RealizeC (PName.extension P.groundNames G : Set ZFSet.{u}) a env) ∧
    (∀ ψ : Pi12 r n, ψ.RealizeM M a env ↔
        ψ.RealizeC (PName.extension P.groundNames G : Set ZFSet.{u}) a env) := sorry
```

State the headline in this form (with the ground hypothesis R01 settles), give §3.1 the same sentence as a bullet, and keep the faithfulness of the translation of §1.3 as a README target; the existential packaging can then go.

## C01 — The module docstring does not say which headline theorems are not stated

The Summary's headlines include the forcing-relation form ("a condition `p` forces a `Σ¹₂` or `Π¹₂` sentence at check names if and only if the sentence already holds in `M`"), the `β`-model corollary and relative Mostowski absoluteness; none is in `Suggested.lean`, and the docstring (lines 14–21) says only that "every other target" is in the README. The forcing-relation and truth-lemma forms need the translation `toSetFormula`, which the file does not define; say so in the docstring, and name the other headlines left to the README with what each lacks (for the `β`-model corollary, a definition of `β`-model on `SecondOrder.Model ℕ`).

## C02 — The *Needs:* line of §2.4 puts Lévy's theorem behind Shoenfield's

Line 541 lists §§1.2–1.3 and 2.3 for the whole of §2.4. Lévy's theorem and its route use only TransitiveModelsAndAbsoluteness and Mathlib; only the third bullet (the `Σ₁` form of `Σ¹₂` statements) uses §1.2 and §0.2, and nothing in §2.4 uses §2.3. As written, the theorem `H_κ ≺_{Σ₁} V` is scheduled after Shoenfield absoluteness. Drop §2.3 from the line, and say which bullet needs §1.2 (with §0.2 for the rank function). The route would also be shorter without the reflection step: `φ` is `Δ₀`, so it holds in any `V_θ` containing the parameters and witnesses, and `V_θ ≺ V` is not used.

## C03 — Seven sections give no source locator

§§0.1, 0.3, 1.1, 1.2, 1.3, 3.1 and 3.2 cite no source, although they contain named classical results (the leftmost-branch argument, the Kleene normal form and tree representation of `Σ¹₁` and `Σ¹₂`, absoluteness of `Σ¹₂` for generic extensions). Give each its locator in one of the references already listed, or in another text.

## N01 — About thirty names in code font are declared nowhere

For example `treeChildRel`, `kleeneTree2`, `sectionTree`, `sigma11Tree`, `shoenfieldTree`, `toSetFormula`, `setAssignM`, `extensionZFSet`, `checkAssign`, and theorem names such as `sigma11_realizeV_iff_hasBranch`, `shoenfield_pi12_rel`, `sigma12_iff_sigma1_hereditarilyCountable`, `pi13_downward_same_rank`. A reader cannot tell a proposed name from a declaration of `Suggested.lean`; write the proposed ones in prose.

## N02 — Form of `Suggested.lean`

The header imports all of Mathlib and the `Suggested` modules of two other roadmaps (TransitiveModelsAndAbsoluteness, SecondOrderArithmetic); the six abbreviations `Sigma11` … `Pi13` have no docstring; `setAssignV` and `ProjectiveFormula.neg` are used by no stated theorem.

## Questions for the author

- §2.1 cites "Mostowski 1949" (*An undecidable arithmetical statement*) for the absoluteness theorem. Is the theorem in that paper? I recall the attribution in Jech's notes to Chapter 25 as Mostowski's 1959 paper on models of second-order arithmetic; I could read neither text.
- §2.4 cites Jech, Lemma 25.25 for `H_κ ≺_{Σ₁} V` at every uncountable `κ`. Is that lemma not the statement that `Σ¹₂` sets are the `Σ₁` sets over the hereditarily countable sets (which supports the third bullet only)? If so, the general theorem needs its own locator, in Lévy's memoir or elsewhere. I could not open Jech.
- The references give Kanamori §13 the title "Projective Sets and Absoluteness". Is that the section's title in the second edition? I could not open it.
- §1.1 says `Σ¹_k` (`k ≥ 1`) is closed under number quantification. In `V` this uses countable choice for reals. Is the closure claimed inside a class `C ⊨ ZF` as well? For `k ≤ 2` leftmost branches and `Π¹₁` uniformization give it without Choice; for `k ≥ 3` I do not see a proof in `C`, and the usual contraction fails in the Feferman–Lévy model. I did not verify a counterexample to the closure itself.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 `natToZF`, `realGraph`, `MemReal`, `prefixGraph` | `n = 0`; `X = ∅`; `C = Set.univ`; countable `M` | `prefixGraph f 0 = ∅`; `IsFunc ∅ X ∅` holds vacuously; `MemReal univ f` true; `ℕ → ℕ` uncountable so some `f ∉ M` | Checks true | none |
| 0.2 `wellFounded_iff_internal` | `A = ∅`; `A = ω`, `R = {(n, n+1)}`; reversed `R` | both sides true; both true, rank `n ↦ n`; `m` minimal iff no `x = m+1`, so both false | sound | none |
| 0.2 `exists_exact_rank_surj` | `A = ∅`; `A = ω` successor relation; reflexive pair in `R` | `γ = 0`, `ρ = ∅`; `γ = ω`; hypothesis fails. Entry stages are exactly `α < γ` at the least stabilization `γ` | sound | none |
| 0.3 `tree_hasBranch_iff_hasBranchIn` | `T = ∅`; `T = {∅}`; `X = ∅`; decreasing sequences in `ℕ` | all: no branch on either side (`prefixGraph f 1 ∉ {∅}`); root rank `sup(n+1) = ω`, range `ω + 1` | sound | none |
| 1.1 syntax, `neg`, `RealizeC` | level 0 both polarities; `C = univ`; `∀x∃y x<y` | `arith` same semantics; `RealizeC univ = RealizeV` clause by clause; least witness `x + 1` | sound; closure under `∀n` in `C` unclear | question |
| 1.2 Kleene trees | `∃x, 0=0`; `∃x, 0=1` | full tree, constant branch; `k = 0 < 1` reads nothing and fails, no node of length 1 | Checks consistent | none |
| 1.3 `toSetFormula`, `setAssignC` | `r = n = 0`; elaborated type of `setAssignC` | sentence; `(∀ i, MemReal C (a i)) → (∀ j, natToZF (env j) ∈ C) → Fin r ⊕ Fin n → ↑C` | sound | none |
| 1.4 `sigma11_realizeV_iff_analyticSet` | `A = ∅`; `A = univ`; parameter count `r = 0` | `∃y, 0=1` defines `∅`; `∃y, 0=0` defines `univ`; `∃y` arithmetic with parameters = boldface `Σ¹₁` | sound; HigherRecursionTheory §1.2 has the same for `IsSigma11` | none |
| 1.4 `omegaModelOfClass` | `C = univ`; `hne` binder | sets = all of `Set ℕ` = `stdModel`; nonemptiness is an explicit argument in Lean, `_` in README | sound | none |
| 2.1 Mostowski `Σ¹₁`, `Π¹₁` | `r = 0`; countable `M` of rank `< ω₁` | tree on `ω` in `C`, leftmost branch in `C`; no ordinal bound used | sound | none |
| 2.2 `IsKappaSuslin`, `sigma12_isAlephOneSuslin` | `κ = 0`; `κ = ℵ₀`; `γ = 0, 1` in completeness | only `A = ∅` (closed by `simp` in scratch); trees on `ω × ω` = analytic; rank function into `0` exists only for empty section tree, `γ = 1` works for `{∅}` | sound; `0 < γ` needed | none |
| 2.3 `shoenfield_sigma12/pi12_absoluteness` | inner model; `M` with `ω₁ ≤ rank M`; witness `y ∉ C` | all ordinals in `C`; `Ord ∩ M = rank M ≥ ω₁`; rank `γ' < ω₁` in `C`, branch of the tree on `ω × γ'` moves into `C` and gives `y' ∈ C` | sound | none |
| 2.3 `shoenfield_sigma12_rel` | `γ = 0` in `hOrd`; `D = univ` | no surjection `ω → ∅`, and `0 ∈ C` anyway; reduces to the `ω₁` form | sound | none |
| 2.3 `shoenfield_same_rank_models` | countable `M ⊆ N` | `Ord ∩ N = rank N ≤ rank M = Ord ∩ M` | sound | none |
| 2.4 `levy_sigma1_absoluteness` | `κ = ℵ₀`; `κ = ℵ_ω`; `k = m = 0` | inductive-set sentence true in `V`, false in `V_ω`; hull of size `< κ`, collapse `N` transitive with `card N < κ`, so `N ∈ H_κ`; trivial | sound; hypothesis `ℵ₀ < κ` sharp | C02 |
| 3.1 forcing absoluteness (Lean `exists_projective_toSetFormula_forcing_invariant`) | direct statement on `PName.extension` as a class; `Π¹₂` half | direct form elaborates; Lean has `Σ¹₂` only, behind `∃ tr`; needs `ext ⊨ ZF`, supplied for ZFC grounds only | true, not in usable form | R01, R04 |
| 3.2 Cohen, collapse | `κ = ∅`; trivial forcing | no surjection `ω → ∅`, so `hne` needed; Forcing §§8.3, 8.5 state the same constructions | true; second owner | R01, R02 |
| 3.2 `sigma13_upward_and_pi13_downward_same_rank` | witness `x ∈ M` | `Π¹₂(x)` passes from `M` to `N` by §2.3 | sound | none |
| 3.2 sharpness claim | ground closed under sharps | `Σ¹₃` absolute for set forcing there: no witness exists | claim false as worded | R03 |

Supplier citations of the sections (all are new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | TransitiveModelsAndAbsoluteness §§0.1, 1.4, 2.1 | yes | yes | class structure; recursion in ZF classes; `ω ∈ C` |
| 0.2 | TransitiveModelsAndAbsoluteness §1.4 | yes | yes | absoluteness of well-foundedness |
| 1.3 | TransitiveModelsAndAbsoluteness §§0.1, 1.3 | yes | yes | `Δ₀` absoluteness; formulas for functions, `ω`, pairs |
| 1.4 | HigherRecursionTheory §§1.2–1.3 | yes | yes | `IsSigma11`, halting trees |
| 1.4 | SecondOrderArithmetic §0.1 | yes | yes | `omegaModel`, `stdModel` |
| 2.3 | TransitiveModelsAndAbsoluteness §§1.4, 2.4 | yes | yes | ranks in `M`; inner models |
| 2.4 | TransitiveModelsAndAbsoluteness §§0.4, 1.1–1.2, 3.2, 4.1–4.2 | yes | yes | `hereditarilyLT`; `Σ_n`-elementary maps; club of `V_β ≺ V`; collapse fixes transitive parts |
| 3.1 | Forcing §§4.6–4.7, 5.1–5.6 | yes | no, for §§5.2–5.6 | ZFC from a ZFC ground only (R01) |
| 3.2 | Forcing §§1.3–1.4, 4.7 | yes | yes | §§8.3, 8.5 own the constructions and are not cited (R02) |


Downstream use: Shoenfield absoluteness for a class, 5 clauses: transitive class with ZF → TransitiveModelsAndAbsoluteness §0.1 and Tau Ceti `Theory.zf`; countable ordinals in `C` → Mathlib `Cardinal.aleph`, `Ordinal.toZFSet`; `Σ¹₂` formula → §1.1; parameters in `C` → §0.1; the two semantics → §1.1.

Downstream use: forcing invariance, 6 clauses: ground → Tau Ceti; `CodedPreorder` → Tau Ceti; generic filter → Tau Ceti `codedDenseSets`; extension → Tau Ceti `PName.extension`; extension satisfies ZF → no provider for a ZF ground (R01); `Σ¹₂` truth in the extension → §1.1.

Downstream use: Lévy's theorem, 4 clauses: `ℵ₀ < κ` → Mathlib; `H_κ` → TransitiveModelsAndAbsoluteness §0.4; `Δ₀` → Tau Ceti `IsDeltaZero`; realization in a set → Tau Ceti `ZFSet.instStructureCoe`.

Overlap check: read TransitiveModelsAndAbsoluteness, Forcing, MeasurableCardinalsAndUltrapowers, ConstructibleUniverse, AdmissibleSets, FineStructureOfL; absoluteness of well-foundedness is owned by TransitiveModelsAndAbsoluteness §1.4 (cited, §0.2 is the carrier-indexed variant); ground-coded Cohen and collapse forcing are owned by Forcing §§8.3, 8.5 (R02); nothing else shared. No roadmap on main or open states Mostowski, Shoenfield or Lévy absoluteness, `κ`-Suslin sets or `β`-models.
- Source locators checked against the text: 0 of 13 (no cited text readable legally). Library declarations opened at the pin: 9 (`PName.extension`, `PName.toExtension`, `PName.Forces`, `PName.realize_toExtension_iff_exists_forces`, `CodedPreorder.codedDenseSets`, `CodedPreorder.exists_mem_isGeneric_codedDenseSets`, `checkCode`, `ZFSet.IsSurjFunc`, Mathlib `exists_elementarySubstructure_card_eq`).
- Cross-roadmap citations resolved: 9 rows above, against the roadmaps on main.
- Elaboration: `Suggested.lean` elaborates with 16 `sorry` warnings and nothing else; `#check` of 7 declarations compared with the README, no lost binder; replacing each `sorry` by `simp` closes none of the 16.
- Automatic checks: dependency check `0 problem(s)`; section check `0 finding(s)`; no supplier gap; no fingerprint change; no change outside the folder; `metadata.toml` has `math.LO` and `core = true`. The two form checks that failed (imports, undeclared names) are N01 and N02.
- Pull request text: title and description agree with the head (a new roadmap, four layers, four suppliers on main); no correction.
- Filed text: none found.

Source independence: 0 passages compared with 0 sources (no cited text could be read); largest share Jech 2003, 5 of 13 locators; contents not compared with Jech 2003: its text and contents page were not read.

Research link: Mostowski, Shoenfield (1961) and Lévy (1965) absoluteness are the standard tools by which `Σ¹₂` statements are shown invariant under forcing and between inner models, as presented in Jech 2003, Chapter 25 and Kanamori 2009, §13; this rests on the README's reference list, not on a text read.

Scope: mainstream mathematics — Shoenfield, Mostowski and Lévy absoluteness: Jech, *Set Theory* (Springer, 2003); Kanamori, *The Higher Infinite* (Springer, 2009); Lévy, Mem. Amer. Math. Soc. 57 (1965). Venues verified by the DOI registrants (Springer, AMS); texts not read. No source is the author's own. Lowest rung: Tau Ceti's ZF model theory and forcing files at the pin.

## Filed text

Filed text: none found.

## Not verifiable

- Jech 2003 (Chapter 25; Theorems 25.4, 25.20; Lemma 25.25): paywalled; the sources service records it as uncertified.
- Kanamori 2009, §13: paywalled; uncertified.
- Kunen 1980, Chapter IV §5 and Chapter VII: no legal copy found.
- Lévy 1965: the publisher's page refused the request; no legal copy found.
- Mostowski 1949: the journal's page is on a host the sources service does not classify; not read.
- Shoenfield 1961: a book chapter with no online copy found.
- The Martin–Solovay absoluteness theorem used in R03 is quoted from memory of the literature, not from a text opened for this review; the rest of R03 rests on the README alone.

## Source issues

- none

## For the human reviewers

- Not tested: Jech 2003 carries the largest share of the locators (5 of 13) and neither its text nor its contents page could be read, so the wording and the arrangement of the README were not compared with any source.
