# FIX-RT-NoPatchRuleByDiagonalizationPartII~1: report

Two red-team passes, ~1a and ~1b, were run on head 70a6c48. Each raises one finding, F01 (P2), and the two are the same finding. Both point to the same two filed passages that the README does not carry. They are settled once, below.

The small corrections and format notes are handled under "Small corrections and format notes". None is disputed.

## RT-NoPatchRuleByDiagonalizationPartII~1a/F01, RT-NoPatchRuleByDiagonalizationPartII~1b/F01 (P2) — applied

**First passage: the filed §2 Comparison, middle part.** Verified as missing: no section of Layer 2 says what A, ker B, C and ∂ are classically, and no section of Layer 2 cites PlanarMaps §1.5.

- **New text.** A "Comparison." paragraph after the route of 2.2 says:
  - ker B is the rational flows on the multigraph of G, which may leave through the t_i;
  - C is the functions on the faces cut at t, and ∂ is their boundary map: ∂c(d) = c(flip d) − c(d) off t;
  - the count of 2.2(b) says that ∂ maps C onto ker B, as the face boundaries span the cycle space in the route of PlanarMaps §1.5 (no stubs there, coefficients in the field with two elements);
  - what is OAI26lib's own is the area identity as the definition of a disk, 2.2(b), and the labels of 2.4–2.5.
- **Needs and Dependencies of 2.2.** Both gain PlanarMaps §1.5, "for its comparison" in the Dependencies.

**Second passage: the filed §4 Remark, last clause.** 3.3(b) gains one sentence. For k ≥ 1, a window is a boundary net. By 2.3 and 2.6(c) it is a disk along its ports exactly when it is a disc with boundary s in the sense of PlanarMaps §1.8. So (a) with (b) replaces a sub-disc of a panel that has no terminals by any window without terminals that is a disc with a boundary of the same length, wired as before.

The Needs line of 3.3 gains 2.3, 2.6 and PlanarMaps Layer 1 (its section on maps with stubs and discs with a boundary). The Dependencies paragraph of Layer 3 gains a sentence saying the same.

The restriction to k ≥ 1 is mine. 2.3 and the addition's discs ask b ≥ 1. The 3.3 Check "No ports" covers k = 0 and is unchanged.

**Repairing the pattern.** I compared every filed Comparison and Remark (§§1–7) with the README:

- §1 → 1.1 Comparison;
- §2 first part → 2.6, and last part → Scope "Not proved and not used";
- §3 → 3.2 Comparison;
- §5 (i)–(iv) → 4.3, 4.4 and its Comparison;
- §6 → 5.1, last paragraph;
- §7 Check → 5.2 Checks.

These two passages were the only ones not carried. In the same scan, the 3.2 Comparison cites 2.6, which its Needs line lacked; that is ~1b/N01, applied below.

## Small corrections and format notes

- **~1a/C01 and ~1b/C01 (the same correction): applied in the Lean.**
  - Old: `∃ k : ℕ, (k : ℤ) = 2c − χ ∧ G.Limited k`.
  - New: `∃ g : ℕ, (2 * g : ℤ) = 2c − χ ∧ G.Limited (2 * g)`. This now carries the integrality of 4.4(c) that the README sentence and the Conventions claim.
  - The docstring follows. The statement is true: each component is a connected map with stubs, whose χ is even and at most 2 (Tau Ceti `TauCeti.PermutationTriple.even_eulerChar` and `TauCeti.PermutationTriple.IsConnected.eulerChar_le_two`, through the addition).
- **~1a/C02 and ~1b/C03: no edit.** Two units both claim PlanarMaps §1.8. The second to merge renumbers its addition and its citations. Both reviews ask for no change now.
- **~1a/C03: no edit.** The first-return section of EdgeSeparatorsOfMinorSparseGraphs is not on main, so the addition cannot cite it. The review asks for no change.
- **~1a/N02 and ~1b/C02: kept as they are.** Both ask that the Needs lines cite the unit by its id once it is on main.
  - I tested the id form now: on a scratch copy, writing `PlanarMaps §§1.2 and 1.8` on the Needs line of 2.6 makes the section check report `UNRESOLVED: … PlanarMaps §1.8: not in the README`, a blocking line.
  - The layer form stays until the unit reaches main. The new Needs line of 3.3 uses the same form.
- **~1b/N01: applied.** The Needs line of 3.2 now lists 2.6. The Dependencies say "2.3 and 2.6 for its comparison".
- **~1a/N03: applied.** Scope now separates the citations:
  - PlanarMaps §§1.1, 1.2 and 1.5 are used by 2.2 (comparison), 2.6, 4.4 and the addition;
  - BelyiMaps §§0.1, 0.5 and 0.6 are used by the addition PlanarMaps §1.8 only, through the Tau Ceti declarations it names. The addition's Needs line cites 0.5, "Cycle data", for the orbit counts.

  The PlanarMaps §1.5 contract line now reads "(2.2, comparison; 4.4)".
- **~1a/N01: applied where it is clearer.** "the section this roadmap adds" is dropped from the Conventions and from the PlanarMaps §1.8 contract line, which now say "at the end of (PlanarMaps) Layer 1".
  - The Scope item that lists PlanarMaps §1.8 among what this roadmap owns is kept, because stating ownership is that list's purpose.
  - The Downstream consumers entry for PlanarMaps is also kept, because the brief's rule against rewriting untouched sections applies to it.

## Checks run

- **Elaboration.** I ran `lake env lean` on `packages/NoPatchRuleByDiagonalizationPartII/Suggested.lean` from the content checkout. Exit 0, with exactly 7 warnings `declaration uses 'sorry'`, one per headline theorem (lines 150, 208, 236, 247, 260, 303, 357), and no other message.
- **`#check @name` for all 39 declarations**, in one scratch copy. I compared each elaborated type mechanically with the signatures supplied for this round. 38 are identical. The one change is the intended one:

  ```text
  PortMap.exists_limited_twice_totalGenus : ∀ {V} (G : PortMap V) [Fintype V],
    ∃ g, 2 * ↑g = 2 * ↑G.componentCount - (↑(Fintype.card V) - ↑G.edgeCount + ↑(TauCeti.orbitCount G.facePerm)) ∧ G.Limited (2 * g)
  ```

  No binder was lost.
- **Dependency check:**
  ```text
  depcheck: 71 roadmaps, 245 edges, 0 problem(s)
  ```
  No UPWARD, CYCLE or moved line. The reviews saw 77 and 273, against an earlier state of main and the order.
- **Section check:**
  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at 665c444); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); EdgeSeparatorsOfMinorSparseGraphs (#7764 at 35a6ed3)
  sections: 0 finding(s) against 86d74297cae6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```
- **Worker checks** (`additions.package_problems` and `depgraph.sign_problems`): `[]` and `[]`.
  - My first wording of the Layer 3 Dependencies sentence put 2.3 and 2.6 after `NoPatchRuleByDiagonalization §2.1` in one list. The sign check flagged it, because those ids would be read as that roadmap's.
  - The sentence was split so that this roadmap's own ids stand alone ("For the reading of (b), 3.3 uses 2.3, 2.6 and …"), and the check is now clean.
- **Part I has moved** to 665c444; the reviews read bc4377d. I reread the sections cited at the new head:
  - §1.3 (scales, processors, neighbours);
  - §2.1 (flows exposed on any list in ℚ or ℚ², disks, open lifts, panels for every b, (a) boundary sums, the Checks on a repeated dart and on non-stubs);
  - §2.2(b) (at most 100(#s + k) edges of the minor);
  - §4.1 ((OL), (SR), "planned for Part II").

  All still state what is used.

## Adversarial pass on the new and changed text

Exact rational arithmetic, run with `python3 -I`: `comparison_check.py` and `parity_check.py` in the job scratch.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.2 Comparison: ∂ maps C into ker B | 600 random connected boundary nets (1–4 vertices, random distinct stubs in random order) | ∂(basis of C) satisfies all oddness and vertex-sum equations: 600/600 | holds | new text |
| 2.2 Comparison: kernel of ∂ on C is the constants | same 600 | dim C − rank ∂ = 1 in 600/600 | holds | new text |
| 2.2 Comparison: count of 2.2(b) ⟺ ∂ onto ker B | same 600; 303 satisfy the count | rank ∂ = dim ker B exactly when dim C + #V = dim A + 1: 600/600 | holds | new text |
| 2.2 Comparison: ∂c(d) = c(flip d) − c(d) off t | same 600, every c in a basis of C and every d ∉ t | equal in 600/600 maps | holds; includes stubs off t, where both sides are 0 | new text |
| 2.2 Comparison, one-vertex net | four stubs, t = ((v, 0)) | ker B = 0; C the constants; ∂ = 0, onto 0 | holds | none |
| 2.2 Comparison, one-vertex net | four stubs, t = all four darts in port order | dim A = 4, dim ker B = 3, dim C = 4 (four one-dart cut faces), ∂ has rank 3 with kernel the constants; 4 + 1 = 4 + 1 | onto | none |
| 2.2 Comparison, PlanarMaps §1.5 | read at main (lines 372–428) | over 𝔽₂: dim Z = E − V + 1; face boundaries span F − 1; Euler gives equality | as cited | new citation |
| 3.3(b) reading | window with k = 0 ports | 2.3 and the addition ask b ≥ 1, so the reading is stated for k ≥ 1; the "No ports" Check covers k = 0 | restricted to k ≥ 1 | new text |
| 3.3(b) reading | one-vertex window, four stubs, ports (v,0), (v,1), (v,2); the same window with ports (v,0), (v,2), (v,1) | V − E + F₀ = 1 − 0 + 0 = 1 and the ports in φ = rot order: a disk and a disc with boundary (χ = 2); the second order fails the order condition: neither | agrees with 2.3 and 2.6(c) | none |
| 3.3(b) reading | windows with terminals | excluded: substitution between windows only when neither has terminals (3.3 Check "Terminals are kept") | wording says "without terminals" | new text |
| 4.4 Lean, `exists_limited_twice_totalGenus` | 3,000 random port maps on 0–5 vertices, connected or not | 2c − (#V − E + F) even and ≥ 0 in 3,000/3,000 (values 0: 2,114; 2: 825; 4: 61) | g = (2c − χ)/2 ∈ ℕ | statement now carries integrality |
| 4.4 Lean | empty map; one-vertex torus; figure eight; one vertex with four stubs; two disjoint tori | g = 0; 1 (χ = 0); 0 (χ = 2); 0 (1 − 0 + 1 = 2); 2 (4 − 0) | limited by 0, 2, 0, 0, 4 as 4.4(b) and its Checks | none |
| 3.2 Needs gains 2.6 | the Comparison sentence "(2.6)" | the dichotomy of 2.6 is what turns #V − E + F ≠ 2 into "positive genus of the stub deletion" | need is real | Needs and Dependencies |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | PlanarMaps §1.5 | main 86d7429 | yes: over 𝔽₂, dim Z = E − V + 1, the face boundaries span a space of dimension F − 1, and Euler's formula makes them span Z for a planar map | comparison |
| 3.2 | NoPatchRuleByDiagonalization §4.1 | #7807 at 665c444 | yes: (OL) named, its route planned for Part II | unchanged citation |
| 3.2 | PlanarPricesInPositiveCharacteristic §2.2 | #7654 at 36ed10d | yes: (a) open lifts for every finite connected map and every set of stubs | unchanged citation |
| 3.2 | GraphSearchStructure §4.2 | main | yes: spanning trees | comparison; unchanged |
| 3.3 | NoPatchRuleByDiagonalization §2.1 | #7807 at 665c444 | yes: disks and open lifts along any list, panels for every b | unchanged citation |
| 3.3 | PlanarMaps Layer 1 (the addition §1.8) | the unit under `additions/` | yes: discs with a boundary, for b ≥ 1 distinct stubs, connected with χ = 2 and the order condition | for the reading of (b) |

## Ownership

No new object is defined. The Comparison and the reading of 3.3(b) are prose about objects already owned:

- this roadmap owns the spaces of 2.1 and the windows of 3.3;
- PlanarMaps owns §1.5 and the addition §1.8.

## For the maintainer

- **Lean statement changed, same name.** `PortMap.exists_limited_twice_totalGenus` now quantifies over the genus g, with conclusion `G.Limited (2 * g)`. This implies the former statement.
  - No roadmap on main, at an open head or in the board's packages cites the name (`roadmaps grep` and a board search).
  - No README section id changed.
- **New supplier edges.** 2.2 gains an edge to PlanarMaps §1.5 (on main, comparison). 3.3 gains edges to its own 2.3 and 2.6 and to PlanarMaps Layer 1. These are the same layer-form citations of the addition already used by 2.6 and 4.4.
- **Settled matter, not reopened.** The filed parenthetical "compare SurfaceTopology Layer 7" in the §2 Comparison is still not named, for the reason recorded for F04 in the previous repair: the dropped-names list, and the roadmap is on the never-cite list. Its mathematics, the Euler–Poincaré count for cellular chains, stays in Scope "Not proved and not used".

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §2 Comparison | 2.6 (maps with stubs, discs with a boundary, the dichotomy); 2.2 Comparison (classical reading of A, ker B, C, ∂, the count as "face boundaries fill the flows", PlanarMaps §1.5, what is the library's own); Scope "Not proved and not used" (drawings) | moved and reworded; the middle part is now carried in 2.2. The SurfaceTopology citations (Layers 5 and 7) are still not named: dropped-names list, previous repair F04 |
| §2 Needs (PlanarMaps §§1.1–1.2, 1.5 for the comparisons) | 2.2 Needs (PlanarMaps §1.5); 2.6 Needs (PlanarMaps §1.2 and the Layer 1 addition) | reworded; PlanarMaps §1.1 is used through the addition |
| §3 Comparison and its Needs ("§2(e) for the Comparison") | 3.2 Comparison; Needs 2.3 and 2.6 | reworded: 2.6 added, which the "(2.6)" of the Comparison uses |
| §4 Remark | 3.3(b) | reworded: the last clause (the substitution, read through §2(e), replaces sub-discs without terminals by discs with the same boundary, in the addition's sense) is now carried, for k ≥ 1 ports |
| §4 Needs ("§2(a), (e) for the Remark") | 3.3 Needs: 2.1, 2.3, 2.6 and PlanarMaps Layer 1 | reworded |
| §5 Comparison (ii) | 4.4(a)–(c) | moved, as before; the Lean acceptance now states (b) with the integrality of (c) |

## Beyond the filed text

- The 2.2 Comparison makes explicit what the filed text leaves implicit: the kernel of ∂ on C is the constants, and ∂c(d) = c(flip d) − c(d) is the difference of the face values across an edge. Both are read off 2.1(a) and its route.
- The reading of 3.3(b) is stated for windows with at least one port.
- The Lean statement of 4.4 is now the integral form.

## Doubts about the filed text

None new.

## Untrusted text

Neither review, nor any sibling README or file read here, asks for an action outside this job.
