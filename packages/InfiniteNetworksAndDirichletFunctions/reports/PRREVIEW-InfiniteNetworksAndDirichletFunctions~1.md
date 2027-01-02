# Review of InfiniteNetworksAndDirichletFunctions (pull request #10934 at 21a36f5)
**Verdict:** accepted

**Summary.** Accepted: no statement was found false, unsupported or unowned, and the folder is ready for a human's final approval. Every stated result was recomputed (the Royden decomposition and its recurrent counterexample, the duality construction, the resistance gap, Doyle's criterion, both limits along an exhaustion), every Lyons–Peres locator was read in the authors' text, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and two format notes, none blocking; nothing is left for a human to decide beyond the final approval.

## C01 — Layers 1 and 2 are stated for locally finite networks, although nothing in them uses more than finite vertex weights, which is the generality of the source

A later roadmap on uniform spanning forests of networks with vertices of infinite degree and finite weight could not cite the Dirichlet spaces, the Royden decomposition, the two currents or Doyle's criterion as stated. Lyons–Peres state §§9.1 and 9.3 (Theorem 9.5 included) for connected networks in which the conductances at each vertex have a finite sum (p. 312), and the arguments of §§1.1–2.2 need only that: point masses then have finite energy and the Laplacian series converges. Local finiteness is needed where the library's wiring and resistance to infinity are read, that is in the second half of §1.2 and in Layer 3, as "Scope and ownership" says of the wiring.

Would the author either say in "Scope and ownership" that the finite-weights generality of Layers 1 and 2 is left out and why, or state §§1.1, 2.1 and 2.2 for networks with finite weights and keep local finiteness for §1.2 (Royden) and Layer 3? Either is consistent with TransienceOfInfiniteNetworksAndTrees, whose Conventions separate the two hypotheses.

## C02 — Countability is implied by the other standing hypotheses

A connected locally finite network has countably many vertices (every ball around a fixed vertex is finite), so "countably infinite" in the Summary and `[Countable V]` in the signatures of `Suggested.lean` (line 100) add nothing to "infinite, connected, locally finite". It is harmless; a clause in Conventions saying that countability follows, or dropping the binder, would keep a reader from looking for where it is used (only the enumeration in §3.1 uses it, and there it can be derived).

## N01 — The README writes its mathematics in TeX

Nearly every formula outside a code span is in dollar-sign TeX (`$c(x,y)$`, `$\mathcal D$`, `$\sum_{e\in P}1/c(e)$`, from the Conventions through §3.2), which the project site does not render. Write them in Unicode or in code spans (`D(f)`, `𝒟₀`, `∑_{e ∈ P} 1/c(e)`), saying the same mathematics.

## N02 — Library inputs named in prose on the needs lines; a process word

The `*Needs:*` lines of §§1.1, 1.2, 3.1 and 3.2 describe their Tau Ceti inputs in words ("the gradient identity", "Dirichlet's principle at infinity", "finite flow orthogonality and summation by parts"); the declarations are named only under "Exact supplier contracts". Naming them on the needs lines (`TauCeti.ElectricalNetwork.flowEnergyToInfty_cond_mul_sub`, `inv_resistanceToInfty`, `flowEnergy_eq_add_flowEnergy_sub_current`, `IsUnitFlow.sum_mul_sub`) would let each section be scheduled without the table. In §2.1, "The prototype derives all three" describes the drafting of the Lean file; "All three follow from `voltage_spec` and the symmetry of the pairing" says the same timelessly.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.1 energy pairing by polarization (`energyPair`) | g = f; f constant; a loop at x | ⟨f,f⟩ = (D(2f) − D(0))/4 = D(f); constant gives 0; loop term c(x,x)(f(x)−f(x))² = 0 | correct normalisation, each edge once | none |
| §1.1 edge bound and path bound | one edge x≠y; path of n unit edges | J(x,y)²/c ≤ E(J) since the half-sum counts (x,y) and (y,x); Cauchy–Schwarz gives (f(x)−f(y))² ≤ D(f)·n | true | none |
| §1.1 `complete` | b free and wired; limit of finitely supported classes | pointwise limit from path bound with f_n(o)=0; W closed since ε/2 + ε/2 | true | none |
| §1.2 harmonic = W⊥ | pairing with point mass at x | ⟨h,1ₓ⟩ = ∑_y c(x,y)(h(x)−h(y)); loop term 0 | matches `harmonicD` | none |
| §1.2 `split_energy` | two solutions g, g′ | g−g′ ∈ W ∩ W⊥, so D(g−g′)=0, constant by connectedness, 0 at o | unique | none |
| §1.2 `royden` and its Check | half-line, ramps uₙ; transient case | D(1−uₙ)=n·(1/n)²=1/n, (1−uₙ)(0)=0, so 1 ∈ 𝒟₀ and f=0 has g=0 and g=1; transient: u(o)² ≤ R(o,∞)D(u) from the infimum formula forces constants out of 𝒟₀ | true; Check true and separating | none |
| §2.1 `voltage_spec`, `current_spec` | a = z; test at 1ₓ and at u | a=z: functional 0, u=0; divergence 1ₓ(a)−1ₓ(z); energy ⟨u,u⟩ = u(a)−u(z) = R ≥ 0 | true, sign agrees with `TauCeti.ElectricalNetwork.current` | none |
| §2.1 `resistance_spec`, `current_algebra` | swap terminals; a,z,t | u^{z,a} = −u^{a,z}+const, same energy; u^{a,z}+u^{z,t} represents f(a)−f(t); 1ₐ ∈ W gives R>0 for a≠z | true | none |
| §2.1 `transfer_identities` | three clauses | c(x,y)⟨u^{az},u^{xy}⟩ = c(x,y)(u^{az}(x)−u^{az}(y)); both sides of reciprocity c(a,z)c(x,y)⟨·,·⟩; diagonal c(a,z)(u(a)−0) | true; proved in the file | none |
| §2.2 `defect` | Pythagoras in D/ℝ | u_W = P_W u_F, so ‖u_F‖² = ‖u_W‖² + ‖u_F−u_W‖²; zero gap iff gradient of difference 0 | true | none |
| §2.2 `doyle` | both directions; recurrent half-line | HD trivial ⇒ W = D/ℝ ⇒ equal; equal on edges ⇒ h(a)−h(z) = ⟨u_F,h⟩ = ⟨u_W,h⟩ = 0 on every edge; half-line: HD = constants, currents equal | true both ways | none |
| §3.1 exhaustion, lifting and Check | merged conductances 1 and 3, unit current | drop 1/4; currents 1/4, 3/4; energy 1/16 + 3/16 = 1/4 = 1²/4 | true | none |
| §3.2 `current_limit`, free | m ≥ n, a ≠ z; a = z | Jₙ is a unit flow in G_m, so E(Jₙ) = E(J_m) + E(Jₙ−J_m); pairing with df gives f(a)−f(z); a=z gives 0 | true | none |
| §3.2 `current_limit`, wired | f supported in Sₙ | ⟨lift vₙ, f⟩ = f(a)−f(z) = ⟨u_W,f⟩, so lift is the projection on an increasing family with dense union; resistances ‖Pₙu_W‖² → ‖u_W‖² | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | TransienceOfInfiniteNetworksAndTrees §1.5 | yes, on main ("The current to infinity") | yes (boundary statement only) | no `*Needs:*` line cites another roadmap; all needs are library declarations |

- Source locators checked against the text: 11 of 11 (LP §9.1 pp. 312–314: (9.1)–(9.3), Propositions 9.1–9.2, Exercises 9.2–9.4; §9.3 pp. 316–317: the Dirichlet space, (9.6), Theorem 9.5, Exercise 9.6(b),(f)); numbering identical in the 2016 and the 19 August 2026 authors' versions.
- Library declarations opened at the pin: 15 (`potentialEnergy`, `flowEnergyToInfty`, `flowEnergyToInfty_cond_mul_sub`, `inv_resistanceToInfty`, `wired`, `wired_cond_some_none`, `connected_wired`, `induce`, `IsLocallyFiniteNetwork`, `current_apply`, `flowEnergy_current`, `isUnitFlow_current`, `IsUnitFlow.sum_mul_sub`, `flowEnergy_eq_add_flowEnergy_sub_current`; Mathlib `InnerProductSpace.toDual`, `Submodule.orthogonalProjectionOnto`); all exist and state what is used.
- Elaboration: `Suggested.lean` elaborates; 11 `sorry` warnings, nothing else. Elaborated types of all 25 declarations compared with the README: every theorem after line 100 carries local finiteness and connectedness; no binder lost.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `trivial`) on each of the 11 sorried theorems: none closes. No padding.
- Dependency check: 0 problems, no UPWARD or CYCLE line. Section check: 0 findings. No supplier gap; no change outside the folder; `metadata.toml` has `core = true` (probability on networks: core).
- Headline theorems (Royden decomposition, existence and exhaustion-independence of both currents, Doyle's criterion): all stated in `Suggested.lean`.
- Downstream use: transfer currents of the free and wired spanning forests, 5 clauses: network and hypotheses → pinned Tau Ceti; currents I_F, I_W → §2.1; reciprocity and diagonal → §2.1; limit along exhaustions → §3.2; equality criterion → §2.2.
- Filed text: none found.

Overlap check: read TransienceOfInfiniteNetworksAndTrees, UniformSpanningTreesAndTransferCurrents, CoverTimeBoundsByEffectiveResistance, ElectricalNetworksAndRandomWalks; nothing shared (the first owns the one-source current to infinity, the others exclude infinite networks or forests). Search of the open roadmap heads for free and wired currents, Royden, harmonic Dirichlet functions and Doyle's criterion: no other owner.

Source independence: 8 passages compared with 1 source, none shared; largest share LP, 11 of 11 locators; contents compared with LP Chapter 9: independent (Layer 1 draws on §9.3, Layer 2 on §§9.1 and 9.3, Layer 3 on §9.1; order and scope are the roadmap's own).

Research link: The free and wired currents and Doyle's criterion are the input to uniform spanning forests on infinite networks (Benjamini, Lyons, Peres and Schramm 2001), as LP Chapter 9's introduction says of Chapter 10; rests on the source read and the README's Summary.

Scope: mainstream mathematics — Lyons and Peres, Probability on Trees and Networks, Cambridge University Press 2016 (copyright page read in the authors' copy), Chapter 9, states every headline target; Doyle's theorem is attributed there to Doyle 1988. No cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that every backticked name the README presents as its own is declared in `Suggested.lean` flagged `current_apply`, which is the Tau Ceti declaration `TauCeti.ElectricalNetwork.current_apply` cited under "Exact supplier contracts", not a claim about this roadmap's file.

## Source issues

- **Misprint** in LP at the table of contents, entries for Chapter 9 (authors' version of 19 August 2026): the source says the chapter and its §9.3 begin on pages 313 and 317; it should be 312 and 316, the numbers printed on those pages; affects nothing.

## For the human reviewers

- none
