# Review of GenericQuantumGroupTensorCategories (pull request #5598 at 76426f8)

**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `d666b16`: the paragraph of 0.2 on Tanisaki's relations (2.5)–(2.6) now states the consistent reading with `q`, and one phrase of 0.1 was reworded. Accepted: no finding, no small correction and no format note. The new exponents `q^(2d_i²)` against `q^(2d_i)=q_i²` and the condition `d_i≠1` were recomputed from the paper and from the supplier's relation and are right; both earlier remarks are repaired. For the humans: Jantzen's book, which carries the largest share of the locators, is still unreadable here.

## Previous findings

- C01 — repaired: 0.2 now reads "misprints q_i in place of q in the torus-action exponents. Read these relations with q, as the root-space convention on the same page and the weight-space convention on p. 5 require", with the condition `d_i≠1`.
- N01 — repaired: 0.1 now reads "The supplier statements and these comparisons remain proof obligations."

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.2 (changed): with `t_i=d_i h_i`, printed (2.5) gives `q^(2d_i²)` on `e_i` | `h=t_i`; `d_i=1,2,3` | Tan: `t_i=(α_i,α_i)/2·h_i`, `q_i=q^((α_i,α_i)/2)` (lines 93, 141); `q_i^⟨α_i,t_i⟩=q^(d_i·2d_i)`: `q²`, `q⁸`, `q¹⁸` | true | none |
| 0.2 (changed): root degree `α_i` and the supplier give `q^(2d_i)=q_i²` | `U_γ` of Tan p. 4; QuantumEnvelopingAlgebras §1.1 at `y=d_i h_i` | Tan line 163: `q^⟨α_i,t_i⟩=q^(2d_i)`: `q²`, `q⁴`, `q⁶`; supplier `K_yE_iK_(−y)=q^⟨α_i,y⟩E_i`, `K_i=K_(d_i h_i)`: `q^(2d_i)` | true; the two sides agree with each other | none |
| 0.2 (changed): the two readings differ whenever `d_i≠1`, including a scaled simply-laced datum | `d_i=1`; A₁ with form scaled by 2; general `h` | `2d_i²=2d_i` iff `d_i=1` (`d_i>0`, `q` of infinite order); scaled A₁: `q⁸≠q⁴`; general `h`: `q^(d_i⟨α_i,h⟩)` against `q^⟨α_i,h⟩` | true, both directions | none |
| 0.2 (changed): the weight-space convention on p. 5 uses `q` | Tan p. 5 | `V_λ` defined by `k_h v=q^⟨λ,h⟩v` (line 181, page head "5"); (2.7) divides `k_i−k_i⁻¹` by `q_i−q_i⁻¹`, consistent with `k_i e_i k_i⁻¹=q_i²e_i` | true | none |

The rows for the untouched statements stand as in the previous review, of `d666b16`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | QuantumEnvelopingAlgebras §1.3a (through 0.1) | yes, on main | yes | "The Serre presentation theorem", the presentation and localization route the changed sentence points to; unchanged since the previous review |
| 0.2 | QuantumEnvelopingAlgebras §1.1 ("the supplier" relation) | yes, on main | yes | `K_yEᵢK_(−y) = q^⟨αᵢ,y⟩Eᵢ` with `Kᵢ = K_(dᵢhᵢ)` in its Conventions: `q^(2d_i)` as the changed sentence says |
| 0.1 | QuantumGroupsAtRootsOfUnity §§1.1, 3.1 | yes, on main | yes | 1.1 "The category `Rep_q(G)`": `U_k = k ⊗_A U_A`, graded morphisms, faithful strong monoidal forgetful functor to `TauCeti.FiniteHopfModuleCat`; 3.1 "Simplicity": the generic algebra maps onto `U_k`, divided powers `Fᵢⁿ/[n]ᵢ!`. The diff rewords one phrase of 0.1 and changes no use |
| 0.2 | QuantumGroupsAtRootsOfUnity §§1.2, 1.7, 3.1–3.3 | yes, on main | yes | 1.2 characters; 1.7 change of root datum (pullback equivalence along `ι`); 3.1 `Δ(λ) = L(λ) = ∇(λ)` and `∇(λ) = Δ(−w₀λ)*`; 3.2 complete reducibility with simple classes `X⁺`; 3.3 tensor multiplicities. Untouched by the diff |
| 0.2 | KacMoodyPartII §§1.2–1.3 (Layer 1) | yes, on main | yes | 1.2 "The modules `V(λ)`": highest vector, simplicity, uniqueness; 1.3 complete reducibility of `O_int` over every `(k, q)`, `q` not a root of unity, through the quantum Casimir of QuantumEnvelopingAlgebras 2.3, after Tanisaki, Theorem 5.6. Agrees with the changed paragraph's reading of [Tan] |

- Source locators checked against the text: 2 of 2 in the changed passage (Tan (2.5)–(2.6), printed p. 4, page head "4"; the weight spaces, printed p. 5, page head "5"), in the sampled target 0.2. The sampled targets 0.1 (one reworded phrase, no source), 1.1, 1.2, 2.1 and 2.2 are otherwise untouched.
- Library declarations opened at the pin: 0 (the change names none).
- Cross-roadmap citations resolved: 5 rows above, none unresolved; no open pull request drops or renumbers a cited id.
- Dependency check: `depcheck: 30 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head: all passed. Elaboration of `TauCetiRoadmap/GenericQuantumGroupTensorCategories/Suggested.lean`: no error, no warning; the file is unchanged and declares nothing, so there is no signature to compare and no one-tactic probe.
- The record: no heading, layer or Lean declaration added or removed since the merge base; nothing changed outside the folder.
- The pull request's text against the head: a revision of a roadmap on main, README only (true); the description states the consistent `q` reading, the condition "some `d_i≠1`, including scaled simply-laced data" and the renamed comparisons. No sentence contradicts the head.
- Overlap check: read HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists, NonsymmetricTannakaReconstruction (main); nothing shared by the change. The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 2 changed passages compared with 1 source (Tan §2, printed pp. 3–5), none shared; largest share Jantzen, 16 of 40 locators, not readable; arrangement not compared (no layer added, removed or reordered).

Research link: Layer 2 is the quantum function algebra of Jantzen 1996 (Chapter 7) and Etingof–Gelaki–Nikshych–Ostrik 2015 (Definitions 5.8.5, 8.3.19) with its coquasitriangular form, extended to arbitrary fields and reductive data on the generic representation theory of Lusztig 1993 and Tanisaki 2016 (Theorems 5.4–5.6); rests on the README's sources, EGNO and Tanisaki read at these locators.

## Not verifiable

- Jantzen, *Lectures on Quantum Groups*: no legal open copy; its locators in 0.2, 1.1 and 2.1 are untouched by this change and were not re-read.
- Lusztig, *Introduction to Quantum Groups*, §6.2: not readable here; untouched by this change.
- The description's statements on a hosted build and on separate reviews: the author's own process; no record was checked.

## Source issues

- **Misprint** in Tan at relations (2.5)–(2.6), printed p. 4: the source says conjugation by `k_h` scales `e_i`, `f_i` by powers of `q_i` with exponent `±⟨α_i,h⟩`; it should be powers of `q`, as its root-space and weight-space definitions on pp. 4–5 require; affects nothing.

## For the human reviewers

- **Not tested.** Jantzen's book carries the largest share of the README's locators (16 of 40) and could not be read; the changed passages cite nothing from it, and their wording was compared with Tanisaki's paper only.
