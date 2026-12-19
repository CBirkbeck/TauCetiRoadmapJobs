# FIX-RT-ArakelovDegreesOnArithmeticGaussianGeometries~1

Two red-team reviews: RT-ArakelovDegreesOnArithmeticGaussianGeometries~1a (C01–C05, N01) and RT-ArakelovDegreesOnArithmeticGaussianGeometries~1b (C01–C04, N01, N02). Both accept the package, and neither raises a finding (F or R). The two reviews overlap twice: on the Lean form of 7.3 (1a/C03 = 1b/C01) and on the manifest's generality note (1a/C04 = 1b/C02). Each overlap is settled once below.

Every item is applied, one of them differently (1a/C05). None is disputed. Four files changed:

- `packages/ArakelovDegreesOnArithmeticGaussianGeometries/README.md`;
- `packages/ArakelovDegreesOnArithmeticGaussianGeometries/Suggested.lean`;
- `packages/ArakelovDegreesOnArithmeticGaussianGeometries/sources.toml` (the `version_note` only);
- this report.

`metadata.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged. No section id, heading or layer changed.

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~1a/C01 (small correction) — applied

Old → new: under `### From TauCetiRoadmap.ArithmeticGaussianGeometriesPartII`, "Sections this roadmap adds for it: 1.1–1.3" → "… this roadmap's 1.1–1.3". Under ContinuousRankLatticesAndFiltrations, "4.1" → "this roadmap's 4.1". Under EntropyProfilesAndGaussianModels, "3.3" → "this roadmap's 3.3".

The claim is correct. Each of those suppliers has its own section with that number: AGG2 §1.1 is base changes, CRL §4.1 is bivariate survival functions, and EPGM §3.3 is change of support.

Pattern: these are the only three "Sections this roadmap adds for it" bullets.

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~1a/C02 (small correction) — applied

Old → new: the definition `Alphabet.binary` (EntropyProfilesAndGaussianModels 1.1) is deleted from `Suggested.lean`. The file now has 73 declarations (74 before).

Before deleting it, I checked that nothing else names it:

- no declaration of the file mentions `binary`;
- 7.2 is stated on `Alphabet.mixed`, whose body does not use it;
- the README never named it.

The module docstring's sentence "only those that the statements below use are restated" is true again.

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~1a/C03, RT-ArakelovDegreesOnArithmeticGaussianGeometries~1b/C01 (small correction) — applied

Old → new: `Alphabet.IsArithmeticGaussianGeometry.convex_setOf_isArakelovDegree` lost `h` and the binders that only `h` used: `D`, `o`, `L`, `shift`, `C`, `scale`, `act` and the residue data. It lost the `Nonempty` conjunct too. It now states `Convex ℝ {deg | …} ∧ IsClosed {deg | …}` on any data of the shape of 2.1. Of those data, `A`, `relM`, `e`, `F`, `φ`, `rel` and `r` are explicit binders.

README changes, to match:

- 7.3 gains the sentence "Convexity and closedness hold for the clauses (D1)–(D8) on any data of the shape of 2.1, whether or not they form an arithmetic Gaussian geometry; nonemptiness is 7.1".
- The 7.3 route no longer repeats that sentence.
- The 7.3 Lean line now says what the declaration states.
- The "Formal statements" bullet of the Conventions now exempts 7.3 from the assumption that the data form an arithmetic Gaussian geometry.

The module docstring and the theorem's docstring say the same.

The claim is correct. The old first conjunct was word for word the conclusion of 7.1, and the docstring itself said that the other two conjuncts do not use `h`. Of the two repairs offered, I chose restating over deleting. It keeps the README's list of headline theorems unchanged, and it is the form both reviews name first.

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~1a/C04, RT-ArakelovDegreesOnArithmeticGaussianGeometries~1b/C02 (small correction) — applied

Old → new, in `sources.toml`: the note said "the statements for every saturated realisation, every integer column, every generated family over Q and every abelian group … are the roadmap's own". It now says "…, except in the separation theorems of Layer 5; the statements for every saturated realisation, every integer column and every generated family over Q …".

Old → new, in the README's Sources bullet: "It works on the mixed alphabet and for the realisations of an arithmetic Gaussian geometry" gains ", except for the two separation theorems of Layer 5, which it states in the generality given here".

Evidence, both claims correct:

- AAC26 LSD/AddSubmonoidMaximal.lean opens with `V` an arbitrary additive commutative group (AAC26, that file, line 13). Its last theorem is 5.1 at that generality (lines 87–88).
- LSD/GramEqDet.lean states 5.2 for an arbitrary group in which every finite subset generates a finite subgroup, acting on arbitrary types (lines 157–163).

The README's own source lines at 5.1 and 5.2 were already accurate.

The note is now 993 characters long, under the manifest's limit of 1000. That is why the exception is worded so briefly there; the README carries the full sentence.

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~1a/C05 (small correction) — applied differently

Old → new: the two derivations stay in the Conventions, but each now carries a label.

- "*Step subspaces at zero.*" opens the derivation that W = (F zero)_0 and 0 = (F zero)_1 are step subspaces.
- "*Stability under 𝒢.*" opens the derivation that φ_g maps the step family onto itself.

Seven *Needs:* lines now cite the Conventions by these labels: 2.1 (twice), 2.2, 3.4, 4.1, 4.2, 6.1 (twice) and 6.3. The Scope paragraph says the stability statement stands in the Conventions under its label.

Why not a numbered section, as the review suggests:

- The suggested place is the head of Layer 2. A section there would take the number 2.1, and every later section of Layer 2 would need a new id. 2.1–2.3 are cited throughout this README and by the design of ArakelovDegreesOnArithmeticGaussianGeometriesPartII.
- No earlier layer has this subject.
- The repair rules forbid moving correct text into a new section.

The review agrees that the mathematics is correct. The labels give the two results the exact citation the review asks for.

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~1a/N01 (format note) — applied

Old → new: `## Downstream consumers` now opens with "The roadmaps named here are planned roadmaps of this family, under the names they are planned with."

The note is correct. Only ArakelovDegreesOnArithmeticGaussianGeometriesPartII has a folder on the board, at the design stage. The other five names are on neither main, an open pull request nor the board. The sentence is timeless: it does not say they are absent.

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~1b/C03 (small correction) — applied

Old → new: the *Needs:* line of 1.3 and its sentence in the Layer 1 Dependencies now begin with "ArithmeticGaussianGeometriesPartII §1.1 (M read over A) and ArithmeticGaussianGeometriesPartII Layer 3 (the image defect)".

Pattern: 1.2 also uses M read over A (the Layer 1 preamble). Its *Needs:* line and its Dependencies sentence gain ArithmeticGaussianGeometriesPartII §1.1. 1.2 already cited §§3.1 and 3.2 of that roadmap's Layer 3.

AGG2 at its open head confirms what is cited:

- §1.1 is "Base changes". Its Layer 3 preamble cites 1.1(a) for "read over A".
- Layer 3 defines ldef_r(t, S) = rel_T(r(tS), t·r(S)) under mass 1, which 1.3 assumes.

No supplier edge changes; the dependency check below gives the same counts.

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~1b/C04 (small correction) — applied

Old → new, in 7.2: "A binary seed model is a seed model on the binary alphabet (EntropyProfilesAndGaussianModelsPartII §3.1)" → "A binary seed model, in the wording of ArithmeticGaussianGeometriesPartII §6.2(c), is a seed model on the binary alphabet, which EntropyProfilesAndGaussianModelsPartII §3.1 calls a binary model". The next sentence's "The two definitions" now names them: GaussianModelsFromPlanarPricesPartII §11.2 and EntropyProfilesAndGaussianModelsPartII §3.1.

At the open heads:

- EPGM2 §3.1 says "A binary model is a seed model on the binary alphabet".
- AGG2 §6.2(c) says "a binary seed model".

Pattern: the contract line "3.1: seed models and binary seed models" under EntropyProfilesAndGaussianModelsPartII now reads "3.1: seed models, and binary models, the seed models on the binary alphabet". The other uses of "binary seed model" refer to AGG2 §6.2, which uses that term, so they stay.

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~1b/N01 (format note) — applied

Old → new: in the module docstring of `Suggested.lean`, the 4.3 bullet gains "this is what makes clause (D1) of an Arakelov degree hold, a clause that README 2.1 keeps so that its Layer 2 does not depend on its Layers 3 and 4".

## RT-ArakelovDegreesOnArithmeticGaussianGeometries~1b/N02 (format note) — applied

Old → new: in "Stated elsewhere and used here", every supplier section now carries its sign, for example "(3.3(a))" → "(§3.3(a))", "(9.1–9.4)" → "(§§9.1–9.4)" and "(11.2, 11.3)" → "(§§11.2, 11.3)". This covers all seven bullets.

The content repository's reader reads no citation from these bullets, either before or after the change (reader check below). So the signs add no edge.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.3, convexity and closedness on any data (README and Lean) | data with gdef(t, S) = ∞ at some step-generated S | (D1) fails for every deg, so the set is ∅, which is convex and closed | holds | none |
| same | two degrees deg₁, deg₂ and their midpoint | (D2): (d₁ + d₂)/2 ≤ 0. (D6): ≥ −h(rank U). (D7), with c = gdef − rank·log max − cost a fixed real (`toReal` of a finite value by (D1)): d(gS) − d(S) ≥ c on both, so on the average. (D3)–(D5) equalities kept | holds | none |
| same | pointwise limit of deg_n = −1/n at a fixed S | the limit 0 satisfies (D2) deg ≤ 0. The strict variant deg < 0 would contain every −1/n but not their limit, so it is not closed: non-strictness is what the statement tests | holds | none |
| same, junk value | `toReal ⊤ = 0` inside (D7) and (D8) on data where (D1) fails | irrelevant: (D1) already empties the set; where (D1) holds, every defect is finite | holds | none |
| 7.3 on 𝔄 | 𝔄 any arithmetic Gaussian geometry | nonempty by 7.1. 0 is not in the set: (D8) at (5, 1)·W reads 0 ≥ log(5/4). deg(L₅) ≤ log(4/5) by 2.3 | holds; the Checks of 7.3 are unchanged | none |
| 1.3 *Needs:* (AGG2 §1.1, Layer 3) | κ empty; ι = {1, 2}, u = (q), S = W ⊕ 0 under a v-scalar condition | both sides of (a) are 0; both are v(q), from rel(o², o ⊕ q·o) and rel(o, q·o). The image defect is AGG2 Layer 3's formula at mass 1 | the citation states what is used | none |
| 1.2 *Needs:* (AGG2 §1.1) | F = (ℓ) with left inverse over ℚ only | ldef_r(ℓ, S) = rank S ≠ 0 = ldef_r(1, S), with matrices over A acting through A → K as AGG2 1.1(a) says | the citation states what is used | none |
| 7.2, binary seed model | the clauses of EPGM2 §3.1 against those of GMFPP2 §11.2 | the same data (mass-one system over ℚ, F, Δ) and the same clauses (move), (normal), (add), (prod) and (prime defect), each for nonnegative filtrations | holds; only the attribution of the term changed | none |
| Sources bullet, Layer 5 | AAC26 AddSubmonoidMaximal.lean line 13; GramEqDet.lean lines 157–163 | `V` an arbitrary `AddCommGroup`; `G` an arbitrary `Group` with `∀ s : Finset G, Finite (Subgroup.closure s)`, acting on arbitrary `A`, `B` | the exception is true | none |
| Conventions, two labels | the derivations under each label | unchanged text: F(zero) = const_0 gives W = (F zero)_0 (rank 1) and 0 = (F zero)_1 (rank 0); φ_g is rank-preserving (CRL §§9.3, 12.1) and, by (equivariance), maps (F x)_a to (F(g·x))_a | holds | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ArithmeticGaussianGeometriesPartII §1.1 | open head | yes | (a): a system over an A-algebra read over A |
| 1.3 | ArithmeticGaussianGeometriesPartII §1.1 | open head | yes | (a), as for 1.2 |
| 1.3 | ArithmeticGaussianGeometriesPartII Layer 3 | open head | yes | ldef_r(t, S) = rel_T(r(tS), t·r(S)) at mass 1 |
| 7.2 | ArithmeticGaussianGeometriesPartII §6.2 | open head | yes | (c): from a binary seed model, on the mixed alphabet |
| 7.2 | EntropyProfilesAndGaussianModelsPartII §3.1 | open head | yes | "A binary model is a seed model on the binary alphabet" |
| 7.2 | GaussianModelsFromPlanarPricesPartII §11.2 | open head | yes | binary models (already cited in 7.2) |
| Scope, "Stated elsewhere" | the seven suppliers, with signs added | open heads, main, board design text | yes | the same ids as before. All resolve in the reader tree, and the reader reads none of these bullets |

## Checks

**Elaboration.** I ran `lake env lean` on `packages/ArakelovDegreesOnArithmeticGaussianGeometries/Suggested.lean` from the content checkout. Exit 0, no errors, eight warnings, all `declaration uses sorry`:

```
Suggested.lean:912:8: warning: declaration uses `sorry`
Suggested.lean:1004:8: warning: declaration uses `sorry`
Suggested.lean:1051:8: warning: declaration uses `sorry`
Suggested.lean:1089:8: warning: declaration uses `sorry`
Suggested.lean:1101:8: warning: declaration uses `sorry`
Suggested.lean:1117:8: warning: declaration uses `sorry`
Suggested.lean:1151:8: warning: declaration uses `sorry`
Suggested.lean:1194:8: warning: declaration uses `sorry`
```

No `TauCeti.*` object file was missing, so nothing was built.

**Signature pass.** I added `#check @name` for all 11 of the roadmap's own declarations to a scratch copy of the file and elaborated it once. There was no error.

- Ten of the elaborated types are the ones recorded before this round. Their text did not change.
- The type of `Alphabet.IsArithmeticGaussianGeometry.convex_setOf_isArakelovDegree` is now `∀ (A : Alphabet) {V} [AddCommGroup V] [Module ℚ V] {DM} (relM) {𝔏} [CompleteLattice 𝔏] (e) (F) (φ) {W} [∀ ℓ, AddCommGroup (W ℓ)] (rel) (r), Convex ℝ {deg | IsArakelovDegree A relM e F φ rel r deg} ∧ IsClosed {…}`.

That type matches the README's 7.3: the same data, no assumption that they form a geometry, and no lost binder.

**Dependency check**, on the README at HEAD and on the edited README:

```
depcheck: 47 roadmaps, 160 edges, 0 problem(s)
depcheck: 47 roadmaps, 160 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or moved line.

**Full gate on a scratch copy** of README.md, Suggested.lean and metadata.toml: every check is 0 except `git=1`. That failure comes from the scratch copy not being a git repository ("not a git repository").

**Reader check.** I ran the content repository's citation reader on a scratch tree: this README with its seven suppliers, taken from main, the open heads and the ArithmeticGaussianGeometries design text.

- Before and after, it reads 71 own references and no unresolved one.
- The edit adds only nine references, all to the supplier sections named above: ArithmeticGaussianGeometriesPartII §1.1 four times, ArithmeticGaussianGeometriesPartII Layer 3 twice, ArithmeticGaussianGeometriesPartII §6.2, EntropyProfilesAndGaussianModelsPartII §3.1 and GaussianModelsFromPlanarPricesPartII §11.2.
- No internal edge changed, and none of the new labels is read as an id.

**Manifest.** The worker's manifest-text check returns `[]`.

**Ownership against open work.** This round adds no construction, so no ownership check was needed. The new text cites only sections of suppliers the README already used.

## For the maintainer

- One Lean name changed its signature: `Alphabet.IsArithmeticGaussianGeometry.convex_setOf_isArakelovDegree` now takes the data explicitly and has no hypothesis `h`.
- `Alphabet.binary` is no longer restated here. No other roadmap cites this file's declarations.
- No section id, layer, heading or citation target changed. The citations of ArakelovDegreesOnArithmeticGaussianGeometriesPartII remain valid.
- The reviews' "For the human reviewers" sections (scope under decision 1, and the licence of the AAC26 expressions) changed nothing here.
- I found nothing suspicious in the review text.
