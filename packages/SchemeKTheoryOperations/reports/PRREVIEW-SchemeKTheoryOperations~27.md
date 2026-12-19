# Review of SchemeKTheoryOperations (pull request #7211 at fd86bec)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `f50dae0`. The one changed paragraph, on K-representability in §6.9, was checked against Riou's paper, against Morel–Voevodsky's article, against the sections and roadmaps that use §6.9, and against the earlier review, whose two findings are both repaired: §6.9 constructs `H•(S)` and `ℤ×Gr` itself again and no longer cites UnstableMotivicHomotopyTheory. No finding remains. There are two small corrections, neither blocking, and no format notes; nothing is left for a human to decide.

## C01 — In §6.9, the Riou locator does not cover the comparison of the product with Soulé's

In the changed paragraph (line 2682), "Compare the resulting higher operations and product with Soulé's" is supported by "Riou, 3.3 (p. 13)" for the operations only: Theorem 3.3.2 (p. 14) compares the action of `R_ℤGL` with Soulé's. Riou compares the product with Waldhausen's, in Proposition 3.2.1 (p. 13), and with Quillen's and Loday's in Remark 3.2.2; no statement there concerns Soulé's product. A reader who opens the locator finds no product comparison. Cite Proposition 3.2.1 for the product, and say how Waldhausen's product reaches Soulé's: through §6.8's comparison of the matrix tensor pairing with the derived K-product. The earlier review raised the same point; the sentence is now part of the changed line.

## C02 — UnstableMotivicHomotopyTheory still says that this roadmap uses its `H•(S)` and its Grassmannians

In `TauCetiRoadmap/UnstableMotivicHomotopyTheory/README.md`, Downstream consumers (lines 1405–1406): "The SchemeKTheoryOperations roadmap uses `H•(S)` of §2.3 and the Grassmannians of §4.3 for the representability of algebraic K-theory." At this head §6.9 constructs both itself (its *Needs:* line, line 2684, cites only §§6.6–6.8), and the description says that this roadmap takes nothing from UnstableMotivicHomotopyTheory. The sentence was written for the earlier head. Remove it there, or replace it by the statement that §6.9 here is the owner on main of `H•(S)` over a regular base and of `ℤ×Gr`, which that roadmap states in model-categorical generality.

## Verified sound

Earlier findings, at this head:

- R01 (supply cycle through UnstableMotivicHomotopyTheory): repaired. Line 2684 reads "*Needs:* §6.7, pointed sheaf model; §6.6, Grassmannian bundle geometry; §6.8, natural K₀ operations."; the README names UnstableMotivicHomotopyTheory nowhere (0 occurrences), and the subsection From UnstableMotivicHomotopyTheory is gone.
- R02 (stable `Gr` not supplied): repaired. Line 2682: "construct the pointed A¹-homotopy category, infinite Grassmannian and Morel–Voevodsky K-representability on Sm/S as named preliminary targets here".
- C01 (Layer 6 Dependencies, line 2854, and Scope and ownership, line 3188): repaired by the repair of R01; both sentences are true of the head.
- C02 (description): repaired; the description now states the finite Krull dimension and that nothing is taken from UnstableMotivicHomotopyTheory.
- C03 (Riou locator for the product): not repaired; C01 above.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.9 `[Sⁿ∧X₊,ℤ×Gr]≅K_n(X)`, S regular Noetherian separated of finite Krull dimension | X=S=Spec k, n=0, 1 | n=0: `ℤ×π₀Gr(k)=ℤ=K₀(k)`; n=1: `GL(k)/E(k)=k^×=K₁(k)` | holds | none |
| same, hypothesis "finite Krull dimension" (added) | Morel–Voevodsky's standing hypotheses; Riou's convention | MV: Sm/S for Noetherian S of finite dimension (p. 95; again p. 130); Thm 3.13 (p. 140) in that setting. Riou §1.1 (p. 3): Noetherian separated regular, dimension unstated | the head's hypothesis is the one the construction of `H•(S)` has | none |
| same, hypothesis "regular" | cuspidal curve `k[t²,t³]` | `Pic(A[x])≠Pic(A)` (A not seminormal), so K₀ is not A¹-invariant | hypothesis needed, present | none |
| §6.9 `End_H(S)(ℤ×Gr)≅Nat(K₀,K₀)` (Riou Thm 0.2, p. 2) | constant operation τ=1; pointed vs unpointed | τ=1 is natural, not pointed; Riou's bijection is in unpointed H(S) with presheaves of sets: README writes `End_H(S)` | matches | none |
| "Compare the resulting higher operations and product with Soulé's" | Riou §§3.2–3.3 | operations: Thm 3.3.2 (p. 14), Soulé's action; product: Prop. 3.2.1 (p. 13), Waldhausen's | operations covered, product not | C01 |
| removal of "With finite-dimensional S" before the comparison | standing hypothesis of the paragraph | finite Krull dimension is now in the paragraph's first sentence; the comparison keeps the hypothesis it had | no generality changed for the comparison | none |
| users of the K-representability paragraph (§7.1; the cube-operation contract in Downstream consumers; MotivicEtaleKTheory §2.0a) | base hypotheses of each | §6.8/§7.1 scope: regular finite-dimensional Noetherian with ample family (line 2738); MotivicEtaleKTheory line 133: "regular ample-family domain" | all inside finite Krull dimension; narrowing breaks no use | none |
| Layer 6 Dependencies (line 2854), Scope (line 3188) | against the head's §6.9 | both say the unstable A¹ category and K-representability are targets here; §6.9 constructs them | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.9 (K-representability paragraph, changed) | no other roadmap (§§6.6–6.8 only) | — | — | the earlier head's citation of UnstableMotivicHomotopyTheory is removed |
| §6.9 (line 2659, untouched) | StableHomotopyKTheory §§7.1–7.7 | yes, on main | yes: Moore spectra, `E/m`, Bockstein and universal coefficient sequences | unchanged |
| §6.9 (line 2667, untouched) | GeneralizedCohomology G2.5 | yes, on main | yes: suspension-spectrum adjunction | unchanged |
| §6.9 (line 2667, untouched) | StableHomotopyKTheory §§5.7–5.8, 5.18 and 7.1–7.7 | yes, on main | yes: cones and fibres, fibre/cofibre shift, connective deloopings, Moore coefficients | unchanged |

- Source locators checked against the text: Riou Theorems 0.1 and 0.2 (p. 2), §1.1 (p. 3), Proposition 3.2.1 and Remark 3.2.2 (p. 13), §3.3 with Theorem 3.3.2 (pp. 13–14) (Riou lines 50–76, 116–123, 499–551); Morel–Voevodsky, Publ. Math. IHÉS 90, pp. 95, 130 and Theorem 3.13 (p. 140), read on Numdam.
- Cross-roadmap citations resolved: the three of §6.9's untouched *Needs:* lines on main; MotivicEtaleKTheory line 133 and UnstableMotivicHomotopyTheory lines 1405–1406 and 1431–1432 at this head; MotivicHomotopyAndCobordismDictionary at the head of its open pull request (its citations of §6.9 call it the narrower owner over a regular base, still true).
- Record comparison with the merge base: one line of §6.9 changed; no layer, section, heading or Lean declaration removed, renumbered or added.
- Dependency check: `depcheck: 50 roadmaps, 176 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against f50dae0cdcdd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: three `sorry` warnings (lines 74, 92, 110), no error; the file is unchanged. The automatic checks all passed.
- No file outside the roadmap folders the pull request owns is changed. The other open pull request that changes this folder merges cleanly with this head.
- Seeded targets lie in untouched text the change does not affect, except §§6.7–6.8 as the changed paragraph uses them (pointed sheaf model; natural K₀ operations), which supply what is used. The downstream-use check belongs to a full review and was not run.
- Overlap check: read KTheoryFiniteLocalFields, GeneralAlgebraicKTheory and KTheoryLowDegrees; nothing shared with the changed text. `H•(S)` and `ℤ×Gr` over a regular base: owner §6.9 here (on main); UnstableMotivicHomotopyTheory (this pull request) names this roadmap as owner of K-representability in its Scope, and MotivicHomotopyAndCobordismDictionary (open) cites §6.9 as the narrower owner.

Source independence: changed passages only: 1 passage (the two changed sentences of §6.9) compared with 2 sources (Riou pp. 2–3, 13–14; Morel–Voevodsky pp. 95, 130, 140), none shared; largest share of locators Weibel, about 209 of 780 bracketed locators; contents not compared (no layer added, removed or reordered).

Research link: §6.9's Morel–Voevodsky representability (1999, Theorem 3.13) and Riou's uniqueness (Riou 2010, Theorems 0.1–0.2) are how the λ- and Adams operations of Soulé (1985) and Gillet–Soulé (1999), built in §§6.7–6.8, extend uniquely to all higher K-groups. This rests on the README's §§6.8–6.9 and on Riou's introduction.

Scope: mainstream mathematics — the change adds no target or source. §6.9 rests on Riou, Journal of Topology (DOI 10.1112/jtopol/jtq005, read on the arXiv page). The roadmap's headlines rest on van der Kallen, Inventiones Mathematicae 60 (1980), which I verified on the Göttingen scan's header.

## Not verifiable

- TT90, 2.1.2(d), p. 284, cited in §6.9 (untouched citation): the README links only a third party's copy, and the Birkhäuser volume has no open copy; not read.

## Source issues

- **Gap** in Riou at §1.1, p. 3 (conventions for Theorems 0.1 and 0.2, p. 2): the source says a regular scheme is Noetherian, separated, with regular local rings, and quotes Morel–Voevodsky's Theorem 3.13 for all such; it should also assume finite Krull dimension, the standing hypothesis of Morel–Voevodsky (pp. 95, 130); affects a stated result.

## For the human reviewers

- none
