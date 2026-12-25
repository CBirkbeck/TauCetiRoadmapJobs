# Review of SeveriBrauerVarietiesAndMerkurjevSuslin (pull request #7211 at 5a4b330)
**Verdict:** accepted

**Summary.** Accepted: no finding. The roadmap folder is unchanged since the review of `96c6482`, and this round read the pull request's title and description against it: every sentence about this roadmap agrees with the head, including the sections its consumers are said to cite. There is one small correction (the roadmap's `metadata.toml` lacks the line `core = true`) and no format note; one question for the author is carried over. For a human: the main source, Gille–Szamuely, was again not read.

## C01 — `metadata.toml` does not mark the roadmap as core

The file `TauCetiRoadmap/SeveriBrauerVarietiesAndMerkurjevSuslin/metadata.toml` holds the single line `topic = "math.KT"`. The roadmap builds Severi–Brauer varieties, Galois cohomology and the Merkurjev–Suslin theorem, which is algebra and algebraic geometry, so by the rule under "Filing a roadmap" in the repository's README it is core; the neighbouring `K2SymbolsBrauerPartII` and `KTheoryFiniteLocalFields` carry the key. Without it, workers that choose a roadmap for themselves pass this one over. Add the line `core = true` after the topic.

## Questions for the author

- Step 4 of §1.6 attributes to Gille–Szamuely, Facts 7.6.10, the existence of a global character χ with `χ ∪ κ(a_i) = α_i` for all i whenever such characters exist locally at every place. Is it stated there in this form, and which supplier section provides it? ArithmeticGaloisDuality §§R02.4.3, R02.4.5b and R02.4.6 give Poitou–Tate duality and Grunwald–Wang, not this statement. I could not read Gille–Szamuely from a legal place. (Carried over; the passage did not change.)

## Previous findings

The review of `96c6482` had no finding, no small correction and no format note; nothing is carried except the question above.

## Verified sound

| statement | instances tried | values computed (README / check) | result | change |
|---|---|---|---|---|
| §3.5 sequence (cited by the description as Merkurjev–Suslin 15.6) | `ℂ/ℝ`, p = 2 | `H^n(ℝ, ℤ/2) = ℤ/2`, `H^n(ℂ) = 0`: `ℤ/2 → 0 → ℤ/2 → ℤ/2 → 0`; `κ(−1) ∪ −` is multiplication by x in `𝔽₂[x]`, an isomorphism | exact at each term | none |
| `merkurjevSuslin_brauerSymbolMod` (description: "states the Merkurjev–Suslin theorem on Tau Ceti's Brauer symbol") | `K = ℝ`, n = 2; `K = ℂ`; n = 1 | ℝ: `K₂/2 = ℤ/2·{−1,−1}`, `Br[2] = ℤ/2`, quaternions; ℂ: both 0; n = 1: source 0, `1•β = 0 ↔ β = 0` | holds in each | none |

The rows for the untouched statements stand as in the previous review, of `96c6482`.

- The folder against `96c6482`: 0 changed lines. No section of the roadmap changed, so there is no table of supplier citations of changed sections this round.
- The description against the head, sentence by sentence for this roadmap: Hilbert 90 "of degree prime to the characteristic" (§3.1); "§3.5, Merkurjev–Suslin's Theorem 15.6" (§3.5 cites it); criterion "in squarefree degree, which it proves from that sequence" (§3.4 step 3 uses §3.5, and its *Needs:* line lists §3.5); characteristic-p statements left to KTheoryFiniteLocalFields §§3.4 and 3.0 (scope section); "takes nothing from NormResidueIsomorphism" (named only as a consumer and in the scope section); `K2SymbolsBrauerPartII` §§1.2, 1.3, 2.1, 2.2 (exactly the sections on the *Needs:* lines and in the contract; §1.6 there is named only in a Check and in the scope section); three Lean declarations on Tau Ceti's Brauer symbol, symbol algebra and Milnor K-theory.
- The consumers the description names, against the citing READMEs at this head: K2SymbolsBrauerPartII cites §§1.2, 1.6, 3.2; KTheoryFiniteLocalFields §§1.2, 3.2; LogicAndDefinabilityInNumberTheoryPartII §§1.5, 3.4; NormResidueIsomorphism §§0.4, 1.1–1.4, 3.2; NormVarietiesAndRostVarieties §§0.2, 0.3, 0.6, 1.2–1.5, 2.1–2.3, 2.5. All agree with the description and with Downstream consumers.
- K2SymbolsBrauerPartII headings §§1.1–1.6 and 2.1–2.4 opened at this head: all present, none renamed since `96c6482`.
- Automatic checks: all passed. Dependency check: `depcheck: 138 roadmaps, 685 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: three `sorry` warnings, nothing else.
- Changes outside the folders of this pull request: none.
- Overlap check: read K2SymbolsBrauerPartII, K2SymbolsBrauer and KTheoryFiniteLocalFields; p-torsion of K₂ in characteristic p and Artin–Schreier Hilbert 90, owner KTheoryFiniteLocalFields §§3.0, 3.4; the degree-two Galois residue with the opposite sign, owner K2SymbolsBrauerPartII §1.6; the cyclic symbol algebra, owner K2SymbolsBrauerPartII §§2.1–2.2; nothing else shared.
- Filed text: none found.

Source independence: changed passages only; the folder has no changed passage, so no passage was compared this round; largest share Gille–Szamuely, 78 mentions in the README; its text and contents were not read, so the wording was not compared with it. The change adds, removes and reorders no layer.

Research link: §§0.6, 2.3 and 2.5 make the Severi–Brauer variety of a symbol the degree-two Rost variety, the base case of the Voevodsky–Rost proof of the norm residue theorem (Haesemeyer–Weibel 2019, Proposition 1.25); §3.2 is Merkurjev–Suslin 1982, Theorem 11.5. Rests on the README and on Hae19 and Mer82, both read.

Scope: mainstream mathematics — Gille–Szamuely, Cambridge University Press 2006 (publisher's page, previous round); Merkurjev–Suslin, Izv. Akad. Nauk SSSR Ser. Mat. 46:5 (1982), read from the article's own heading; Haesemeyer–Weibel, Princeton University Press 2019, DOI registered to the publisher. No source author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Gille–Szamuely, *Central Simple Algebras and Galois Cohomology*, both editions: no copy from a legal place. Its locators, those of the seeded sample included, remain unchecked as before.

## Source issues

- none

## For the human reviewers

- Not tested: Gille–Szamuely carries most of the README's locators and was not read; wording and arrangement were not compared with it.
- Licence: the sources cache holds a copy of Gille–Szamuely fetched from a page that is neither the authors' nor the publisher's. I did not use it; whether it may be used is yours to decide.
