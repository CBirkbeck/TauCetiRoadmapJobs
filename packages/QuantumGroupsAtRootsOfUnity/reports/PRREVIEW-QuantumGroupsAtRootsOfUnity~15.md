# Review of QuantumGroupsAtRootsOfUnity (pull request #3300 at ab055b5)

**Verdict:** accepted

**Summary.** Accepted: no finding. Since the previous review of `482f5e6` the folder changed by three import lines of `Suggested.lean`, which follow module moves of the new Tau Ceti pin; the file elaborates with its 19 `sorry` warnings and nothing else, and no statement changed. The new pin does make one sentence of the module docstring out of date (it now has a linear Temperley–Lieb category), and the description still calls the TemperleyLieb evaluation functors an open extension although they are on main: two small corrections, with one format note carried over, none blocking. The question on ampleness in 7.1 and three points for the human reviewers stand.

## C01 — The module docstring says a linear Temperley–Lieb category "is not at the pins"; at the new pin it is

The last sentence of the module docstring of `TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/Suggested.lean` (line 95) gives as the reason for not stating the equivalences of 10.4–10.7 that they "need a linear Temperley–Lieb category, which is not at the pins". That was true at the pin the previous review read and is false at this one: the pinned Tau Ceti now has `TauCeti.TLCat R δ` (`TauCeti/Algebra/TemperleyLieb/Category.lean`) with `MonoidalCategory` and `MonoidalLinear R` instances (`TauCeti/Algebra/TemperleyLieb/Category/Monoidal.lean`), and the monoidal structures on `Karoubi C` and `Mat_ C` (`TauCeti/CategoryTheory/Monoidal/Envelope/Karoubi/Basic.lean`, `.../Mat/Basic.lean`). A reader is told a carrier is missing that an implementer can import.

What is still missing is narrower. The README's 10.4–10.5 are statements about the specific functor `Γ̃`, the extension of TemperleyLieb §8.4's evaluation functor `Γ`, and no functor out of `TLCat` into `TauCeti.FGComoduleCat` is at the pin (no file outside `TauCeti/Algebra/TemperleyLieb/Category*` mentions `TLCat`); 10.4 further needs the tilting subcategory. The smallest repair is to replace the reason by that one: the comparisons need TemperleyLieb §8.4's evaluation functor (and, for 10.2–10.4 and 10.6–10.7, `Tilt_q` and the determinant-graded category), which are not at the pins. Alternatively, the existence form the file already uses for 9.3–9.5 is now writable for 10.5: the following elaborates at the pin with `sorry` as its only warning, and would state the characteristic-zero equivalence without `Γ`:

```lean
theorem probe (K : Type u) [Field K] [CharZero K] :
    ∃ e : Idempotents.Karoubi (Mat_ (TauCeti.TLCat K (-2 : K))) ≌
        TauCeti.FGComoduleCat.{u, u, u} K (TauCeti.SpecialLinear.coordinateHopfAlgebra K 2),
      Nonempty e.functor.Monoidal :=
  sorry
```

Whether to add it is the author's choice (see the note to the human reviewers); the sentence should be corrected either way.

## C02 — The description still calls TemperleyLieb §§8.1–8.6 an open extension; they are on main

The description says "TemperleyLieb Layers 3, 4 and 7 … and §§8.1–8.6 of its open extension (the evaluation functors)", and earlier "the TemperleyLieb extension https://github.com/TauCetiProject/TauCetiRoadmap/pull/3796 … supplies only the evaluation functors". TemperleyLieb's README on main now has the six sections 8.1–8.6 under the titles this README cites (monoidal extension along `Mat_` and `Karoubi`, comodule categories and the central involution, twisting, the `SL₂` evaluation functor, `δ = +2`, the determinant-graded category and the even part). The text that would be right: "TemperleyLieb Layers 3, 4, 7 and §§8.1–8.6 (the evaluation functors)", and "TemperleyLieb §§8.1–8.6 supply only …". Only ReductiveGroups §10A.2 is still defined by an open revision alone. The description also does not mention that the imports of `Suggested.lean` were renamed after the pins moved; a clause would do.

## N01 — In the `B₂` Check of 0.3, "with `ω₁` long" should read "with `α₁` long"

Unchanged (line 274). A fundamental weight is not long or short, and the inequality depends on the reading: with `α₁` long the alcove at `ℓ = 7` is `2a + b ≤ 3` (six weights, as stated); with `α₁` short it would be `a + 2b ≤ 3`.

## Questions for the author

- 7.1, ampleness (carried over; the text is unchanged): for which `q` does Kaneda 2000 prove `H^i_q(μ) = 0` for `μ` far inside the chamber, and does that proof avoid Kempf vanishing? The item gives no route for even order; Ryom-Hansen §1.6 says only that Kaneda filled the gap, and Kaneda's papers are behind a paywall, so I could not check.

## Previous findings

The previous report had no finding (R); its other remark:

- N01 — not repaired: "the alcove is `2a + b ≤ 3` for `aω₁ + bω₂`, with `ω₁` long" (written again above as N01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| `coxeterNumber` (`b.flip.height (highestShortRoot b) + 1`; uses the renamed `HighestRoot.Basic`) | `A₂`, `B₂`, `G₂` | `θ_s^∨` in simple coroots: `(1,1)`, `(2,1)`, `(2,3)`; heights 2, 3, 5; `h` = 3, 4, 6. Pin's `|Φ|/r`: 6/2, 8/2, 12/2 | agrees |
| `qWeylDimension` via `TauCeti.laurentQuantumInteger` (renamed `Laurent.Basic`) | `A₁`, `λ = n`, `ℓ = 5`, `q = e^(iπ/5)` | `d_n = [n+1]`: `[4] = sin(4π/5)/sin(π/5) = 1 = [1]`; `[5] = 0` on the wall `n = ℓ − 1` | agrees with 0.4 |
| `semisimplification` docstring: no rigid, pivotal or braided instances on `TauCeti.MonoidalQuotient` (renamed `Envelope.Quotient.Basic`) | instances in the module at the pin | found: `MonoidalPreadditive`, `MonoidalLinear S`; no pivotal, rigid, braided | docstring still true |
| Docstring: "a linear Temperley–Lieb category … not at the pins" | old pin, new pin | old Tau Ceti pin: 0 files under `Algebra/TemperleyLieb/Category`; new pin: `TLCat` with monoidal linear instances; scratch statement of C01 elaborates | false at this pin: C01 |
| Description: "§§8.1–8.6 of its open extension" | TemperleyLieb README on main | headings 8.1–8.6 present on main | out of date: C02 |

The rows for the untouched statements stand as in the previous review, of `482f5e6`.

- The change: 3 import lines of `Suggested.lean` (`HighestRoot` → `HighestRoot.Basic`, `QuantumInteger.Laurent` → `Laurent.Basic`, `Envelope.Quotient` → `Envelope.Quotient.Basic`); all 22 imported `TauCeti.*` modules exist at the pin; no declaration, docstring or README line changed. No file outside the folder differs from the base beyond the merge of main.
- Elaboration: `Suggested.lean` elaborates with 19 `sorry` warnings and nothing else; no `set_option`, no sorried data. No statement changed, so the one-tactic probe and the comparison of elaborated types of the earlier reviews stand.
- Library declarations opened at the pin: 6 (`TauCeti.TLCat` and its monoidal instances; the `Karoubi` and `Mat_` monoidal instances; `TauCeti.laurentQuantumInteger`; the instances on `TauCeti.MonoidalQuotient`; `height_highestRoot_add_one_eq_natCard_div_card_support` in `TauCeti/LinearAlgebra/RootSystem/HighestRoot/CoxeterNumber.lean`).
- Source locators checked this round: none (no README passage changed; the seeded sample falls in no changed passage).
- Cross-roadmap citations resolved again: TemperleyLieb §§8.1–8.6 on main (six headings present); ReductiveGroups §10A.2 at the head of its open revision (present). No id cited here is dropped by an open pull request; no other open pull request changes this folder; no citation or Lean name unresolved.
- Dependency check output: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head (one note on form, the bare `import Mathlib`, not raised).

Overlap check: read TemperleyLieb (main), KacMoodyPartII, QuantumEnvelopingAlgebras (main; its open revisions drop no id cited here), SpidersAndWebs; nothing shared beyond what the earlier reviews settled (the Temperley–Lieb comparisons and the type-1 comparison at `q = 1` are owned here; the evaluation functors by TemperleyLieb; the integration equivalence by ReductiveGroups; `ψ`, `𝐁` and generic complete reducibility by KacMoodyPartII).

Source independence: changed passages only: 0 passages compared with 0 sources, since the change is three import lines; largest share Sawin 2006, 30 of about 120 citations, as before; contents not compared again (no layer added, removed or reordered). Lusztig 1993, Jantzen 1987 and Andersen 2003 could not be read.

Research link: The headline targets are the fusion categories of Andersen (1992) and Andersen–Paradowski (1995) with Sawin's quantum Racah formula (2006), Andersen's strong linkage principle (2003), Ryom-Hansen's quantum Kempf vanishing (2003), and at `q = 1` the Verlinde categories of Georgiev–Mathieu (1994) used by Ostrik (2020) and Etingof–Ostrik. Rests on the README's references and the texts read.

## Not verifiable

- Lusztig 1993, Andersen 2003, Kaneda 2000, Jantzen 1987 and 1996, Kashiwara 1993 and the other texts listed in the earlier reviews: not readable legally; nothing checked this round depends on them.
- The description's last paragraph (which model drafted and which checked the roadmap, and the date): not a statement about the head; not checked.

## Source issues

- none

## For the human reviewers

- This README's 1.8, 7.3, 10.3 need ReductiveGroups §10A.2, which only the open revision #3917 defines (TemperleyLieb §§8.1–8.6 are now on main). The description lists #3917 as merging first, while its generated merge-order paragraph says none must.
- `exists_fusionCategory_alcove` states 9.3–9.5 as the existence of a category, because `C(G, q, s)` cannot be built at the pins (`TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/Suggested.lean`, lines 311–337). With `TauCeti.TLCat` at the new pin the same form is writable for 10.5 (C01); whether existential headlines are wanted is a policy choice.
- Not tested: Lusztig 1993 (17 citations), Jantzen 1987 (9) and Andersen 2003 (8) could not be read; wording and arrangement were not compared with them. The source cited most, Sawin 2006, was read in an earlier review.
