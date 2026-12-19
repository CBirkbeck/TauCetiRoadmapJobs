# Review of DegreeTheory (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 39 changed lines since `7bd4391`. Accepted, with no finding. The earlier review's blocking point (the citation form of Layer 0's Dependencies) is repaired, and so are three of its four small corrections. Every rewritten Dependencies line and the new *Needs:* of §3.5 match what their sections use in ComputabilityTheory on main. The step added to §1.4, that one functional computes from both halves of the pair any set that each half computes, is correct and fills a gap in Shore's proof of Thm 5.2.15. There are two small corrections, one of them on untouched text, and two format notes on untouched text, none blocking; nothing is left for a human to decide.

## C01 — The witness cited in §3.6 for non-increasing uses relies on a divergent computation

Lines 591–593 now say that the uses of ComputabilityTheory's stage computations "are not increasing in the argument (the Check of ComputabilityTheory §9.1 has stage uses `0, 2, 0` at arguments `0, 1, 2`)". In that Check the program diverges at `2`, and `0` is the value §9.1 assigns by convention to the use of a divergent computation. At the convergent arguments `0` and `1` the uses `0, 2` do increase. Lempp–Lerman's assumption on p. 14 is about the use functions of convergent computations, so a reader who checks the witness finds that it does not show the failure the sentence claims. The claim is true, and the second Check of §3.6 witnesses it with two convergent computations: on input `0` the program reads the answer at `1` (use `2`), and on input `1` it returns `0` with no query (use `0`).

The sentence would read correctly as: "but their uses need not increase in the argument (in the second Check below, the convergent computations at `0` and `1` have uses `2` and `0`)". The rewrite also no longer says that these uses can decrease from one stage to the next, which they can (an answer that changes below the use can shorten the computation). That failure is what the clause "nondecreasing in `s`" of the normalization addresses, and one clause could restore it.

## C02 — Untouched text: `Suggested.lean`, §1.2 (lines 366 and 372): cone avoidance follows in one step from its `1`-generic form

Both `exists_incomparable_le_jump` and `exists_isOneGeneric_incomparable_le_jump` are admitted. On a scratch copy at this head, the first closes with `(exists_isOneGeneric_incomparable_le_jump hA).imp fun _ h => h.2`, so as a separate `sorry` it asks an implementer for nothing beyond the second. The file already derives its other corollaries from admitted headlines, and the plain form can be proved from the `1`-generic one in the same way. This was raised before; it belongs to a separate pull request.

## N01 — Untouched text: `Suggested.lean`, lines 526–1760: the proved development of §§3.1–3.4 and 3.6 makes up most of the file

These lines hold definitions and proved lemmas of Layer 3 that no headline mentions, some of them Lean forms of README Checks. The module docstring says so, so nothing misleads. If the file is to be the list of headline statements, this block is what would move out.

## N02 — Untouched text: `Suggested.lean`, line 408: `exists_orderEmbedding_le_zeroJump` takes `P : Type`

§1.3 says "every countable partial order". A countable order in a higher universe is isomorphic to one in `Type`, so nothing is lost; `P : Type*` would match the prose.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.4 added step: one functional for both halves | `B = {0}`, `C = ∅`, `X = Φ_i^B = Φ_j^C`; `B = C` | read position `0`: `1` runs `Φ_i`, gives `X` on `B`; `0` runs `Φ_j`, gives `X` on `C`; if `B = C`, `Φ_i` serves both | holds; Shore's requirements `N_e` use one index without this step | none |
| §1.4 locators (sample) | Shore Def. 5.2.13, Thms 5.2.14–15, Prop. 5.2.16, Cor. 5.2.18 | ideal: downward and join closed; `{X ≤ A, B} = {X : ∃n X ≤ C_n}`; Prop. 5.2.16 uses joins `⊕_{j<i} D_j`; cor. on p. 41 | match pp. 40–41 (page images) | none |
| §3.5 *Needs:* CT §3.1 (sample) | `Λ_i` for `i = 0, 1` | LL p. 5: `Λ₀` recursive, `Λ_i` recursive in `∅⁽ⁱ⁾`; CT §3.1 has finite iterates `Z⁽ⁿ⁾` | supplier covers the use | none |
| §3.6 rewritten sentence (sample) | `evalStage_use_le`; CT §9.1 Check; §3.6 Check 2 | `d.use ≤ s` at the pin; §9.1 uses `0, 2` convergent, `0` divergent at `2`; Check 2: convergent uses `2, 0` | claim true, cited witness weak | C01 |
| §3.6 locators | LL p. 2, p. 14 | p. 2: use bounded by stage of first appearance; p. 14: increasing in argument, nondecreasing in stage | match | none |
| §4.3 Check, quantifier order (sample) | `D = ∅`, `C = K`; one `A` below all | `A ⊕ ∅ ≡_T A`, so `∅ <_T A <_T K`; a single `A` below every `C` fails by §4.4's minimal pair | holds, now read per `C` | none |
| §4.3 removed sentence | — | sentence on "the direct proof" removed; the two parallel searches still end as stated (26.1) | nothing stated is lost | none |
| Layer 0 Dependencies | needs of §§0.1–0.4 | CT `{2.2, 3.1} ∪ {1.1, 3.1, 8.3}` = `{1.1, 2.2, 3.1, 8.3}` | equal to the line | none |
| Layer 1 Dependencies | needs of §§1.1–1.5 | CT `{1.1, 2.2, 3.1} ∪ {3.1} ∪ {5.3} ∪ {3.1} ∪ {3.2, 4.3}` | equal to the line | none |
| Layer 2 Dependencies | needs of §§2.1–2.3 | CT `{0.2, 3.1} ∪ ∅ ∪ {4.3, 9.4}` | equal to the line | none |
| Layer 3 Dependencies | needs of §§3.1–3.6 | 3.1–3.3: none; 3.4: CT 1.2; 3.5: CT 3.1; 3.6: CT 0.2 | equal; no false edge to CT §3.5 | none |
| Layer 4 Dependencies | needs of §§4.1–4.4 | CT `{0.2, 1.2, 3.2, 4.3} ∪ {3.2} ∪ {0.2, 1.2, 9.4} ∪ {0.2, 9.1}` | equal to the line | none |
| contracts: `RecursiveIn.rfind` moved | Mathlib and Tau Ceti at pins | Mathlib has only constructor `Nat.RecursiveIn.rfind`; `RecursiveIn.rfind` in Tau Ceti `Computability/RecursiveIn.lean` | move correct | none |
| `Suggested.lean` docstring, §3.6 | declarations of §3.6 | `recUse_le`, `recUse_strictMono`, `normStage_persist`, `eventually_normStage` proved; no declaration for `e ↦ ê` | docstring accurate | none |
| headline: exact pair | eventually constant `a`; iterated jumps | ideal principal; glb `g ≤ a_n < a_{n+1} ≤ g` impossible | `exists_exactPair`, `not_exists_inf` stated | none |
| headline: minimal degrees | `c = 0`; c.e. minimal | cover below `0″`; Tau Ceti low c.e. set strictly between | `exists_isMinimal_le_zeroJump`, `not_isCE_of_isMinimal` stated | none |
| headline: Sacks jump | `J = ∅″`, `C = ∅′` | high incomplete: `a′ = 0″`, `∅′ ≰_T A` | `sacks_jump_coneAvoiding`, `exists_isCE_high_lt_zeroJump` stated | none |
| headline: density | `D = ∅`; `D <_T C` | `C ⊕ D ≡_T C`; `D <_T A ⊕ D <_T C` | `sacks_density`, `exists_isCE_mem_Ioo` stated | none |
| headline: Lachlan–Yates | comparable pair | smaller nonzero degree is a common lower bound, so excluded | `lachlan_yates`, `exists_isMinimalPair_isCE` stated | none |
| `exists_incomparable_le_jump` | one-step probe | closes by `Exists.imp` from the `1`-generic form | follows in one step | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | ComputabilityTheory §3.1 | yes | yes | iterated jumps for the lattice corollary |
| 3.5 | ComputabilityTheory §3.1 | yes | yes | finite iterates `Z⁽ⁿ⁾` |
| 3.6 | ComputabilityTheory §0.2 | yes | yes | stage evaluation, use principle |
| 3.6 | ComputabilityTheory §9.1 | yes | yes, as a weak witness | Check: uses `0, 2, 0`; C01 |
| 4.3 | ComputabilityTheory §9.4 | yes | yes | no nonzero c.e. degree is minimal |
| Layer 0 Dependencies | ComputabilityTheory §§1.1, 2.2, 3.1, 8.3 | yes | yes | |
| Layer 1 Dependencies | ComputabilityTheory §§1.1, 2.2, 3.1, 3.2, 4.3, 5.3 | yes | yes | |
| Layer 2 Dependencies | ComputabilityTheory §§0.2, 3.1, 4.3, 9.4 | yes | yes | |
| Layer 3 Dependencies | ComputabilityTheory §§0.2, 1.2, 3.1 | yes | yes | |
| Layer 4 Dependencies | ComputabilityTheory §§0.2, 1.2, 3.2, 4.3, 9.1, 9.4 | yes | yes | |

| earlier remark | passage at this head | status |
|---|---|---|
| R01 Layer 0 Dependencies form | line 169: "ComputabilityTheory §§1.1, 2.2, 3.1 and 8.3, Mathlib and Tau Ceti" | repaired |
| C01 quantifier order in the Check of §4.3 | lines 787–789: "below every noncomputable c.e. degree, a nonzero c.e. degree strictly below it" | repaired |
| C02 "the direct proof of density" | sentence removed after line 779 | repaired |
| C03 cone avoidance in one step | `Suggested.lean` lines 366, 372 unchanged | not repaired; untouched, now C02 |
| C04 needs of §3.5 and of Layer 1 | line 580: "ComputabilityTheory §3.1"; line 311 adds §§1.1, 2.2 | repaired |
| N01 proved Layer 3 block | unchanged | untouched, now N01 |
| N02 `P : Type` | line 408 unchanged | untouched, now N02 |

- Source locators checked against the text: Shore Def. 5.2.13, Thms 5.2.14 and 5.2.15, Prop. 5.2.16 (p. 40), the proof of 5.2.15 and Cor. 5.2.18 (p. 41), read from page images; Lempp–Lerman pp. 2, 5, 13, 14.
- Library declarations opened at the pins: `RecursiveIn.rfind` (TauCeti `Computability/RecursiveIn.lean`), the constructor `Nat.RecursiveIn.rfind`, `RecursiveIn.iff_nat`, `RecursiveIn.partrec_of_const` (Mathlib `Computability/RecursiveIn.lean`), `evalStage_use_le` (TauCeti `Computability/SingleOracle/Stage.lean`).
- Cross-roadmap citations resolved: ComputabilityTheory §§0.2, 1.1, 1.2, 2.2, 3.1, 3.2, 4.3, 5.3, 8.3, 9.1, 9.4 on main, including the Check of §9.1 and the corollaries of §9.4.
- Dependency check: `depcheck: 50 roadmaps, 171 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/DegreeTheory/Suggested.lean`: 17 `declaration uses sorry` warnings and no other message. On a scratch copy, `#check` gives `exists_orderEmbedding_le_zeroJump` with `P : Type` and `TrueStages.IsTrueStage : (ℕ → Set ℕ) → ℕ → ℕ → Prop`. No declaration changed, so the earlier comparison of all 194 elaborated types stands.
- Headline theorems, all stated: `exists_exactPair`, `not_isLUB_range_of_strictMono`, `not_exists_inf`, `exists_covBy_le_jump_jump`, `exists_isMinimal_le_zeroJump`, `not_isCE_of_isMinimal`, `sacks_jump_coneAvoiding`, `sacks_jump`, `exists_isCE_high_lt_zeroJump`, `sacks_density`, `exists_isCE_mem_Ioo`, `lachlan_yates`, `exists_orderEmbedding_le_zeroJump`, `friedberg_jump_inversion`, `shoenfield_jump_inversion`.
- Record kept: no layer, heading, item or declaration removed against the merge base; `metadata.toml` has `core = true` (math.LO); nothing is changed outside the folders the pull request names.
- The description was read against the head. That the Lean files change only in docstrings, that no id is renumbered and that the section check is clean all agree with this folder.

Overlap check: read ComputabilityTheory, SecondOrderArithmetic, ReverseMathematics (main) and HigherRecursionTheory (open); nothing shared. The change adds no object. SecondOrderArithmetic's cone-avoidance basis theorem is about `Π⁰₁` classes, not the statement of §1.2. HigherRecursionTheory leaves hyperdegrees outside, and the jump inversion it names is that of computable structure theory.

Source independence: changed passages only; 4 passages compared with 2 sources (Shore pp. 40–41; Lempp–Lerman pp. 2, 5, 13–14); nothing shared beyond formulas and the dozen-word statement of Lempp–Lerman's use conventions; largest share Shore, about 58 of some 120 locator mentions (references table included); contents not compared, since the diff adds, removes or reorders no layer.

Research link: the headline targets are the structure theorems of `D` and the c.e. degrees (Spector 1956; Sacks 1963, 1964; Lachlan 1966; Yates 1966), on which Shore's chapters on the global and local structure build. Lempp–Lerman's framework (p. 2) serves the existential theory of the r.e. degrees with jump relations. This rests on the README and the sources read.

Scope: mainstream mathematics — headline targets are stated in Sacks, Ann. of Math. 77 (1963) and 80 (1964) and Trans. AMS 108 (1963), and Soare, J. Symbolic Logic 41 (1976); venues verified from Lempp–Lerman's reference list and the journal's page; no cited author is the pull request's author.

## Not verifiable

- Nothing in the changed passages. Miller's notes and Soare's paper are cited only in untouched passages and were not consulted in this review.

Automatic checks set aside as false positives: three definitions were flagged for choosing a datum (the jump of a set degree, the node of the true path, and the true path), but the file proves each value independent of the choice (`jump_of`, and uniqueness of the liminf outcome). The citation reader reported `TrueStages.IsTrueStage` as declared nowhere, but `Suggested.lean` declares it in its own namespace, as `#check` confirms.

## Source issues

- **Misprint** in Shore at the proof of Theorem 5.2.15, p. 41: the source says the step for `N_e` seeks extensions on which `Φ_e(x)` converges to equal values; it should be different values, since the verification acts on a disagreement; affects the proof.
- **Gap** in Shore at the proof of Theorem 5.2.15, p. 41: the source says the requirements `N_e` use one functional for both `A` and `B` (later called `N_{e,i}`), and does not show that every set computable from both meets one; it should index by pairs or note that one functional suffices by reading a place where `A` and `B` differ; affects the proof.

## For the human reviewers

- none
