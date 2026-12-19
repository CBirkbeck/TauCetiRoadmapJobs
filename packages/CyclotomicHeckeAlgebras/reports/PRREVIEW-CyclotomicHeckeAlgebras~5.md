# Review of CyclotomicHeckeAlgebras (pull request #7174 at 92f048b)
**Verdict:** accepted

**Summary.** Accepted: this was an incremental re-review of the one line changed since `23680f6`, the line `core = true` added to `TauCetiRoadmap/CyclotomicHeckeAlgebras/metadata.toml`. The key is right for a roadmap in representation theory (algebra), and neither the README nor `Suggested.lean` changed, so the previous review's results stand; its two findings and two small corrections were already repaired at `23680f6` and remain so. There are no findings, no small corrections and no format notes, and nothing is left for a human to decide.

## Previous findings

- R01 — repaired: unchanged since `23680f6`; §2.3 grades the Specht module by the vectors `v^𝔱 = ψ_(w_𝔱) z_λ` of Brundan–Kleshchev–Wang (4.2) and Corollary 4.6.
- R02 — repaired: unchanged; the *Needs:* line of §3.4 reads "KacMoodyPartII §§1.4, 5.3 and 5.5; GeometricKLRAlgebras §3.6; QuantumEnvelopingAlgebras §1.2".
- C01 — repaired: unchanged; §0.4 states the order of Tau Ceti's cell datum as the dual of the lexicographic order, which refines dominance.
- C02 — repaired: unchanged; §3.4 cites GDN §3.9 after Hypothesis 3.7 and Brundan–Kleshchev, *The degenerate analogue of Ariki's categorification theorem*, §2.3.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| `metadata.toml`: `core = true` (changed) | the content repository's rule under "Filing a roadmap"; KLRAlgebras, SymmetricGroupBlocks, TypeAHeckeAlgebras on main | subject: Hecke algebras and their representations, algebra, a core area; the three neighbours carry `core = true` (topics `math.RT`, `math.RT`, `math.QA`) | correct | none |
| 0.3 level-one comparison `T_r ↦ vT_r`, `X_r ↦ cJ_r`, `q = v²` (untouched; the row for a statement of the unchanged text) | relation `T_r X_r T_r = qX_(r+1)`; pinned `jucysMurphy` (`J₀ = 1`, `J_(k+1) = T_k J_k T_k`) | left: `(vT)(cJ_r)(vT) = v²c·T J_r T = qcJ_(r+1)`; right: `q·cJ_(r+1)`; quadratic: `(vT − v²)(vT + 1) = v²(T − v)(T + v⁻¹)` | holds | none |

The rows for the other statements stand as in the previous review, of `23680f6`: the diff changes no statement.

- The diff since `23680f6` is one inserted line in `metadata.toml`; `README.md` and `Suggested.lean` are byte-identical to the head the previous review read. No changed section cites another roadmap, so there is no new supplier citation to tabulate.
- Library declarations opened at the pin: `TauCeti.InfiniteTypeAHeckeAlgebra.jucysMurphy` (`Algebra/TypeAHeckeAlgebra/JucysMurphy/Basic.lean`) and `TauCeti.TypeAHeckeAlgebra.jucysMurphy` (`Algebra/TypeAHeckeAlgebra/JucysMurphy/Finite.lean`).
- Cross-roadmap citations resolved again: GeometricKLRAlgebras §3.6 ("Comparison with Kashiwara's global basis") and §6.2 ("The cyclotomic theorem") exist at the head of its open pull request (`6b47436`), a new roadmap by the same author, declared as the supplier that merges first.
- Dependency check: `depcheck: 52 roadmaps, 180 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `UNRESOLVED: TauCetiRoadmap/CyclotomicHeckeAlgebras/README.md:694: GeometricKLRAlgebras §3.6: no roadmap has that name`, `UNRESOLVED: TauCetiRoadmap/CyclotomicHeckeAlgebras/README.md:770: GeometricKLRAlgebras §6.2: no roadmap has that name`; both set aside below. Every other automatic check passes.
- Elaboration: `lake env lean` of `Suggested.lean` gives 13 `sorry` warnings and nothing else.
- The pull request's title and description were read against this head: the change (a metadata key) contradicts no sentence and adds no section, target, declaration or supplier that they would have to state.
- Nothing outside the roadmap folder is changed.

Overlap check: read KLRAlgebras, SymmetricGroupBlocks, TwoKacMoodyAlgebras (main), GeometricKLRAlgebras, TensorProductAlgebrasAndKnotHomology, BMWAlgebras (open); nothing shared. The change adds no object; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; the change adds one metadata key and no prose, so 0 passages compared with 0 sources; largest share GDN, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 1–4 build the block isomorphism of Brundan–Kleshchev (2009), the graded Specht modules of Brundan–Kleshchev–Wang (2011), the graded cellular bases of Hu–Mathas (2010) and the graded form of Ariki's theorem (Ariki 1996; Brundan–Kleshchev 2009), the generalized Lascoux–Leclerc–Thibon conjecture; README Summary and GDN §§5.1–5.5, read.

Scope: mainstream mathematics — headline targets in Brundan–Kleshchev, Invent. Math. 178 (2009); Brundan–Kleshchev, Adv. Math. 222 (2009); Hu–Mathas, Adv. Math. 225 (2010); Brundan–Kleshchev–Wang, J. reine angew. Math. (2011); the source added, Brundan–Kleshchev, Math. Z. 266 (2010), verified from its Crossref record. No cited author is the pull request's author.

## Not verifiable

- Lusztig's book §§24.1 and 27.3 (§3.4): cited only through GDN §3.9; the book was not opened (carried from the previous review; the passage is unchanged).

Automatic checks set aside as false positives: the section check reports the two citations of GeometricKLRAlgebras (§3.6 in the *Needs:* line of §3.4, §6.2 in that of §4.1) as naming no roadmap, because it looks only at main; GeometricKLRAlgebras is the new roadmap of the open pull request this pull request declares as its supplier, and both sections exist at its head.

## Source issues

- none

## For the human reviewers

- none
