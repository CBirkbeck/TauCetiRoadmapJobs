# PORT-PressureLawsAndTaggedPacketsPartXII

- Branch: `roadmap/pressure-laws-and-tagged-packets-part-xii`, created from `0003c9d`.
- Head commit: `579253bd8` "PressureLawsAndTaggedPacketsPartXII: roadmap (README, Suggested.lean, metadata)".
- Folder: `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXII/{README.md,Suggested.lean,metadata.toml}`.
  Nothing outside the folder changed (`git diff --stat origin/main..HEAD`: 3 files, 1798 insertions).

## Build

`lake build TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXII.Suggested`:

```
⚠ [4019/4020] Built TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXII.Suggested (4.5s)
warning: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXII/Suggested.lean:125:8: declaration uses `sorry`
warning: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXII/Suggested.lean:137:8: declaration uses `sorry`
Build completed successfully (4020 jobs).
```

Two warnings, both `sorry`: `exists_reach_coarse` and `exists_reach_sharp`. There are no other warnings.

## Gate

After the commit:

```
gate PressureLawsAndTaggedPacketsPartXII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); RankAndOrderOfVanishing (#7620 at 12317da)
```

Dependency check, after all edits:

```
depcheck: 98 roadmaps, 419 edges, 0 problem(s)
```

The output has no UPWARD, CYCLE or `moved:` line.

Section check, after all edits:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); RankAndOrderOfVanishing (#7620 at 12317da)
sections: 0 finding(s) against 0003c9dbf699 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` on the ported README found no cross-roadmap citations missing anywhere and no Lean names missing.

## Draft pull request body

The development these roadmaps formalise serves three results, each stated given named inputs. For
elliptic curves over `ℚ`, every zero of the completed L-function lies on the line `Re s = 1`
(ZerosOfEllipticLFunctions), and the rank equals the order of vanishing at `s = 1`
(RankAndOrderOfVanishing). Tate–Shafarevich groups of abelian varieties over number fields are finite
(TateShafarevichFiniteness). The source collection's formal assemblies reach all three through the
packet estimates of PressureLawsAndTaggedPackets. This roadmap is the last of that roadmap's twelve
parts. It proves those packet estimates, and the coarse input of the same roadmap, from the interfaces
PressureLawsAndTaggedPackets states (the world and tag rules, the pressure laws, harvest, Gaussian
coupons, destruction, gates and engines).

What it builds:

- Layer 0 is a working calculus of tagged batches over a Galois field `K` with a ring map
  `κ : K → F`: tags, reveals and merges, chests (lattice points of `𝒪_K` in Hartley boxes), cold
  costs, receipts, docks, swaps and bids. It also covers wings, which turn a batch flying at a width
  into a pair (cost, deficit), the radix descent of widths, and kites with their seed law.
- Layer 0 also states a scalarised two-objective programme on regions of pairs. For every `C ≥ 1`
  there is `D ≥ 1` such that a seed law, a hard step and a soft step of relative bandwidth `p` give,
  for every `g ≥ 1`, pairs with deficit at most `e^(−g)` and cost at most
  `X + D(p log(3/p) + g⁶/M)`. A coarse form reaches cost `Dt` and deficit `e^(−10t)`.
- Layer 1 runs perturbation plans on raw Gaussian sources.
- Layer 2 proves the coarse step: a studio for `κ` gives the coarse input `Coarse(κ)`, and for
  totally complex `K` destruction then yields calibration and the prime count `P(1/2)`.
- Layer 3 proves the cut: for every narrow wing, cost at most `p·R_K/2 + c(C)(p log(3/p) + g⁶/L)`
  with deficit at most `4e^(−g)`. It then builds masks and the payload, and recodes integer digits to
  every branch.
- Layer 4 proves the propagation theorem. Assume WAPI. For every `C ≥ 1` there is `D ≥ 1` such that
  every setup over a Galois field with a square root of `−1` that has the pressure laws, harvest,
  Gaussian coupons, destruction and engines with constant `C` satisfies the packet estimates with
  constant `D`, and `P(1/2)`.

`Suggested.lean` states the programme's two clauses on its own carriers (pairs, regions, the seed
law, reach, the hard and soft steps). The other headlines need setups and desks, which neither pinned
library has, and its docstring says so.

## Roadmaps this one depends on that are still pull requests

- PressureLawsAndTaggedPackets (sections 1.3–1.11 and 2.1–2.12 cited on *Needs:* lines; 2.13, 5.3–5.4
  and 5.8 named in prose).
- RankAndOrderOfVanishing (section 4.1).

Both come before this roadmap in the merge order (lines 61 and 62; this roadmap is line 63).
Ownership against the open roadmap pull requests was checked: the checkouts listed for this job, plus
`roadmaps grep` over every open head and main.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already has the required form. It states the two clauses of
the headline programme (0.12(b)) with the eight simple definitions they need, which have real bodies
on native carriers. It has no padding, no sorry'd data, no `set_option` and no `variable`. Its
docstring names the headlines that are not statable at the pins (2.10(b)–(c), 3.11(c)/(c′), 3.13(d),
3.14(e), 4.15(b)/(b′)/(c′)) and the carriers each lacks. The file is unchanged from the package; its
import line already names a single Mathlib module.

**Signature check.** I put `#check @name` for all ten declarations, and for the constructors of
`Pair`, `Exchange` and `AtWidth`, into one scratch file and elaborated it once with
`lake env lean`. I also printed the bodies of `Region`, `Seed`, `Reach`, `Hard` and `Soft`. Each
elaborated type matches README 0.12(a)–(b) clause for clause, in binder order and constants. The file
has no section `variable`, so no binder can be lost. Nothing changed.

## Supplier replacements and duplication removals

- **No restatement removed.** Every carrier and interface comes from PressureLawsAndTaggedPackets and
  is already cited, not restated. I checked §§1.9, 1.10, 2.11, 2.12 and 2.13 at that pull request's
  head: Tagged, Cube, excess, Caps, Coarse, Calibrated, destruction, `discFactor`, the tiling radius
  and both clauses of Packets match their uses in 0.4, 2.8, 2.10, 3.12 and 3.14.
- **0.1(b), one overlap.** PressureLawsAndTaggedPackets §1.9 passes power tags to bands strictly
  inside `b`. 0.1(b) passes them to every `c ⊆ b`, where `c` may share an end with `b`. I kept it as
  the more general variant and added a clause saying how it differs. No deletion.
- **Pinned libraries.** I searched Mathlib and Tau Ceti by object: the flow-entropy Ruzsa inequality,
  lattice points of `𝒪_K` in Hartley boxes with two-sided bounds, "a field with a square root of
  `−1` is totally complex", and the programme. Mathlib's Ruzsa results (`Mathlib/Combinatorics/Additive/`)
  are about finsets, not costs of flows. Mathlib counts lattice points only asymptotically. Mathlib has
  `NumberField.isTotallyComplex_of_algebra`, which is cited, but not the claim of 4.15(a). Tau Ceti has
  none of these.
- **Roadmaps on main.** No duplicate; the hits for `discFactor`, "scalarised" and "splitting field of
  `X² + 1`" are unrelated notions.
- **Open pull requests: one duplication, resolved by the merge order.** PressureLawsAndTaggedPacketsPartXI
  states the same calculus as Layer 0 here (its 0.15 and 1.1–5.14 against 0.1–0.14), including the
  programme in Lean (`programme_coarse`, `programme_sharp` on its own `Pair`, `Region`, `Exchange`,
  `AtWidth`, `Seed`, `Reach`, `Hard`, `Soft`). The merge order puts this roadmap at line 63 and Part XI
  at line 64. So this roadmap owns Layer 0, as the accepted design and the README's Scope and ownership
  say, and Part XI should cite Layer 0 instead of stating it. That is a change to Part XI's pull
  request, not to this folder. The fully qualified names differ (namespace `...PartXI` vs `...PartXII`),
  so no declaration here takes a name declared there.
- **No other overlap.** PressureLawsAndTaggedPacketsPartIX, ArithmeticTensorProductFormulaPartVII and
  PartVIII (open) share no object with this roadmap. "Payload" and "kite" occur there and elsewhere in
  unrelated senses; the Scope paragraph already says the words differ.

## Changes made in the port

Applied from the accepted review (REV-PKG), whose remarks the red-team fixes had not covered:

- **C01.** The consumer files at the end of 4.15 live under `lean/OAI/NumberTheory/`, not under
  `RankCircuits`. The Conventions ("Sources") now say so, as does the paragraph in 4.15 ("paths under
  `lean/OAI/NumberTheory/`"; `Score.lean` is now written as `EllipticRank/Ambient/Score.lean`). The
  OAI26lib entry under References now lists `Frost/Swatch.lean`, the four consumer files and the commit
  `25d68c0`. The package's `sources.toml` locator is outside this folder and was not changed; it still
  lists only `RankCircuits` files.
- **C02.** In 0.12 the route now reads "(c) The exchange inequality (T1)" and "The width lemma (T2),
  in the library's steps". The outline gives no choice of `N` and no final selection, so it is an
  outline. The source line already named `Sharp/LP/Seed.lean`, `Integral.width`.
- **N01.** `PressureLawsAndTaggedPackets §1.10` (batches, Tagged, Cube, excess) is added to the
  *Needs:* lines and Dependencies sentences of 3.13, and for the same reason of 3.12 (masks are sealed
  batches) and 3.14 (recoded batches). 3.11 already cited §2.11.
- **N02.** The paraphrase of OAI26RHE Lemma 3.130 in the comparison of 2.10 is rewritten in the
  roadmap's own order and notation. The run "every basis box of positive integral side" is gone.

Fixes from my own read as an upstream reviewer:

- **Summary, programme bullet.** The hard step of the sharp clause carries no charge (`c = 0`), which
  the bullet did not say. The bullet also had a broken line. It now says "no added charge" and adds
  one sentence for the coarse clause, the other theorem of `Suggested.lean`.
- **Summary, other bullets.** The prime count gains "for `y ≥ 1`", the range of `P(σ)` in
  RankAndOrderOfVanishing §4.1. The cut bullet says what `L` is.
- **Shorthand.** In 4.15, "its caps being §2.13 there" now reads "PressureLawsAndTaggedPackets §2.13".
- **Timeless wording.** The status word "planned" is removed from seven places (Summary, 3.13, 4.15,
  4.16, Downstream consumers), and the italic "*Planned:*" labels are dropped. The roadmaps are named
  without it. SimultaneousArithmeticRealization, InterpolationAtRetainedPlaces and
  PressureLawsAndTaggedPacketsPart{III,IV,V,VII,X} all exist as board packages. Only Parts III, IV, V
  and IX are in the merge order, and none of these roadmaps is cited on a *Needs:* line.
- **Re-wrapping.** The paragraphs these edits touched were re-wrapped without changing words.

No statement, hypothesis, constant or Lean declaration changed. `metadata.toml` is the package's
(`topic = "math.NT"`, `core = true`): number theory is a core area, and the roadmap builds number
theory.

## Unresolved

- Part XI's pull request duplicates Layer 0 (above). It should be changed to cite this roadmap's
  Layer 0 before or when it merges.
- The package's `sources.toml` locator for OAI26lib does not list the four consumer files outside
  `RankCircuits` (C01). The README's References entry now lists them, but the manifest is not part of
  this folder.
- The Summary runs to about 600 words, somewhat over the 500 guideline for a long roadmap. It carries
  four headline theorems with their hypotheses, and I did not cut a statement to shorten it.

No suspicious instructions were found in any text read (package, reports, supplier heads, the fetched
library file).

## Adversarial mathematics pass

The package's design, package and two red-team rounds ran the full pass. Below are the rows I
recomputed for this port (Python and Lean), with the values.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `exists_reach_coarse` / `exists_reach_sharp` (Lean) | elaborated types; constant region `{(0,0)}`; empty region | types equal README 0.12(b); constant region: Seed with `D = 0`, exchange at `t = 0`, slack `Θ log(8/(v−u)) ≥ Θ log 4 > 0`; Hard: `0 ≤ e^(−g)`, `0 ≤ Cg⁴(e^(−g)+1/M) + c(g)`; Reach fails for `d < 0`; empty region: the high clause of AtWidth fails, so Seed fails | hypotheses consistent, conclusion not trivial | none |
| the same, junk values | `M = 0`; `v = u`; `p = 0` | `M⁻¹` only under `M ≥ e^(t/10)` / `M ≥ 1`; `log(8/(v−u))` only for `v ∈ (u, 2]`; `p log(3/p)` only for `0 < p` | excluded | none |
| 0.12(a) Check, `B_A` | `A = {(0,0),(1,−1)}` | `0 + s·1 = s`, `1 + s·0 = 1`, `B_A(s) = min(s, 1)` | holds | none |
| 0.12(c) status | route text against T1 definition | width lemma outline gives no `N` and no final selection | T1 label wrong | marked T2 |
| 0.1(d) and Check | `b = (1,2)`, `l = (1,1.5)`, `r → (1.5,2)` | `log 1.5 + log(4/3) = 0.693147 = log 2`; `16 log(4/3) = 4.6029 > 0.6931` | holds | none |
| 0.1(b) | `c ⊆ b` with a shared end | a band strictly inside `c` is strictly inside `b` | holds, wider than supplier §1.9 | difference stated |
| 0.4(b) chest | `ℚ`, `e^w = 100`; Hartley covolume at `ℚ(i)` | `log 101 − log 100 = 0.009950 ≤ 0.04`; with `abs ≤ e^w`: `log 201 − log 100 = 0.698135`; `(e^w − 2r)(1 + 4r/e^w) − e^w = 2r − 8r²/e^w ≥ 0` iff `4r ≤ e^w`; `(x,y) ↦ (x+y, x−y)` has determinant `2`, cancelling Mathlib's `2^(−r₂)` | holds | none |
| 0.10 Checks | wing `((1,1.5),3,4,1)`; flow breaking the laws | `p = 1/3`, `q = 1/4`; cost `0.25·(0 − 3·(1/12)·5) = −0.3125 < 0` | holds (negative control) | none |
| 0.11 Check | `ℚ`, `n = 10`, `f = (3,4)` | `roll = (0,3,34)`, digits `0, 0`; error bound `10/18 = 0.556` against `0.4`, `0.34` | holds | none |
| 0.13 Check | `b = (1,3/2)`, `ℚ(i)` | `edge = 0.318257 ≤ 0.349769`; `target = 0.098844 ≤ 1.580341`; `a·target ≤ log2/2 + 10 = 10.3466`; `target_ℚ = 0.050897` | holds | none |
| 0.13(c) floor | Caps at the high band | `deficit ≥ ((w − R/2 − mℓ/n) − (w + Te^(−w) − R/2 − mℓ/n))/L = −Te^(−w)/L` | holds | none |
| 0.14 Checks | `a = 1`, `b_b = 3/2`, `r = 1/30000` | `p(wing(1)) = 0.333381 ≤ p + 8r = 0.333600`; `10p log(3/p) = 7.324082`; `(p+16r)/2 = 0.166933` | holds | none |
| 1.1 Check (`feeG` identity) | `ℚ(i)`, `(1,3/2)`, `w = 0` | left `0.388721`; right `0.098844 + (1/6)(2.144730 − 0.405465) = 0.388721`; without `−R_K/2`: `0.504246` | holds; the `−R_K/2` is pinned | none |
| 1.1 Check (price) | band `(1,2)`, `a = 1` | `price = 0.5 ≤ log 2 = 0.693147`; `(1,3)`: `2/3 ≤ log 3 = 1.0986` but `b ≤ 2a` fails | holds | none |
| 1.2 Check | `ℚ(i)`, one owner; `ℚ` | `Σ_σ f(owner σ) = 2f(j)`; `#Arch ℚ = 1`, so no fibres of two | holds | none |
| 2.6(b) Check | `g = L = 1` | `1 + e^(−1) = 1.367879 ≤ e^(e^(−1)) = 1.444668` | holds | none |
| 2.7 Checks | `g = τ` vs `g = 2τ`; `C = 1` | `20e^(−τ) ≤ e^(−τ)` never; `e^τ ≥ 20` iff `τ ≥ 2.995732`; `110 + 132 = 242 ≤ 1000` | holds | none |
| 2.8 step (1) Check | `(1 + log 2π)/2` | `1.418939 ∈ [1, 1.5]` | holds | none |
| 2.8 against supplier §2.11 | `Calibrated` at `m = 1` | the supplier's term `m² target − ε(1 + abs(e − n_K w)) ≤ excess` gives `m² = 1`; band conditions `δ ≤ a ≤ B`, `b ≤ 2a`, `b − a ≥ δ` match step (3) | holds | none |
| 2.10 Checks | `t = 10`; `t = 22` | `e^(−40) = 4.25·10⁻¹⁸`; `log 3 + 50 = 51.0986 ≤ 60`; `e^(8.8) = 6634.24 ≤ 16384 ≤ 2e^(11) = 119748.28`; `22³ = 10648 > 8192` | holds | none |
| 2.10(b) against supplier §2.11 `Coarse(κ)` | clause by clause | dyadic `m`, `e^(0.4t) ≤ m ≤ 2e^(t/2)`, band within `e^(−2t)`, `n_K(w − R_K/2) − mℓ_b − e^(−t) ≤ e`, `excess ≤ Cm²e^(−t)t` | equal | none |
| 2.10 comparison | the manuscript's `aX ≤ Cmt` with `ma = e^t` | `X ≤ Cmt/a = Cm²e^(−t)t` | holds | reworded (N02) |
| 3.11(c) route | choice of `r`; `p = 1/3`; `w` | `start + 16r(w+1) = pR/2 + r(8R + 16(w+1)) + 10p log(3/p) ≤ pR/2 + p + 10p log(3/p)`; deficit `3e^(−g) + 4r ≤ 4e^(−g)`; `w ≥ log(4e) = 2.386 > 1`; `(1/3)log 9 = 0.732408 ≥ 1/3`; `3/e = 1.1036`; `log 2/6 = 0.115525` | holds | none |
| 3.12 Checks | `m = 3, 8`; `load(ℚ, 1, log 2, 1, 0, 1)` | `16 ≤ 36`, `16 ≤ 9` fails; `64 ≤ 64`; `1.059660 + 1.442695 = 2.502355`; `8⁶·64 + 13 = 16777229 < 10⁸` | holds | none |
| 3.13(a) Check | `c = 1 + i` | `log √2 = 0.346574`; `abs(har) = 2 ≤ 2√2 = 2.828427`; `e^(2.346574)/2 = 5.224852` | holds | none |
| 3.14 Checks | `n_K = 1, 2`, `g = 1`; `ℚ` | `e^(−4) = 0.018316 ≤ e^(−1) = 0.367879`; `2e^(−4) = 0.036631`; `2e^(−6) = 0.004958`; `1 + 32 + 4096 = 4129` | holds | none |
| 3.14(e) against supplier §2.12 | both clauses | branch: `e ≥ log#B − mℓ_b − n_F m e^(−g)`, `h ≤ mμ_b(w + m(discFactor·R/2 + C log(2/ℓ)) + Cg⁶/ℓ)`; all colours with `w ≥ 0` | equal | none |
| 4.15(a), (b′) Mathlib | `isTotallyComplex_of_algebra F K : [Algebra F K] [IsTotallyComplex F] → IsTotallyComplex K` | direction: from `K` to the setup field along `K → F` | holds | none |
| 4.15(b) library status | `Sharp/Protocols/Propagate.lean` at `25d68c0` (fetched) | `theorem propagate [Spectrum.WAPI] : Propagate`; no `sorry`, no `axiom` in the file | "Assume WAPI" matches | none |
| 4.15 Checks | `ℚ(i)`, `ℚ(√−2)`, `ℚ(√2)` | `R = log 4/2 = 0.693147`; `ℚ(√−2)` totally complex without `√−1`; `ℚ(√2)` real | holds | none |
| Mathlib names | all 25 names the README cites, `#check` at the pin | all elaborate; `Algebra.IsSeparable.of_integral` needs `[CharZero F]` and integrality, as 4.15(a) uses it | exist | none |

## Supplier citations changed in this port

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.12 | PressureLawsAndTaggedPackets §1.10 | yes (head 4300cfd) | yes | batches, `Tagged`, `Cube`, excess (masks are sealed batches) |
| 3.13 | PressureLawsAndTaggedPackets §1.10 | yes | yes | dyed batches tagged `(ι, b, m)` |
| 3.14 | PressureLawsAndTaggedPackets §1.10 | yes | yes | recoded batches over `F` tagged through every `j` |
| 0.1 (prose clause) | PressureLawsAndTaggedPackets §1.9 | yes | yes | "PowerTag of order `m` implies ... every band inside `b`" |
| 4.15 (prose) | PressureLawsAndTaggedPackets §2.13 | yes | yes | caps from the pressure laws and rebates, `K` Galois |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Scope (opening paragraph) | Summary; How to read the build; layer openings | reworded. The filed layers "1 (§§1–5) … 4 (§§15–16)" are Layers 1–4; Layer 0 is added (below). |
| The analytic input | Conventions, "The analytic input"; 2.10(c) | reworded. The filed "Part I §16(d)" follows the text to PressureLawsAndTaggedPackets §5.8, and "Part I §14" to its §§5.3–5.4. |
| What the statuses mean | Conventions, "Statuses" | same in substance; "proved in the collection's Lean development" reads "Proved in the formal library" |
| Owned elsewhere and not restated | Scope and ownership; Exact supplier contracts | moved. Part I §§3–10 follow to PressureLawsAndTaggedPackets §§1.3–1.11 and 2.1–2.12, and RankAndOrderOfVanishing §4.1 is cited. The Part XI items (wings, flying, lots, Mark, Sealed, kites, regions, Seed, Reach, the programme), Part IV §8 (RMS, boxes) and the flow consequences are refused by the dependency check: Part XI is later in the merge order, and Parts IV and V are not on main or earlier. They are recorded as the plan records supplier gaps, as sections of this roadmap: Layer 0, 0.1–0.14, with 0.2(e), 0.4(b), 0.8(a) and the RMS convention. Part III §9 and Part V §9 are named in prose in 4.15. |
| Notation and conventions | Conventions | reworded (letters: `u → uₑ`, `h → uₕ`, `θ → ω`, `rate → ρ₀`, `ρ_i → dep_i`, `u → τ` in 2.7) |
| §1 Plans and their quantities | 1.1 | reworded |
| §2 Addresses and padded envelopes | 1.2 | reworded |
| §3 Raw sources and tallies | 1.3 | reworded |
| §4 Trials and the slim specialisation | 1.4 | reworded |
| §5 Finance and margins | 1.5 | reworded |
| §6 Readiness and one advance | 2.6 | reworded |
| §7 Tuning; the hard and the soft step | 2.7 | reworded |
| §8 Margins at order one from calibration | 2.8 | same (status "Proved in the formal library" carried) |
| §9 Kites: the two steps | 2.9 | reworded. Hard and Soft, "recalled from Part XI §12(a)", are defined in 0.12(a). |
| §10 The coarse step | 2.10 | reworded. Part XI citations go to Layer 0; the Lemma 3.130 comparison is reworded (N02). |
| §11 The cut | 3.11 | same, with the general form 3.11(c′) added beside it |
| §12 Load and masks | 3.12 | same |
| §13 Dyeing and the payload | 3.13 | same |
| §14 Recoding and the packets | 3.14 | same (3.14(b) adds "has `#B` elements") |
| §15 Propagation | 4.15 | same, with the general forms 4.15(b′) and (c′) added. Its paragraph on where the inputs are proved is carried, with the four consumer paths written from `lean/OAI/NumberTheory/` (C01). |
| §16 The manuscript's statements and the Lean's | 4.16 | reworded |
| Why it matters (end goal) | Summary, first two sentences | carried: the three end goals by roadmap name, reached through the packet estimates of PressureLawsAndTaggedPackets |

Statuses: T1/T2 stand at every filed route. "Proved in the collection's Lean development" is carried
at 2.8, 2.9, 2.10(b), 3.11(c) and 4.15(b). No headline is made conditional on anything the filed text
does not name.

## Beyond the filed text

- Layer 0 (0.1–0.14): the calculus the filed text takes from Part XI, Part IV §8 and Part V. It is
  stated here because those parts are later in the merge order.
- The general forms 3.11(c′), 4.15(b′) and 4.15(c′).
- The Lean statement of 0.12(b).
- The Checks.
- The Downstream consumers section.
- The comparison of 0.1(b) with PressureLawsAndTaggedPackets §1.9 (this port).
- The coarse clause in the Summary (this port).

## Doubts about the filed text

- **The order between Parts XI and XII.** The filed text has Part XI as the supplier of this part
  ("Part XI takes nothing from this part"). The merge order puts XII first, so the accepted design
  states Part XI's calculus here as Layer 0. Part XI's open pull request states it again. This is an
  ownership matter, not a doubt about any statement.
- **Statuses.** Apart from `Sharp/Protocols/Propagate.lean`, which I fetched at commit `25d68c0`, I
  did not open OAI26lib. The "proved" statuses rest on the package review, which opened the files at
  `25d68c0`, and on the red-team rounds.
- **Mathematics.** I found no filed statement false, and corrected no slip.


Pull request: #8367 (roadmap/pressure-laws-and-tagged-packets-part-xii at 579253b)
