# Review of QuasiregularMaps (pull request #7280 at e177323)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 196 changed lines since `a13636c`. Every changed passage was read: the move of the linear Jacobian `J(A)` in Layer 1 from SobolevMapsBetweenManifolds §6.1 to Tau Ceti's `Orientation.orientedJacobian`, the eight `*In Tau Ceti:*` record lines, the `*Needs:*` line of §2.7, the two route locators of §§4.1–4.2, and `Suggested.lean`, which now pins the four results the library proves and states only the comparison of §5.3 on the library's own predicates. Accepted: no finding. There are three small corrections and one format note, none blocking, and nothing is left for a human to decide.

## C01 — The description's paragraph on this roadmap describes a change that `main` already contains, and an order with a pull request that has merged

A reader of the description expects sixteen rewritten `*Needs:*` lines and a pending conflict, and finds neither. It says "`QuasiregularMaps` named supplier gaps on sixteen *Needs* lines; each of these lines now cites what its gap stood for", and that #5316 "conflicts with this pull request: it is rebased on this one after this one merges". #5316 has merged, and the README on `main` at the merge base has no supplier gap and already cites SobolevMapsBetweenManifolds §3.1 in §§2.1–2.3 and 2.6 and carries the six "what this roadmap uses" contract paragraphs.

What this pull request changes in the folder against `main` is: Layer 1 (§§1.2, 1.3, 1.5, its Dependencies and the two contracts) takes `J(A)` from Tau Ceti instead of SobolevMapsBetweenManifolds §6.1; §2.7 gains §3.1 on its `*Needs:*` line; the determinant clause of the Jacobian contract gains "with one orientation on both sides"; eight `*In Tau Ceti:*` lines; the locators of §§4.1–4.2; and the `Suggested.lean` change, which the description states correctly. The paragraph would say that, and drop the sentence on #5316.

## C02 — Two sentences of the README still say that `Suggested.lean` states §1.1, §2.9, the Euclidean form of §3.2 and §§5.1–5.3

In "How to read the build" (line 85: "they are what `Suggested.lean` states") and in the Dimension bullet of the Conventions (line 94: "The Euclidean definitions and theorems that `Suggested.lean` states (§1.1, §2.9, the Euclidean form of §3.2, §5.1–§5.3)"), the text describes the file as it was. At this head the file declares one theorem, `isQuasiregularOn_iff_isACLpOn` (§5.3), and pins four library theorems with `#check`; the definitions of §§1.1, 2.9 and 5.1 and the results of §§3.2 and 5.2 are Tau Ceti's. Both sentences stay true if they say that these items rest on Mathlib and Tau Ceti alone, that the pinned Tau Ceti has all of them except §5.3, and that `Suggested.lean` states §5.3. In the same way the file's module docstring still promises "the few definitions they need", of which there are now none.

## C03 — The Conventions still take `J(A)` from SobolevMapsBetweenManifolds §6.1, while Layer 1 now takes it from Tau Ceti

The "Linear algebra" bullet of the Conventions (line 129) reads "`J(A)` is the oriented Jacobian of SobolevMapsBetweenManifolds §6.1", whereas §1.2 (line 211), the `*Needs:*` lines of §§1.2, 1.3 and 1.5 and the Layer 1 Dependencies now name `Orientation.orientedJacobian`, and "How to read the build" says the Euclidean part needs no supplier roadmap. Both objects are the same scalar (`TauCeti/Analysis/InnerProductSpace/OrientedJacobian.lean`, `Orientation.orientedJacobian`, characterised there by the pullback of the volume form), so no statement changes; but a reader of the Conventions is sent to a supplier roadmap for an object Layer 1 no longer takes from it. The bullet would name Tau Ceti's declaration, as §1.2 does, and may add that it is the object of SobolevMapsBetweenManifolds §6.1.

## N01 — Names of removed declarations in code font, and the form of the pinned results

README §§1.1, 2.9, 3.2, 5.1 and 5.2 keep the bare names `minimalStretch`, `IsQuasiregularOn`, its two comparison theorems, `formalDeriv`, `IsACLOn`, `IsACLpOn` and `isACLpOn_iff_exists_hasWeakFDerivOn` in code font, which reads as a claim that `Suggested.lean` declares them; the `*In Tau Ceti:*` lines give the full names, and the bare ones would carry their namespace or go. In `Suggested.lean` the two `#check`s of §3.2 stand under no layer comment (the "Layer 5" comment remains), and four README lines the change adds exceed the wrap of the surrounding prose (211, 835, 861, 1037).

## Previous findings

The previous report had no finding. Its remarks:

- C01 (four acceptance tests restate results proved at the pin) — repaired: `Suggested.lean` pins `TauCeti.IsQuasiregularOn.det_le_pow_mul_minimalStretch_pow`, `TauCeti.IsQuasiregularOn.of_det_le_mul_minimalStretch_pow`, `TauCeti.isACLpOn_iff_exists_hasWeakFDerivOn` and `TauCeti.HasWeakFDerivOn.ae_hasLineDerivAt` with `#check` and states §5.3 on `TauCeti.IsQuasiregularOn`, `TauCeti.IsACLpOn` and `TauCeti.formalDeriv`.
- C02 (completed items lack record lines) — repaired: `*In Tau Ceti:*` lines in §§1.1, 1.2, 1.5, 2.9, 3.2, 5.1 and 5.2, each statement kept.
- C03 (route locators of §§4.1–4.2) — repaired: both now read "applied to the definition (HeikkilaPankka2025 §1, p. 1, (1.1))", after the supplier that gives the transformation law.
- N01 (unwrapped contract paragraphs) — no longer applies: the contract paragraphs at this head are wrapped.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.1 record line, `LinearMap.minimalStretch` | `diag(3, 1/2)`; zero space | library: singular value at index `n − 1 = 1`, `1/2`; README `ℓ = 1/2`; zero space index `0`, value `0` both | Pass | none |
| §1.2 record line, `Orientation.outerDistortion`, `innerDistortion` | `diag(2,1)`; `diag(−1,1)`; zero map | library: `4/2 = 2`, `2/1 = 2`; `J = −1`, nonzero: `⊤`, `0`; zero: `0`, `0`; README the same | Pass | none |
| §1.2–1.3, `J(A)` from `Orientation.orientedJacobian` | `diag(2,1)` one orientation; identity with target reversed; `n = 0` | `J = det = 2`; `J = −1`, `det = 1`; `n = 0` branch is a quotient of signs, excluded by Layer 1's `n ≥ 1` | Pass | C03 |
| Jacobian contract, determinant clause | identity, target orientation reversed | `J = −1`, `det = 1`: clause needs "one orientation on both sides", as now written | Pass | none |
| §1.5 record line, `orientedJacobian_wirtingerPartsCLM` | `a = 1`, `b = 1/2` | library `‖a‖² − ‖b‖² = 3/4`; README Check `J = 3/4` | Pass | none |
| §2.7 (`*Needs:*` gains §3.1) | identity; reflection of `ℝ²` | `1 ≤ K·1` everywhere; `1 ≤ K·(−1)` false everywhere, so not quasiregular | Pass | none |
| §2.9 record line, `TauCeti.IsQuasiregularOn` | library body against README and the removed definition | same five clauses: `1 ≤ K`, `ContinuousOn`, weak derivative, `‖Du‖ⁿ` locally integrable, `‖Du‖ⁿ ≤ K det Du` a.e. | Pass | none |
| §3.2 Euclidean form, the two pinned theorems | winding map in `ℝ³`, singular values `2,1,1` | `K_O = 8/2 = 4`, `K_I = 2/1 = 2`; `det = 2 ≤ 4²·1`; `4 = 2²` | Pass | none |
| §4.1 route locator | `g'_N = c² g_N` | `q'_O = cⁿ‖A‖ⁿ/(cⁿ J) = q_O`; (1.1) is the inequality transported | Pass | none |
| §4.2 route locator | identity `(M, o) → (M, −o)` | `J = −1`, `1 ≤ −K` false | Pass | none |
| §5.1 record line, `TauCeti.formalDeriv`, `IsACLOn`, `IsACLpOn` | library bodies against the removed definitions | formal derivative `eᵢ ↦ lineDeriv`; boxes with `a_j < b_j` inside `Ω`, a.e. `x`, absolute continuity on `[aᵢ, bᵢ]`; `L^p` on compact subsets: same | Pass | none |
| §5.2, the two pinned theorems | `abs t` on `(−1, 1)` | weak derivative `sign t`; line derivative `sign t` off `0`; `1 ≤ p` and continuity present in the library statements | Pass | none |
| §5.3, `isQuasiregularOn_iff_isACLpOn` | `n = 1`: identity, `abs`, `max(0, t)`, `K = 1`; `n = 0` | identity: true, true; `abs`: `1 ≤ −1` fails on `t < 0` on both sides; `max(0,t)`: true, true; `n = 0`: `1 ≤ K` on both sides | Pass | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.7 | SobolevMapsBetweenManifolds §§3.1, 4.4, 5.1, 6.2 | yes | yes | §3.1: volume-null sets are the chartwise null sets, for continuous metrics |
| §2.9 | SobolevMapsBetweenManifolds §§6.2, 7.1 | yes | yes | §7.1: on an open `Ω ⊆ E` with identity charts, membership iff continuous with a weak derivative `Du`, `‖Du‖` locally `L^p`; `J_f = LinearMap.det Du` a.e. for one orientation on both sides; §6.2 defines `J_f` |
| §4.1 (route) | SobolevMapsBetweenManifolds §5.3 | yes | yes | two-sided comparison of `‖Df‖` under comparable norms |
| §4.2 (route) | SobolevMapsBetweenManifolds §6.2 | yes | yes | reversing exactly one orientation negates `J_f` |
| §5.2 | PDE §1.1 | yes | yes | on a bounded interval, a `W^{1,p}` class, `1 ≤ p ≤ ∞`, has an absolutely continuous representative whose classical derivative is the weak one; used at `p = 1` on almost every line |

- Sources: MartioRickmanVaisala1969 2.1, 2.16, Definition 2.20, (2.21), (2.22), (2.25) and the projection example reopened (lines 66, 332, 409–438); HeikkilaPankka2025 (1.1) on its first page (line 25). Seeded targets that fall in changed text: §§1.1, 1.5, 2.7, 3.2, 4.1.
- Library: 21 declarations opened at the pin in `TauCeti/Analysis/InnerProductSpace/{OrientedJacobian,LinearDistortion,SingularValues/Least}.lean`, `TauCeti/Analysis/Complex/Wirtinger/LinearDistortion.lean`, `TauCeti/Analysis/Quasiregular/{Euclidean,InnerOuter}.lean` and `TauCeti/Analysis/Calculus/ACL/{Basic,OfWeakDeriv}.lean`; every name the change adds exists there under the namespace written.
- Dependency output: `depcheck: 95 roadmaps, 418 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: the four `#check`s print their library signatures; one `sorry` warning, nothing else. The one theorem is closed by none of `simp [IsQuasiregularOn]`, `rfl`, `constructor <;> simp_all`; no library statement of it found.
- Record: 7 layers and every heading kept; 9 Lean declarations removed, each one the pinned Tau Ceti has, each README statement kept and now naming the library declaration. Headline of §5.3 stated; the manifold headlines are named in the module docstring as not statable. Nothing changed outside the folders the pull request owns. `core = true` present.
- Fingerprints: 15 units; the nine recorded as editorial (1.1, 2.7, 2.9, 3.2, 4.1, 4.2, 5.1, 5.2, 5.3) keep hypotheses and conclusions; for 5.3 the library predicates have the bodies of the removed ones. The six recorded as strengthened replace a supplier.
- Downstream use: not repeated (review of a change; no statement of the roadmap's purpose is altered).
- Filed text: none found.

Overlap check: read SobolevMapsBetweenManifolds, PlanarQuasiconformalMaps, TeichmullerGeometry; nothing shared. The manifold Sobolev class and the Jacobian of a Sobolev map stay with SobolevMapsBetweenManifolds; the linear Jacobian, which its §6.1 also states, is taken here from the pinned Tau Ceti. No other open pull request changes this folder.

Source independence: changed passages only; 6 passages compared with 2 sources (MartioRickmanVaisala1969, HeikkilaPankka2025) and with the docstrings of the pinned declarations, none shared; largest share MartioRickmanVaisala1969; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 2 and 7 state the definition under which Bonk–Heinonen (2001), Prywes (2019) and Heikkilä–Pankka (2025) bound the cohomology of closed quasiregularly elliptic manifolds, answering Gromov's question; from the README's sources and HeikkilaPankka2025 §1, pp. 1–2, read.

Scope: mainstream mathematics — Martio–Rickman–Väisälä, Ann. Acad. Sci. Fenn. Ser. A I 448 (1969), read on its title page; Prywes, Ann. of Math. 189 (2019), and Heikkilä–Pankka, Ann. of Math. 201 (2025), confirmed on the journal's article pages; Rickman, Springer Ergebnisse 26 (1993). The change adds no target or source.

## Filed text

Filed text: none found.

## Not verifiable

- Rickman1993 Ch. I, cited in the routes of §§2.7 and 4.1, and Vaisala1971 Ch. 3, cited in §5.2, are settled as uncertified; their texts were not read.

## Source issues

- none

## For the human reviewers

- none
