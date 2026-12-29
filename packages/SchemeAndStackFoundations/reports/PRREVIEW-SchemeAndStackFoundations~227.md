# Review of SchemeAndStackFoundations (pull request #9941 at 6c4f0aa)
**Verdict:** accepted

**Summary.** Accepted: the nonzero-kernel correction in §4.27(b) is correct and preserves the general obstruction statement and its use by the consumer. The description now gives the correct order against #9840 and accurately describes this folder's additions. There are no findings, small corrections or format notes in this round; D01 remains deferred, and there is no additional question for human reviewers.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: §4.27(b) still defines the obstruction for arbitrary annihilated kernels using Stacks 08V5(1); only its identification with §4.6 is restricted to small extensions.
- C01 — repaired: the description places #6898, #7915 and #8113 before this pull request and #9840 after it; the later addition renumbers.
- C02 — not repaired: deferred (D01).
- C03 — repaired: README §4.27(b), lines 9423–9424, now says “when `J` is nonzero and principal”, matching §4.2, line 7568.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.27(b): comparison with §4.6 | `B = A = k`, `J = 0` | `dim_k J = 0`; revised condition false; small-extension condition false; both obstruction groups are `0` | identity excluded from small extensions; general statement retained | C03 repaired |
| §4.27(b): comparison with §4.6 | `B = k[ε]/(ε²) → k`, `J = (ε)` | `dim_k J = 1`, `m_B J = 0`; revised condition true; small-extension condition true; `H²(T_Z) ⊗ J ≅ H²(T_Z)` | hypotheses agree | none |
| §4.27(b): general obstruction remains available | `B = k[x,y]/(x,y)² → k`, `J = (x,y)` | `dim_k J = 2`, `m_B J = 0`; principal condition false; small-extension condition false; obstruction space `H²(T_Z)²` | general class retained; §4.6 comparison not invoked | none |

The rows for untouched statements stand as in the previous review, of `f94006c`.

- Sources: 1 locator opened, Stacks, Formal Deformation Theory, Definition 90.3.2 (06GD; chapter-local Definition 3.2), requiring a nonzero principal kernel annihilated by the maximal ideal. The seeded §4.27 overlaps this correction; the other sampled passages are unchanged.
- References: 2 internal citations rechecked, §§4.2 and 4.6; 1 affected consumer checked, AbelianDualityAndLiftingPartII §§2.3(b), 2.4(a), where `ε ≠ 0`, `J = (ε) ≅ k`. No cross-roadmap prerequisite was added or changed.
- Record and description: 135 insertions, 0 deletions against the merge base; 4 sections added, 0 layers or Lean declarations removed or renumbered. The description records the additions, both Dependencies sentences and the consumer entry; the outside-folder diff is empty after the five allocated folders and record are excluded. `metadata.toml` has `core = true`.
- Overlap check: the previous review's scope comparisons of PurityForFlatCohomology, EtaleCohomologyFoundations and VirtualFundamentalClassPartII stand; the correction adds no object or ownership claim. The description now assigns renumbering to the later merger for the shared ids, consistently with the merge order.
- Automatic checks: the worker's targeted build and supplier-gap check have no reported failure. The two outside-folder hits are set aside below. The 46 unclassified fingerprints remain D01; the new record classifies only PadicDifferentialEquationsAndRigidCohomology.
- Dependency and section checks rerun, both exit 0: `depcheck: 169 roadmaps, 1199 edges, 0 problem(s)`; `sections: 0 finding(s) against c6225219a4ac (CYCLE, UNRESOLVED and HELD block)`. No UPWARD or CYCLE line.
- Elaboration: `lake env lean` of `TauCetiRoadmap/SchemeAndStackFoundations/Suggested.lean` exits 0 with exactly 66 `sorry` warnings and no other output. The file and its signatures are unchanged; no new one-tactic or binder probe is required by this diff.
- Filed text: none found.

Source independence: changed passages only: 1 passage compared with 1 source (Stacks 06GD); no shared expression beyond necessary mathematical terminology. No source locator was added or changed; the previous review's largest-share count remains stacks-project, 5 of 5 locators in its reviewed diff. No layer was added, removed or reordered, so the arrangement comparison stands.

Research link: §§4.27–4.28 and 5.14 are the embedded-deformation, Hilbert-scheme and Euler-sequence inputs with which AbelianDualityAndLiftingPartII lifts projectively embedded abelian schemes along henselian pairs, on the way to the function-field Birch–Swinnerton-Dyer theorem stated in DivisorClassesOnSurfacesOverFiniteFields. Rests on the README's Downstream consumers and the consumer's README.

Scope: mainstream mathematics — scheme and stack foundations resting on Grothendieck's EGA IV₃ and IV₄ (Publ. Math. IHÉS 28, 1966; 32, 1967; verified on the Numdam copies) and the Stacks project; the added sections are standard deformation theory (Stacks 02HX, 0CZU, 02VL).

## Filed text

Filed text: none found.

## Not verifiable

- none

Automatic checks set aside as false positives: changes must stay within the roadmap folders allocated to this pull request so that unrelated edits do not escape review. The two flagged AdicSpacesPartIV files belong to a folder explicitly allocated its own review, so they do not violate that restriction; their compliance is assessed in that folder's review.

## Source issues

- none

## For the human reviewers

- none
