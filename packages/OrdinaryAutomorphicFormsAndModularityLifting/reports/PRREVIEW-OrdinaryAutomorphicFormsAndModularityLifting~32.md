# Review of OrdinaryAutomorphicFormsAndModularityLifting (pull request #7280 at 89e4dea)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental re-review of an unchanged folder. The pull request's title and description agree with this folder's changes against main. There are no small corrections and one carried format note; nothing further is referred to human reviewers.

## N01 — §2.16's supplier citations still differ from the house form

In TauCetiRoadmap/OrdinaryAutomorphicFormsAndModularityLifting/README.md, line 437, write `GL2AutomorphicRepresentationsAndTransfer §§R17.4.5 and R17.4.11` and `AutomorphicGaloisRepresentations §§3.11–3.14`, as Layer 2's Dependencies already does. This carries the previous format note; the cited sections exist.

## Previous findings

- N01 — not repaired: README line 437 still omits the section signs before the two GL2AutomorphicRepresentationsAndTransfer ids and retains the colon before AutomorphicGaloisRepresentations' section signs. Carried as N01.
- C01 — repaired: the earlier ownership correction remains in §3.38, line 494, and Scope and ownership, line 947: consequence (i) belongs to ClassicalSerreModularity; Theorem 1.1 and consequence (ii) remain here.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §3.38(i), cited in the description, against ClassicalSerreModularity I.1/residually-reducible-ordinary-lifting | odd p; degrees d = 5, 6; integer δ | README floors: ⌊6/2⌋ = 3, ⌊7/2⌋ = 3; supplier bounds: δ ≤ 3, δ ≤ 3.5, hence δ ≤ 3 | equivalent integer bounds | none |

The rows for untouched statements stand as in the previous review, of `e177323`.

- Change: 0 lines since `e177323`; against the merge base, 8 insertions and 10 deletions in README only; no layer, section or Lean declaration removed or renumbered.
- Description: the supplier-contract restriction and §3.38 ownership transfer match the diff; its unchanged-Needs claim holds; 22 roadmap files and one fingerprint record match the full diff, with no unlisted outside change.
- Source locators newly checked: 0; the seeded targets fall outside the empty incremental diff. No fresh source certification is claimed.
- Cross-roadmap references revisited: ClassicalSerreModularity's bound on main and at this head; GL2AutomorphicRepresentationsAndTransfer §§R17.4.5 and R17.4.11; AutomorphicGaloisRepresentations §§3.11–3.14.
- Automatic checks: every supplied check passed, including the targeted build and supplier-gap check; no failure set aside. Fresh dependency output: `depcheck: 168 roadmaps, 1165 edges, 0 problem(s)`.
- Fresh section output: `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` passes with four `declaration uses sorry` warnings only; the six supplied elaborated signatures retain their explicit hypotheses. No Lean declaration changed; no new one-tactic probe was needed.
- Fingerprints: 56 units of this folder read as editorial, with no record error; no new transition since the previous review. Metadata retains `core = true`. Filed text: none found.

Overlap check: retained the previous audit and reread the relevant ownership of ClassicalSerreModularity, PadicFamilies, GL2ModularityLifting and IntegralIwasawaTheoryPartII on main. ClassicalSerreModularity owns the cited ordinary lifting route and bound (i); PadicFamilies owns the supplied family theory; GL2ModularityLifting consumes this roadmap; IntegralIwasawaTheoryPartII owns Gross–Stark. No object is added by this incremental diff. The overlap report lists no dropped citation and reports #6810 and #7280 merge cleanly.

Source independence: changed passages only; 0 roadmap passages changed, so 0 new source comparisons. No layer was added, removed or reordered; the previous arrangement assessment stands.

Research link: Layers 4–5 hold the commutative-algebra and arithmetic inputs of Skinner–Wiles' residually reducible modularity theorems and their Theorem B (Skinner–Wiles 1999). §2.16 is the dyadic Hida-family step in the proof of Lemma 8.3.1 of Boxer–Calegari–Gee–Pilloni (2025) on abelian surfaces. This rests on the README and SW99.

Scope: mainstream mathematics — the change corrects locators and ownership and adds no section, target or source. Its statements are Skinner–Wiles, Publ. Math. IHÉS 89 (1999), Theorems A and B and their proofs (title page read on Numdam). No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- None within this incremental review's scope.

## Source issues

- none

## For the human reviewers

- none

