# PKG-RestrictionToSynchronizedIntervalsPartVII

Package of the accepted design of RestrictionToSynchronizedIntervalsPartVII. Files written: `packages/RestrictionToSynchronizedIntervalsPartVII/README.md`, `Suggested.lean`, `metadata.toml`, `additions.json`, and this report. `sources.toml` was updated. `design/plan.json` is unchanged: every `gaps` entry is realised as a section of this roadmap, and none turned out to be stated elsewhere.

The README is the accepted design README with the review's four non-blocking notes applied, the *Needs:* lines rewritten in the form the section check accepts for suppliers that are only accepted board designs, and five smaller wording corrections. All of these are listed below. No target, Check or worked example of the design was dropped. No statement changed, except the route of 0.27(e), which C01 corrected.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| The rebased trial: for rooted z and every span b, the rebased plates z_b satisfy the nine pages and totality, with \|cost′(s, p, m)\| ≤ a·B² | 1.5, 2.6–2.16 | not statable at the pins. It lacks length categories at a scale with zones, leakage and R_G-valued dimensions (HyperfiniteLengthCategoriesPartIII, with the scales of HyperfiniteLengthCategoriesPartII and the sectors of HyperfiniteLengthCategoriesPartVI); plates with their printing and pages (RestrictionSpacesOfStationsPartII); synchronised cuts, spans and rebased sheets (RestrictionSpacesOfStationsPartIII); and traces with descent and bindings (RestrictionToSynchronizedIntervalsPartV) |
| Ranks on three complementary intervals: spans b⁻, b⁺ with amounts adding to the unit, and the three spreads of ker f at most rank f | 3.18(c) | not statable: the same carriers, plus slot bindings and spreads |
| Prices: the mesh law, the gain law, the mesh sale of a minted span, and the upgrade | 4.21(e), 4.22(b), 4.23(g), 4.24(d) | not statable: also lacks quotes, carts, costs, gains, nets, mesh sales (RestrictionSpacesOfStationsPartIII), heights of a gauge (RestrictionSpacesOfStations) and the sequences Slack_i, Ej_j (HyperfiniteLengthCategoriesPartII) |
| The rolling family: every rooted z has a rolling family, which is sound and passes the sound scan | 5.25 | not statable: also lacks rolling families, soundness and grid actions (RestrictionSpacesOfStationsPartIII) and fluency |

`Suggested.lean` declares nothing. Its module docstring names these four headlines and what each lacks. The numeric clauses 2.16(c), 4.21(f)–(h) and 4.24(e) are about free real or natural variables, and their conclusions are algebra on their hypotheses. Under the brief's rule they are not headlines, so they stay README targets with their Checks. No weakened substitute and no data definition is stated.

## Corrections applied to the accepted design

- **C01 (route of 0.27(e)).** The winding-down step now has the right direction, as in the library's `winddown` (RB/Global.lean, OAI26lib lines 33–65 of the extraction):
  - First, wind₂(s, p, i·n) keeps knot₂(U, s, p) for i ≤ k. The leakage of its image does not increase with i and starts at 0.
  - Then q_i is the leakage out of knot₂(U, s, p) of the image of knot₂(U, s, p) under wind₂(s, p, i·n) composed with the air map of the i-th term. It satisfies q_i ≤ q_(i+1), q_k = 0 because wind₂(s, p, k·n) = 0, and so q_0 = 0.
  - q_0 is the leakage under fly₂(s, p, vertical(p, A)).
  - The citation is HyperfiniteLengthCategoriesPartII §4.13(e), which states both directions ("f(i) ≤ f(i + 1) … gives f(0) ≤ f(n), and f(i + 1) ≤ f(i) … gives f(n) ≤ f(0)", for moderate n).
  - `winddown` was added to the RB/Global.lean entry of the Locator.
- **C02 (Locator of 0.27).** Added RB/Worlds.lean (Plates.cleared, cleared_line, cleared_branch, cleared_worlds) and RB/Approx.lean (approximate_digit, Params.approximate, Sync.cleared). All six names were read in the cached extractions at commit 25d68c0: Worlds.lean lines 42–76, Approx.lean lines 18–60. The OAI26lib locator of `sources.toml` now lists Worlds and Approx among the Layer 0 files, and its version note says nineteen Layer 0 files.
- **N01.** "Notation of z" in the Conventions now introduces n ∈ ℕˢ, the positive natural parameter of the settings (RestrictionSpacesOfStations §1.7(c), whose route derives n > 0 from T⁴ ≺ n). It is used in wind₂(s, p, n) (0.27) and in κ/n (3.17).
- **N02.** The Dependencies of Layer 1 now say that the Check of 1.3 uses HotPage (2) (RestrictionSpacesOfStationsPartII §3.11). Clause (2) there is resY(s, s, p, m) = id, as the Check needs.
- **Route of 1.5(a).** The own ids come before the supplier list: "0.27(e) and (h) of this roadmap, and RestrictionToSynchronizedIntervalsPartV §§2.7(a)–(b), …". Before the change, the bare "0.27(e)" followed a §§ list of Part V and could be read as Part V's id.
- **Scope and ownership.** The design's bullet "RestrictionToSynchronizedIntervalsPartVIII: the soundness of the rolling …" named a consumer as an owner this roadmap leaves material to. It now reads "the part of this family named first under Downstream consumers above: …", so the Scope sentence makes no supplier edge to a consumer.
- **Downstream consumers.** "is to package … in its §5.19 … in its §3.10 …" became "packages … and takes …". Part VIII has only a triaged target, so its section ids are not cited.
- **Needs lines.** See the section check below.

## Supplier additions

The plan has four `gaps` entries, all with this roadmap as supplier. The rule of each entry is "written only if that part has not entered the merge order before this roadmap when the package is written". RestrictionToSynchronizedIntervalsPartII, PartIV and PartVI are not in the merge order (board `merge-order/ORDER.txt`: this roadmap is line 652, after PartIII at 650 and PartV at 651; Parts II, IV and VI appear nowhere). PartIV's design was just reviewed `needs_changes`. So all four sections are written here. Each keeps its sentence saying where it belongs.

| slug | section | belongs in |
| --- | --- | --- |
| rtsi4-peers-and-masks | 0.26 Graph masks and peers | RestrictionToSynchronizedIntervalsPartIV, Layer 3 |
| rtsi6-rows-flights-sky | 0.27 Rows, shadows, winding, flights and the sky | RestrictionToSynchronizedIntervalsPartVI, Layer 1 |
| rtsi6-lengths | 0.28 Saturation, spreads, joints, lens bindings, power costs and the wind gap | RestrictionToSynchronizedIntervalsPartVI, Layer 2 |
| rtsi2-fluency | 0.29 Rays, fluency and the sound scan | RestrictionToSynchronizedIntervalsPartII, Layer 4 |

`additions.json` has one record per entry, with `supplier` = RestrictionToSynchronizedIntervalsPartVII and no unit file. `additions.package_problems(pkg, name, plan, content/TauCetiRoadmap)` returns `[]`. No unit is added to any other roadmap. The README names no `gap:` token and no "must provide" line (full gate `gaps=0`).

## What the README could not support

Nothing. Every target, Check and worked example of the accepted design is in the README.

## Notions moved down from later roadmaps

None. Layer 0 states statements of Parts II, IV and VI, which are not in the merge order. Those statements are the plan's `gaps`, realised as above, not notions of a later roadmap.

## Duplication removals

None.
- `roadmaps grep -i --readme-only 'rolling famil|mesh sale|gain law|sound scan|fluency|rebased|sector quotient|wind gap|lens binding|glaze'` over main and the open heads finds only RestrictionSpacesOfStationsPartIII (#9112, the contracts this part proves), RestrictionSpacesOfStations (a library file name, Glaze/Guard.lean) and RestrictionSpacesOfStationsPartII (its consumer note naming this part).
- `'peer.*slot|graph mask|MM\(s|toll\(|row₂|liftBill|Sky\('` finds MM defined in RestrictionSpacesOfStationsPartII §3.13 (which 0.26 uses and does not restate), and IARP IV's pairzone bound on MM, a different statement. It also finds homonyms: toll(s, p) of RestrictionSpacesOfStationsPartIII §1.6, which is in the README's homonym table; tolls of sectors in ExtractionOfGaussianFlagsPartII; and a toll function in PressureLawsAndTaggedPackets.
- In the pinned libraries, Mathlib and Tau Ceti have module and abelian forms of the isomorphism theorems and rank–nullity, named in the README as comparisons only. Nothing states the length-category rules at a scale.

## Ownership and overlap

- `scratch/overlaps.md`: no other open PR changes this roadmap, no cited id is dropped, and no second copy exists. The closest open roadmaps are RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartVI, InterpolationAtRetainedPlacesPartIV and RestrictionSpacesOfStations. Their Scope sections were read in the design rounds and again for the objects above. The shared objects are the contracts of rebasing: RestrictionSpacesOfStationsPartIII owns the definitions, this roadmap owns the proofs, and nothing has two owners.
- Ownership against the open pull requests was checked with `roadmaps grep` on their heads, which include the 171 listed roadmaps.

## Adversarial pass

Statements changed in this package come first, then the headline and numeric statements, recomputed here.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.27(e) route, winding down | the old direction: q = (1, 1/2, 0), non-increasing and 0 at the end; the new one: q_i ≤ q_(i+1), q_k = 0, q ≥ 0 | old: q_0 = 1 ≠ 0, so nothing follows; new: 0 ≤ q_0 ≤ q_k = 0 | new route valid, as in `winddown` (Legal.descend for the preservation step, Legal.ascend for the climb) | C01 |
| 0.27(e) route, preservation step | r_i = leakage of wind₂(i·n)(V) out of V, with g(V) ≤ V for g = wind₂(s, p, n) | r_(i+1) = D(p_i(g V), V) ≤ D(p_i V, V) = r_i; r_0 = D(V, V) = 0 | r_i = 0 for i ≤ k | wording added |
| Conventions: n | RestrictionSpacesOfStations §1.7(c) | T⁴ ≺_v(sharp) n gives \|n\| > \|T\|⁴ ≥ 0, so n > 0 | κ/n is defined | N01 |
| Check of 1.3 (reflexive sight) | (s′, t′) = (s, t) | LensPage (11): focus∘lo = lo∘resY(s, s, p, canon) = lo by HotPage (2), resY(s, s, p, m) = id; lo is onto (LensPage (1)), so focus = id | Check true; HotPage (2) now listed | N02 |
| 2.16(c) | (a, μ, B, T) = (1, 1, 1, 0); (1, 1, 2, 0); (1, 1, 2, 4); (2, 1/2, 1, 2); (0, 1, 2, 0) | \|T − (3/2)Baμ\| against aB²: 1.5 > 1 (2μ = 2 > B: excluded); 3 ≤ 4; 1 ≤ 4; 0.5 ≤ 2; 0 ≤ 0 | holds exactly when 2μ ≤ B, as stated | none |
| 4.21(f) | N = 2, M = 5: (0.3, 0.45), (1.2, 1.49); N = 2, M = 4: (0, 2) | floors mod 5: 0, 0 and 2, 2, with \|x − y\| = 0.15 and 0.29 < 1/2; mod 4: 0 ≡ 4 while \|x − y\| = 2 | holds for M > N², fails at M = N² | none |
| 4.21(g) | N = 64, 63, 2 | 2·4097⁵ = 2 308 659 133 705 920 514 ≤ 64¹¹ = 73 786 976 294 838 206 464; N = 63: 1.97·10¹⁸ ≤ 6.21·10¹⁹; N = 2: 6250 > 2048 | holds from 64 on (not sharp); fails for small N | none |
| 4.21(h) | client t = 1, ν = 1/2, ℓ = log 2; t = 3, ν = 0.7, ℓ ∈ {10⁻⁶, 0.1, log 2} | 0.3466 ≤ 1.0597; 2.1·10⁻⁶ ≤ 60.94; 0.21 ≤ 12.58; 1.456 ≤ 4.451 | holds | none |
| 4.24(e) | N = 100, x = 1, u = 1.01, α + γ = 0.5, y = 1.51, v = 1.58, ε = 0.01; without the shift 8/N: x = y, u = x + 1/N, v = y − 1/N, ε = 1/N | 1.52 ≤ 1.58; u + ε = x + 2/N > x − 1/N = v | holds; the shift is needed | none |
| 3.18(c), amounts | ⊥ ≤ L ≤ U ≤ top | mass L + (mass U − mass L) + (unit − mass U) = unit; at L = U, a = 0 | telescopes | none |
| 2.8(a), mount rule | X = ℤ/p⁴, S = pX, T = X, B = 2 | lengths: dim Z − dim range g = 2 − 1 = 1, dim T − dim S = 4 − 3 = 1 | holds | none |
| 1.4, the factor 3/4 | canon, j = 0 | dim tray′ = (2B − B/2)·aμ = (3/2)Baμ = (3/4)·dim Y₂′, so cost′ = 0; with 1/2 the value is (B/2)·aμ | 3/4 normalises | none |
| 2.9(b), sign | e ≥ 0 a Seat, m = canon | cost′(twist(canon, e)) = −a·res(fare(p, e)·ν_s) ≤ 0; the opposite sign gives a range of dimension B·aμ + a·res(fare·ν) > dim Y′ | sign fixed | none |
| 0.28(a), saturation | (ℤ/4)², f the second projection, c = 2 = β | f(U) = 0, Im_2(Y) = 0 ≤ range f, V ⊓ range f = V ≠ 0 | c < β needed | none |
| 2.14(a) | k², L₀ = K₀ = k·e₁, f(e₂) = e₁, E = k·e₂ | down_r(E) ⊓ ker f′ = k²/k·e₁, against down_r(E ⊓ ker f) = 0; K₀ ⊓ f(E) = k·e₁ ⊄ f(L₀ ⊓ E) = 0 | hypothesis needed | none |
| 0.26(d), peers | bands (1, 2), (1 + ε, 2), thickness 1 | μ: log 2 against log 2 − log(1 + ε); ν: 1/2 against 1/(1 + ε) − 1/2; both gaps ≤ ε | peers | none |
| 0.29(a), fluency | two rays id_k, id_k; the two projections of k² | rank of x ↦ (x, x) is 1, the sum of ranks 2; rank of id_(k²) is 2 | a joint rank | none |

The rows of the design and review tables for statements this package did not touch were rechecked by reading the statements again. None of them changed.

## Suggested.lean and elaboration

- Header `module`, then `public import Mathlib.Order.ModularLattice`. One import line is needed for the full gate's import check, and the lattice of subobjects is modular, so this module is close to the subject. The file has a module docstring and an empty `namespace TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartVII`.
- `lake env lean <absolute path>/Suggested.lean`, run from the content checkout: exit 0, no messages, 0 `sorry` warnings (the file declares nothing).
- `#check @name` comparison: there is no declaration, so there was nothing to compare.

## Dependency check

```
depcheck: 169 roadmaps, 962 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The roadmap sits at line 652 of the merge order, after its last supplier, RestrictionToSynchronizedIntervalsPartV. `depgraph.supplier_edges` finds the same 11 supplier roadmaps as for the accepted design README: HyperfiniteLengthCategories and its Parts II, III and VI, VerticalFluxReduction, RestrictionSpacesOfStations and its Parts II and III, PressureLawsAndTaggedPacketsPartIII, RestrictionToSynchronizedIntervalsPartIII and RestrictionToSynchronizedIntervalsPartV. There is no edge to Part VIII or to any other consumer, and `sign_problems` returns `[]`.

## Section check

With the design's *Needs:* lines, the check gave 130 findings, all `UNRESOLVED … no roadmap has that name`. They cite the seven suppliers that are accepted board designs with no content pull request: HyperfiniteLengthCategories, its Parts II, III and VI, VerticalFluxReduction, RestrictionToSynchronizedIntervalsPartIII and RestrictionToSynchronizedIntervalsPartV. The README now uses the form of the sibling package RestrictionToSynchronizedIntervalsPartV:
- Each *Needs:* line keeps the own ids, RestrictionSpacesOfStations and its Parts II and III, PressureLawsAndTaggedPacketsPartIII and the Mathlib names with their ids, separated by `;`. It ends with "and the sections of <those of the seven it uses> that the Dependencies of this layer list for this section".
- Each layer's `### Dependencies` lists, section by section and signed, the sections of the seven that each section uses.
- A sentence in the Conventions ("The family's suppliers") says so.

The first attempt gave 76 findings, all on the Dependencies lines. The cause was the Dependencies sentence "the supplier sections that a *Needs:* line names". The content reader takes an italic `*Needs:*` written mid-sentence as a Needs line of the layer, and then reads the layer's Dependencies as its needs. I traced this through `gen_umbrella` (`own_text`, `layer_stated`) on a scratch clone. With "the needs line of a section" in plain words, the result is:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 0 finding(s) against b74fa8e1a0b9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Each section's supplier set is unchanged; only the place where the seven are signed moved, from the *Needs:* lines to the Dependencies. Once those seven roadmaps reach main or open content pull requests, their ids can go back onto the *Needs:* lines.

## Full gate

On a `git clone --shared` scratch clone of content at b74fa8e1a with the folder committed, `gate <clone> RestrictionToSynchronizedIntervalsPartVII --base b74fa8e1a… --supplier-gaps add` gave:

```
gate RestrictionToSynchronizedIntervalsPartVII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

That run was before the last two wording edits of 0.27 (the `winddown` name in the Locator and the final clause of the route). The rerun on the final README, `Suggested.lean` and `metadata.toml` gave the same line, every count 0 and `OK`. The content checkout was clean after every run (`git status --short`: 0 lines).

## Sources

- The keys are unchanged: OAI26TSF, OAI26BSD and OAI26lib. The OAI26lib locator and version note were updated for C02. `sources check`: 0 problem(s).
- No fetch was needed: RB/Global.lean, RB/Worlds.lean, RB/Approx.lean and RB/Sky.lean were already in the sources cache at commit 25d68c0.
- No `needs-references.toml` was written.
- The References hold only the source collection. The classical facts the routes use are cited to Mathlib by name or to the family's suppliers. No new classical citation was introduced, so no outside work was looked for.
- New with the collection (as the design report says): the rebased plates and their printing, the pages and totality on the interval, the general descent rules in the form of length categories, the grid actions and good cuts on the interval, fluency bounded by spreads, and the price estimates and the rolling family.

## Supplier citations checked

Every cited id of every supplier exists. A script checked each signed citation against the headings of the supplier text: the open heads #9131, #9230, #9112 and #8415, the accepted board designs of HyperfiniteLengthCategories I/II/III/VI, VerticalFluxReduction and RestrictionToSynchronizedIntervalsPartIII, and the package branch of RestrictionToSynchronizedIntervalsPartV. It found no missing id. The clauses the changed or key routes rest on were read:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.27 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | (e): both monotone directions for moderate n |
| 0.27 | RestrictionToSynchronizedIntervalsPartV §2.9 | yes | yes | (d): OK A with ht A moderate at d keeps knot₂, used for wind₂(s, p, n) |
| 0.27 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes | (c): approximation at the embeddings inducing \|·\|_v by an integer of K |
| 0.27 | RestrictionToSynchronizedIntervalsPartIII §1.2 | yes | yes | (d): rank sums of a pencil at inner points |
| 1.1 | HyperfiniteLengthCategoriesPartVI §4.14 | yes | yes | (a): dim obj(s) = dim hi − dim lo |
| Conventions | RestrictionSpacesOfStations §1.7 | yes | yes | (c): n ∈ ℕˢ with T⁴ ≺ n; route gives n > 0 |
| 1.3 (Check) | RestrictionSpacesOfStationsPartII §3.11 | yes | yes | clause (2): resY(s, s, p, m) = id |
| 3.18, 4.22 | RestrictionSpacesOfStationsPartIII §2.12 | yes | yes | (b) Rooted with its clauses, (d) spans, (e) rebased sheets, (f) Quota small |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.13 | yes | yes | (a) rolling family, (b) sound, (e) upgrade, (f) clauses (5)–(6) of the mesh law |
| 4.24 | RestrictionSpacesOfStationsPartIII §2.9 | yes | yes | (e): a family bought at a client with c.y wide is CheapB |
| 4.20, 4.23 | VerticalFluxReduction §2.3 | yes | yes | spellings with their closure rules |

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Statement: Scope (eight parts, three headlines, the rendering contract, the contracts of RSS III §§12–13, the layer list) | Summary, How to read the build, Scope and ownership | reworded; the rendering contract is named in Scope as not used here |
| Statement: Pages of the rebased trial | Layer 2 introduction, 2.6–2.15, Scope and ownership | reworded |
| Statement: No deep term occurs | Conventions, Standing hypotheses | reworded |
| Statement: Statuses and Classification | Conventions, Statuses and Classification | same; README ids |
| Statement: Owned elsewhere | Conventions, Scope and ownership, Exact supplier contracts | reworded, every citation carried by name and section. The citations of Parts II, IV and VI are carried as the own sections 0.26–0.29, each saying that it belongs in that part, because those parts are not in the merge order. The citations of Part V and of the HLC parts are on the Dependencies lines and named on the *Needs:* lines (section check) |
| Statement: Notation | Conventions, Notation of z and The span and the rebased plates | reworded; homonyms renamed; n added (N01) |
| §1 | 1.1 | same (Pairs for Wraps; Part VI §15 carried as 0.28(d)) |
| §2 | 1.2 | same (traces; proj for slice; RSS III §10 = RestrictionSpacesOfStationsPartIII §2.10) |
| §3 | 1.3 | same (Part VI §11(d) carried as 0.27(h)) |
| §4 | 1.4 | same (j for the Seat q) |
| §5 | 1.5 | same (table form; Part VI §§6, 11, 15(e) carried as 0.27(e), (h), 0.28(d)) |
| §6 | 2.6 | same |
| §7 | 2.7 | same |
| §8 | 2.8 | same |
| §9 | 2.9 | same |
| §10 | 2.10 | same (τ for d; the flight cited at RestrictionSpacesOfStationsPartIII §1.6(a)) |
| §11 | 2.11 | same |
| §12 | 2.12 | reworded (the air as a parameter ω with AirPage(ω), the Rooted air being the filed instance) |
| §13 | 2.13 | reworded, as §12 |
| §14 | 2.14 | same (E for D) |
| §15 | 2.15 | same |
| §16 | 2.16(a)–(b) | same; 2.16(c) beside it |
| §17 | 3.17 | same |
| §18 | 3.18 | same (b⁻, b⁺; Part VI §13(b) carried as 0.28(b); fluency in 0.29) |
| §19 | 4.19 | same (Part VI §17(b) carried as 0.28(f)) |
| §20 | 4.20(a)–(e) | same; 4.20(f) beside it |
| §21 | 4.21(a)–(e) | same; 4.21(f)–(h) beside it |
| §22 | 4.22 | same |
| §23 | 4.23 | same (Part VI §1 carried as 0.27(b)–(c)) |
| §24 | 4.24(a)–(d) | same (Part IV §§7–8 carried as 0.26); 4.24(e) beside it |
| §25 | 5.25 | same (Part II §12 carried as 0.29) |
| The manuscripts | What the manuscripts state, items 1–6 | moved; reworded, printed pages |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources | References, `sources.toml` | reworded; build/main.tex lines are not README locators |

No filed statement was changed in this package. The only route changed is that of 0.27(e) (C01), in Layer 0, which carries the filed citation of Part VI §6.

## Beyond the filed text

- Layer 0 (0.26–0.29) with its Checks: the filed citations of Parts II, IV and VI, stated here at those parts' generality. The form of 0.27 for every air with AirPage.
- The general clauses 2.16(c), 4.20(f), 4.21(f)–(h) and 4.24(e), each beside the filed clause that follows from it.
- The Conventions (numbering and supplier-id tables, notation including n, descent vocabulary, guards, bindings, homonyms, witnesses, junk values, statuses, Classification, formal statements), every Check, Examples and Dependencies, Downstream consumers, Scope and ownership, Exact supplier contracts.
- The citations of RestrictionToSynchronizedIntervalsPartIII §1.2(d) and PressureLawsAndTaggedPacketsPartIII §3.6(c) in the route of 0.27(g).

## Doubts about the filed text

None. The filed statuses (T1/T2, proved in the collection's Lean development) are borne out for the files I opened: Global, Worlds, Approx and Sky contain no `sorry`, `admit` or axiom. I did not follow the proofs that Worlds.lean imports (TreeZero, Count, Budget, Down/Pencil, and RankCircuits/Place/Weak through Approx). The status there rests on their statements, which were read.

## Suspicious text

None found in the filed text, the design, the review, the supplier texts or the library files read.
