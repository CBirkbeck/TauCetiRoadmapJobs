# Review of SaturationAndQuantifierElimination (pull request #9181 at 776b120)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 85 changed lines since `2f47a83`. The folder is unchanged since the head the previous review read; the change is §3.5 (countable cuts in an `ℵ₁`-saturated nontrivial divisible ordered abelian group, embeddings of countable ordered abelian groups into it, infinitesimal embeddings into an ordered field) with three Lean declarations. I recomputed each clause, each step of the route and each Check, elaborated the file, and probed the three declarations (binders, a one-tactic attempt, an instantiation at `Hyperreal`). Nothing false or unsupported was found: accepted, with two small corrections and one format note, none blocking. Nothing new is left for a human beyond the carried-over notes on textbooks that could not be read.

## C01 — The downstream consumers do not name ResolutionInPositiveCharacteristicPartII, the only roadmap that uses 3.5

Someone who later revises 3.5 cannot tell from this README that another roadmap rests on it. `## Downstream consumers` (lines 473–483) lists AxKochenErshov, PadicallyClosedFields and LogicAndDefinabilityInNumberTheory only, while ResolutionInPositiveCharacteristicPartII §1.2 has the *Needs:* line "SaturationAndQuantifierElimination §§0.4, 3.1 and 3.5" (its README line 77) and lists clauses (i)–(iii) of 3.5 in its supplier contract (line 819). A new item at the end of the list would close this, for example: "**ResolutionInPositiveCharacteristicPartII.** Its 1.2 takes 0.4, 3.1 and 3.5 for the additive group of `Hyperreal`."

## C02 — Untouched text: README §0.1 does not name the Tau Ceti declarations that now realise its definition

A reader of 0.1 and of the Tau Ceti supplier contract would take saturation to be unbuilt. At the pin, `TauCeti/ModelTheory/Saturation/Basic.lean` declares `FirstOrder.Language.IsSaturated` (complete one-types over a family of fewer than `κ` parameters are realized), with `IsSaturated.mono`, `IsSaturated.of_equiv` and `IsSaturated.realize_set`, the last being 0.1's form over a set `A` with `#A < κ`. A separate pull request would add an `*In Tau Ceti:*` line with those names after 0.1's statement. This pull request need not touch it.

## N01 — Layer 3's Dependencies and the Mathlib contract do not name what 3.5 newly uses

The Dependencies paragraph of Layer 3 (lines 415–417) and the Mathlib supplier list (line 532) mention neither 0.1, 0.4 nor `Hyperreal`. A sentence at the end of each, such as "3.5 needs 0.1, 0.4 and 3.1, and Mathlib `Hyperreal`", would keep them complete; 3.5's own *Needs:* line already says it.

## Previous findings

- The previous review (at `280cdfa`) had no findings. Its C01, C02 and N01 are not repaired, the folder being unchanged since that head, and are repeated above as C01, C02 and N01. None blocks.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.5 opening: ultrapower of `ℝ` on `ℕ` is such a `D`; `Hyperreal` is it | Mathlib `Hyperreal := Germ (hyperfilter ℕ) ℝ`; 0.4's hypotheses | language countable; hyperfilter nonprincipal on `ℕ`, so not countably complete; divisible, nontrivial by Łoś | true |
| 3.5(i) countable cuts | `L=U=∅`; `U=∅`; `L={0}`, `U={1/n}`; finite `L₀<U₀` | any point; a point above `max L₀` (no endpoints); `ε`; midpoint `(max L₀+min U₀)/2` by divisibility | finitely satisfiable; true |
| 3.5(i), saturation dropped | `D=ℝ`, `L={0}`, `U={1/n}` | no real in `(0,1/n)` for all `n` | hypothesis needed |
| 3.5(ii) extension | `G` trivial; `G=ℤ`, `H=2ℤ`; `G=ℤ×ₗℤ`, `H=0×ℤ`; `D=ℚ`; `D` trivial | `F=1`; `F(1)=f(2)/2`; `F(1,0)` above all `f(0,n)` by (i); no map into archimedean `ℚ`; none into trivial `D` | true; saturation and nontriviality needed |
| 3.5(ii) route, adjoining `g∉H` | `q>0`, `q<0`, `q=0` | `h+qg>0 ⇔ g>−h/q ⇔ d>e(−h/q) ⇔ e(h)+qd>0`; mirrored; `e(h)>0`; well defined as `g∉H`, `H` a `ℚ`-subspace | sound |
| 3.5(ii) route, hull step | `h/n>0` in the hull | `⇔ h>0 ⇔ f(h)>0 ⇔ f(h)/n>0` in torsion-free divisible `D` | sound |
| 3.5(iii) | `G` trivial; `G=ℤ`; `n=0`; `F=ℝ` | `e=0`; `e(1)=δ·e₀(1)`; `0·|e g|=0<1`; `ℝ` not saturated (Check 1), no positive infinitesimal | true |
| 3.5(iii) route | `L={0}`, `U={b/|e(g)|}` countable, positive | `0<δ<b/|e(g)|` gives `δ|e(g)|<b`; `b=1/n`: `n·δ|e(g)|<1`; `δ>0` keeps strictness | sound |
| Check 1 | `ℝ`; `Hyperreal.epsilon` | `(0,1/n)` has empty intersection in `ℝ`; `0<ε<1/m` off a finite set | true |
| Check 2 | `(1,−5)`, `(0,1)`, `(1,0)` vs `(0,n)` | `δ(1−5δ)>0`; `δ²>0`; `δ−nδ²=δ(1−nδ)>0`; in `ℝ`, `n·(0,1)<(1,0)` contradicts archimedean | true |
| Check 3 | `#Hyperreal`; `ℚ`-space of dimension `2^𝔠` | `𝔠 ≤ #ℝ* ≤ 𝔠^ℵ₀ = 𝔠 < 2^𝔠` | true |
| Lean (i)–(iii) against README | `#check @` of each; (iii) at `F := Hyperreal` | `Nontrivial`, `RootableBy D ℕ`, `IsSaturated (ℵ_ 1)`, countability of `L`, `U`, `G` all present; elaborates | agree |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 | this roadmap §0.1 | yes | yes: finitely satisfiable partial types over fewer than `κ` parameters are realized | route (i) |
| 3.5 | this roadmap §0.4 | yes | yes: Keisler; nonprincipal ultrafilters on `ℕ` give `ℵ₁`-saturation | the `Hyperreal` sentence |
| 3.5 | this roadmap §3.1 | yes | yes: `orderedGroup`, `orderedGroupStructure` | the hypothesis |
| 3.5 | Mathlib `RootableBy`, `Hyperreal` | yes, at the pin | yes | `Mathlib/GroupTheory/Divisible.lean`, `Mathlib/Analysis/Real/Hyperreal.lean` |

- Source locators checked against the text: 0. 3.5 cites no source and derives its statement from 0.1 in its route; the README flags no locator as unverified; the seeded sample lies wholly in untouched text.
- Library declarations opened at the pins: Mathlib `Hyperreal`, `Hyperreal.epsilon`, `RootableBy`; Tau Ceti `FirstOrder.Language.IsSaturated`, `mono`, `realize_set`, `of_equiv` (`TauCeti/ModelTheory/Saturation/Basic.lean`), `elementarilyEquivalent_int_sumLex_int` (`TauCeti/ModelTheory/BackAndForth/DiscreteOrder.lean`).
- Cross-roadmap citations resolved: 4 in ResolutionInPositiveCharacteristicPartII (its §1.2 *Needs:*, Layer 1 Dependencies, scope and supplier contract), all to §§0.4, 3.1, 3.5 as they stand. A search of the open heads and main for the objects of 3.5 found one neighbour, ValuationsOfOrderedFields §4.2 (the sequence form for `Hyperreal`), a special case and no second owner.
- Placement: 3.5 follows 3.4 and precedes `### Dependencies`; 85 insertions, no deletion; nothing outside the pull request's own folders changes; `metadata.toml` unchanged with `core = true`.
- Dependency check: `depcheck: 164 roadmaps, 886 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 2f47a83816fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 23 `sorry` warnings and nothing else. On a probe copy, `simp` makes no progress on (i), `simp`/`aesop` leave (ii) open, `simp` and the zero map leave (iii) open (`StrictMono 0` remains): none is padding.
- Fingerprints: no unit of this folder changes fingerprint.
- Filed text: none found.

Downstream use: ResolutionInPositiveCharacteristicPartII §1.2(b), (c), 5 clauses: carrier `Hyperreal` → Mathlib; its `ℵ₁`-saturation as an ordered group → 0.4, 3.1; countable `L<U` with a point between → 3.5(i); countable ordered group embedded → 3.5(ii); infinitesimal values → 3.5(iii), instantiated at `Hyperreal`.

Overlap check: read AxKochenErshov, PadicallyClosedFields, SequentCalculusAndCutElimination, and by object ValuationsOfOrderedFields at its open head; nothing shared. This roadmap owns 3.5. The other open pull request that carries this folder merges cleanly with this one.

Source independence: changed passages only: 10 passages compared (3.5's statement, three route paragraphs, three Checks, three docstrings); none cites a source, so none shared. Largest share Tent–Ziegler, 11 of 25 locators, text not readable. No layer added, removed or reordered: arrangement not compared.

Research link: Layers 0–3 are the toolkit of the Ax–Kochen–Ershov principle and Macintyre's p-adic elimination (README summary); Layer 3 states Robinson–Zakon 1960, and 0.4 is Keisler 1964. The new 3.5 supplies the hyperreal-valued valuations of ResolutionInPositiveCharacteristicPartII §1.2. Rests on the README and that consumer's README.

Scope: mainstream mathematics — Robinson–Zakon, Trans. Amer. Math. Soc. 96 (1960), and Marker, GTM 217, Springer 2002 (venues verified on the AMS journal page and Springer's listing); Keisler, Indag. Math. 26 (1964), and Tent–Ziegler, Cambridge 2012, not verified; the new 3.5 is the countable case of 0.2's universality for 3.2's theory.

## Not verifiable

- The seeded sample's locators (Tent–Ziegler, Marker, Chang–Keisler §6.1): untouched text; earlier reviews found no legal copy, and none was looked for again.
- The external Lean development that ResolutionInPositiveCharacteristicPartII §1.2 names for the same three statements: not opened.

Automatic checks set aside as false positives: the check that every backticked name the README presents as its own is declared in `Suggested.lean` flagged five names, all in untouched text. One is a Tau Ceti library declaration, which exists at the pin; the other four are criteria of the Mathlib quantifier elimination series, which the README says are that series' names.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- 3.5 has no source line; its statement is derived in its route from 0.1. ResolutionInPositiveCharacteristicPartII §1.2 attributes the same three statements to an external Lean development that I did not open; the Lean names in this folder are its own.
- Not tested: Tent–Ziegler has the largest share of the locators (11 of 25) and could not be read, nor could Marker. No changed passage cites either.
- Licence: `IsQFEquivalent`, `HasQuantifierElimination` and the 2.2 criterion in `Suggested.lean` take names and statements from an open Mathlib pull-request series, not in the pinned Mathlib. Untouched, carried over from earlier reviews.
