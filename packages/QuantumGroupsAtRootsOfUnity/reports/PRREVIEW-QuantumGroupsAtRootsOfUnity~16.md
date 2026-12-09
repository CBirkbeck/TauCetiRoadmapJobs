# Review of QuantumGroupsAtRootsOfUnity (pull request #3300 at f2c4353)

**Verdict:** accepted

**Summary.** Accepted: no finding. Since the previous review of `ab055b5` the folder changed by one sentence of the module docstring of `Suggested.lean`, which now gives the right reason for not stating the equivalences of 10.4–10.7 (the evaluation functors and tilting modules are missing at the pins, not the linear Temperley–Lieb category); both small corrections of that review are repaired. The title and description were read against this head and against the cited roadmaps on main, and no sentence is contradicted. One format note is carried over, not blocking; the question on ampleness in 7.1 and three points for the human reviewers stand.

## N01 — In the `B₂` Check of 0.3, "with `ω₁` long" should read "with `α₁` long"

Unchanged (README line 274). A fundamental weight is not long or short, and the inequality depends on the reading: with `α₁` long the alcove at `ℓ = 7` is `2a + b ≤ 3` (six weights, as stated); with `α₁` short it would be `a + 2b ≤ 3`.

## Questions for the author

- 7.1, ampleness (carried over; the text is unchanged): for which `q` does Kaneda 2000 prove `H^i_q(μ) = 0` for `μ` far inside the chamber, and does that proof avoid Kempf vanishing? The item gives no route for even order; Ryom-Hansen §1.6 says only that Kaneda filled the gap, and Kaneda's papers are behind a paywall, so I could not check.

## Previous findings

The previous report had no finding (R); its other remarks:

- C01 — repaired: the docstring now says the equivalences "are statements about the extensions of TemperleyLieb §8.4's evaluation functor and of its variants in §§8.5–8.6", and that the pin has `TauCeti.TLCat` "but none of these functors and no tilting modules".
- C02 — repaired: the description now reads "TemperleyLieb Layers 3, 4 and 7 … and §§8.1–8.6 (the evaluation functors)" and "TemperleyLieb §§8.1–8.6 supply only the evaluation functors"; only ReductiveGroups §10A.2 is called an open extension.
- N01 — not repaired: "the alcove is `2a + b ≤ 3` for `aω₁ + bω₂`, with `ω₁` long" (written again above as N01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Docstring: the pin has `TauCeti.TLCat` and monoidal `Mat_`, `Karoubi`, "but none of these functors and no tilting modules" | pinned Tau Ceti, searched by object | `TLCat` in 10 files, all under `Algebra/TemperleyLieb/Category*`; functors out of it: `liftDiag`, `mapRingHom` only; no tilting-module or Weyl-filtration declaration | true at this pin |
| Docstring: 10.4–10.7 are about extensions of TemperleyLieb §8.4's functor and its §§8.5–8.6 variants | README 10.4–10.7; TemperleyLieb on main | 10.4, 10.5 use `Γ` of §8.4; 10.6 `Γ⁺` of §8.5; 10.7 `Ψ`, TLDetCat, even part of §8.6; all three headings on main | agrees |
| Docstring: spin model at `q = 1` is the evaluation at `δ = −2` (cap `−ω`, cup `e₀⊗e₁ − e₁⊗e₀`) | circle value | cap∘cup `= −(ω(e₀,e₁) − ω(e₁,e₀)) = −(1 − (−1)) = −2` | agrees |
| `nonempty_tensor_iso_biproduct_binaryFormsRep` (10.5, cited by the changed sentence) | `(a,b) = (2,1)`, `(0,3)`, `(2,2)` | dimensions: `3·2 = 6 = 4 + 2`; `1·4 = 4`; `3·3 = 9 = 5 + 3 + 1`; `a + b − 2c ≥ 0` for `c ≤ min a b`, no truncated subtraction | agrees |
| Description: 9.5 "over algebraically closed fields of characteristic zero and at `q = ±1` in sufficiently large positive characteristic" | README 9.5 | 9.5: `char k = 0`, Sawin's bound, `k` algebraically closed; `q = ±1` in characteristic `p` with `ℓ = p`; mixed case not a target | agrees |

The rows for the untouched statements stand as in the previous review, of `ab055b5`.

- The change: 5 lines of the module docstring of `Suggested.lean` (4 added, 1 removed); no declaration, import or README line changed; no file outside the folder differs from the base.
- Elaboration: `Suggested.lean` elaborates with 19 `sorry` warnings and nothing else; no `set_option`, no sorried data. No statement changed, so the one-tactic probe and the comparison of elaborated types of the earlier reviews stand.
- Library declarations opened at the pin: 5 (`TauCeti.TLCat`, its `MonoidalCategory` and `MonoidalLinear` instances, `TLCat.liftDiag`, the monoidal instances on `Karoubi` and `Mat_`).
- Source locators checked this round: none (no README passage changed; the seeded sample falls in no changed passage).
- The description against the head: 34 cross-roadmap ids resolved on main (KacMoodyPartII 0.1, 2.2, 3.2, 5.2, 5.5, 6.3, 6.4 and contracts (P), (G1), (G2), (W); QuantumEnvelopingAlgebras 1.0, 3.3, 4.2, 5.3; SchubertGeometry S3.2, S5.5, S5.6; TemperleyLieb §§8.1–8.6; QuantumGroups Layer 8; ReductiveGroups Layer 6, §§9B, 9C, 10B; LanglandsParameterStacks §4.1; SheafTheoreticSmithTheory §§3.3–3.4; ArtinAlgebras §0.2; ReflectionInvariantTheory 4.4; SchurWeyl §9.3); ReductiveGroups §10A.2 is defined only by the open revision the description names. Its account of `Suggested.lean` matches the 47 declarations.
- Overlaps: no other open pull request changes this folder; no id cited here is dropped by an open pull request; no citation or Lean name unresolved.
- Dependency check output: `depcheck: 33 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head (one note on form, the bare `import Mathlib`, not raised).

Overlap check: read TemperleyLieb (main), KacMoodyPartII (main), QuantumEnvelopingAlgebras (main; its open revisions drop no id cited here), SpidersAndWebs; nothing shared beyond what the earlier reviews settled (the Temperley–Lieb comparisons and the type-1 comparison at `q = 1` are owned here; the evaluation functors by TemperleyLieb; the integration equivalence by ReductiveGroups; `ψ`, `𝐁` and generic complete reducibility by KacMoodyPartII).

Source independence: changed passages only: 1 passage (the docstring sentence) compared with 0 sources, since it cites none; largest share Sawin 2006, 30 of about 120 citations, as before; contents not compared again (no layer added, removed or reordered). Lusztig 1993, Jantzen 1987 and Andersen 2003 could not be read.

Research link: The headline targets are the fusion categories of Andersen (1992) and Andersen–Paradowski (1995) with Sawin's quantum Racah formula (2006), Andersen's strong linkage principle (2003), Ryom-Hansen's quantum Kempf vanishing (2003), and at `q = 1` the Verlinde categories of Georgiev–Mathieu (1994) used by Ostrik (2020) and Etingof–Ostrik. Rests on the README's references and the texts read.

## Not verifiable

- Lusztig 1993, Andersen 2003, Kaneda 2000, Jantzen 1987 and 1996, Kashiwara 1993 and the other texts listed in the earlier reviews: not readable legally; nothing checked this round depends on them.
- The description's last paragraph (which model drafted and which checked the roadmap, and the date): not a statement about the head; not checked.

## Source issues

- none

## For the human reviewers

- This README's 1.8, 7.3, 10.3 need ReductiveGroups §10A.2, which only the open revision #3917 defines. The description lists #3917 as merging first, while its generated merge-order paragraph says none must.
- `exists_fusionCategory_alcove` states 9.3–9.5 as the existence of a category (`TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/Suggested.lean`, lines 314–340). With `TauCeti.TLCat` at the pin the same form is writable for 10.5; the docstring instead declines it as a statement about `Γ`'s extension. Whether existential headlines are wanted is a policy choice.
- Not tested: Lusztig 1993 (17 citations), Jantzen 1987 (9) and Andersen 2003 (8) could not be read; wording and arrangement were not compared with them. The source cited most, Sawin 2006, was read in an earlier review.
