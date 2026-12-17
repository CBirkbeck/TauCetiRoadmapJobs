# FIX-RT-EntropyProfilesAndGaussianModels~1

Repair of red-team round 1 (passes a and b) on `packages/EntropyProfilesAndGaussianModels`.

- Pass a (accepted) raised no finding, five small corrections and one format note.
- Pass b (needs_changes) raised one finding (F01, P2), five small corrections, three format notes and one question for the author. The question is not a finding and is answered under "For the maintainer".

Every item is settled below. Items that overlap share one section.

Files changed:
- `README.md`
- `Suggested.lean`
- `sources.toml`
- `additions/entropy-coarsening-equality.lean`
- `additions/entropy-coarsening-equality.md`

Unchanged:
- `metadata.toml`
- `additions.json` (two records, as before)
- the `gaps` list of `design/plan.json`

## RT-EntropyProfilesAndGaussianModels~1b/F01 (P2) — applied differently

The finding holds. The density step of 7.3(a) cited "4.2–4.3 there" for a passage to the limit that neither section states. The suggested repair would also need weak convergence of ν_(y_n, y′_n), which no cited section states either. So I replaced the density step with the countable-union argument that ContinuousRankLatticesAndFiltrations 7.1 itself uses. Its inputs are all cited sections.

Old → new (route of 7.3(a)): "For finite-step filtrations … General filtrations follow by density (6.4(a) there) …" → n_c = ⨆{y_b ⊓ z_(c₁) : b, c₁ ∈ ℚ, b + c₁ > c}, so (y ∗ z)_c = ⨅_(c′<c) n_(c′) (7.1 there). The route then has three steps:
- *Finite joins*: inclusion–exclusion through 7.2 and independence.
- *Countable joins*: 1.3(b), (d) there, with continuity from below.
- *Regularisation*: codirected meets (1.3(b) there), continuity from above and quadrant uniqueness (4.1 there).

Pattern: every place that depended on the old step changed with it.
- 7.3 Needs: "…, 5.1, 6.4, 7.1, 7.2" → "…, 5.1, 7.1, 7.2".
- Layer 7 Dependencies: "Layers 4–7 of ContinuousRankLatticesAndFiltrations" → "ContinuousRankLatticesAndFiltrations 1.3, 4.1–4.3, 5.1, 7.1 and 7.2".
- Contract line "6.4: density …; used in 7.3" is deleted.
- Conventions, Routes: "in its passage from finite-step filtrations to all filtrations" → "in its inclusion–exclusion over finite unions of quadrants".

The Check of 7.3 (z = z′ = const_c) is unaffected.

## RT-EntropyProfilesAndGaussianModels~1a/C01, RT-EntropyProfilesAndGaussianModels~1b/C01 (small correction) — applied

Old → new (`additions/entropy-coarsening-equality.lean`): `import Mathlib` plus `import TauCeti.InformationTheory.LabelEntropy`, with the statement on `TauCeti.labelEntropy` → `import Mathlib` only, with the statement on the unqualified `labelEntropy` inside the supplier's namespace. This is pass b's form.

I chose the unqualified name over pass a's fully qualified one because of the open revision of EntropyAndSourceCoding (#6731):
- That revision replaces the supplier's own copy with `open TauCeti (labelEntropy condLabelEntropy)`.
- A qualified `TauCetiRoadmap.EntropyAndSourceCoding.labelEntropy` would then name nothing.
- The unqualified name resolves in both states, which I checked by elaboration (see "Checks run").

README, Tau Ceti contract:
- Old: "used in Layer 3, and in EntropyAndSourceCoding §1.4, whose statement is on this carrier."
- New: "used in Layer 3. EntropyAndSourceCoding §1.4 is stated on that roadmap's finite-label entropy, whose body is that of `TauCeti.labelEntropy`, so 3.2 applies it to `TauCeti.labelEntropy`."

## RT-EntropyProfilesAndGaussianModels~1b/C02 (small correction) — applied

The addition's description of 1.1 is corrected.
- `additions/entropy-coarsening-equality.md`, statement, old: "Relabelling by an injective map (1.1) is the case where `g` is injective on all of `A`."
- New: "Relabelling (1.1) is the case where `g` is injective on the values of `X`; here injectivity is needed only on the values of positive probability."
- Needs, old: "relabelling by an injective map".
- Needs, new: "relabelling by a map injective on the values of the label".

The README needed no change. Its EntropyAndSourceCoding contract (pass b cites line 1347) already reads "with equality iff g is injective on the values that X takes with positive probability; it rests on the relabelling lemma …", with no "injective on all of A". The phrase is also absent from the rest of the README, both at HEAD and now.

## RT-EntropyProfilesAndGaussianModels~1a/C02 (small correction) — applied

Each statement wider than its source now says so at its source line. I checked every wider form against the source files.
- 4.4 and 4.5: the lifts need `0 ≤ ϱ` in AAC26 line 78, line 131 (PP/BlockCopies.lean) and PP/PartitionPathNorm.lean lines 32–41.
- 5.3: also covered by PP/PartitionPathNorm.lean lines 32–41.
- 5.6: PP/AntitoneCastSucc.lean is on the binary alphabet with `0 ≤ ξ i` (lines 82–90).
- 4.6, 4.7 and 5.5: the copies are on the mixed alphabet (PP/BlockCopies.lean lines 254–300).
- Layers 9 and 10: the SRI files and GM/BinaryGaussianModel.lean assume `[Field K]`.
- 8.7: SRI/CoordLeWithZero.lean line 170 assumes the Gaussian functional axioms and further hypotheses.

The clauses added to the source lines:
- 4.4: "the source proves the clause on lifts for ϱ ≥ 0, and its form for every real ϱ is this roadmap's".
- 4.5: the same, for "the sum law of lifts".
- 4.6: "on the mixed alphabet; the form on every coordinate alphabet is this roadmap's".
- 4.7: the copies along every size-preserving injection are this roadmap's.
- 5.3(c), (d): nonnegative shifts.
- 5.5: the mixed alphabet, with ‖C_ι x‖ = ‖x‖ general here.
- 5.6: "on the binary alphabet for filtrations that are ⊥ at times t ≤ 0, with all ξ_i ≥ 0; the form on every coordinate alphabet with negative times is this roadmap's".
- 8.7: "under the Gaussian functional axioms and further hypotheses on f; … under CA(Q, f) and f ≤ J alone is this roadmap's".
- Openings of Layers 9 and 10: "The source's files … work over a field; the statements over a commutative ring are this roadmap's."

Pattern: the Generality bullet said "Layers 7 and 9 hold over every commutative ring", although Layer 10 is also stated over a commutative ring (its opening, and `[CommRing R]` in Lean). It now says "Layers 7, 9 and 10".

## RT-EntropyProfilesAndGaussianModels~1a/C03 (small correction) — applied

Old → new (source line of 9.3): "(AAC26, SRI/IntegralCongrAeOfForallEq.lean, SRI/GaussianRealSub.lean, SRI/CardIdentity.lean.)" → "(AAC26, SRI/IntegralCongrAeOfForallEq.lean, SRI/GaussianRealSub.lean.)".

SRI/CardIdentity.lean has one theorem, the equality case of 9.5, which 9.5 still cites. The identity-matrix and one-row formulas are in SRI/IntegralCongrAeOfForallEq.lean (AAC26 lines 67 and 90).

## RT-EntropyProfilesAndGaussianModels~1b/C03 (small correction) — applied

Old → new (source line of 7.2): "(AAC26, GM/Closed.lean.)" → "(AAC26, GM/Closed.lean for the first and fourth identities, GM/HSInf.lean for the second and third.)".

GM/HSInf.lean has the two identities at AAC26 lines 42 and 50, both over a commutative ring.

## RT-EntropyProfilesAndGaussianModels~1a/C04, RT-EntropyProfilesAndGaussianModels~1b/C05 (small correction) — applied

README, Conventions, Sources:
- Old: "None of its machine-made identifiers is used, no declaration or field name of the companion Lean file is one of its declaration or field names".
- New: the axiom labels add, …, pair "are its field names". "No declaration name of the companion Lean file is one of the source's." strict and val_bot come with the definitions restated from ContinuousRankLatticesAndFiltrations. "Several short definition bodies coincide with the source's where the mathematics leaves one way to write them."

`sources.toml` version note:
- Old: "no identifier or line of it is reused".
- New: the same three facts. The field is 872 characters.

Evidence for the new text:
- AAC26 RealValuedLattice.lean lines 20 and 34 have `strict` and `val_bot`.
- PP/PartitionPathsAndColumnAxioms.lean lines 156–200 have the axiom fields.
- The coinciding bodies are at lines 37–94 and 187–204 of that file.

## RT-EntropyProfilesAndGaussianModels~1a/C05 (small correction) — applied

I applied pass a's direct route, so Layer 6 now rests on the base roadmap alone.

Old → new (route of 6.2(b)), old: "Finally (a·z) ∗ (b·z) = (a + b)·z, by ContinuousRankLatticesAndFiltrationsPartII 4.2(d) with ⊞ = ∗ (7.2(b) there)." New:
- For a, b > 0, (a·z)_s ⊓ (b·z)_(c−s) = z_(max(s/a, (c−s)/b)).
- The maximum is at least c/(a + b), with equality at s = ac/(a + b).
- Left-continuity (3.1 there) gives the regularisation.
- A scalar 0 gives const_0, and const_0 ∗ w = w (7.2(a) there).

Pattern:
- 6.2 Needs: "ContinuousRankLatticesAndFiltrations 1.3, 3.3; ContinuousRankLatticesAndFiltrationsPartII 4.2, 7.2" → "ContinuousRankLatticesAndFiltrations 1.3, 3.1, 3.3, 7.1, 7.2". The Layer 6 Dependencies sentence changed the same way.
- The opening of Layer 6 and its Scope bullet add "rests on ContinuousRankLatticesAndFiltrations alone".
- The Part II contract line "4.2(d) …; used in 6.2" is deleted.
- The Part II 7.2 contract line now says "used in the Conventions and Layer 10".
- 9.5 used Part II 7.2 only through 6.2(b), so its Needs drops it.

## RT-EntropyProfilesAndGaussianModels~1b/C04 (small correction) — applied

The finding holds:
- `pair` uses the chain law at (x, x′), the existence of p, q, r by Cauchy–Schwarz (5.3(b)), 10.2, 9.3, and m(F x′) = 0 from the Gaussian marginals.
- `single` needs the closure conditions only for Q(D_ξ x).
- `apply_zeroPath` needs them only for Q(zero).

Lean, `Alphabet.IsGaussianOnChains.pair`:
- `(hQ : A.IsStablePathPredicate Q)` is removed.
- The docstring now says "under the hypotheses of `IsGaussianOnChains.apply_zeroPath` other than the closure conditions".

README 10.3 adds two sentences:
- "The third item, and every clause of the second except the dilation, follow from the chain law alone. The closure conditions enter only through Q(zero) and Q(D_ξ x)."
- The Lean line adds "`pair` does not assume the closure conditions."

## RT-EntropyProfilesAndGaussianModels~1a/N01 (format note) — applied differently

Pass a asked for a word explaining the order. I put the sections in README order instead, so no explanation is needed. The file still elaborates.
- The renaming predicate `IsRenamingOn` moves from "Layer 4" to a new section "Layer 2: The renaming group".
- Layers 6 and 7 now stand before Layer 8.
- `HasUnitColumns` moves to a new section "Conventions: index types and matrices" before Layer 1.
- `gaussianExcess` (8.4) and `Alphabet.IsStablePathPredicate` (8.5) are under Layer 8, in that order.
- The structure is now declared with the dotted name `Alphabet.IsStablePathPredicate` outside the `Alphabet` namespace. Its full name is unchanged.

A sorted-line diff against HEAD shows only these moves, two new section comments, the wrapped structure line and the `pair` change.

## RT-EntropyProfilesAndGaussianModels~1b/N01 (format note) — applied

Old → new (9.5 Needs): "ContinuousRankLatticesAndFiltrations 3.3, 3.4, 7.1, 7.2, 8.1, 10.3; ContinuousRankLatticesAndFiltrationsPartII 7.2" → "ContinuousRankLatticesAndFiltrations 3.3, 3.4, 7.1, 7.2, 8.1, 10.2, 10.3".

CRL 10.2 states rank(U^ι) = card(ι)·rank(U). Part II 7.2 is gone with C05 of pass a.

## RT-EntropyProfilesAndGaussianModels~1b/N02 (format note) — applied

Old → new (9.7 route): "(the three-slope inequality)" → "(the three-slope inequality, Mathlib `ConvexOn.slope_mono_adjacent`)".

The name is also added to the 9.7 Needs line and to the Mathlib contracts: "`Analysis/Convex/Slope.lean`: `ConvexOn.slope_mono_adjacent`, the three-slope inequality; used in 9.7".

At the pin, the theorem is at Mathlib/Analysis/Convex/Slope.lean line 31: (f y − f x)/(y − x) ≤ (f z − f y)/(z − y) for x < y < z in s.

## RT-EntropyProfilesAndGaussianModels~1b/N03 (format note) — applied

Old → new (4.4 Check): "N_I(Y) is not nonnegative when Y ⊓ π^I ≠ ⊥, as for Y = ⊤." → "… as for Y = ⊤ and I ≠ ∅. For I = ∅, π^∅ = ⊥, and N_∅(Y) = zero for every Y."

## Checks run

- **Elaboration.** I ran `lake env lean packages/EntropyProfilesAndGaussianModels/Suggested.lean` from the content checkout.
  - Result: exit 0, 0 errors, and 9 warnings "declaration uses `sorry`", one per theorem.
  - No line is over 100 characters. Nothing needed building.
- **`#check @` on every declaration.** A scratch copy with `#check @name` for all 51 named declarations elaborated with 0 errors. The 51 are 9 theorems and 42 definitions, structures and abbreviations; the one instance is anonymous.
  - I compared each elaborated type with its README statement.
  - One type changed: `Alphabet.IsGaussianOnChains.pair` no longer has the explicit hypothesis `A.IsStablePathPredicate Q`. Its conclusions are unchanged and match the README's 10.3 (pairs).
  - `Alphabet.IsStablePathPredicate` elaborates with the same full name and type, `(A : Alphabet) → ((ℝ → Setoid A.Space) → Prop) → Prop`.
  - Every other type is unchanged.
- **Supplier addition, in place.** I appended `additions/entropy-coarsening-equality.lean`, without its import, to scratch copies of the supplier's `Suggested.lean`. This is where the port puts it.
  - On EntropyAndSourceCoding on main: 0 errors. `labelEntropy` resolves to `TauCetiRoadmap.EntropyAndSourceCoding.labelEntropy`.
  - On the open revision (#6731, which opens `TauCeti (labelEntropy condLabelEntropy)`): 0 errors. It resolves to `TauCeti.labelEntropy`.
- **The worker's additions check.** `additions.package_problems` on the package, with `design/plan.json`, against the content checkout: 0 problems.
- **Dependency check**, as prescribed:

      depcheck: 39 roadmaps, 131 edges, 0 problem(s)

  There is no UPWARD or CYCLE line.
- **Full gate on a scratch copy** (README, Suggested.lean, metadata.toml):

      gate EntropyProfilesAndGaussianModels: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL

  `git=1` appears only because the scratch copy is not a git repository.
- **Contract lists against Needs lines.** I compared every supplier citation in a Needs line with the "used in" list of its contract. Three lists had been short since before this round, and now match:
  - CRL 4.1–4.3 adds 9.2 and Layer 10.
  - CRL 5.1, 5.2 adds 10.3.
  - CRL 10.1–10.3 adds Layer 10.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.2 (route and Needs changed) | ContinuousRankLatticesAndFiltrations 1.3, 3.1, 3.3, 7.1, 7.2 | yes (open head) | yes | 1.3(d) meet over directed joins; 3.1(2) x_a = ⨅_(b<a) x_b; 3.3(b) (t·x)_a = x_(a/t), 0·x = const_0; 7.1 the formula; 7.2(a) commutativity and x ∗ const_c = shift_c x |
| 7.3 (route and Needs changed) | ContinuousRankLatticesAndFiltrations 1.3, 4.1–4.3, 5.1, 7.1, 7.2 | yes (open head) | yes | 1.3(b) directed joins and codirected meets carry val to sup and inf; 4.1 quadrants determine finite measures; 7.1 the formula (its route uses the same n_c) |
| 9.5 (Needs changed) | ContinuousRankLatticesAndFiltrations 3.3, 3.4, 7.1, 7.2, 8.1, 10.2, 10.3 | yes (open head) | yes | 10.2 rank(U^ι) = card(ι)·rank(U) |
| 9.7 (route and Needs changed) | Mathlib `ConvexOn.slope_mono_adjacent` | yes (pin) | yes | Analysis/Convex/Slope.lean line 31 |
| 10.3 (two sentences added) | ContinuousRankLatticesAndFiltrationsPartII 4.1, 7.2; ContinuousRankLatticesAndFiltrations 4.3, 5.1, 10.2 | yes (open heads) | yes | Needs unchanged; the new sentences cite nothing new |
| 3.2, through the Tau Ceti contract (changed) | EntropyAndSourceCoding §1.4 | yes (addition in this package; `package_problems` 0) | yes | equality case on the supplier's `labelEntropy`, whose body is that of `TauCeti.labelEntropy` |

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 6.2(b) route: (a·z) ∗ (b·z) = (a + b)·z | chain [0, 1] with val the identity; z = 1 for t ≤ 0, ½ on (0, 1], 0 after; (a, b) = (1, 2) and (0, 2); c = −0.5, 0.5, 1.5, 2.9, 3.5 | (1, 2): 1, ½, ½, ½, 0, equal to 3·z; (0, 2): 1, ½, ½, 0, 0, equal to 2·z | holds | C05 of pass a |
| 7.3(a) new route | measure algebra, Y ~ Bern(½), Y′ = 0, Z ~ Bern(½), Z′ = 0, independent; z = z′ = const_c | quadrant (1, 0): P(Y + Z ≥ 1) = 3/4 on both sides; quadrant (2, 0): 1/4 on both; const_c gives the translate by (c, c) | holds | F01 |
| 7.3(b), unchanged, recomputed | the same pairs, and Z′ = 1 − Z | d² = 1.5 against ½ + ½ + 2·¼ = 1.5; d² = 1.5 against ½ + 1 + 0 = 1.5 | holds | none |
| 10.3 `pair` without closure | p = 1, q = 0.6, r = 0.8, ϑ = 0.5; Q = {x₀}, which fails Q(zero) | E max(pZ₁, qZ₁ + rZ₂ + ϑ) = 0.66117 = ϑ + G(0.89443, 0.5); ∫ st = 0.6; d² = 0.8 = 1 − 1.2 + 1; for Q = {x₀} the chain law at (x₀, x₀) gives all three clauses with d = 0 | holds without hQ | C04 of pass b |
| 10.3 `single` keeps hQ | Q = {x₀} with ‖x₀‖ > 0, F(D₂x₀) := const_0 | d(2·F x₀, const_0) = 2‖x₀‖ ≠ 0, so the dilation clause fails without Q(D₂x₀) | hQ needed there | none |
| 4.4 Check | I = ∅; binary alphabet, I = {0}, Y = ⊤ | N_∅(Y) at t ∈ (−1, 0] is Y ⊓ ⊥ = ⊥ = zero_t; N_{0}(⊤) at t = −½ is π^{0}, which relates 000… and 100…, so it is not ⊥ | holds | N03 of pass b |
| ESC §1.4 on the supplier's carrier | fair bit with g constant; X uniform on {0, 1} ⊂ {0, 1, 2} with 1, 2 merged; three values with two merged | 0 < 0.6931; 0.6931 = 0.6931; 0.6365 < 1.0986 | holds on both carriers | C01 |
| 9.7 three-slope | f = x² at 0 < 1 < 3 | slopes 1 ≤ 4 | holds | N02 of pass b |
| Generality, Layer 10 over a commutative ring | the inputs of 10.2–10.3 | 9.3, CRL 4.1–5.1 and 10.2 are over a commutative ring; the Lean statements take `[CommRing R]` | holds | C02 of pass a |

The other changes add source clauses, locators or Needs entries. None of them changes a statement.

## For the maintainer

- **Names.** No Lean name changed, and no README section id changed. `Alphabet.IsGaussianOnChains.pair` lost one explicit hypothesis. No roadmap uses it yet.
- **Edges.** Layer 6 and 9.5 no longer use ContinuousRankLatticesAndFiltrationsPartII. The Conventions and Layer 10 still use it, so both supplier edges remain, and the depcheck edge count is unchanged. ContinuousRankLatticesAndFiltrations 6.4 is no longer used.
- **Layer 6** rests on ContinuousRankLatticesAndFiltrations alone. If the maintainers move it into that roadmap's 7.2, it cites nothing later.
- **The supplier addition** elaborates in both merge orders against EntropyAndSourceCoding (main, and its open revision #6731), as recorded under "Checks run".
- **Pass b's question on the induction of 9.7** is not a finding. The README lists 9.7 among the three outlined routes in the Conventions and names the recovery by induction on the rows as the difficult step. The only account cited is AAC26, SRI/IntegralCongrAeOfForallEq.lean and SRI/AtTopGe.lean. I found no other written account, and the README claims none.
- **The scope and licence questions** of both passes are for the human reviewers. After C04 of pass a and C05 of pass b, the README and the manifest state the coinciding field names and short bodies that the licence question rests on.
- **Ownership against open pull requests** was checked through the heads listed for this job. The suppliers' heads are ContinuousRankLatticesAndFiltrations and its Part II; EntropyAndSourceCoding is read at #6731. No ownership changed.
