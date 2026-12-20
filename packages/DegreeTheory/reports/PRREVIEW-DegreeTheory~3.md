# Review of DegreeTheory (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 39 changed lines since `7bd4391`. Accepted, with no finding: every changed passage was checked again at this head, which is the head the previous review read. The five rewritten Dependencies lines and the new *Needs:* of §3.5 equal what their sections use from ComputabilityTheory on main, the step added to §1.4 (one functional for both halves of the pair) is correct and closes a gap in Shore's proof of Thm 5.2.15, and the file elaborates with `sorry` as its only warning. There are two small corrections, one of them on untouched text, and two format notes on untouched text, none blocking; nothing is left for a human to decide.

## C01 — The witness cited in §3.6 for non-increasing uses relies on a divergent computation

Lines 591–593 say that the uses of ComputabilityTheory's stage computations "are not increasing in the argument (the Check of ComputabilityTheory §9.1 has stage uses `0, 2, 0` at arguments `0, 1, 2`)". In that Check the program diverges at `2`, and the `0` there is the value §9.1 gives by convention to the use of a divergent computation; at the two convergent arguments the uses are `0, 2`, which increase. Lempp–Lerman's assumption (p. 14) concerns the use functions of convergent computations, so a reader who opens the cited Check does not find the failure the sentence claims. The claim itself is true, and the second Check of §3.6 shows it with two convergent computations: uses `2` at input `0` and `0` at input `1`.

The sentence would be right as: "but their uses need not increase in the argument (in the second Check below, the convergent computations at `0` and `1` have uses `2` and `0`)". The rewrite also dropped the other half of p. 14's assumption, that uses are nondecreasing in the stage, which the stage computations do not satisfy either and which the clause "nondecreasing in `s`" of the normalization answers; one clause would restore it.

## C02 — Untouched text: `Suggested.lean`, §1.2 (lines 366 and 372): cone avoidance follows in one step from its `1`-generic form

`exists_incomparable_le_jump` and `exists_isOneGeneric_incomparable_le_jump` are both admitted. A statement with the type of the first, placed after the second on a scratch copy at this head, is proved by `(exists_isOneGeneric_incomparable_le_jump hA).imp fun _ h => h.2`, so as a separate `sorry` the first asks an implementer for nothing beyond the second. The file derives its other corollaries from admitted headlines; stating the `1`-generic form first and deriving the plain form from it would match. This is for a separate pull request.

## N01 — Untouched text: `Suggested.lean`, lines 526–1760: the proved development of §§3.1–3.4 and 3.6 makes up most of the file

These lines are definitions and proved lemmas of Layer 3 that no headline statement mentions. The module docstring says so, so nothing misleads; if the file is to hold the headline statements only, this block is what would move out.

## N02 — Untouched text: `Suggested.lean`, line 408: `exists_orderEmbedding_le_zeroJump` takes `P : Type`

§1.3 says "every countable partial order". Nothing is lost, since a countable order in a higher universe is isomorphic to one in `Type`; `P : Type*` would match the prose.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.4 added step: one functional for both halves | `B = {0}`, `C = ∅`, `X = Φ_i^B = Φ_j^C`; `B = C` | read position `0`: answer `1` runs `Φ_i`, giving `X` on `B`; answer `0` runs `Φ_j`, giving `X` on `C`; `B = C`: `Φ_i` serves both | holds; Shore's `N_e` (p. 41) has one index and no such step | none |
| §1.4 `IsExactPair`, `exists_exactPair` (sample 0.4) | constant sequence `a_n = d` | `x ≤ b ∧ x ≤ c ↔ x ≤ d`: `b, c` have meet `d`; Lean: `Monotone a → ∃ b c, IsExactPair a b c` | README and Lean agree | none |
| §1.4 locators | Shore Def. 5.2.13, Thms 5.2.14–15, Prop. 5.2.16, Cor. 5.2.18 | first four on printed p. 40 (Shore lines 1491–1502); proof and Cor. 5.2.18 on printed p. 41 (page image) | match | none |
| §3.5 *Needs:* CT §3.1 (sample) | `Λ_i`, `i = 0, 1` | Lempp–Lerman p. 5 (lines 211–215): `Λ₀` recursive, `Λ_i` recursive in `∅⁽ⁱ⁾`; CT §3.1 proves the finite iterates `Z⁽ⁿ⁾` | supplier states what is used | none |
| §3.6 rewritten sentence | `evalStage_use_le`; CT §9.1 Check; §3.6 Check 2 | pin: `d.use ≤ s`; §9.1: uses `0, 2` convergent, `0` at divergent `2`; Check 2: convergent uses `2, 0` | claim true, cited witness weak | C01 |
| §3.6 locators | Lempp–Lerman pp. 2, 14 | p. 2 (lines 63–65): use bounded by stage of first appearance; p. 14 (lines 548–549): increasing in argument, nondecreasing in stage | match | none |
| §4.3 Check, quantifier order (sample) | `D = ∅`, `C` noncomputable c.e. | `A ⊕ ∅ ≡_T A`, so `∅ <_T A <_T C`, `A` depending on `C`; CT §9.4 item 1: low c.e. halves, neither computing the other, so each nonzero and below `B` | holds | none |
| §4.3 statement (sample) | Lempp–Lerman p. 13; `sacks_density` | source (lines 505–512): c.e. `A` with `D <_T A ⊕ D <_T C ⊕ D`, (19)–(21); Lean: `of D < of (A ⊕ D) < of C` under `of D < of C` | agree (`C ⊕ D ≡_T C`) | none |
| §4.3 removed sentence | — | the sentence on "the direct proof" is gone; the two searches and (26.1) stay | nothing stated is lost | none |
| Layer 0 Dependencies | needs of §§0.1–0.4 | CT `{2.2, 3.1} ∪ {1.1, 3.1, 8.3}` = `{1.1, 2.2, 3.1, 8.3}` | equals the line | none |
| Layer 1 Dependencies | needs of §§1.1–1.5 | CT `{1.1, 2.2, 3.1} ∪ {3.1} ∪ {5.3} ∪ {3.1} ∪ {3.2, 4.3}` | equals the line | none |
| Layer 2 Dependencies | needs of §§2.1–2.3 | CT `{0.2, 3.1} ∪ ∅ ∪ {4.3, 9.4}` | equals the line | none |
| Layer 3 Dependencies | needs of §§3.1–3.6 | 3.1–3.3 none; 3.4: CT 1.2; 3.5: CT 3.1; 3.6: CT 0.2 | equals the line | none |
| Layer 4 Dependencies | needs of §§4.1–4.4 | CT `{0.2, 1.2, 3.2, 4.3} ∪ {3.2} ∪ {0.2, 1.2, 9.4} ∪ {0.2, 9.1}` | equals the line | none |
| contracts: `RecursiveIn.rfind` moved | both pins | Mathlib has only the constructor `Nat.RecursiveIn.rfind`; `RecursiveIn.rfind` is in Tau Ceti `Computability/RecursiveIn.lean` | move correct | none |
| `Suggested.lean` docstring on §3.6 | declarations of `Normalization` | `sim`, `recUse`, `normStage`, `Converges` and their lemmas proved; no declaration for `e ↦ ê` | docstring accurate | none |
| headline: minimal degrees, jump theorem, Lachlan–Yates (unchanged) | comparable pair; `J = ∅″`, `C = ∅′` | smaller nonzero degree is a common lower bound; `sacks_jump_coneAvoiding` gives `a′ = 0″`, `a < 0′` | stated, corollaries proved from them | none |
| `exists_incomparable_le_jump` | one-step probe | closes by `Exists.imp` from the `1`-generic form | follows in one step | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | ComputabilityTheory §3.1 | yes | yes | iterated jumps, strictly increasing degrees |
| 3.5 | ComputabilityTheory §3.1 | yes | yes | finite iterates `Z⁽ⁿ⁾` |
| 3.6 | ComputabilityTheory §0.2 | yes | yes | stage evaluation and use |
| 3.6 | ComputabilityTheory §9.1 | yes | yes, as a weak witness | Check with uses `0, 2, 0`; C01 |
| 4.3 | ComputabilityTheory §§0.2, 1.2, 9.4 | yes | yes | §9.4: splitting into low c.e. halves |
| Layer 0 Dependencies | ComputabilityTheory §§1.1, 2.2, 3.1, 8.3 | yes | yes | |
| Layer 1 Dependencies | ComputabilityTheory §§1.1, 2.2, 3.1, 3.2, 4.3, 5.3 | yes | yes | |
| Layer 2 Dependencies | ComputabilityTheory §§0.2, 3.1, 4.3, 9.4 | yes | yes | |
| Layer 3 Dependencies | ComputabilityTheory §§0.2, 1.2, 3.1 | yes | yes | |
| Layer 4 Dependencies | ComputabilityTheory §§0.2, 1.2, 3.2, 4.3, 9.1, 9.4 | yes | yes | |

| remark of the previous review | passage at this head | status |
|---|---|---|
| C01 witness for non-increasing uses | lines 591–593 unchanged (same head) | not repaired; C01 again |
| C02 cone avoidance in one step | `Suggested.lean` lines 366, 372 unchanged | untouched text; C02 again |
| N01 proved Layer 3 block | unchanged | untouched text; N01 again |
| N02 `P : Type` | line 408 unchanged | untouched text; N02 again |

- Source locators checked against the text: Shore Def. 5.2.13, Thms 5.2.14–5.2.15, Prop. 5.2.16 (p. 40), the proof of 5.2.15 and Cor. 5.2.18 (p. 41, the latter page also as an image); Lempp–Lerman pp. 2, 5, 13, 14. Nine locators, all matching.
- Library declarations opened at the pins: `RecursiveIn.rfind` (Tau Ceti `Computability/RecursiveIn.lean`), the constructor `Nat.RecursiveIn.rfind` (Mathlib `Computability/RecursiveIn.lean`), `evalStage_use_le` (Tau Ceti `Computability/SingleOracle/Stage.lean`), `Set.strictMono_degree_iterate_jump` (Tau Ceti `Computability/Jump/Iterate.lean`).
- Cross-roadmap citations resolved on main: ComputabilityTheory §§0.2, 1.1, 1.2, 2.2, 3.1, 3.2, 4.3, 5.3, 8.3, 9.1, 9.4, with the text of §§3.1, 9.1 (and its Check) and 9.4 read.
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/DegreeTheory/Suggested.lean`: 17 `declaration uses sorry` warnings and no other message; no `set_option`. Probe on a scratch copy: none of the 17 admitted statements closes by `rfl` or `infer_instance`; `#check` gives `exists_orderEmbedding_le_zeroJump` with `P : Type`, and `sacks_density` and `exists_exactPair` as the README states them. No declaration changed against the merge base.
- Record kept: no layer, heading, item or declaration removed; `metadata.toml` has `core = true` (math.LO); every file changed outside this folder lies in a folder the pull request names as its own.
- The description read against the head: this folder's Lean file changes in a docstring only, no section id or *Needs:* id is renumbered, and the section check is clean, as it says.
- Downstream use: not repeated, since the change alters no statement; the headline statements are unchanged against the merge base.

Overlap check: read ComputabilityTheory, SecondOrderArithmetic, ReverseMathematics (main) and AdmissibleSets (open); nothing shared. The change adds no object. ComputabilityTheory lists infinite injury, density arguments and jump inversion as not in its scope; the cone-avoidance basis theorems of SecondOrderArithmetic and ReverseMathematics are about trees and `Π⁰₁` classes, not the statement of §1.2; AdmissibleSets names no Turing-degree structure.

Source independence: changed passages only; 4 passages compared with 2 sources (Shore pp. 40–41; Lempp–Lerman pp. 2, 5, 13, 14), nothing shared beyond formulas and the dozen-word statement of Lempp–Lerman's conventions on uses; largest share Shore, 26 of the 49 locators that name their source; contents not compared, since the diff adds, removes or reorders no layer.

Research link: the headline targets are the structure theorems of `D` and of the c.e. degrees (Spector 1956; Sacks 1963, 1964; Lachlan 1966; Yates 1966), on which Shore's chapters on the global and local structure build; Lempp–Lerman's framework (p. 2) serves the existential theory of the r.e. degrees with jump relations. This rests on the README and the sources read.

Scope: mainstream mathematics — headline targets are stated in Sacks, Ann. of Math. 77 (1963) and 80 (1964) and Trans. AMS 108 (1963), and Soare, J. Symbolic Logic 41 (1976); venues verified from Lempp–Lerman's reference list and the journal's page; no cited author is the pull request's author.

## Not verifiable

- Nothing in the changed passages. Miller's notes and Soare's paper are cited only in untouched passages and were not opened in this review.

Automatic checks set aside as false positives: three definitions were flagged for choosing a datum (the jump of a set degree, the node of the true path, and the true path), but the file proves each value independent of the choice (`jump_of`, and uniqueness of the liminf outcome). The citation reader reported `TrueStages.IsTrueStage` as declared nowhere, but `Suggested.lean` declares it in its own namespace.

## Source issues

- **Misprint** in Shore at the proof of Theorem 5.2.15, p. 41: the source says the step for `N_e` asks for extensions on which `Φ_e(x)` converges to equal values; it should be different values, since the verification derives its contradiction from a disagreement; affects the proof.
- **Gap** in Shore at the proof of Theorem 5.2.15, p. 41: the source says the requirements `N_e` use one functional for both sets (later written `N_{e,i}`), without showing that every set computable from both meets one of them; it should index by pairs, or note that one functional suffices by reading a place where the two sets differ; affects the proof.

## For the human reviewers

- none
