# Review of DegreeTheory (pull request #7280 at e177323)
**Verdict:** accepted

**Summary.** Accepted: the incremental changes repair the earlier supplier-list and cone-avoidance remarks without changing the mathematical statements. The description now accounts for the added declarations and import. There are no findings or small corrections and two carried format notes on untouched text, neither blocking. No unresolved question is left for the human reviewer.

## N01 — Untouched text: the Layer 3 development in Suggested.lean exceeds the headline-test role

In `TauCetiRoadmap/DegreeTheory/Suggested.lean`, lines 559–1813, the definitions and proved development of §§3.1–3.4 and 3.6 remain as in the previous review. Moving this development to the library would leave the file focused on headline statements; this is separate work on unchanged text.

## N02 — Untouched text: the countable-order embedding signature fixes the universe

In `TauCetiRoadmap/DegreeTheory/Suggested.lean`, §1.3, line 441, `exists_orderEmbedding_le_zeroJump` still takes `P : Type`; `P : Type*` would match the README's “every countable partial order”. This remains a nonblocking note for separate work.

## Previous findings

The previous review had no P1 or P2 findings. Its other remarks:

- C01 — repaired: README line 896 removes `Set.turingEquivalent_jump_jump`; no remaining section or Lean proof uses it.
- C02 — repaired: `exists_incomparable_le_jump`, lines 406–408, projects the last three conjuncts from `exists_isOneGeneric_incomparable_le_jump`, now stated first.
- C03 — repaired: the description names `TruePath.isLiminfOutcome_liminfOutcome`, the substitution import, and the cone-avoidance derivation.
- N01 — not repaired: the unchanged Layer 3 development remains; N01 above.
- N02 — not repaired: `P : Type` remains at line 441; N02 above.

## Verified sound

For the cone-avoidance rows, write `K = ∅′` and `Q(A,B) = (B ≤_T A′, ¬A ≤_T B, ¬B ≤_T A)`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.2 plain cone avoidance, new proof | witness `B`, proof `⟨g,p,q,r⟩` of generic form | `h.2 = ⟨p,q,r⟩`; same witness and same three conjuncts | exact projection; noncomputability binder retained | admitted proof replaced |
| §1.2 cone-avoidance bounds | `A=K`; `B=∅,K,K′` | `Q(K,∅)=(T,T,F)`; `Q(K,K)=(T,F,F)`; `Q(K,K′)=(T,F,T)` | all three incorrect witnesses excluded | none |
| §1.2 noncomputability hypothesis | `A=∅`, arbitrary `B` | `¬ComputablePred(A)=False`; `A≤_T B=True`, so `¬A≤_T B=False` | hypothesis necessary | none |
| §1.2 generic form, reordered declaration | `G=∅`; `W` strings containing a `1` | every `initSeg G n∉W`; `initSeg G n ++ [true]∈W`; both genericity alternatives false | empty witness rejected; signature unchanged | docstring reorganized |
| Module docstring: low minimal pair gives pair below `0′` | `a′=b′=0′` | `a<a′=0′`, `b<b′=0′`; both asserted weak bounds true | matches lines 416–419 | proved corollary now listed |

The rows for untouched statements stand as in the previous review, of `4ba3c23`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ComputabilityTheory §3.1 | yes | yes | README lines 750–790 on main give the jump, strictness, monotonicity, and lowness; no supplier change |

- Source sample: no seeded target's mathematical passage changed; the supplier-list deletion affects §0.2 only. Three locators rechecked in the source-service-fetched Shore PDF: Theorem 5.2.2, pp. 37–38; Theorem 5.2.9, p. 39; Exercise 5.2.11, p. 40. The generic strengthening is unchanged; its extra meet/avoid stages are decidable in ∅′ ≤ A′.
- Pinned declarations opened: `Set.turingReducible_jump`, `Set.not_jump_turingReducible`, `Set.turingReducible_jump_jump`, `Set.turingEquivalent_jump_jump` (`TauCeti/Computability/Jump/Basic.lean`, lines 169, 174, 222, 232); the narrower `TauCeti.exists_low_incomparable_degree` (`TauCeti/Computability/SacksSplitting/Degree.lean`, line 272) requires incomplete c.e. input.
- Elaboration: the unchanged-head file and a scratch copy with three explicit `#check @...` commands succeed; 16 `sorry` warnings only, no lost hypothesis in the touched signatures. The existing generic target keeps its admission; the corollary now has its one-step proof.
- Automatic checks: all passed, including the targeted build and supplier-gap check. Independently rerun dependency check: `depcheck: 142 roadmaps, 697 edges, 0 problem(s)`; section check: `sections: 0 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints: 38 editorial and 3 strengthened entries for this folder; comparison with the receiving branch preserves the editorial statements. This round removes an unused contract name and proves an existing corollary; no new required result.
- Record and scope: all five layers and their ids remain; no declaration is removed; `core = true` remains. No change lies outside the authorized folders and fingerprint record; `PROGRESS.md` and `STATUS.md` are inherited from main.
- Description: the DegreeTheory paragraph matches this head, including the three added declarations, import and cone-avoidance derivation; 22 roadmap files plus the fingerprint record match the prose. No new omission or contradiction found.
- Filed text: none found.

Overlap check: read ComputabilityTheory, SecondOrderArithmetic, HigherRecursionTheory on main and their #6810 texts, plus ReverseMathematics and TypeTwoComputability at #6810; no new ownership conflict. ComputabilityTheory owns the jump and c.e. cone avoidance; SecondOrderArithmetic owns cone-avoidance basis theorems; DegreeTheory retains general incomparable generic witnesses. No object is added in this round; the DegreeTheory README at #6810 equals this pull request’s merge-base README.

Source independence: changed passages only; 3 passages compared with 1 source (the two cone-avoidance docstrings and the module sentence about low minimal pairs, against Shore, Theorem 5.2.2 and Theorem 5.2.9 with Exercise 5.2.11); no copied expression or reused material found. Largest share remains Shore, 26 of 49 source-naming locators; contents comparison not repeated because no layer was added, removed or reordered.

Research link: the headline targets are the structure theorems of `D` and of the c.e. degrees (Spector 1956; Sacks 1963, 1964; Lachlan 1966; Yates 1966), on which Shore's chapters on the global and local structure build; Lempp–Lerman's framework (p. 2) serves the existential theory of the r.e. degrees with jump relations. This rests on the README and the sources read.

Scope: mainstream mathematics — headline targets are stated in Sacks, Ann. of Math. 77 (1963) and 80 (1964) and Trans. AMS 108 (1963), and Soare, J. Symbolic Logic 41 (1976); venues verified from Lempp–Lerman's reference list and the journal's page; no cited author is the pull request's author.

## Not verifiable

- Nothing in the changed passages. Sources cited only in untouched passages were not reopened.

## Source issues

- none

## For the human reviewers

- none
