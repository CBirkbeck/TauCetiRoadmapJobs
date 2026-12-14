# FIX-PKG-CoarseGeometryOfGroupsDictionary~2

Repair of the review REV-PKG-CoarseGeometryOfGroupsDictionary (1 finding, 2 small corrections,
3 format notes). File changed: `packages/CoarseGeometryOfGroupsDictionary/README.md` only.
`Suggested.lean`, `sources.toml`, `metadata.toml`, `design/plan.json` and `additions.json`
(`{"additions": []}`) are unchanged; no supplier addition is needed.

## F01 (P2) — applied

5.3 "Parabolic and bounded parabolic points form `G`-invariant sets, and `G_{gp} = g G_p g⁻¹`" →
"For every action, `G_{gp} = g G_p g⁻¹`. If `G` acts by homeomorphisms, parabolic and bounded
parabolic points form `G`-invariant sets", with its route. The bounded-parabolic sentence assumes
homeomorphisms before using 2.1's converse. The witness is a new negative Check.

Evidence (the finding is right). Free group `G = F(a, t)` on `Y = G/⟨a⟩`, `p = ⟨a⟩`, `Y` the
one-point compactification of the discrete set `Y ∖ {p}` (compact metrisable). `⟨a⟩` is malnormal
(a centraliser of `a^k ≠ 1` in a free group is `⟨a⟩`, and `a^k`, `a^(−k)` are not conjugate), so
`⟨a⟩` acts freely on `Y ∖ {p}`, whose compact sets are finite: at most `|K|·|L|` elements move `K`
to meet `L`, and `p` is parabolic. `tp` is isolated, so `Y ∖ {tp}` is closed in `Y`, hence compact,
and the infinite `t⟨a⟩t⁻¹` maps it to itself: `tp` is not parabolic. With homeomorphisms,
`y ↦ gy` carries `G_p` acting on `Y ∖ {p}` to `G_{gp} = gG_pg⁻¹` acting on `Y ∖ {gp}`, so proper
discontinuity, infiniteness and the compact quotient transfer.

Pattern. Searched every invariance and conjugation claim of Layers 5–6. 5.1 (limit set invariant,
convergence actions) and 5.2 (conical points) already assume homeomorphisms in their opening
sentences, and conical invariance needs none. 5.4's "peripheral subgroups form a set closed under
conjugation" uses the repaired bullet, so its opening now reads "A convergence action (5.1) of `G` on
`Y` by homeomorphisms". 6.2's dynamical form inherits it through 5.4. 5.3's *Needs:* gains Mathlib
`ContinuousConstSMul`. The first API bullet of 5.3 and the Lean theorem
`IsParabolicPoint.not_isLoxodromic` are true on every topological space and stay as they are. No
Lean statement asserts invariance, so `Suggested.lean` is unchanged.

## C01 (small correction) — applied

5.1, after the Bow99 §1 citation, new sentences: Bow99 takes the triples unordered, as the
quotient by the symmetric group on three letters; the two conditions agree, because the quotient map
by a finite group of homeomorphisms commuting with the action is closed with finite fibres, so images
and preimages of compact sets are compact.

Evidence: Bow99 line 170–174 (quotient `Θ(M)` of the ordered distinct triples by the symmetric
group) and line 188–189 (proper discontinuity on triples asked on `Θ(M)`). Closedness: the preimage
of `π(C)` is the finite union of the translates `σC`. A closed map with finite fibres pulls compact
sets back to compact sets, which gives the direction from ordered to unordered. Continuity of `π`
gives the converse.

## C02 (small correction) — applied

1.5 "Cited, not proved here" gains: DK18's ends are those of the Cayley graph realised with unit
edges (Definitions 9.3, 9.6, 9.8), which neither library builds (4.1). The citation reaches `e_S(G)`
through the identification with Mathlib's graph ends for connected locally finite graphs, with the
reason in one clause (cofinal closed stars; open-edge components lie in no end).

Evidence: DK18 line 13559–13564 (ends of a locally compact, connected, locally path-connected
Hausdorff space), line 13638–13640 (Definition 9.6 through the Cayley graph) and line 13650–13669
(Definition 9.8). The clause was checked on the line, on the Cayley tree of `F₂` (the closed edges at
`B_n` leave `4·3^(n+1)` components on both sides) and on `ℤ²` with `F = {(0,0), (1,0)}`, where the
open edge from `(0,1)` to `(1,1)` is a component that lies in no end.

## N01 (format note) — applied

Reflowed the two over-long lines: 2.2 (DK18's Definition 5.68) and the 5.1 closed-limit-set bullet
("With at most two points …"), and the paragraphs other repairs touched (1.4, 5.1, 5.3, 5.4). No
added or changed line exceeds 100 characters. Five untouched lines of 101–104 characters stay.

## N02 (format note) — applied

1.5 now names the instance:
`SimpleGraph.instIsEmptyElemForallObjOppositeFinsetComponentComplFunctorEndOfFinite`, and notes
that both Mathlib facts are stated for vertex types in `Type`. The Mathlib contract lists that
instance under `Combinatorics/SimpleGraph/Ends/Properties.lean` and gives
`Combinatorics/SimpleGraph/Finite.lean` for `SimpleGraph.LocallyFinite`.

Evidence: `#check` at the pin gives
`∀ {V : Type} (G : SimpleGraph V) [Finite V], IsEmpty ↑G.end`, and
`SimpleGraph.nonempty_ends_of_infinite : ∀ {V : Type} …` (the file's `variable {V : Type}`).
`SimpleGraph.LocallyFinite` is the `abbrev` at `Combinatorics/SimpleGraph/Finite.lean` line 383.
The universe remark is new: these two facts are stated only for vertex types in `Type`.

## N03 (format note) — applied

1.4 "This fills the gap recorded in the documentation of Mathlib's word-metric file." →
"Mathlib's word-metric file does not relate the two at the pin."

Evidence: `Mathlib/Geometry/Group/WordMetric.lean` line 43, the module documentation's TODO on
relating the word metric to Cayley-graph distance; no pinned Mathlib or Tau Ceti file outside
`SimpleGraph/Cayley` mentions `mulCayley` with `wordLength`.

## Checks run

Elaboration: `lake env lean packages/CoarseGeometryOfGroupsDictionary/Suggested.lean` from the
content checkout, exit 0, output exactly ten warnings, all "declaration uses `sorry`", at lines 65,
72, 101, 124, 131, 137, 155, 192, 199, 224. No error. The file is unchanged in this round.

`#check @name` pass: a scratch copy of the file with `#check @…` for all 25 declarations (and for
the two Mathlib ends facts and `SimpleGraph.LocallyFinite` now named in the README), elaborated once.
Every elaborated type matches its README statement. `isGeometricAction_iff` keeps `ProperSpace X`,
`Nonempty X` and `IsIsometricSMul G X`. Both `HasConvergenceProperty` theorems keep `CompactSpace`,
`T2Space` and `ContinuousConstSMul`, and `isGromovHyperbolicWith_three_mul` keeps
`IsGeodesicSpace X` and `0 ≤ δ`. No binder was lost and nothing changed.

Dependency check (after the last edit):

    depcheck: 26 roadmaps, 109 edges, 0 problem(s)

No UPWARD or CYCLE line; the same count the review reports.

- Scratch gate (base = the README as reviewed, head = this repair):
  `set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0
  private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0
  readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0
  depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`.
- `roadmaps resolve` on the edited README: no cross-roadmap citation and no Lean name found
  nowhere (Mathlib names were not checked by the tool on this host; the new ones were checked by
  `#check` above).
- `sources.toml` unchanged: the new text cites only locators the manifest already records (DK18
  Definitions 9.3, 9.6, 9.8; Bow99 §1).

## Supplier citations of the changed sections

No changed section cites another roadmap: the edits in 1.4, 1.5, 2.2, 5.1, 5.3, 5.4 and the Mathlib
contract cite only DK18, Bow99, sections of this roadmap, and Mathlib declarations checked at the pin.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 (cited block) | this roadmap 4.1 | yes | yes: neither library builds the metric realisation of an infinite graph | internal |
| 5.3 (bounded parabolic) | this roadmap 2.1 | yes | yes: the converse for locally compact spaces and actions by homeomorphisms | internal |

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.3 invariance, by homeomorphisms | `ℤ` translating `OnePoint ℝ`; dilations `2ⁿ`; conjugation route | parabolic set `{∞}`, `n·∞ = ∞`; parabolic set `∅` (`G_0 = G_∞ = G` contain `x ↦ 2x`); `{k ∈ G_{gp} : kK ∩ L ≠ ∅} = g{h ∈ G_p : h g⁻¹K ∩ g⁻¹L ≠ ∅}g⁻¹` | holds | hypothesis added |
| 5.3 invariance, without it | `F(a, t)` on `G/⟨a⟩`, one-point compactification at `p = ⟨a⟩` | `p`: free action, `≤ |K|·|L|` elements; `tp`: `K = L = Y ∖ {tp}` compact, every element of `t⟨a⟩t⁻¹` counts | false | negative Check |
| 5.3 `G_{gp} = gG_pg⁻¹` | any action; the maps `x ↦ ±x + b` on `OnePoint ℝ`, `g = (x ↦ x + 1)` | `h·gp = gp ⟺ g⁻¹hg ∈ G_p`; `G_0 = {id, x ↦ −x}`, `G_1 = {id, x ↦ 2 − x} = gG_0g⁻¹` | holds with no hypothesis | wording |
| 5.3 bounded parabolic = cocompact | `ℤ` on `OnePoint ℝ` at `∞`; `ℤ` on `OnePoint (ℝ²)` at `∞` | `ℝ/ℤ` compact, `K = [0, 1]`; `(ℝ/ℤ) × ℝ` not compact, no compact `K` | consistent both ways | hypothesis added |
| 5.3 local compactness | `Y` compact metrisable, `p ∈ Y` | `Y ∖ {p}` open in compact Hausdorff `Y`, so locally compact; `G_p` restricts to homeomorphisms of it | holds | none |
| 5.1 ordered vs unordered triples | `|Y| ≤ 2`; `ℤ` translating `OnePoint ℝ`; trivial `ℤ` on three points | no triples, both vacuous; both PD; `K = L = {(x,y,z)}`, all `n` count on both sides | agree | clause added |
| 5.1 quotient by `S₃` | closedness; properness | preimage of `π(C)` is `⋃_σ σC` (6 closed sets); finite fibres, closed map ⇒ compact preimages | holds without Hausdorff | none |
| 1.5 graph vs realised ends | `ℤ` with `{1}`; `F₂` tree, `F = B_n`; `ℤ²`, `F = {(0,0),(1,0)}` | 2 = 2; `4·3^(n+1)` components on both sides; one open-edge component `(0,1)–(1,1)`, in no end | agree | clause added |
| 1.5 `e_S(G) = 0 ⟺ G` finite | trivial group; `ℤ` | instance gives `IsEmpty`, `ENat.card = 0`; `nonempty_ends_of_infinite` (needs `V : Type`) gives `≥ 1` | holds for `G : Type` | universe remark |
| 5.4 by homeomorphisms | free group on `∂F₂`; `ℤ` translating `OnePoint ℝ`; trivial on two points | left multiplication induces homeomorphisms (4.3); translations are homeomorphisms; identity | Checks unaffected | clause added |
| 1.4 Mathlib remark | WordMetric.lean | TODO at line 43 | true at the pin | wording |

## For the maintainer

- No Lean name changed and `Suggested.lean` is unchanged. No section id changed. No other roadmap
  cites this package.
- Ownership against open work: this round adds no construction, only hypotheses, a Check and
  clauses about sources. The ownership stated in the reviewed package stands.
- The review's "For the human reviewers" items (scope of a dictionary, the shared base name
  `IsGromovHyperbolicWith` with a library outside the pins, the authors' numbering of DK18 and
  Bowditch) were left untouched, as the brief requires.
- The universe remark in 1.5 is new information. Mathlib's facts on ends are stated for vertex types
  in `Type`, so the API item of 1.5 uses them directly only for `G : Type`.
