# Review of GenericQuantumGroupTensorCategories (pull request #5598 at 6c5ba76)

**Verdict:** accepted

**Summary.** An incremental re-review of the 38 lines added since `7a3984f`: two paragraphs in 0.2 and one References entry, all about Tanisaki's arXiv paper 1506.00826v3. Accepted: no finding. The paper was read at every locator the change gives, and the theorems, pages, hypotheses and the dictionary with the roadmap's root datum all agree with the text; the transport of a finite-dimensional type-1 module into Tanisaki's integrable category was recomputed. There are two small corrections and one format note, none blocking. For the humans: Jantzen's book, which carries the largest share of the locators, is still unreadable here.

## C01 — The Lusztig entry of the References does not list §6.2, which 0.2 now cites

A reader who follows "Its proof refers to Lusztig §6.2" (0.2, line 140) to the References finds an entry that lists only "Chapter 4 and §24.1.6" and ends "no additional Lusztig theorem is a premise of this roadmap" (lines 419–421), written before §6.2 was cited. Tanisaki does introduce Theorem 5.6 with a reference to Section 6.2 of Lusztig's book (Tan line 824), so the citation is right and the entry is out of date. Adding "§6.2 (complete reducibility by the quantum Casimir, the argument Tanisaki's Theorem 5.6 refers to)" to that entry would settle it.

## C02 — "remain supplier obligations" does not say which supplier sections carry them

In 0.2 (lines 140–142) the Casimir argument behind Theorem 5.6 and "the actual-model adapters" are left as "supplier obligations", two sentences after the imperative "Prove this transport into `O^int(U_z)`", so a reader cannot tell what is proved here and what is consumed. The suppliers do state both: KacMoodyPartII §1.3 proves complete reducibility of `O_int` over every `(k,q)` by the quantum Casimir of QuantumEnvelopingAlgebras §2.3, naming Tanisaki's Theorem 5.6 itself, and QuantumGroupsAtRootsOfUnity §§3.1–3.2 carry it to `Rep_q(G)`. Naming these sections in that sentence (they are already in the `*Needs:*` line of 0.2) would make clear that only the transport of the model of 0.1 is this roadmap's target.

## N01 — "not an independently verified proof" in the [Tan] entry reads as a note on the state of checking

The References entry (lines 416–418) says the reference to Lusztig §6.2 is "not an independently verified proof". The mathematical content is that Tanisaki gives no proof of his own there; "Theorem 5.6 is stated with a reference to Lusztig §6.2 for its proof" says it without the process word.

## Previous findings

- none: the previous report, of `7a3984f`, carried no finding, small correction or format note.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.2 (new): Tanisaki §3 specialises `Ã=ℤ[q,q⁻¹,(qⁿ−1)⁻¹]` to any field, `z` of infinite order | Tan (3.8), (3.9), printed pp. 9–10 | Tan lines 372–381: `Ã` as written, with `[n]_q` and `q−q⁻¹` inverted; `U_z=K⊗_Ã U_Ã`, `K` any field, `z` not a root of 1 | agrees | none |
| 0.2 (new): Theorems 5.4, 5.5, 5.6 as described, p. 17; radical quotient identified first | Tan lines 811–826, page head "17" | 5.4: pairing on `U⁺_(z,γ)×U⁻_(z,−γ)` nondegenerate; 5.5: `ch V=D⁻¹Σ sgn(w)e(w∘λ)`; 5.6: objects of `O^int(U_z)` are sums of `V_z(λ)`, `λ∈P⁺`; lines 811–812 identify the quotient halves | agrees; 5.6 cites Lusztig §6.2 (line 824) | C01 |
| 0.2 (new): dictionary `h=Y⊗ℚ`, `h_ℤ=Y`, `t_i=d_i h_i`, `P=X` | A₁ `X=P`; B₂; GL₂; torus `I=∅` | Tan: `t_i=((α_i,α_i)/2)h_i`, here `(α_i,α_i)=2d_i`. A₁: `k_h e k_h⁻¹=z²e`, as `K E K⁻¹=q²E`. B₂: `t_long=2h_long∈Y`. GL₂: `(1,1)∈P⁺`, `⟨λ,h₁⟩=0`. Torus: `P⁺=P` | agrees; (2.3) holds as `d_i h_i∈Y`; finite type gives the linear independence §2 asks | none |
| 0.2 (new): coproduct and weight conventions agree with the Conventions | Tan (2.5), (2.10) | `Δ(e_i)=e_i⊗1+k_i⊗e_i`, `Δ(f_i)=f_i⊗k_i⁻¹+1⊗f_i`; weight `λ`: `k_h` acts by `z^⟨λ,h⟩` | same as lines 52–54; no flip needed | none |
| 0.2 (new): a finite-dimensional type-1 module lies in `O^int(U_z)` | A₁ `V(ω)`; Verma `M(0)` as control | `V(ω)`: support `{ω,−ω}⊂ω−Q⁺`, `e²=f²=0`, `e^(n)=eⁿ/[n]!` with `[n]_z≠0` since `z^(2n)≠1`. `M(0)`: `fⁿv≠0` for all `n`, not integrable | true; weights `λ+nα_i` distinct, so `N≤|support|` | none |
| 0.2 (new): Theorem 5.6 gives finitely many summands, labels not finite | A₁ `V(ω)⊗V(ω)`; `X≠0` | `4=3+1`: two summands; in general at most `dim V` nonzero summands; `P⁺` infinite for `X≠0` | true | none |

The rows for the untouched statements stand as in the previous review, of `7a3984f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | QuantumGroupsAtRootsOfUnity §§1.2, 1.7 | yes, on main | yes | characters; change of root datum along `ι:X→X'` |
| 0.2 | QuantumGroupsAtRootsOfUnity §§3.1–3.3 | yes, on main | yes | `Δ(λ)=L(λ)=∇(λ)`, complete reducibility, tensor multiplicities at `q` not a root of unity |
| 0.2 | QuantumEnvelopingAlgebras §2.3 | yes, on main | yes | category `O(U)`, quantum Casimir, character formula over every `(k,q)`; cites Tanisaki §4 and Propositions 5.1–5.2 |
| 0.2 | KacMoodyPartII §§1.2–1.3 | yes, on main | yes | `V(λ)` by the same presentation as `V_z(λ)`; complete reducibility of `O_int`, citing Tanisaki's Theorem 5.6 |

- Source locators checked against the text: 7 of 7 new ones (Tan §3 pp. 9–10, (3.8)–(3.9), Theorems 5.4, 5.5, 5.6, p. 17, the reference to Lusztig §6.2), all in the sampled target 0.2; the other sampled targets are untouched.
- Library declarations opened at the pin: 0 (the change names none).
- Cross-roadmap citations resolved: 4 rows above, none unresolved.
- Dependency check: `depcheck: 29 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/GenericQuantumGroupTensorCategories/Suggested.lean`: no error, no warning; the file is unchanged and declares nothing, so there is no signature to compare and no one-tactic probe.
- The record: no heading, layer or Lean declaration added or removed since the merge base; nothing changed outside the folder.
- The pull request's text against the head: a revision of a roadmap on main, README only (true); the description states the new source, its use in 0.2 and the supplier still open. No sentence contradicts the head.
- Overlap check: read HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, TensorGroupActionsAndEquivariantization (main) and NonsymmetricTannakaReconstruction (open); nothing shared by the change: characters and complete reducibility stay with QuantumEnvelopingAlgebras §2.3 and KacMoodyPartII §1.3 (cited), and only the transport of the model of 0.1 is added here. The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 3 changed passages compared with 1 source (Tan §§2–5), none shared (the longest common run is the paper's title); largest share Jantzen, 16 of 39 locators, not readable; arrangement not compared (no layer added, removed or reordered).

Research link: Layer 2 is the quantum function algebra of Jantzen 1996 (Chapter 7) and Etingof–Gelaki–Nikshych–Ostrik 2015 (Definitions 5.8.5, 8.3.19) with its coquasitriangular form, extended to arbitrary fields and reductive data on the generic representation theory of Lusztig 1993 and Tanisaki 2016 (Theorems 5.4–5.6); rests on the README's sources, EGNO and Tanisaki read at these locators.

## Not verifiable

- Jantzen, *Lectures on Quantum Groups*: no legal open copy; its locators in 0.2, 1.1 and 2.1 are untouched by this change and were not re-read.
- Lusztig, *Introduction to Quantum Groups*, §6.2: not readable here; only Tanisaki's reference to it was confirmed.
- The description's statements on a hosted build and on separate reviews: the author's own process; no record was checked.

## Source issues

- none

## For the human reviewers

- **Not tested.** Jantzen's book carries the largest share of the README's locators (16 of 39) and could not be read; the changed passages cite nothing from it, and their wording was compared with Tanisaki's paper only.
