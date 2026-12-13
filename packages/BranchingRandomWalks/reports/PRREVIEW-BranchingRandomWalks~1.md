# Review of BranchingRandomWalks (pull request #5671 at a565f9d)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every Check and worked value was recomputed and agrees with the theorems of its section, the two headline theorems (Biggins's criterion with the zero event, and the speed of the minimum on survival) are stated in `Suggested.lean` with the README's hypotheses, and the locators into Lyons, Mallein, Harris–Roberts and Alsmeyer–Iksanov hold at the text. There is one small correction (the Lean comparison of §1.3 rests on another roadmap's file and on two parallel copies of the tree type) and two format notes, none blocking. Shi's notes, the most cited source, could not be read from a legal place: six locators are unverified and the human reviewers are asked to look at that source's status.

## C01 — The Lean comparison of §1.3 equates a law built with Tau Ceti's `prune` to one built with the supplier file's own copy of `prune`

In `genealogy_bgwLaw` (`Suggested.lean`, lines 112–115) the left side is the image under `TauCeti.prune` on `TauCeti.LocallyFiniteTree`, and the right side is `BienaymeGaltonWatsonTrees.bgwLaw`, which that roadmap's `Suggested.lean` defines with its own `prune` and its own `LocallyFiniteTree` (both declared again there, lines 238 and 271). The equation elaborates only because the two copies unfold to the same subtype; an implementer who rewrites with `TauCeti.isAddress_prune`, as the *Needs* line of §1.3 proposes, meets a right side that is not stated in those terms. It is also the one reason the file imports another roadmap's module, which a `Suggested.lean` is not meant to do (lines 4 and 12–13, and the sentence "The prototype imports the supplier's `Suggested.lean` for the law" in the supplier contracts, README line 526).

The smallest repair is to write the right side as the definition of BienaymeGaltonWatsonTrees §3.1 on the Tau Ceti carrier,
`(Measure.infinitePi fun _ : List ℕ ↦ L.map fun f ↦ (N f).toNat).map TauCeti.prune`,
and to drop the import and the two sentences about it. I checked that this form elaborates at the pins with the three remaining imports. The README's citation of §3.1 stays as it is.

## N01 — The README writes its mathematics in TeX (`$…$`, `$$…$$`, `\mathbb`, `\sum`)

The house style is Unicode, with ASCII inside code spans and display formulas as code spans or indented blocks (for example `m(t) = E Σ_i exp(−t X_i)`, `W_n(t) = Σ_{|u|=n} exp(−t V(u) − n ψ(t))`). This concerns every section, from the summary on.

## N02 — Three theorems of `Suggested.lean` have no docstring

`isProbabilityMeasure_stepLaw`, `martingale_W` and `ae_tendsto_W` (lines 166, 212, 218). One sentence of mathematics each, as the other declarations have.

## Questions for the author

- The six locators into Shi's notes (Theorems 1.1, 1.3 and 3.3, §§4.4, 4.6, 4.8) and the sentence of Layer 5 that the proof there "imposes finite offspring mean and no childless parents" could not be checked: the only link given is a copy on a course page that is not Shi's own, which I may not read. Do these numbers agree with the published version (Z. Shi, *Branching Random Walks*, École d'Été de Saint-Flour XLII, Lecture Notes in Mathematics 2151, 2015)? If they do not, would you give the published locators beside those of the notes, so that a reader can find the statements?

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 field, path and population measures | n = 0; twins with a shared fair sign; independent signs | n = 0: δ at the one-term zero path, δ₀. Shared: 2δ₁ or 2δ₋₁, ½ each. Independent: δ₁+δ₋₁ w.p. ½ | Checks true | none |
| 1.2 `branching` | n = 0 | `below 0` = ⊥, A ∈ {∅, univ}; one address `[]`, `subtree ω [] = ω`; both sides P(A)·P | consistent | none |
| 1.3 `genealogy_bgwLaw` | only slot 2 occupied | present address `[3]` (slot i ↔ child i+1); degree 1 pruned gives `[1]`; ordering hypothesis is needed | Check true | C01 |
| 1.4 `extinction` | P(N=0)=P(N=∞)=½; zero-or-two (¼, ¾) | f ≡ ½ on [0,1), f(1)=1, f(1−)=½=P(N<∞), q=½. Second: 3s²−4s+1=0, q=⅓ | true; unique fixed point in [0,1) | none |
| 1.4 amplification p ≤ f(p) ⇒ p ≤ q | p<1, N=∞ branch | E[p^N] with p^∞=0; f(s)<s on (q,1) by convexity and f(1−)≤1, equality only if N≡1 | true | none |
| 2.1 `campbell`, `stepLaw` | one child at j·log 2, j ≥ 1 | m(0)=∞; m(1)=Σ2⁻ʲ=1; ν₁{j log 2}=2⁻ʲ, total 1 | Check true | none |
| 2.2 `manyToOne`, `lintegral_population_exp` | family {−1, 1}, t=0, n=2; n=0; m=0, m=∞ | tree side: 1 path · ¼ = ¼; walk side P(S₁≥0,S₂=0)=¼; terminal only 2·¼=½. n=0: 1=m⁰ incl. 0⁰, ∞⁰ | true | none |
| 2.3 `population_leftFinite` | children at −j, j ≥ 1, t=−1 | m(−1)=Σe⁻ʲ<∞, M₁=−∞; with t>0: E#(−∞,b] ≤ e^{tb}m(t)ⁿ | sign of t needed, stated | none |
| 3.1 `martingale_W`, `ae_tendsto_W` | infinite family at t=1; zero-or-two | W_n ≡ 1; W₁ ∈ {0, 4/3}, mean ¾·4/3=1 | true | none |
| 3.2 `Wlim_recursion` | index check; EW∞<1 | slot i ↔ `subtree ω [i+1]`; Fatou gives Σ r_i W⁽ⁱ⁾ ≤ W∞, expectations both EW∞·EΣr_i = EW∞ | equality a.s. | none |
| 3.3 `spine_step`, `spine_weight` | t=0, sizes 1 or 3 equally likely | m=2, r=½, Y=½ or 3/2; biased sizes ¼, ¾; uniform child after L gives ½, ½ | Check true | none |
| 3.4 `spine_density`, `spine_mean` | zero-or-two; \|u\| ≠ n; first-departure sum | Q(W₁=4/3)=¾·4/3=1, E_Q[1/W₁]=¾ ≠ 1; \|u\|≠n: both sides 0; level k term D_k(Y−r_I) | true; agrees with Harris–Roberts Prop. 2 | none |
| 4.1 `spine_log`, sign of d | infinite family t=1; zero displacements | d = Σ2⁻ʲ(−j log 2) = −2 log 2; zero displacements: d = −log EN; E_B(−tX_I−ψ) = tψ′−ψ | sign fixed | none |
| 4.2 `biggins` | N≡1 with constant X (excluded by EN>1); boundary twins (⅛ at −log 2, ½ at log 2) | N≡1: W_n≡1 but d=0, so EN>1 is needed and assumed. Boundary: EN=5/4, m(1)=½+½=1, weights 2, ½ w.p. ½ each, d=0 | true; all four Checks true | none |
| 4.2 d = 0 step | H=max(0,U+H′) | \|H∧c − H′∧c\| ≤ \|U\|; E max(−H′,U)=0=EU ⇒ H=U+H′; φ_U=1 near 0 ⇒ U=0 | route sound | none |
| 5.1 `speed_bound` | P(N=1)=½ at 0, else empty (EN<1) | m(t)=½, −ψ/t=log 2/t unbounded: EN>1 needed and assumed; with EN>1: m(t)>e^{−tK} ⇒ −ψ/t<K | true | none |
| 5.2 `block_growth` | interior minimum; s∗=0 | count ≥ [h_K(s∗)e^{−s∗(b−μ+ε)}]^k·P; μ=b: base h_K e^{−s∗ε}>1; s∗=0: base h_K(0)>1 | true | none |
| 5.3 `speed` | twins at c; infinite family | −ψ/t = c − log 2/t, sup c not attained, M_n=nc. m(t)=1/(2^t−1), log(2^t−1)/t ↑ log 2, M_n=n log 2 | Checks true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | BienaymeGaltonWatsonTrees §3.1 | yes, on main | yes: `bgwLaw ν` is the image of `Measure.infinitePi (fun _ : List ℕ ↦ ν)` under `prune` | the Lean form uses the supplier file's copy of `prune` (C01) |
| 4.2 | KestenStigumAndCriticalBranching §1.2 | yes, on main | yes: finite μ, probability ν, generating filtration, densities in `[0, ∞]`; `μ ⟂ ν ↔ limsup = ∞` μ-a.e. `↔ ∫ limsup dν = 0` | hypotheses supplied by §§1.2, 3.4 here |

- Downstream use: Biggins's martingale theorem (README summary and §4.2), 7 clauses: family field → §1.1; EN>1 → `mean`, §1.4; admissible t → §2.1; tilted first moment → §4.1; Y log⁺Y and d<0 → §§3.3, 4.1; W_n, W∞ → §3.1; extinction event → §1.4. Stated as `biggins`; the scratch statement needed no further hypothesis.
- Downstream use: speed of the minimum on survival (README summary and §5.3), 5 clauses: EN>1 → §1.4; some admissible t>0 → §2.1; attained minimum → §2.3; v as a real supremum → §5.1; convergence on survival → §§5.2–5.3. Stated as `speed`.
- Source locators checked against the text: 10 (Lyons clauses (i)–(iv), equations (1)–(7), pp. 3–4, erratum; Mallein Definition 1.26, Remark 1.27, Lemma 1.28, Theorem 2.5; Harris–Roberts Proposition 2, p. 2; Alsmeyer–Iksanov (1.14), p. 6). Not checked: 6 (Shi).
- Library declarations opened at the pin: `TauCeti.prune`, `TauCeti.isAddress_prune`, `TauCeti.LocallyFiniteTree.IsVertex` (`TauCeti/Combinatorics/Tree/LocallyFinite.lean`); `Option.instMeasurableSpace` (`TauCeti/MeasureTheory/MeasurableSpace/Option.lean`); `TauCeti.Probability.ae_eventually_abs_le_pow_of_integrable_posLog`, `ProbabilityTheory.iIndepFun.ae_frequently_mul_pow_lt_abs_of_not_integrable_posLog` (`TauCeti/Probability/Independence/Growth.lean`); Mathlib `Measure.infinitePi_map_restrict`, `Fin.partialSum`, `strong_law_ae_real`, `Submartingale.ae_tendsto_limitProcess`. Tau Ceti's Galton–Watson fixed-point file treats laws on ℕ only; §1.4 here allows mass at infinity, so it is not a restatement.
- Cross-roadmap citations resolved: 2 of 2 (table above). Scope mentions of PopulationDynamics and SpatialPointProcessFoundations: both on main.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (22 theorems, 40 definitions, none with a `sorry` body, no `set_option`). `#check @name` for all 22 theorems: each carries `L` and `[IsProbabilityMeasure L]`; no binder lost; nothing changed.
- Padding probe: `iSup_below` (`rfl`, `simp`), `campbell` (`simp`), `lintegral_population_exp` at n = 0 (`simp`): none closes.
- Dependency check output: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: 16 sections, 40 definitions and 22 theorems agree with the head; both suppliers are on the base; no sentence contradicted.

Overlap check: read BienaymeGaltonWatsonTrees, KestenStigumAndCriticalBranching, BranchingProcessesAndRandomGraphs (main), CondensationInRandomTrees, PositiveSelfSimilarMarkovProcesses (open); nothing shared. The BGW law is owned by BienaymeGaltonWatsonTrees §3.1 and the density dichotomy by KestenStigumAndCriticalBranching §1.2, both cited; both of those roadmaps place branching random walks outside their scope; no other roadmap, open or on main, states the additive martingale, the many-to-one identity or Biggins's theorem.

Source independence: 8 passages compared with 4 sources (Lyons, Mallein, Harris–Roberts, Alsmeyer–Iksanov), none shared; largest share Shi's notes, 6 of 16 locators, whose text and table of contents could not be read, so wording and arrangement were not tested against it; contents compared with Mallein (4 of 16): independent.

Research link: §4.2 is Biggins's martingale convergence theorem (Biggins 1977) by the spine method of Lyons (1997); §3.2 is the fixed-point equation that Alsmeyer–Iksanov (2008) start from; §3.3 is the spine decomposition (Mallein 2023, Theorem 2.5) behind derivative-martingale and extremal results. Rests on the sources read.

## Not verifiable

- Shi, MAP575 notes: Theorems 1.1, 1.3, 3.3 and §§4.4, 4.6, 4.8, and the sentence of Layer 5 about the hypotheses of the proof there. The linked copy is on a page that is not the author's; a search by author, title and year found no legal copy.

Automatic checks set aside as false positives: the code-font name `fieldLaw_map_tree` in the section on prior Lean work is the text of a link to a declaration of an external repository, not a declaration this roadmap claims.

## Source issues

- **Misprint** in Lyons (A Simple Path to Biggins' Martingale Convergence, revision of 20 April 2012) at the definition of m′(α), p. 1: the source defines m′(α) as the expectation of Σ X_i e^{−αX_i}; it should be minus that expectation, as equations (3), (4) and clause (iv) use; affects nothing.
- **Misprint** in Mallein (habilitation, 2023) at Theorem 2.5, equation (2.9), p. 58: the denominator sums e^{X(v)} over generation n; it should sum e^{θX(v)}, matching the numerator; affects nothing.

## For the human reviewers

- **Licence.** The most cited source, Shi's MAP575 notes (README line 539), is linked on the course page of the pull request's author, not on Shi's page; the host could not be classified. A published version exists (Lecture Notes in Mathematics 2151).
- **Not tested.** Shi's notes carry 6 of the 16 locators; neither the text nor its table of contents was read, so wording and arrangement were not compared with it.
- **Licence.** README lines 483–490 link two public Lean formalisations (Random Trees in Lean, by the pull request's author, and BranchingProcess); `Suggested.lean` was not compared with either, and their licences were not read.
