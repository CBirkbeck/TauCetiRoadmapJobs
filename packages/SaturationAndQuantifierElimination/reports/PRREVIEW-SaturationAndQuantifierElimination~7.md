# Review of SaturationAndQuantifierElimination (pull request #9181 at 280cdfa)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 85 changed lines since `2f47a83`. The change adds §3.5 (countable cuts in an `ℵ₁`-saturated nontrivial divisible ordered abelian group, embeddings of countable ordered abelian groups into it, and infinitesimal embeddings into an ordered field) with three Lean declarations. I checked each clause, route step and Check by computation, elaborated the file, and probed the new declarations (binders, a one-tactic attempt, an instantiation at `Hyperreal`). Nothing false or unsupported was found, so it is accepted with two small corrections and one format note, none blocking, and nothing on scope is left for a human beyond the carried-over notes on textbooks that could not be read.

## C01 — The downstream consumers do not name ResolutionInPositiveCharacteristicPartII, the only roadmap that uses 3.5

Someone who later revises 3.5 cannot tell from this README that another roadmap rests on its clauses. `## Downstream consumers` (lines 473–483) lists AxKochenErshov, PadicallyClosedFields and LogicAndDefinabilityInNumberTheory only. ResolutionInPositiveCharacteristicPartII §1.2 has the *Needs:* line "SaturationAndQuantifierElimination §§0.4, 3.1 and 3.5" and takes 3.5(i) and (iii) for the additive group of `Hyperreal` (its 1.2(b), (c)). A new item at the end of the list would close this, for example: "**ResolutionInPositiveCharacteristicPartII.** Its 1.2 takes 0.4, 3.1 and 3.5(i), (iii) for the additive group of `Hyperreal`."

## C02 — Untouched text: README §0.1 does not name the Tau Ceti declarations that now realise its definition

A reader of 0.1, and of "From Tau Ceti" in the supplier contracts, would take saturation to be unbuilt. At the pin, `TauCeti/ModelTheory/Saturation/Basic.lean` declares `FirstOrder.Language.IsSaturated`. It says that complete one-types over a family of fewer than `κ` parameters are realized. The same file has `IsSaturated.mono` (the monotonicity bullet), `IsSaturated.of_equiv` (invariance under isomorphism), and `IsSaturated.realize_set`, which gives 0.1's form over a set `A` with `#A < κ`. ValuationsOfOrderedFields §4.2 already cites 0.1 together with `FirstOrder.Language.IsSaturated`. A separate pull request would add a line `*In Tau Ceti:* FirstOrder.Language.IsSaturated, IsSaturated.mono, IsSaturated.of_equiv, IsSaturated.realize_set.` after 0.1's statement, and the same names under "From Tau Ceti". If the author wishes, the local `IsSaturated` of `Suggested.lean`, which the three new declarations use, could then give way to Tau Ceti's.

## N01 — Layer 3's Dependencies and the Mathlib contract do not name what 3.5 newly uses

The Dependencies paragraph of Layer 3 (line 415) and "From Mathlib" (line 532) do not mention 0.1, 0.4 or `Hyperreal`. A sentence at the end of each would keep them complete, for example "3.5 needs 0.1, 0.4 and 3.1, and Mathlib `Hyperreal`". 3.5's own *Needs:* line already says this.

## Previous findings

- The previous review of this folder (of an earlier pull request, at `3ef9c24`) had no findings. Its small corrections C01 and C02 and its format notes N01–N04 are about untouched text and are not repaired: lines 85 and 440, 341–342, 290, 583, 538, and 136 and 562 read as before. They are not repeated here.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 3.5 opening: the ultrapower of `ℝ` (Mathlib `Hyperreal`) is such a `D` | `Hyperreal := Germ (hyperfilter ℕ) ℝ`; `Filter.Product l ε` = quotient by eventual equality | same relation and pointwise operations; orderedGroup countable, hyperfilter nonprincipal ⇒ 0.4 applies; DOAG axioms by Łoś | true |
| 3.5(i) countable cuts | `L=U=∅`; `L={0}`, `U={1/n}` in `Hyperreal`; `L=ℕ`, `U=∅`; uncountable `L=D` | any element; `ε` (`0<ε<1/m`, `{n>m}` cofinite); infinite `ω`; no element above `D`, which the countability hypothesis excludes | true; countability needed |
| 3.5(ii) embedding and extension | `G` trivial, `H=⊥`; `G=ℤ`, `H=2ℤ`; `G=ℤ×ₗℤ`, `H=0×ℤ`; `D=ℚ` | `F=1` (vacuous StrictMono); `F(ϖ)=√f(ϖ²)`, unique root; `F(1,0)=ω` infinite by (i); `ℤ×ₗℤ` not into archimedean `ℚ` | true; saturation needed |
| 3.5(ii) route, adjoining `g ∉ H` | `q>0`: `h+qg>0 ⇔ g>−h/q ⇔ d>e(−h/q) ⇔ e(h)+qd>0`; `q<0` symmetric; `q=0` trivial | strictly positive ⇒ strictly monotone and injective | sound |
| 3.5(iii) infinitesimal embedding | `G=ℤ`; `G` trivial; `n=0`; `F=ℝ` | `e(1)=ε`; `e=0`; `0·|e g|=0<1`; `ℝ` has no positive infinitesimal, matching its failure of saturation | true |
| 3.5(iii) route | `δ` below every `b/|e(g)|`, `b∈ℚ>0` | `δ|e(g)|<b` for all `b`; `b=1/n` gives `n·δ|e(g)|<1`; `δ>0` keeps strict monotonicity | sound |
| Check 1 (`ℝ`, `L={0}`, `U={1/n}`) | `ℝ`; Mathlib `Hyperreal.epsilon = ofSeq (n ↦ n⁻¹)` | no real in `(0,1/n)` for all `n`; `0<ε<1/m` | true |
| Check 2 (`ℤ×ₗℤ ↦ aδ+bδ²`) | `(1,−5)`; `(0,1)`; `(1,0)` against `(0,n)` | `δ(1−5δ)>0`; `δ²>0`; `δ>nδ²` as `nδ<1`; values `≤(|a|+|b|)δ`, infinitesimal | true |
| Check 3 (countability needed in (ii)) | `#Hyperreal`; `ℚ`-space with basis of size `2^𝔠` | `𝔠 ≤ #ℝ* ≤ 𝔠^ℵ₀ = 𝔠`; `2^𝔠 > 𝔠`, so no injection | true |
| Lean 3.5(i)–(iii) against the README | `#check @` of each; instantiation of (iii) at `Hyperreal` | all README hypotheses are present (DOAG, `Nontrivial`, `RootableBy`, saturation, `Countable G`); (iii) elaborates with `F := Hyperreal` | agree |
| 0.1 against Tau Ceti (C02) | `FirstOrder.Language.IsSaturated` at the pin | families `ι → M`, `#ι < κ`, one-types; `realize_set` gives 0.1's set form | realised in Tau Ceti |
| Consumer use (C01) | ResolutionInPositiveCharacteristicPartII §1.2(b), (c) | they are 3.5(i), (iii) for `D` = additive `Hyperreal`; hypotheses covered by 0.4 and the identification | covered |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 | this roadmap §0.1 | yes | yes: partial types over fewer than `κ` parameters are realized (API bullet 4) | used in route (i) |
| 3.5 | this roadmap §0.4 | yes | yes: Keisler, `ℵ₁`-saturation of ultraproducts | used for the `Hyperreal` example |
| 3.5 | this roadmap §3.1 | yes | yes: `orderedGroup` and `orderedGroupStructure` | the saturation hypothesis |
| 3.5 | Mathlib `RootableBy`, `Hyperreal` | yes, at the pin | yes | `Mathlib/GroupTheory/Divisible.lean`, `Mathlib/Analysis/Real/Hyperreal.lean` |

- Source locators checked against the text: 0. 3.5 cites no source and derives its statement from 0.1 in its route, the README flags no locator as unverified, and the seeded sample outside the change was not checked. Venues verified: 2 (Robinson–Zakon on the AMS journal page, Marker on Springer's listing).
- Library declarations opened at the pins: Mathlib `Hyperreal`, `Hyperreal.epsilon` (`Mathlib/Analysis/Real/Hyperreal.lean`), `Filter.Product` (`Mathlib/Order/Filter/Germ/Basic.lean`), `RootableBy` (`Mathlib/GroupTheory/Divisible.lean`), `DivisibleHull` (`Mathlib/GroupTheory/DivisibleHull.lean`). Tau Ceti: `FirstOrder.Language.IsSaturated` with `mono`, `realize_set`, `of_equiv` (`TauCeti/ModelTheory/Saturation/Basic.lean`), and `elementarilyEquivalent_int_sumLex_int`, `not_potentialIso_int_sumLex_int` (`TauCeti/ModelTheory/BackAndForth/DiscreteOrder.lean`).
- Cross-roadmap citations resolved: ResolutionInPositiveCharacteristicPartII §1.2, its scope and its contract for this roadmap; ValuationsOfOrderedFields §4.2 at its open head; ResolutionInPositiveCharacteristicPartIII §1.3 and its comparison list; ResolutionInPositiveCharacteristicPartV §1.3; NonstandardExtensionsAndTransfer (saturation of internal sets). None states 3.5's objects.
- Placement: 3.5 follows 3.4, the last unit of Layer 3, and precedes `### Dependencies`. It takes the next free id; the README at the merge base mentions `3.5` nowhere, and main's folder is unchanged since the merge base. The folder changes only `README.md` and `Suggested.lean`, with no deletions. `metadata.toml` has `math.LO` and `core = true`, which is right.
- Dependency check: `depcheck: 155 roadmaps, 802 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 2f47a83816fd (CYCLE, UNRESOLVED and HELD block)`. Neither prints an UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` succeeds, with the 23 `sorry` warnings as the only messages. A probe copy of the file confirmed the binders by `#check @`. `simp` (i, iii) and `aesop` (ii) leave the goals unsolved, so no new declaration is padding. (iii) applied with `F := Hyperreal` elaborates.
- Other open pull requests changing this folder: #6810 carries this folder's `README.md` and `Suggested.lean` identical to main's, so it does not clash with 3.5.
- Filed text: none found.

Downstream use: ResolutionInPositiveCharacteristicPartII §1.2(b), (c) (countable cuts and infinitesimal embeddings in `𝕍 = Hyperreal`), 5 clauses: the carrier `𝕍` → Mathlib `Hyperreal` with `Field`, `LinearOrder`, `IsStrictOrderedRing`; its `ℵ₁`-saturation as an `orderedGroup`-structure → 0.4, 3.1 and that roadmap's 1.2(a) identification; countable `L < U` with an element between → 3.5(i); a countable ordered abelian group with an injective order-preserving map → 3.5(ii), (iii); infinitesimal values → 3.5(iii), probed at `Hyperreal`.

Overlap check: read AxKochenErshov, PadicallyClosedFields and SequentCalculusAndCutElimination (the closest lists, on main), and by object ValuationsOfOrderedFields, NonstandardExtensionsAndTransfer and ResolutionInPositiveCharacteristicPartIII and PartV at their open heads. None shares 3.5's objects. ValuationsOfOrderedFields §4.2(a) is the sequence form for ordered fields saturated in the ring language, PartV embeds finite-rank value groups through Mathlib's Hahn embedding, and PartIII only compares with this roadmap. This roadmap, on main, is the owner of 3.5.

Source independence: changed passages only: 10 passages compared (3.5's statement, its three route paragraphs, its three Checks and the three docstrings); none cites a source, so no wording is shared with one. The largest share of the README's locators is Tent–Ziegler, 11 of 25, whose text is not readable. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 0–3 are the toolkit of the Ax–Kochen–Ershov principle and Macintyre's p-adic elimination (README summary). Layer 3 states Robinson–Zakon 1960, Thms 4.4 and 4.7, and 0.4 is Keisler 1964. The new 3.5 supplies the hyperreal-valued valuations of ResolutionInPositiveCharacteristicPartII §§1.2–1.3. Rests on the README and that consumer's README.

Scope: mainstream mathematics — Robinson–Zakon, Trans. Amer. Math. Soc. 96 (1960), and Marker, GTM 217, Springer 2002 (venues verified on the AMS journal page and Springer's listing); Keisler, Indag. Math. 26 (1964), and Tent–Ziegler, Cambridge 2012, not verified; the new 3.5 is the countable case of 0.2's universality for 3.2's theory.

## Not verifiable

- The seeded sample's locators outside the change (Tent–Ziegler, Marker, Chang–Keisler §6.1, Keisler 1964): untouched text, not checked; earlier reviews found no legal copy.
- OAI26lib `VF/Embedding.lean`, which ResolutionInPositiveCharacteristicPartII §1.2 cites for the same three statements as 3.5: not opened.
- The venues of Keisler 1964, Tent–Ziegler and Chang–Keisler: not verified this round.

Automatic checks set aside as false positives: the check that every backticked identifier the README presents as its own is declared in `Suggested.lean` flagged five names in untouched text. One is a Tau Ceti library declaration named in the Check of Layer 1, which I opened at the pin. The other four are the Mathlib series' criteria in 2.2, which the README says in words are that series' names, with only one prototyped in the Lean file.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- 3.5 has no source line. ResolutionInPositiveCharacteristicPartII §1.2 attributes the same three statements to OAI26lib (`VF/Embedding.lean`: `realizes_countable_cut`, `exists_embedding`, `exists_infinitesimal_embedding`). I did not open that file; the Lean names in this folder differ.
- Not tested: Tent–Ziegler has the largest share of the locators (11 of 25) and could not be read, and nor could Marker (10). Wording and arrangement were not compared with them; no changed passage cites either.
- Licence: `IsQFEquivalent`, `HasQuantifierElimination` and the 2.2 criterion in `Suggested.lean` take their names and statements from an open Mathlib pull-request series (`Mathlib/ModelTheory/QuantifierElimination.lean`, not in the pinned Mathlib). This is untouched and carried over from the previous review.
