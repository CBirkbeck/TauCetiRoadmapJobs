# FIX-DESIGN-InterpolationAtRetainedPlacesPartII~3

Repair of the design of InterpolationAtRetainedPlacesPartII after the review REV-DESIGN-InterpolationAtRetainedPlacesPartII~2 (two findings, F01 and F02; no small corrections, no format notes). The review's body also calls them R01 and R02. Files changed: `packages/InterpolationAtRetainedPlacesPartII/design/README.md` and `packages/InterpolationAtRetainedPlacesPartII/design/plan.json`. `sources.toml` is unchanged. The review's `## For the human reviewers` section was read and left as it is.

## F01 (P2) — applied

Mathlib contract under `## Exact supplier contracts`, old: "the algebraic integers of K all of whose images under ring maps K → A have norm at most B form a finite set". New: "for a number field K, a real B and an algebraically closed normed field A that is a normed ℚ-algebra (…; ℂ is one), …", plus the ℂ_2 counterexample showing why the ℚ-algebra hypothesis is needed. The contract adds "with A = ℂ" for the use in 3.19(a).

Evidence. At the pinned Mathlib, `Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean`, lines 91–92 declare `{K} [Field K] [NumberField K]` and `{A} [NormedField A] [IsAlgClosed A] [NormedAlgebra ℚ A]`, and `finite_of_norm_le (B : ℝ)` is at line 109. Without the normed ℚ-algebra hypothesis the claim is false. In ℂ_2, ‖2^k‖ = 2^(−k) ≤ 1 for every k ≥ 0, so with K = ℚ and B = 1 the set is infinite. A normed ℚ-algebra has ‖q·1‖ = |q|, so ‖2‖ = 2 and only ±1 and 0 remain. ℂ satisfies the hypothesis through `normedAlgebraRat` (`Mathlib/Analysis/Normed/Module/Basic.lean:374`), and the library applies the theorem as `finite_of_norm_le K ℂ` (for example `NumberTheory/NumberField/Units/Basic.lean:165`).

Pattern. The route of 3.19(a) also names the declaration. It now says "applied with its target field ℂ … with bounded complex conjugates". `## Scope and ownership` says "bounded conjugates" in the classical (complex) sense, which is true, so it is unchanged. `NumberField.Embeddings.card` (`[Field A] [CharZero A]` at line 44, `[IsAlgClosed A]` at line 58, the theorem at line 61) was checked against its contract, which is right. plan.json holds no text on this declaration.

## F02 (P2) — applied

4.22 gains clause (d), *the general form*: for every number field K with a kit and finite L, J (L may be empty), bound is monotone, 4.21(b) holds, and 4.22(a)–(b) hold for every σ ∈ Gal(K/ℚ). The first three blurring laws hold over every field and the coordinate law over every number field. (a)–(c) stay as filed and are said to be the case K Galois, L nonempty. (d) has its own route, a ℚ(∛2) Check, and status (a)–(d) T1. The Layer 4 introduction gains one sentence naming this exception. plan.json 4.22 mirrors this (statement, hypotheses, the prerequisite RestrictionSpacesOfStations §1.4, the locator, a test).

Evidence (OAI26lib at commit 25d68c0, worker extractions):
- `AM/Supply/Tempo.lean`: the variables are `{K L J : Type} [Field K] [NumberField K]` (line 18). `fits_scalar` (lines 27–28), `Room` (42–46), `curtain` and `curtain_ge` (48–54) carry no hypothesis beyond these, and `Room.size` adds only `[Fintype J] [Fintype L]` (56–60). There is no `IsGalois` and no `Nonempty L`.
- `AM/Supply/MuteSign.lean`: `Blurred`, `blurred_zero` and `blurred_multiple` are stated over `[Field K]` (18–30), `Blurred.act` adds only `[Fintype L]` (32–35), and `blurred_coord` adds `[NumberField K] [Fintype J]` (46–50).
- The suppliers are also general. RestrictionSpacesOfStations §§1.1 and 1.4 (#9131) are stated for a number field. RestrictionSpacesOfStationsPartII §1.3(a) defines act "for a field K and a finite type L", and §1.3(b) defines the surcharge bounds for a number field with a kit. InterpolationAtRetainedPlaces §2.10 (board design at b0e679d) defines Fits for a kit and finite L, its K being any number field (its Conventions).

Pattern repaired. The same restriction covered two more laws on coordinates in Layer 4:
- the monotonicity of bound in 4.20(a): `AM/Supply/Ensemble.lean`, `bound`, `fits_mono` and `bound_mono` (lines 19–35), stated before the `[PrismAPI] [IsGalois ℚ K] [Fintype L] [Fintype J]` of line 37;
- 4.21(b): `AM/Supply/Steps.lean`, `coherent_zero` and `form_zero` (lines 45–54), which omit `IsGalois` and `Nonempty L`.

Both are carried in 4.22(d) and named in the Layer 4 introduction. Their filed statements in 4.20 and 4.21 are unchanged.

Not changed: the marks, batches, rollers, looms, discounts, the guest ceiling and the supplies. They use tags (PrismAPI with `IsGalois`), desks, or the count #Gal(K/ℚ) = D, and their sources assume these too.

## Checks run

Dependency check, after the edits:

```text
candidate: InterpolationAtRetainedPlacesPartII is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartV (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 808 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

Section check, after the edits:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); GlobalAndLocalRegisters (#9167 at e7d3cee); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1)
sections: 0 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The one new needs item is RestrictionSpacesOfStations §1.4 on the *Needs:* line of 4.22. It exists at #9131 (6d21986) as "1.4 Kits", and it states kits for every number field K, which is what (d) uses.

`#check @` binder check: the design has no `Suggested.lean`, so nothing was elaborated. The Formal statements paragraph already keeps 4.22 in the README only ("blurring 4.22(c) and every other statement"), and (d) is a README statement.

Ownership: `roadmaps grep -i --readme-only 'blurred by'` finds no match on main or in any open roadmap pull request. The general laws of 4.22(d) are this roadmap's own: filed §22 places rooms, curtains and blurring here.

## Adversarial pass on the changed statements

| Statement | Instances tried | Values computed | Result / change |
| --- | --- | --- | --- |
| Contract of `finite_of_norm_le` (F01) | K = ℚ, B = 1 with A = ℂ and with A = ℂ_2; K = ℚ(i), A = ℂ, B = 1; B = −1 | In ℂ the integers of norm ≤ 1 are {−1, 0, 1} (3). In ℂ_2, ‖2^k‖ = 2^(−k): 1, 0.5, 0.25, … all ≤ 1, so the set is infinite. In ℚ(i): {0, ±1, ±i} (5). B = −1: ∅ | The normed ℚ-algebra hypothesis excludes ℂ_2 (‖2‖ = 2 is forced). Added |
| 3.19(a) remark with A = ℂ | ℂ: `normedAlgebraRat`, algebraically closed | For K = ℚ, r = 1 the integers with \|x\| ≤ e ≈ 2.718 are {0, ±1, ±2}, the b and b·a of the Check "A computed menu" | Consistent with that Check. Remark made precise |
| 4.22(d): bound is monotone | ℚ, kit (1), x = 2 at w = 0, log 2, 1 | 2 ≤ 1 false; 2 ≤ 2 true; 2 ≤ 2.718 true | True upward only, as stated |
| 4.22(d): 4.21(b) in general | L = ∅; J = ∅; K = ℚ(∛2), y = 5 | The empty vector on both sides; 1·y − 0 = y; 1·5 − 0 = 5 | True |
| 4.22(d): (a) in general | ℚ, kit (1) (surcharge = 1), x = 1, v = 0, d = 2; d = 0 | \|2·1\| = 2 ≤ e^(0 + log 2 + 2) = 2e² ≈ 14.78; with d = 0 the coordinate 0 ≤ e^(0 + 0 + 2) | True |
| 4.22(d): (b) with J = ∅ | ℚ, kit (1), d = 1, v = q = 0, y = 1, g = 0 and g = 1 | curtain = 0 + 2 + log 1 + g + 10, and curtain − g − 4 = 8. form = 1 ≤ e^8 ≈ 2981 | True. log(#J + 1) = 0 here |
| 4.22(d): blurring over a field | K = 𝔽_2, m = 2 (= 0 in K); K = ℚ, m = 0 | Blurred by 2 over 𝔽_2 means A = 0; n·A = 0 for 2 \| n; act(0)x = 0 ∈ 0·O_K^L = {0}. Over ℚ, m = 0 means A = 0, 0 \| n forces n = 0, and the coordinates divisible by 0 are 0 | True. Junk values agree |
| 4.22(d): coordinate law, non-Galois K | ℚ(∛2), A = (2), m = 2, x = 3 | columns = 6 = 2·3, divisible by 2. A = (1): 3, and 3/2 ∉ O_K | True; negative control holds |
| Check "A field that is not Galois" | ℚ(∛2): Aut, degree, form, #coords at #I = #L = 1 | #Aut = 1 < 3 = [K : ℚ]. form = 2·1 − act((1))(2) = 0. #coords = 1·1·1·3 = 3 against #I·C·D = 1·3·3 = 9 | Separates the laws (no Galois needed) from 4.24's count (Galois needed) |
| 4.24 count (unchanged, recomputed) | ℚ(i), #I = #L = 1 | #Gal = 2 = D; #coords = 1·2·1·2 = 4 = #I·C·D = 1·2·2 | Still needs K Galois; correctly left under the layer's hypotheses |
| "Gal(K/ℚ) of order at most [K : ℚ]" in (d) | ℚ(∛2); ℚ(i) | 1 ≤ 3; 2 ≤ 2 | True |

The other Checks of 4.22 were recomputed against (d) and agree with it. "The log(#J + 1) term is needed" (over ℚ, which is Galois with L nonempty) and "Blurring by 2 over ℤ" are cases of (d).

## Notes for the maintainer

- No id changes. 4.22 keeps its number and its clauses (a)–(c), and gains (d). No name that another roadmap cites changed.
- 4.21(a) (fresh inputs) has no Galois hypothesis in its source (`AM/Supply/Steps.lean`, line 26 against line 43). It needs `Nonempty L` and Grading, and it is a statement about desks, not a law on coordinates. It is left under the filed Layer 4 hypotheses. Its unused Galois hypothesis is at most a small correction.
- Ownership against open pull requests was checked through the brief's tools (the `roadmaps grep` above). The InterpolationAtRetainedPlaces design was read at its board head b0e679d.

## Beyond the filed text

- 4.22(d), the general form of the laws of 4.22, with the monotonicity of bound (4.20(a)) and 4.21(b) in the same generality, its route, its locators, and the Check "A field that is not Galois (d)".
- One sentence in the Layer 4 introduction naming 4.22(d) as the exception to the layer's standing hypotheses.
- The Mathlib contract of `NumberField.Embeddings.finite_of_norm_le` now carries the declaration's hypotheses and a counterexample showing why the normed ℚ-algebra hypothesis is needed.

## Filed text

| Filed section | Here | Comparison |
| --- | --- | --- |
| 19 | 3.19 | reworded (as before). Only the route's remark on Mathlib changed (target field ℂ named); the statements (a)–(c) are unchanged |
| 22 | 4.22 | (a)–(c) reworded as before, unchanged. (d) added beside them as the general form they follow from (F02); not a departure, the filed statements stay targets |
| Layer 4 standing paragraph (unnumbered) | Layer 4 introduction | The filed hypotheses (K Galois, L finite nonempty, the scenery setting for constructions allowing empty L) are kept word for word. One sentence is added naming the more general 4.22(d) |
