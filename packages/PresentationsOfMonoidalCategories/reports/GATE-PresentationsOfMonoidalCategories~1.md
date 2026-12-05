# GATE-PresentationsOfMonoidalCategories~1: answers to the unanswered comments on #3307

The three unanswered comments are the author's replies to earlier AI reviews. Each one says what
the head will contain after the rebase onto #3299. Each claim is checked below against the head
(`8e4ad79`, plus the repair commit `7d842341` of this round) and against main (`46866d3`; the
merge base is `4fbe32d`, which is #3299). Line numbers refer to
`TauCetiRoadmap/PresentationsOfMonoidalCategories/README.md` at `7d842341`.

## H01 (kim-em) — answered

The claim that C02 is fixed (both places now link the Ocneanu rigidity roadmap) holds at the head. The overview (line 52) and the Downstream consumers bullet (line 591) both link `../OcneanuRigidity/README.md`, the target `TauCetiRoadmap/OcneanuRigidity/README.md` exists on main, and "proposed" no longer occurs in the README next to that roadmap. The commit named, 97f58b1d, is now `37e67d31` after the rebase.

## H02 (kim-em) — answered

The claim holds: C01 (the Layer 0 example that credited the triangle alone) was fixed by #3299, and this pull request does not touch it. Lines 212–215 are main's text from #3299, `git diff origin/main...HEAD` has no hunk there, and they read "The triangle and the pentagon force `F^{ubc}_d = F^{abu}_d = 1` … The triangle alone does not", with the `ℤ/2` counterexample. Recomputed: with `F^{u11}_u = f`, the pentagon at `(u, u, 1, 1)` has left side `F^{u11}_u · F^{uuu}_u = f` and right side `F^{uu1}_1 · F^{u11}_u · F^{u11}_u = f²`. That gives `2 ≠ 4` for `f = 2`, while the triangle, which only constrains blocks with middle index `u`, does not see `F^{u11}_u`.

## H03 (kim-em) — answered

Same text as H02. The C02 of the second review is the Layer 0 example that H02 covers, and the head carries #3299's wording for it at lines 212–215.

## H04 (kim-em) — answered

The rebase has been done. `git merge-base HEAD origin/main` is `4fbe32df`, the merge of #3299. The pull request's diff against main now has only its own hunks: line 52, lines 485–490, lines 591–594, line 650, and the 1.4/4.4 lines repaired in this round.

## H05 (kim-em) — applied differently

The Downstream consumers bullet has been completed. At lines 591–594 it reads "Layers 5–8, consumes Layers 0–6, in particular the F- and R-symbols, relabeling and base change, the model and its braidings of 4.1, the gauge action of 3.1, extraction, reconstruction and the classification of Layers 2–3, the rigidity criterion of 5.1 and the equality `(simple a)ᘁᘁ = simple a` of Layer 6". The comment's range "Layers 0–3, 5 and 6" would leave out Layer 4, which the consumer uses:
- OcneanuRigidity 5.4 (its line 630) uses `Center.ofBraided (Model P)`, that is, the braiding of 4.1 here.
- Its Layer 5 dependencies (line 685) name "PresentationsOfMonoidalCategories Layers 0–6".
- Its supplier contract (line 1158) names Layers 0 to 5 and Layer 6.

"0–3 and 5" is only its Layer 6 dependency line (line 866). Its Layers 7 and 8 cite Layer 0 and Layers 2–3, and its Layer 9 cites nothing here, so "Layers 5–8" is also right.

## H06 (kim-em) — applied

The clash between the element of `S(G)` and the hexagon index `d` in 4.4 is fixed on the head (`8e4ad791`). Lines 485 and 488 changed from "`HexF a b (d ⊗ v)`" and "`HexR (d ⊗ v) b c`" to "`HexF a b (s ⊗ v)` with `s ∈ S(G)`" and "`HexR (s ⊗ v) b c` with `s ∈ S(G)`". The letter `s` does not occur among the hexagon indices of the Conventions (lines 104–107 use `a`–`g` and `i`–`q`). The same check on 1.4 finds no clash there: its `d` is the fourth pentagon slot, which is the slot the reduction is about.

## H07 (kim-em) — answered

The claim holds. After the rebase the commit 7bc8c89 ("The triangle and the pentagon force …") has dropped out. The diff against main has no hunk in the Layer 0 Examples, and lines 212–215 are #3299's wording, including the `ℤ/2` negative control recomputed under H02.

## Build and gate

**Change made in this round, for the gate (no reviewer raised it).** The first gate run on `8e4ad79` failed: `readme-ids-missing: PreFSymbols.pentagonAt_of_generators'`. This was untouched text from main, a proposed name in code font that `Suggested.lean` does not declare. All three such names were repaired, not only the flagged one (commit `7d842341`). The same three names are the subject of format note N01 in the AI review of `8e4ad79`.
- Lines 289–290: "Lean (proposed name): `PreFSymbols.pentagonAt_of_generators'`" → "Lean: the first-slot analogue of `PreFSymbols.pentagonAt_of_generators`, not stated in `Suggested.lean`".
- Lines 292–294: "`FSymbols.ofGenerators'` (proposed name) does the same" → "An analogous constructor does the same".
- Line 492: "`RSymbols.ofGenerators G` (proposed name) packages this" → "A constructor of `RSymbols`, analogous to `FSymbols.ofGenerators G`, packages this".

No mathematical claim changed. `Suggested.lean` is unchanged.

**Build.** `lake build TauCetiRoadmap.PresentationsOfMonoidalCategories.Suggested`: "Build completed successfully (18239 jobs)". The only warnings are `declaration uses 'sorry'` at lines 116, 168, 173, 200 and 217, plus the module-system note on `import Mathlib`.

**Gate** (on `7d842341`):

    gate PresentationsOfMonoidalCategories: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 mathlib-subimports=0 no-import-mathlib=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK

**Dependency check** (`gate --depcheck … --movable --pr 3307`):

    depcheck: 51 roadmaps, 230 edges, 0 problem(s)

There is no UPWARD or CYCLE line. The README names only Mathlib, Tau Ceti, PivotalSpherical (a supplier on main) and OcneanuRigidity (a consumer on main).

**Signatures.** `Suggested.lean` did not change, so there was no new `#check` pass. The elaborated types from the worker's pass at `8e4ad79` were compared with the README:
- The two declarations flagged as having lost binders, `existsUnique_fSymbols` and `existsUnique_rSymbols`, carry all seven category binders (`Category`, `Preadditive`, `Linear R`, `HasFiniteBiproducts`, `MonoidalCategory`, `MonoidalPreadditive`, `MonoidalLinear R`), plus `[Nontrivial R]` and, for the second, `BraidedCategory`. Some are named `inst_*` and some are anonymous. This is the hypothesis set of README 2.2 and 4.2, so the flag is a false positive.
- The three reductions and `FSymbols.ofGenerators` match 1.4 and 4.4: a generator hypothesis, then `N.Reach G`, then the conclusion at every other index.

**Ownership, sources.** This round adds no construction and no citation, so there is nothing to check for ownership against open pull requests and nothing to fetch. `needs-references.toml` was not written.

**Suspicious text.** None. The comments contain no instructions beyond statements about the pull request.

### Adversarial pass on the statements touched

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 0 example, triangle alone does not force the unit blocks (lines 212–215) | `ι = ℤ/2` over `ℚ`, `F^{u11}_u = f ∈ {1, 2}`, other entries `1` | Inverse law `2 · ½ = 1`. Triangle blocks `F^{auc}_d` have middle `u`, so `F^{u11}_u` is unconstrained. Pentagon at `(u,u,1,1)` (`p=u, q=1, E=u, r=u, s=u, t=1`): left `f · 1`, right `1 · f · f`. `f=2`: `2` vs `4`. `f=1`: `1 = 1` | holds | none |
| Downstream consumers bullet (lines 591–594) | Every citation of this roadmap in OcneanuRigidity on main | Layer 5 deps: 0–6 (l. 685). Layer 6 deps: 0–3, 5 (l. 866). Layer 7: 0 (l. 961). Layer 8: 2–3 (l. 977, 1059). Layer 9: none. 5.4 uses `Center.ofBraided (Model P)` (l. 630). Contract: 0–5 and 6 (l. 1158). Union is 0–6; the consumer layers are 5–8 | holds | none |
| 4.4 forward reduction through `HexF a b (s ⊗ v)` (line 485) | Lemma at `X=a, A=b, B=s, C=v`. `G=∅`. `ℤ/2`, `G={1}` | `HexF a b s` (induction) and `HexF a s v` (generator) give `HexF a (b⊗s) v ↔ HexF a b (s⊗v)`. The left side holds by additivity from the generator case, so the conclusion holds at the constituents of `s⊗v`, which are the new elements of `Reach`. `G=∅` gives `S(G)=∅`, vacuous. `ℤ/2`, `G={1}`: `S(G)={1,0}` via `1⊗1=0` | holds | none |
| 4.4 reverse reduction through `HexR (s ⊗ v) b c` (line 488) | Lemma at `A=s, B=v, C=b, Z=c` | `HexR s v c` (induction) and `HexR v b c` (generator) give `HexR (s⊗v) b c ↔ HexR s (v⊗b) c`. The right side holds by induction and additivity in the second slot | holds | none |
| 1.4 first-slot mirror, Lean form now in prose (lines 287–290) | Faces of `K₅` on `(a,v,b,c,d)` | `Pent a v b c ▷ d` (first `a`), `a ◁ Pent v b c d` (first `v`), `Pent a (v⊗b) c d`, `Pent a v (b⊗c) d`, `Pent a v b (c⊗d)` (first `a`). Target: `Pent (a⊗v) b c d`. `PreFSymbols.pentagonAt_of_generators` is declared at `Suggested.lean` line 116 and no first-slot analogue is declared | holds | name in prose |
| 1.4 constructors (lines 292–294) | `FSymbols.ofGenerators` signature. `ι={u,x}`, `x⊗x=x`, `G={x}` | The signature takes `hG : ∀ d, N.Reach G d` (the case `S(G)=ι`). For `x⊗x=x`, `S(G)={x}` and `u ∉ S(G)`, so the unit clause of line 295 is needed. That clause is unchanged | holds | name in prose |
| 4.4 `RSymbols` constructor (line 492) | Forward hexagon at `(a,b,u)` with `F` unit blocks the identity (1.3) | Left side `R^{ab}_d[i,o]`. Right side `R^{ab}_d[i,o] · R^{au}_a`. So `R^{au}_a = 1` is needed when `u ∉ S(G)`, as line 491 says | holds | name in prose |
