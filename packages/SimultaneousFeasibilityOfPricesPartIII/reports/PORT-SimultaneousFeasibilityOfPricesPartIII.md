# PORT-SimultaneousFeasibilityOfPricesPartIII

- **Branch:** `roadmap/simultaneous-feasibility-of-prices-part-iii`, created from main at `cdafbef`.
- **Head commit:** `cd8f9a2` (cd8f9a2783502c9083de2e2ff9c9e794b40b2d72), "SimultaneousFeasibilityOfPricesPartIII: roadmap (README, Suggested.lean, metadata)".
- **Files:** `TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartIII/{README.md,Suggested.lean,metadata.toml}`. Nothing outside the folder changed (`git diff --stat origin/main...HEAD`: 3 files, 737 insertions).

## Build

`lake build TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartIII.Suggested`:

    ✔ [2169/2170] Built TauCetiRoadmap.SimultaneousFeasibilityOfPricesPartIII.Suggested (1.9s)
    Build completed successfully (2170 jobs).

Warnings: 0. There is no `sorry` warning either, because the file declares nothing: none of the headline theorems is statable at the pins (below).

## Gate

    gate SimultaneousFeasibilityOfPricesPartIII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
      note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)

## Draft pull request body

The roadmap serves three end goals, each reached by formal assemblies in the openai/math collection from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions); the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing); and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). Those assemblies go through the realization theorem of SimultaneousArithmeticRealizationPartV. Its hypothesis is the inventory theorem of SimultaneousFeasibilityOfPricesPartII, applied to the wallet bank of a ready expedition, which SimultaneousFeasibilityOfPricesPartIV builds. This Part III supplies what that bank is built from.

It works over an environment with an arbitrary number field and a palette. Its objects are:

- *expeditions*: a machine with a translator T(f, α, x) that moves a typed signal one unit deeper at the price of a fresh fuel seat, places for the clock, a shared root, a leak, and raw stations issuing the catalog's symbols;
- the sixteen hypotheses of *readiness*, and the quotes that make up the extra of an expedition;
- *stages* (a trace, a box of tickets and an ink), with safety, symmetry, linear and absorbing tickets, soundness and *states*;
- the *wallet* of a stage, built from values that at a state do not depend on the opening;
- *cuts*, drafts and deals.

Its headline theorems:

- if the expedition is ready, the wallet of every state satisfies the twelve laws of a sound wallet for the expedition's extra, and the empty stage is a state;
- opening a state by any supply of fresh tickets gives a sound stage;
- the reverse estimate H_τ(G; x) ≤ H_(τ+{f})(G + f; T(f, α, x)) + ψ + 6φ for every working machine with Forward(α, φ) and Active(α, ψ);
- a price analogue of Ruzsa's triangle inequality, H_τ(G; x − x′) ≤ H_τ(G; z − x) + H_τ(G; z − x′) + p_τ(A + z@(−1)), on every trace.

Its definitions, statements and routes restate the collection's manuscript (Theorem 9.9, "Simultaneous feasibility") and its formal library, in the roadmap's own words and with locators. Two of its foundations are the base roadmaps of the family: ActivationOfProjectedProducts supplies traces, prices and the entropy at a foot, and SimultaneousFeasibilityOfPrices supplies palettes, wallets and the twelve laws. PressureLawsAndTaggedPackets and its Part IV supply tests and their order. No headline is statable against the pinned Mathlib and Tau Ceti, which have no traces, prices or wallets, so `Suggested.lean` states nothing and its docstring names each headline and the carriers it lacks.

## Dependencies that are still pull requests

- **Open roadmap pull requests, earlier in the merge order:** PressureLawsAndTaggedPackets (§1.6) and PressureLawsAndTaggedPacketsPartIV (§1.1). The section check read both at their open heads, and both state what this roadmap uses (table below).
- **Board designs only:** ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices, the two base roadmaps cited on almost every Needs line.
  - Neither is on main, in an open roadmap pull request, or in the merge order.
  - This roadmap belongs after both of them. See "Unresolved".
- **Compared only, not a dependency:** EntropyAndSourceCoding (on main) §1.1. Also compared, and cited by title: the section *Entropy of products of independent labels in groups*, which the open PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding Layer 1. That section has the id §1.4 at that head (checked).
  - Neither appears on a Needs line.
  - The title citation does not cite an id that only the open revision defines. "Ids this README cites that only an open revision defines" in the overlap report: none.

## What moved from the Lean to the README

Nothing. `Suggested.lean` is byte-identical to the package's:

- one import, `Mathlib.Algebra.BigOperators.Expect` (the module of `Finset.expect`, the mean in Pay, 2.5);
- the module docstring naming the four headlines and what each lacks;
- an empty namespace.

I tested the file without the import. The gate then fails with `no-imports: line 1: no import line`, so the import stays. The file holds no declaration, so the `#check @name` comparison had nothing to compare and changed nothing.

The headline theorems, and why each is not statable at the pins:

| headline | README | at the pins |
| --- | --- | --- |
| The twelve laws at a state, and the empty state | 5.15(a)–(c) | not statable: needs palettes, wallets, the twelve laws (SimultaneousFeasibilityOfPrices), traces, prices and the entropy at a foot (ActivationOfProjectedProducts) |
| Soundness under every supply | 3.10 | not statable: needs traces, steps, start traces, prices, seats and permutations of roots, and the wallet catalog |
| The reverse estimate for every working machine | 4.13(f)(ii), with its ready form 4.13(b) | not statable: needs environments, stations, seats, appending, liveness, the entropy at a foot, and shapes of a grid |
| The triangle | 4.13(c) | not statable: needs tests with depths, traces, cold prices, feet, liveness and the entropy at a foot |

I confirmed the absence of these carriers in the pinned Mathlib and Tau Ceti by searching for the objects (`trampoline`, `Expedition`, `thaw`); the package's review did the same. None has a counterpart.

## Supplier replacements and duplication removals

None.

**Mathlib at the pin.** The two library declarations the README uses exist in the pinned Mathlib (mathlib `9a422c5`), and are cited rather than restated:

- `Equiv.Perm.exists_extending_pair`, Mathlib/Logic/Equiv/Fintype.lean line 156;
- `Finset.expect`, Mathlib/Algebra/BigOperators/Expect.lean.

**Duplication sweep, by object** (`roadmaps grep`, main and 496 open heads):

- "trampoline", "relabelled trace", "wallet of a stage/state" and "soundness under every supply" have no match outside this roadmap.
- "Expedition" and "twelve laws" match only SimultaneousFeasibilityOfPricesPartII. Its Scope hands "the expeditions, their stages and laws, and readiness of an expedition" to this roadmap. Its Layer 0 restates the base's wallets and twelve laws, which this roadmap cites from SimultaneousFeasibilityOfPrices §§3.11–3.12 (see Unresolved).
- "Reverse estimate", "thaw" and "translator" elsewhere on main and in open heads are homonyms:
  - OperatorsOnBochnerSpaces, HabiroCohomologyFoundations, WeilConjectures, StochasticCalculus, NoncommutativeIntegration and TypeCotype on main;
  - the desk-theory translator of reels in PressureLawsAndTaggedPacketsPartIV;
  - MeanCurvatureFlowDictionary.
- The closest open roadmaps of the overlap report were read for these objects: ActivationOfProjectedProductsPartV, PressureLawsAndTaggedPacketsPartII, PartIV and PartV. PressureLawsAndTaggedPacketsPartV has a Ruzsa inequality for the entropy of flows, a different object from the trace price H_τ of 4.13(c), and its Shannon form is what 4.13 compares with.

**Board packages.** SimultaneousArithmeticRealizationPartIV's design hands "the triangle for trace prices" to this roadmap's §4.13(c). SimultaneousFeasibilityOfPricesPartIV's and SimultaneousArithmeticRealizationPartII's designs cite §§1.3, 2.4–2.7, etc. of this roadmap. Neither owns these objects twice.

**Ownership.** Ownership against open pull requests was checked through the 126 listed checkouts and `roadmaps grep`. This roadmap owns what its Scope lists; nothing it owns is owned by another roadmap on main, at an open head or in a board design.

## Changes made in the port

The package README was already in the required order: Summary, Conventions, Layers, Downstream consumers, Scope and ownership, Exact supplier contracts, References. No section was moved and no id changed. The accepted review (REV-PKG, comment review of 3dedf3c) left two small corrections and two format notes. The later red-team rounds did not apply them, so the port applies them:

- **REV-PKG C01, applied.** 3.10 Check title "Fresh tickets are linear only for |t| ≤ 1" → "The bound of the route gives linearity only for |t| ≤ 1". Its last clause now says that the route proves the linear bound exactly in the range |t| ≤ 1 that linearity asks for. The computed values are unchanged.
- **REV-PKG C02, applied.** In the route of 4.13(c), "τ is good for it" now cites ActivationOfProjectedProducts §3.7(c), the retiming clause. ActivationOfProjectedProducts 3.7 is added to the Needs line of 4.13 and to the 4.13 sentence of Layer 4's Dependencies. No cycle: the section check still reports 0 findings.
- **REV-PKG N02, applied in the README.** The References entry [OAI26lib] now also names RankCircuits/DeskTheory/API.lean, the file the Locators line of 2.6 cites for the weight. `sources.toml` is not a file of the roadmap folder, so its locator is unchanged.
- **REV-PKG N01, kept as the review decided.** The citations of ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices on the Needs lines and in the Dependencies paragraphs stay unsigned (`ActivationOfProjectedProducts 3.8`). I re-tested the signed form (`§3.8`) on the port: the section check reports 106 `UNRESOLVED: … no roadmap has that name` lines and blocks. See Unresolved.
- **Reviewer's reread, one fix.** Layer 4's Dependencies paragraph read "…; its choice is Hilbert's (Lean's Classical.epsilon)". That is a remark inside a paragraph the tools read as needs. It now reads "…; Hilbert's choice (Lean's Classical.epsilon)", a library need, which creates no dependency.

No other statement, Check or route changed. I read the whole README as an upstream reviewer and found nothing else false, vacuous or unsourced. The spot checks are in the adversarial table below.

## Unresolved

- **The two base roadmaps exist only as board designs.** ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices are cited by 106 of the roadmap's Needs items (counted by the red-team rounds; the port added one more, ActivationOfProjectedProducts 3.7 on 4.13).
  - Neither is on main, in an open roadmap pull request, or in the merge order. The brief lets this roadmap consume neither.
  - The dependency check passes because the unsigned citations are not read as edges. `roadmaps resolve` lists the two as found nowhere (README line 33, "ActivationOfProjectedProducts §§1.1" and "SimultaneousFeasibilityOfPrices §1.21").
  - All three review rounds raised this for the human reviewers. I did not move the base material down into this roadmap: that would re-plan two roadmaps (their Layers 1–5 and 1–3), and the accepted design and every review kept them as suppliers.
  - The pull request cannot merge meaningfully before both bases have content pull requests. Then the section sign goes back on the unsigned citations, and the merge order needs both bases before this roadmap (line 548).
- **SimultaneousFeasibilityOfPricesPartII** (open, merge order 600, later than this roadmap) restates the base's wallets and twelve laws as its own Layer 0. This roadmap cites them from SimultaneousFeasibilityOfPrices §§3.11–3.12. When the board settles where the base text lives, these citations follow it.
- **Main has moved.** It was at `cdafbef` when the branch was created; `roadmaps resolve` reports main at `1282312`. The branch is based on `cdafbef` as the brief asks, and the change touches only the new folder.

## Dependency check

    depcheck: 124 roadmaps, 563 edges, 0 problem(s)

There is no UPWARD, CYCLE or `moved:` line.

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)
    sections: 0 finding(s) against cdafbef6139e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Supplier citations checked

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.3, 2.4, 2.5, 2.7, 4.12, 4.13 | PressureLawsAndTaggedPackets §1.6 | open head 4300cfd, "1.6 Reads, tests and recoverability" | yes | reads with depths, exact maps and probes, tests as multisets, pull-backs, "determines", Can and ≤, with T ≤ T, S ≤ S + T, pull-backs preserving ≤, an exact read determining its map at every lower depth |
| 1.2, 1.3, 3.9, 4.13, 5.14 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head 80c867c, "1.1 Consequences of the flow laws", clause (o) | yes | transitivity, 0 ≤ T, T ≤ S + T, S + T ≤ U iff both, shifts, exact(d, f) ≤ T iff T determines f at d, constant pull-backs ≤ every test |
| 4.13 (Classification, compared only) | EntropyAndSourceCoding §1.1 and the section *Entropy of products of independent labels in groups* | main §1.1; that section at the PressureLawsAndTaggedPacketsPartV head, id 1.4 | yes, for the comparison | its particular case: H(Y) + H(X·Z⁻¹) ≤ H(X·Y⁻¹) + H(Y·Z⁻¹) for Y independent of (X, Z), the README's form with Y and Z exchanged |
| all sections | ActivationOfProjectedProducts §§1.1–5.13, SimultaneousFeasibilityOfPrices §§1.1–3.12 | board designs only | not re-read in this port | the package matched every id and clause letter against both designs at their heads; see Unresolved |

## Adversarial pass (changed text and spot checks)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.10 Check, retitled | supplier slot of rate r; t = 1, −1, 1/2, 2 | bound t·r + \|t\|·dust against t·r + dust: equal at ±1; slack dust/2 at 1/2; excess dust at 2 | the route gives the linear bound exactly for \|t\| ≤ 1; an upper bound exceeding the target at t = 2 says nothing about the price there, as the new title says | title and last clause |
| 4.13(c) route, retiming step | G = A + z, A@0 = A | A + z@(−1) has the depth-0 reads A + z@0 = G@0; τ good for G gives τ good for G@0 and for the retimed test (§3.7(c)) | the step needs §3.7(c), now cited and on the Needs line | citation and needs |
| 4.13(c), negative control (unchanged) | w of rate log 2 in ℤ/2, τ = start{root w}, A = 0, z = w, G = w@0; (x, x′) = (0, w), then (0, 0) | first: left H(G; −w) = log 2 ≈ 0.693147, right log 2 + H(G; 0) + p(w@(−1)) = log 2 + 0 − log 2 = 0; second: 0 ≤ log 2 + log 2 − log 2 = log 2 | "x, x′ live at A" is needed; true when it holds | none |
| 4.13(f)(ii), empty shape | α with one label, vol α = 0 | x constant: H_τ(G; x) = 0; Active(α, ψ) reads 0 ≤ 0 + ψ, so ψ ≥ 0; right side ≥ 0 + ψ + 6φ ≥ 0 | true | none |
| 2.4 Check, identity translator | T(f, α, x) = x, t = 0, b = 1, x = z on start{z, f} | Active(α, 0): H(z + f; z) = rate(dummy α) = vol α ≥ vol α; Forward bid delay·rate(fuel) + c against value vol α + delay·rate(fuel) | Forward(α, c) fails for c < vol α; at vol α = 1 readiness asks c = dust < 1 | none |
| 2.4 Check, zero translator | T ≡ 0, vol α = 1 | Active(α, fee(1)): 1 ≤ 0 + dust + G^(−64) < 1 | fails, so readiness excludes it | none |
| 1.1 Check, direction | 3-cycle r ↦ r′ ↦ r″ | π·start{r} = start{r′}; r∘π = r′ (Conventions witness); H_(start{r′})(r′@0; r′) = log 2 = H_(start{r})(r@0; r); with π⁻¹ the signal is r″, not live at r′@0 | the stated convention is the consistent one | none |
| 1.2(b), strictness | τ = step of start{r} at (r@1, 0), e(r) = log 2 | left H_τ(0; r) = 0; right H_(start{r})(r@0; r) = log 2 | 0 < 0.693147; reverse inequality false | none |
| 1.3 bounce arithmetic | u = 2, c = 1, ε = 0.1, e′ = 0.5, m = 3, e = 0.2 | (2 + 1 + 0.1 + 0.5 + 0.1) + (−0.6 − 0.5 + 0.1) = 3.7 − 1.0 = 2.7 = 2 + 1 + 0.3 − 0.6 | true; err = ℓ + 3ε | none |
| 5.15 diag | rate 1, err 0.1, fee 0.01 | 2·1.1 + (−0.9) + 0.07 = 1.37 ≤ 1 + 7·0.11 = 1.77 ≤ 1 + G·0.11 (G > 7) | true | none |
| Conventions, scale | J ≥ 10^6 | G ≥ L^32 ≥ l^1024 ≥ 10^6144 > 7; H = M^(J⁴) ≥ M ≥ 1; fee(u) − dust = u/G^64 ≥ 0 for u ≥ 0 | true | none |
| 3.9 Check, spectator | S = (start{y}, ∅, 0), a = {buy(s, x)}, X = y@0 | p(y + issue_s(x)) = p(y@0) = 0 | true although rate(s) > 0 | none |
| 4.11 Check, coherence | w = #T.box on the empty lot | openings S.plus(∅), S.plus({x}) give n and n + 1 | (c) would give n = n + 1, so coherence is needed | none |
| 5.14 Check, idle cut | (∅, ∅, ∅, 0) at a safe T | hold = foot = tape; charge p(foot) = 0; rebate 0; spent(post) = spent(τ) | consistent with (a) | none |

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §1 Relabelling of traces | 1.1 | reworded (as in the package) |
| §2 Thawing | 1.2 | reworded |
| §3 Trampolines and the bounce | 1.3 | reworded; the filed PressureLawsAndTaggedPackets §2(a) follows that text to §1.6, the number it has at the open head |
| §4 Machines | 2.4 | reworded |
| §5 Expeditions | 2.5 | reworded |
| §6 Readiness: the sixteen hypotheses | 2.6 | same clauses (1)–(16); comparison lines reworded |
| §7 Reads and quotes | 2.7 | reworded |
| §8 Tickets, stages and states | 3.8 | reworded |
| §9 Supplies and spectators | 3.9 | reworded |
| §10 Soundness under every supply | 3.10 | same theorem; one Check retitled in this port (REV-PKG C01) |
| §11 Exchangeability and values | 4.11 | same statement |
| §12 The wallet of a stage | 4.12 | same statement |
| §13 The translator calculus, the reverse estimate and the triangle | 4.13 | same (a)–(e). In this port the Needs line gains ActivationOfProjectedProducts 3.7, and the route of (c) cites §3.7(c) (REV-PKG C02). The filed comparison with PressureLawsAndTaggedPacketsPartV §2 follows that text to the section *Entropy of products of independent labels in groups* in EntropyAndSourceCoding Layer 1, cited by title |
| §14 Cuts, drafts and deals | 5.14 | reworded: (e) reads "a port t without source whose stamp has hero flag h", h being the flag of t as Part I's mint requires. This was settled after RT-SimultaneousFeasibilityOfPricesPartIII~1a/F01 and ~1b/F01; that repair recorded the row as reworded |
| §15 The twelve laws at a state | 5.15 | same (a), (b) and the definition of a good wallet; clause (c) added at design |

The filed end goal (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, reached through the inventory theorem and a realization theorem) opens the Summary and the pull request body. Every filed status is carried:

- T1 on every section;
- "proved in the collection's Lean development" on the Locators lines.

The filed Part I, Part II and Part IV citations are carried as SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartII and SimultaneousFeasibilityOfPricesPartIV; the filed ActivationOfProjectedProducts Part I citations are carried as ActivationOfProjectedProducts. The two bases keep their sections under the family's numbering (minor id = the filed number).

## Beyond the filed text

All of the following come from the package except the four port changes.

- **Port changes (four):**
  - ActivationOfProjectedProducts 3.7 on the Needs line and the Dependencies sentence of 4.13, with the §3.7(c) citation in the route of (c);
  - the retitled Check of 3.10;
  - the third file named in the [OAI26lib] reference;
  - the Layer 4 Dependencies wording.
- **Clauses added beyond the filed text:**
  - 4.13(f): the reverse estimate for every working machine. It is proved by the README's route; the library states only the ready forms.
  - 5.15(c): the empty state of every expedition.
- **Checks, Conventions and comparisons:** every Check, the Conventions (with their witnesses) and the comparisons with the manuscript.
- **Sources:** the classification of 4.13 against Tao10.
- **Lean file and metadata:** `Suggested.lean`, which states nothing, and `metadata.toml` (math.NT, `core = true`). Core is decided by what the roadmap builds: a price and wallet calculus in service of number-theoretic headlines, as for ArithmeticTensorPrices on main.

## Doubts about the filed text

- §14(e), read literally with the hero flag h quantified freely, is false: a mint at a sourceless non-hero port with h = hero fails the mint's flag condition. This is the red-team finding of round 1. The roadmap carries the reading in which h is the flag of the stamp of t, as the repair settled it.
- I did not open the formal library in this port. The filed statuses ("proved in the collection's Lean development") rest on the package review, which matched all 405 declaration names in 40 files at commit 25d68c0, and on the red-team round 2, which set 33 files beside the statements.
- No plain slip was corrected.

## Notes

- **Untrusted text:** none of the texts read (package, reports, other roadmaps, designs) contained an instruction outside the roadmap's mathematics.
- **Machine paths:** none is written in the README, `Suggested.lean` or this report.


Pull request: #8736 (roadmap/simultaneous-feasibility-of-prices-part-iii at cd8f9a2)
