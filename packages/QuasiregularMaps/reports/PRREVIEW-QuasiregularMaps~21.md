# Review of QuasiregularMaps (pull request #7280 at cc81feb)
**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `e177323`, together with the pull request's title and description, which no review had read as they now stand. The three small corrections of the previous review are repaired: the guide to the build and the convention on dimension now say what the pinned Tau Ceti has and what `Suggested.lean` states, the convention on linear algebra takes `J(A)` from `Orientation.orientedJacobian`, and the description's paragraph on this roadmap describes the change against `main`. Accepted: no finding. There is one small correction (a sentence of the description about the Lean files) and one format note, neither blocking, and nothing is left for a human to decide.

## C01 — The description says "Lean files change in docstrings only, except six", but the pull request changes six Lean files in all

A reader looks for Lean files changed only in their docstrings and finds none. Against `main` the pull request changes exactly six Lean files, the `Suggested.lean` of DegreeTheory, LocallyNilpotentDerivationsAndExponentialMaps, MeasurableCardinalsAndUltrapowers, QuasiconformalDeformationsOfRationalMaps, QuasiregularMaps and ThompsonGroupF, each in its declarations. The sentence would read "Six Lean files change", and it would help to name this roadmap's among them there, since its change (nine declarations removed) is described three paragraphs earlier and not in the list that follows the sentence.

The paragraph on `QuasiregularMaps` itself agrees with the head, sentence by sentence: seven `*In Tau Ceti:*` lines in §§1.1, 1.2, 1.5, 2.9, 3.2, 5.1 and 5.2; four admitted theorems replaced by checks and five definitions removed; §3.1 added to the `*Needs:*` line of §2.7, which §§2.1–2.3 and 2.6 cite already; the three passages changed since the last review; no heading removed.

## N01 — Bare names of library declarations in code font, and the form of the pinned results

README §§1.1, 2.9, 3.2, 5.1 and 5.2 still write `minimalStretch`, `IsQuasiregularOn`, its two comparison theorems, `formalDeriv`, `IsACLOn`, `IsACLpOn` and `isACLpOn_iff_exists_hasWeakFDerivOn` without a namespace (lines 170, 577, 721–728, 945–953, 1018), which reads as a claim that `Suggested.lean` declares them; the `*In Tau Ceti:*` lines give the full names. In `Suggested.lean` the two `#check`s of §3.2 stand under no layer comment. Several lines the pull request adds exceed the wrap of the surrounding prose (for example 215, 839, 1041).

## Previous findings

The previous report had no finding. Its remarks:

- C01 (the description's paragraph on this roadmap) — repaired: "In `QuasiregularMaps`, Layer 1 takes the oriented Jacobian `J(A)` of a linear map from Tau Ceti's `Orientation.orientedJacobian` … All README statements and section ids remain"; the sentence on an order with another pull request is gone.
- C02 (two README sentences and the module docstring on what `Suggested.lean` states) — repaired: "The pinned Tau Ceti has the definitions of §1.1, §2.9 and §5.1 and the theorems of the Euclidean form of §3.2 and of §5.2; `Suggested.lean` states the equivalence of §5.3"; docstring: "the definitions they use are Tau Ceti's".
- C03 (the Conventions took `J(A)` from the supplier roadmap) — repaired: "`J(A)` is the oriented Jacobian, Tau Ceti's `Orientation.orientedJacobian` (the `J(A)` of SobolevMapsBetweenManifolds §6.1)".
- N01 (bare names, layer comment, long lines) — not repaired: written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Guide to the build: what the pinned Tau Ceti has, what `Suggested.lean` states | each named item opened at the pin; the file's declarations listed | §1.1 `LinearMap.minimalStretch`, §2.9 `TauCeti.IsQuasiregularOn`, §5.1 `TauCeti.formalDeriv`, §3.2 and §5.2: two theorems each; file: one theorem, §5.3 | Pass | none |
| Convention on dimension: no dimension hypothesis, dimension `0` trivial | `n = 0`, `K ≥ 1` | quasiregular: `‖Du‖⁰ = 1 ≤ K·det = K·1`; §3.2: `det = 1 ≤ K^{0−1}·ℓ⁰ = 1·1` (natural subtraction); `ℓ` = singular value at index `0` = `0`; signatures carry no bound on `finrank` or `n` | Pass | none |
| Convention on linear algebra: `J(A)` is `Orientation.orientedJacobian`, with `A^*(o_W.volumeForm) = J(A)·o_V.volumeForm` | `diag(2,1)` one orientation; identity with target reversed; `n = 0` | `J = det = 2`; `J = −1`, `det = 1`; `n = 0`: library value `o_W.volumeForm 0 / o_V.volumeForm 0`, a quotient of signs, satisfies the identity | Pass | none |
| Module docstring: the definitions the statement uses are Tau Ceti's | elaborated type of `isQuasiregularOn_iff_isACLpOn` | `TauCeti.IsQuasiregularOn`, `TauCeti.IsACLpOn`, `TauCeti.formalDeriv`; no local definition in the file | Pass | none |
| §5.3, `isQuasiregularOn_iff_isACLpOn` (cited by the changed text) | `n = 1`, `K = 1`: identity, `abs`; `n = 0` | identity: `1 ≤ 1` on both sides; `abs`: `1 ≤ −1` fails on `t < 0` on both sides; `n = 0`: `1 ≤ K` on both sides | Pass | none |

The rows for the statements the change does not touch stand as in the previous review, of `e177323`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions (linear algebra) | SobolevMapsBetweenManifolds §6.1 | yes | yes | defines `J(A)` by the same volume-form identity; cited as a comparison, the object itself is taken from Tau Ceti |

- Sources: MartioRickmanVaisala1969 Definition 2.20 and (2.21) reopened (lines 409–411) for §2.9 and §5.3, which the changed passages cite; the change adds no locator.
- Library: 11 declarations opened at the pin in `TauCeti/Analysis/InnerProductSpace/OrientedJacobian.lean`, `TauCeti/Analysis/InnerProductSpace/SingularValues/Least.lean`, `TauCeti/Analysis/Quasiregular/Euclidean.lean`, `TauCeti/Analysis/Quasiregular/InnerOuter.lean`, `TauCeti/Analysis/Calculus/ACL/Basic.lean`, `TauCeti/Analysis/Calculus/ACL/OfWeakDeriv.lean` and `TauCeti/Analysis/Complex/Wirtinger/LinearDistortion.lean`.
- Automatic checks: every check passed at this head. Dependency output: `depcheck: 148 roadmaps, 758 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: the four `#check`s print their library signatures; one `sorry` warning, nothing else.
- Record: no heading and no layer removed or retitled against the merge base; `core = true` present; nothing changed outside the folders the pull request owns and its fingerprint record.
- Fingerprints: every unit of the folder classified, and read by the check as the record says; the six strengthened units are those of Layer 1 whose supplier of `J(A)` changed; the editorial ones keep hypotheses, conclusions and (for §2.7) lose no supplier. The units touched since `e177323` change in the roadmap's opening only.
- Overlaps: one other open pull request is listed as changing this folder, and its head merges cleanly with this one; no id dropped or shared.
- Filed text: none found.

Overlap check: read SobolevMapsBetweenManifolds, PlanarQuasiconformalMaps, TeichmullerGeometry; nothing shared. The linear Jacobian, which SobolevMapsBetweenManifolds §6.1 also states, is taken here from the pinned Tau Ceti.

Source independence: changed passages only; 3 passages compared with 1 source (MartioRickmanVaisala1969) and with the docstrings of the pinned declarations, none shared; largest share MartioRickmanVaisala1969; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 2 and 7 state the definition under which Bonk–Heinonen (2001), Prywes (2019) and Heikkilä–Pankka (2025) bound the cohomology of closed quasiregularly elliptic manifolds, answering Gromov's question; from the README's sources and HeikkilaPankka2025 §1, pp. 1–2, read.

Scope: mainstream mathematics — Martio–Rickman–Väisälä, Ann. Acad. Sci. Fenn. Ser. A I 448 (1969), read on its title page; Prywes, Ann. of Math. 189 (2019), and Heikkilä–Pankka, Ann. of Math. 201 (2025), confirmed on the journal's article pages; Rickman, Springer Ergebnisse 26 (1993). The change adds no target or source.

## Filed text

Filed text: none found.

## Not verifiable

- The description's table row for this roadmap ("accepted, then changed", 0 blocking, 1 small) reports the history of earlier reviews, which the files at this head do not show.
- Rickman1993 and Vaisala1971 are settled as uncertified; their texts were not read (the change adds no citation of them).

## Source issues

- none

## For the human reviewers

- none
