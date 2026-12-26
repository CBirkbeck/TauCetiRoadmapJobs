# FIX-RT-InterpolationAtRetainedPlacesPartV~1: repair report

## RT-InterpolationAtRetainedPlacesPartV~1a/F01, RT-InterpolationAtRetainedPlacesPartV~1b/F01 (P2) — applied

Conventions, *Sources and status*: one sentence added after the definition of the phrase. Every theorem of 1.1–5.27 is proved in the collection's Lean development, at the locators of its section. The exceptions are 1.6(c), 4.20(f), 4.21(d)–(e), 5.23(c) and 5.27(d): they are not library declarations and are derived here. The section status lines are unchanged.

## RT-InterpolationAtRetainedPlacesPartV~1a/F02 (P2) — applied

2.11(b) now defines the line and the winding (cast by spools, via rewind). 2.11(c) defines music and halyard/braces seat by seat. 5.26(a) defines resonate(v), the inverse of the solo splice. 5.26(b) identifies wheel(high, solo) with the carousel of InterpolationAtRetainedPlacesPartIII §5.25(a). The Conventions name list gains *wheel*. *Needs* edges are listed under "For the maintainer".

## RT-InterpolationAtRetainedPlacesPartV~1b/F02 (P2) — applied

The Boundaries now cite ObstructionToMixingPartIII §6.21(e), SamplingFromExpandingNetsPartII §4.19(b), SimultaneousArithmeticRealizationPartV §5.24(c), SimultaneousArithmeticRealization §§4.16(b) and 4.17(c), ArithmeticTensorProductFormulaPartX §4.2 and SimultaneousNearMinimizers §4.21. The delivery is cited as clause (d) of GlobalAndLocalRegistersPartV's mill/delivery section. The consumer bullet names Production.lean. This also settles 1a/C02.

## Evidence

### F01 (both reviews)

- The filed "Statuses" paragraph gives the status to every theorem. InterpolationAtRetainedPlacesPartIII's design carries the same filed status in one Conventions sentence with a list of exceptions; this repair follows that form.
- The exception list was checked against the library at commit 25d68c0, using the copies in the sources cache.
  - 1.6(a) is Marina/Quayside.lean `quayside` under `[Laws z.theater.P]`, so 1.6(c), the form under Probing plus the flow laws, is this roadmap's.
  - 3.15(e) is Tide/Anchor.lean `SpanIso.inj`, `dim_image`, `mem` and `prod`. It is a library declaration, so it is not an exception.
  - 5.23(a) and (b) are Lighthouse/CastOff.lean `Run.fair` and `Run.launch`. 5.23(c) is not in the library.
  - 4.20(f) and 4.21(d)–(e) are general filter and measure lemmas. The library has only the special forms Radio/MarkerBuoy.lean `sonar_iff` and Lighthouse/ChannelBuoy.lean `deep_sonar`.
  - 5.27(d) is no declaration. Production.lean installs `prismAPI` and `Spectrum.wapi_of_prism` and then applies `perform`.
- The sources cache holds all 56 files of the folders Marina (12), Tide (12), Radio (15), Lighthouse (11) and Foyer (6), together with Rectangle/Probe/*, Perform.lean, Delivered.lean and Premiere.lean. None of them contains `sorry`, `axiom` or `admit` (searched for the words; the library was not built).

### 1a/F02

The words are the library's, so their meaning was read from it (OAI26lib, commit 25d68c0):
- *winding*: Tide/Bullhorn.lean `Production.Panel.wind`, the cast of `bull`. Its lemma `wind_spool` gives spool_a(wind(s)(i)) = record(s(a))(i), and `cast_code` gives cast∘code = id. The Panel's `tape` (Gallery/Panel.lean) is the isomorphism (spool_a)_a with inverse `rewind`. Together these give the description now in 2.11(b).
- *music*: Bullhorn.lean `music a = Pi.evalAddMonoidHom _ a`, evaluation at the path a. Its lemma `music_code` gives music_a(code u) = replay(spool_a∘u).
- *halyard and braces*: Tide/Rigging.lean. halyard sends x to encode(music_a(x)(j)(v)) on the seats T × Seat(shard); braces gives the tandem pair on the twin lanes L ⊔ L. A song is a map from the seats to O_K^L (InterpolationAtRetainedPlacesPartIII §4.16, library `Song := Seat r → Rod`).
- *resonate*: Foyer/Splice.lean. resonate is the transfer of `LinearMap.pi fun _ : Unit => LinearMap.id`, from the pair wire to the solo Sock. `resonate_trace` proves resonate∘splice(viola) = id. The other composite is the identity as well, since pocket(()) of (fun () => a) is a.
- *wheel*: Gallery/ColorGuard.lean. `Run.wheel` is the tuple of the spools at stepIn(seat i), i ∈ Quota, paired with push. This is the carousel of InterpolationAtRetainedPlacesPartIII §5.25(a), whose Conventions call it the library's wheel.
- *crank*: Foyer/Autograph.lean `crank = (gala high solo).wheel.comp (resonate high)`. The types agree with out of souvenirs (InterpolationAtRetainedPlacesPartIII §3.11(c)): the pair wire maps to (Π_Quota wire(high, solo)) × wire(high, solo).

### 1b/F02

Each id was confirmed at the open heads:
- SimultaneousArithmeticRealizationPartV §5.24(c), "The realization theorem", gives Audience.
- SimultaneousNearMinimizers §4.21, "Readiness of the selection oracle".
- SamplingFromExpandingNetsPartII §4.19(b), "Theorem (sampling)".
- ObstructionToMixingPartIII §6.21(e) defines NeedsSampling and cites SamplingFromExpandingNetsPartII §4.19(b).
- ArithmeticTensorProductFormulaPartX: its Conventions map the filed §12(a) to 4.2, "The star scene has modular prices", and its consumer list says this roadmap uses 4.2.
- SimultaneousArithmeticRealization has only its filed text on the board. §§4.16(b) and 4.17(c) follow the layer numbering this README already uses for its §§4.16(a) and 4.17(a), and InterpolationAtRetainedPlacesPartIII §3.12 uses the same ids.
- GlobalAndLocalRegistersPartV: its only design (not accepted, two needs_changes reviews) puts the filed §16(d) at 6.16(d), headed "The mill, the plant, the yield; the delivery". It is cited by that title and clause, so no id can break. The bare "§16(d)" would read as this roadmap's 3.16(d) under its own Conventions.
- Production.lean holds `production`, which applies `Casting.perform geo gate host fees NSA.Oracle.ready FQ.delivery`.

None of these is on a *Needs:* line, because the paragraph says the hypotheses are not proved here.

## Small corrections and format notes

All were applied; none is disputed.
- **1a/C01:** the enlargement chain in the route of 1.1(d) is now rate(a + y + u) ≤ rate(t + (a + y) + u) ≤ rate(t + (a + y)) + r ≤ rate(a + y) + r. This is the library's `Pays.enlarge`.
- **1a/C02:** settled with 1b/F02 above.
- **1a/C03:** SimultaneousArithmeticRealization §2.7 (dials, n ≥ 10^6) added to the contracts, and to the Scope list in the same pattern.
- **1a/N01:** the Scope list now reads InterpolationAtRetainedPlacesPartII §§…, 5.28 and 5.32–5.34. No section uses 5.29–5.31.
- **1b/C01:** in 2.8(a), "inked" is now cited to InterpolationAtRetainedPlacesPartII §1.5(a) (the design states the definition there). On 2.8's *Needs*/Dependencies, 1.5 replaces 5.28, because nothing else in 2.8 uses OffBook. 1.5 is added to the contracts and the Scope list.
- **1b/C02:** 1.1(d) gains "t pays a at r and b at s ⇒ t pays a + b at r + s", and the finite costed sum, of which the free sum is a case. This is the library's `Pays.add` (which needs no flow laws) and `Pays.sum`. The route gives the two-line proof and the Locators line adds `Pays.sum`. The same rule is used by the routes of 1.6(a) and 1.3(b), which are now covered with no edit.
- **1b/C03:** in the route of 5.25(a), "mass·res x" becomes "unit·res x for widths x", as in clause (2) of RestrictionSpacesOfStationsPartII §3.8 at its head. No other occurrence.
- **1b/C04:** the route of 3.12(c) now names InterpolationAtRetainedPlacesPartIII §5.22(b) ("Feed(x) gives Bare(x), internally", which also supplies the evaluation of a bounded reader). InterpolationAtRetainedPlacesPartIII 5.22 is added to 3.12's *Needs*/Dependencies. 3.12 is the only place that applies 2.7(b) to a feed.
- **1b/N01:** "Hall" becomes "the hall (its Ledger)" in Downstream consumers, the Scope list and the Boundaries.

## The adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(d) costed sum | a = b = 0, r = s = 0; t = 0; r < 0; empty family | Pays(t, 0, 0) holds, as t + y + 0 = t + y. At t = 0 and y = 0, rate(u + u′) ≤ r + s from rate(u) ≤ r and rate(y + u + u′) ≤ rate(y + u) + s; rate(0) = 0. Negative r: the chain is algebra only. Empty family: Σ = 0 and rate(t + y + 0) ≤ rate(t + y) + 0. | true (Pays.add has no Laws; Pays.sum needs them for the empty case, and 1.1(d) assumes them) | stated |
| 1.1(d) enlargement route | t ≤ a | a + y ≤ t + (a + y) (snd ≤ sum); then t + (a + y) ≤ a + y ⟺ t ≤ a + y and a + y ≤ a + y, with t ≤ a ≤ a + y | true; the old pair of inequalities did not use t ≤ a | replaced |
| 2.11(b) winding | s = code(u); s = 0; a coordinate 2^k − 1 | cast(code u) = u since spool_a(cast(code u)) = record(replay(spool_a∘u)) = spool_a∘u; cast(0) = 0 (additive); code(cast s) = replay(record(s(a))), which is the least absolute residue, so code∘cast ≠ id | true; a naming asks cast∘code = id only (GlobalAndLocalRegisters §3.10) | defined |
| 2.11(c) music, halyard, braces | s = code(u); s = 0 | music_a(code u) = replay(spool_a∘u); halyard(0) = tape of 0 = 0 at every seat; braces halves agree with halyard on each copy | true; additive, so band readings | defined |
| 5.26(a) resonate | solo rack, T = point | resonate∘splice(i) = id on Sock = Π_point Satchel; splice(i)∘resonate = id on the pair wire; resonate(traceMask) = resonate(splice_i(cable k)) = cable k | true | defined |
| 5.26(b) wheel, crank | types | carousel: Sock → (Π_Quota wire) × wire; resonate: pair wire → Sock; composite: pair wire → (Π_Quota wire(high, solo)) × wire(high, solo) = target of out (InterpolationAtRetainedPlacesPartIII §3.11(c)); crank(traceMask(high, k)) = carousel(cable k) = cartzone at k = cartKey(c, f) | true; the mask clause of Signed matches Colored's cart clause | defined |
| Status sentence | each excepted clause; 3.15(e); 5.23(a), (b) | quayside under Laws (1.6(c) is not the library's); SpanIso.* (3.15(e) is the library's); Run.fair, Run.launch; no general sonar or deep lemma; no instance-free perform | exceptions exact | stated |
| 3.12(c) route | Cued x | Cued ⇒ Feed ⇒ Bare internally (§5.22(b)) ⇒ 2.7(b) at good worlds; meter bounded ⇒ ω.eval ≈ value | true | cited |
| 5.25(a) route | r = solo, big | dim V(x) = unit·res x: 1·res x at solo, res(Ej_12)·res x at big, matching the Check of 5.25 | true | corrected |
| 2.8(a) inked | — | InterpolationAtRetainedPlacesPartII §1.5(a): a production is inked if its book admits every label its ink admits | true | cited |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.8 | InterpolationAtRetainedPlacesPartII 1.5 | yes (board design, submission 4cbdd3f) | yes | 1.5(a) defines inked |
| 2.11 | §2.10 (own) | yes | yes | seats and stops of a panel |
| 2.11 | InterpolationAtRetainedPlacesPartIII 4.16 | yes (board design) | yes | a song is a map from the seats to O_K^L |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | record, replay, spools, rewind, record∘replay = id |
| 2.11 | GlobalAndLocalRegisters §3.10 | yes (open head) | yes | naming: N, code, additive cast with cast∘code = id |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.22 | yes (board design) | yes | 5.22(b): Feed gives Bare internally; bounded readers |
| 5.25 | RestrictionSpacesOfStationsPartII §3.8 | yes (open head) | yes | clause (2): dim V(x) = unit·res x for widths |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.20 | yes (board design) | yes | single panel, pockets, Sock |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.21 | yes (board design) | yes | 5.21(a): solo panel is the single panel |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.25 | yes (board design) | yes | 5.25(a): the carousel |

The Boundaries citations are prose, not *Needs* items. Each was confirmed above.

## Checks run

- **Elaboration.** `lake env lean packages/InterpolationAtRetainedPlacesPartV/Suggested.lean`, run from the content checkout: exit 0, no output. `Suggested.lean` is unchanged and declares nothing, so there was nothing to compare with `#check @`, and no Lean name changed.
- **Dependency check** (`gate --depcheck … --movable`):

```
depcheck: 159 roadmaps, 846 edges, 0 problem(s)
```

- **Section check** (`gate --sections …`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (#8982 at 493e61a); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); GlobalAndLocalRegisters (#9167 at e7d3cee); RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
sections: 0 finding(s) against 9b5b2e35e192 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Gate failure listed for this round, and its repair:

- `sources.toml`: source 3 (OAI26lib): the `version_note` was 1199 characters, over the manifest limit of 1000. The two lists of files read are now one list, with the same files and the same commit, and the note is 809 characters. Nothing else in the manifest changed. Running the gate's manifest text check on the file again reports no problems.

## For the maintainer

- No Lean name changed and no section id changed. `additions.json` stays empty and the plan is untouched.
- `sources.toml`: the OAI26lib locator now names EllipticRank/Production.lean (production), and the version note lists every file read at commit 25d68c0 in one list, kept under the 1000-character limit. No key was added.
- New *Needs* edges, all to roadmaps earlier in the order:
  - 2.8: InterpolationAtRetainedPlacesPartII 1.5, in place of 5.28.
  - 2.11: 2.10 and InterpolationAtRetainedPlacesPartIII 4.16.
  - 3.12: InterpolationAtRetainedPlacesPartIII 5.22.
  - 5.26: InterpolationAtRetainedPlacesPartIII 5.20.
- The Boundaries cite GlobalAndLocalRegistersPartV by section title, because it has no accepted design. When it has one, the id there (its design has 6.16) can replace the title.
- Ownership against open pull requests: no new object is owned here. The new text only defines library words through InterpolationAtRetainedPlacesPartIII's panels and carousel.

## Beyond the filed text

- 1.1(d): the costed binary and finite sums of payments (the library's Pays.add and Pays.sum).
- 2.11(b)–(c): the explicit definitions of line, winding and music.
- 5.26(a)–(b): the explicit definitions of resonate and of the wheel as the carousel.
- The Conventions sentence on which clauses are not library declarations.

## Filed text

| Filed section | Where | Row |
| --- | --- | --- |
| Statuses paragraph | Conventions, *Sources and status* | same (now carried for every theorem; the added clauses excepted) |
| Hypotheses of the headline and their proofs; Scope (suppliers of (1)–(6)) | Scope and ownership, Boundaries; Downstream consumers | reworded: the filed sections are restored in the family's layer numbering (SimultaneousArithmeticRealizationPartV §5.24(c), SimultaneousArithmeticRealization §§4.16(b) and 4.17(c), SimultaneousNearMinimizers §4.21, SamplingFromExpandingNetsPartII §4.19(b)); ArithmeticTensorProductFormulaPartX §12(a) follows that roadmap's own map to §4.2; GlobalAndLocalRegistersPartV §16(d) is cited by its section title and clause (d); ER/Production.lean named |
| §1 | 1.1 | same, plus the costed sum of payments (an added rule, the library's) and a corrected route |
| §8 | 2.8 | same; the citation of "inked" follows its definition to InterpolationAtRetainedPlacesPartII §1.5 |
| §11 | 2.11 | reworded: "cast the winding" and "music" are stated precisely |
| §12 | 3.12 | same (route citation added) |
| §25 | 5.25 | same (route corrected: unit·res x) |
| §26 | 5.26 | reworded: resonate and wheel are stated precisely |
