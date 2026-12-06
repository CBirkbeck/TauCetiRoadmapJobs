# Review of QuantumGroupsAtRootsOfUnity (pull request #3300 at 482f5e6)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 12 lines changed since `a18e1c1` (one paragraph of "How to read the build") and a first reading of the title and description as they now stand. The changed paragraph agrees with `Suggested.lean`, and the description now states the Demazure-module and ampleness targets of 7.1 and the mixed case. There are one small correction (the description's list of suppliers omits SchurWeyl §9.3) and one format note carried over, neither blocking; the question about ampleness and the three points for the human reviewers stand.

## C01 — The description's list of what the roadmap builds on omits the SchurWeyl roadmap, which has a supplier contract

A reader of the description who wants the suppliers finds QuantumEnvelopingAlgebras, KacMoody, Part II, PivotalSpherical, TemperleyLieb, QuantumGroups, ReductiveGroups, SchubertGeometry, ArtinAlgebras and ReflectionInvariantTheory in the paragraph "It builds on …". The README's supplier contracts have one more subsection, "From TauCetiRoadmap.RepresentationTheory.SchurWeyl" (§9.3, the symplectic first fundamental theorem for `Sp₂ = SL₂`, which a Check of 10.4 compares with; README lines 1452 and 1921). Add to that paragraph, for example, "and SchurWeyl §9.3 (compared with in a Check of 10.4)".

## N01 — In the `B₂` Check of 0.3, "with `ω₁` long" should read "with `α₁` long"

Unchanged from the previous review (line 274). A fundamental weight is not long or short, and the inequality depends on the reading: with `α₁` long the alcove at `ℓ = 7` is `2a + b ≤ 3` (six weights, as stated); with `α₁` short it would be `a + 2b ≤ 3`.

## Questions for the author

- 7.1, ampleness (carried over; the text is unchanged): for which `q` does Kaneda 2000 prove `H^i_q(μ) = 0` for `μ` far inside the chamber, and does that proof avoid Kempf vanishing? The item gives no route for even order; Ryom-Hansen §1.6 says only that Kaneda filled the gap, and Kaneda's papers are behind a paywall, so I could not check. The description now says that Kaneda was not read directly.

## Previous findings

- R01 of the review before last (7.1, Demazure modules without an owner): repaired at `a18e1c1`, unchanged at this head; the previous report had no finding of its own.
- C01 — repaired: "for the strong linkage relation `↑` of 7.2 … that `μ ↑ λ` puts `μ` in the `W_ℓ`-dot orbit of `λ` (7.2) … Five classical corollaries of 10.4–10.5, whose statements need no `U_A`, are stated on Tau Ceti's spin model and binary forms".
- C02 — repaired (in the description): "7.1 states as targets of this roadmap two inputs of his route: Kashiwara's Demazure-module theorem … and the ampleness of `H^•_q`"; and "In characteristic zero and for `q² ≠ 1` in characteristic `p`, above Sawin's bound on each simple factor".
- N01 — not repaired: "the alcove is `2a + b ≤ 3` for `aω₁ + bω₂`, with `ω₁` long" (written again above as N01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| `StronglyLinked.exists_affineDotOrbit` (7.2; the changed paragraph cites it) | `SL₂`, `ℓ = 3`, `x = 3ω`, `n = 1`; `B₂`, `ℓ = 4` and `ℓ = 3`, long `β`; `ℓ = 0` | coefficient `4 − 3 = 1 ≥ 0`, `y = ω = s·3ω + 3α`; `nℓ_β β = 2nβ = n(4/2)β` and `3nβ`, both in `M_ℓ`; `M_0 = 0`, `y = s_β·x` | holds |
| `injective_spinRep_one` (10.4; "acts faithfully … over every field") | `n = 2`, characteristic 0 and 2 | algebra of dimension 2; generator acts as `σ − 1`, not a scalar (in characteristic 2 it is `σ + 1 ≠ 0`) | holds |
| `range_spinRep_one_eq_centralizer` (10.4; "over every infinite field") | `n = 2` | span of `1`, `σ` has dimension 2 = dimension of `End_SL₂(V ⊗ V)`; hypothesis `[Infinite K]` present in the signature | holds |
| `spinRep_one_jonesWenzl` (10.5) | `n = 2` | `f₂ = 1 + e/2 ↦ 1 + (σ − 1)/2 = (1 + σ)/2 = (2!)⁻¹ Σ σ` | holds |
| `nonempty_tensor_iso_biproduct_binaryFormsRep`, `existsUnique_nonempty_iso_binaryFormsRep` (10.5) | `a = b = 1`; `a = 2`, `b = 1` | degrees `2, 0`: `2·2 = 3 + 1`; degrees `3, 1`: `3·2 = 4 + 2`; binary forms of degrees `d ≠ d'` have dimensions `d + 1 ≠ d' + 1` | holds |
| 0.3, `B₂` Check (N01) | `ℓ = 7`, `α₁` long | `2a + b ≤ 3`: `(0,0),(0,1),(0,2),(0,3),(1,0),(1,1)`, six weights; `SL₂` at `ℓ = 7`: `{0,…,5}`, six | holds with `α₁` |

The rows for the untouched statements stand as in the previous review, of `a18e1c1`.

- The changed paragraph against `Suggested.lean`, clause by clause: definitions `LinkageStep`, `StronglyLinked` (real bodies), `kacWalton`; theorems of 0.3–0.4, 7.2, 9.1, 10.1, the existential headline, and the five statements of the section "Layers 10.4–10.5" (hypotheses: every field; `[Infinite K]`; `[CharZero K]` three times). All agree; the module docstring says the same.
- Source locators checked this round: none new (the diff adds no locator; the seeded sample falls outside the changed passage). The 50 locators of the previous review stand.
- Cross-roadmap citations resolved again: TemperleyLieb §§8.1–8.6 at the head of its open revision (headings present), ReductiveGroups §10A.2 at the head of its open revision (present, and it names this roadmap as consumer); no id cited here is dropped by an open pull request; no other open pull request changes this folder.
- Description against the head: adds a roadmap (2481 lines, nothing removed); headline statements, the layers named, the Lean inventory (Layer 0 data, Kac–Walton numbers, 0.3–0.4, 7.2, 9.1, 10.1, 10.4–10.5, the existential headline) and the suppliers compared with the README's overview, 7.1, 9.3–9.5 and the supplier contracts; one omission (C01).
- Dependency check output: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 19 `sorry` warnings and nothing else; no `set_option`, no sorried data. The file did not change since `a18e1c1`, so the one-tactic probe and the comparison of elaborated types of that review stand.
- Automatic checks: all passed.

Overlap check: read TemperleyLieb (main and its open revision), KacMoodyPartII, QuantumEnvelopingAlgebras (main; its three open revisions do not change an id cited here), SpidersAndWebs; nothing shared beyond what the previous review settled (the Temperley–Lieb comparisons and the type-1 comparison at `q = 1` are owned here; the evaluation functors by TemperleyLieb; the integration equivalence by ReductiveGroups; `ψ`, `𝐁` and generic complete reducibility by KacMoodyPartII).

Source independence: changed passages only: 1 passage (the paragraph on `Suggested.lean`) compared with 0 sources, since it describes the Lean file and cites none; largest share Sawin 2006, 30 of about 120 citations, as before; contents not compared again (the diff adds, removes and reorders no layer). Lusztig 1993, Jantzen 1987 and Andersen 2003 could not be read.

Research link: The headline targets are the fusion categories of Andersen (1992) and Andersen–Paradowski (1995) with Sawin's quantum Racah formula (2006), Andersen's strong linkage principle (2003), Ryom-Hansen's quantum Kempf vanishing (2003), and at `q = 1` the Verlinde categories of Georgiev–Mathieu (1994) used by Ostrik (2020) and Etingof–Ostrik. Rests on the README's references and the texts read.

## Not verifiable

- Lusztig 1993, Andersen 2003, Kaneda 2000, Jantzen 1987 and 1996, Kashiwara 1993 and the other texts listed in the previous review: not readable legally; nothing in the changed passage depends on them.

## Source issues

- none

## For the human reviewers

- This README's 1.8, 7.3, 10.3 need ReductiveGroups §10A.2 and its 10.4–10.7 need TemperleyLieb §§8.1–8.6; only the open revisions #3917 and #3796 define them. The description lists both as merging first, while its generated merge-order paragraph says none must.
- `exists_fusionCategory_alcove` states 9.3–9.5 as the existence of a category, because `C(G, q, s)` cannot be built at the pins (`TauCetiRoadmap/QuantumGroupsAtRootsOfUnity/Suggested.lean`, lines 311–337); whether an existential headline is wanted is a policy choice.
- Not tested: Lusztig 1993 (17 citations), Jantzen 1987 (9) and Andersen 2003 (8) could not be read; wording and arrangement were not compared with them. The source cited most, Sawin 2006, was read in the previous review.
