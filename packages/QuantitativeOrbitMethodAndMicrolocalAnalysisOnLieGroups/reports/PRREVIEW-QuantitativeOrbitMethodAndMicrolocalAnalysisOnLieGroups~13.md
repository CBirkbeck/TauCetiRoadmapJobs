# Review of QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of the 22 lines changed since `0bcebc6`: accepted, with no findings. The change repairs the two small corrections on the overview sentence and on the §7.5 citations, and renames twelve supplier citations to the ids the suppliers' headings now carry; each renamed citation was opened at this head and states what is used. Two small corrections (one carried, one on the supplier gaps inherited from `main`) and one format note remain, none blocking. The human reviewers have one point: the published text of the main source could not be read, only its arXiv version.

## C01 — gap:polynomial-eigenvalue-count follows from AutomorphicSpectralTheory §4.21 and §2.4(i) of this roadmap, so it could be closed

Carried from the previous review, where it was offered and not required. The contract (line 1509) asks AutomorphicSpectralTheory for `#{π : |λ_π| ≤ x} ≪ (1 + x)^A`. Its §4.21 gives an orthonormal eigenbasis of `Δ = 1 − Σ R(X_j)²`, each vector in one summand, with `#{a : μ_a ≤ Λ} ≤ CΛ^{2N}`; §2.4(i) here gives Δ an eigenvalue at most `C(1 + |λ_π|²)` on each summand, and distinct summands give distinct basis vectors, so the count is `≪ (1 + x)^{4N}`. On ℝ/ℤ both counts are `2⌊x/2π⌋ + 1`.

Closing it would mean stating the count in §9.2 with Needs "AutomorphicSpectralTheory §4.21 and §2.4(i)". Keeping the contract is also sound.

## C02 — The supplier contracts inherited from `main` still ask other roadmaps for statements they do not state

This revision adds no such contract, but the README keeps the ones it had on `main` (seventeen by the automatic count, among them the Cotlar–Stein lemma in strong form, the local Plancherel formulas, the tempered Ξ bounds, Vogan's minimal K-type estimate, the Hilbert–Mumford criterion, the orthogonal period inputs and the two spinor-norm images). A reader of §§1, 2.4, 5.1–5.3, 6–7 and 9 finds inputs that no roadmap states. Each can be settled as the three closed here were: state it in its supplier as a new section at the end of the layer named in the contract and cite that section, or state it in this roadmap where it is special to it.

## N01 — Supplier sections are now cited under two numberings

The changed Needs lines cite "NoncompactQuantumSymmetry Layer 3", "ConvexityToric Layer 4", "NilpotentOrbits §1.1, §2.1–§2.3" and "GeometricMeasureTheory Layer 2", while untouched lines keep the former labels M0, T4, N1.1, N2.1–N2.3 and G2 (the Layer 0 and Layer 2 dependencies at lines 175 and 460, the Layer 3 dependencies at line 611, the bullet of §5.7 at line 883, the proof route of §8.4 at line 1199, and the supplier contracts at lines 1429, 1447, 1459 and 1473). Both resolve, through the suppliers' headings and tables of former labels; one numbering throughout would read more easily.

## Previous findings

- The previous review, of `0bcebc6`, had no findings (no R-numbered remark). Its four small corrections:
- C01 (overview understates what is asked of GanGrossPrasadUnitaryGroups, Part II) — repaired: "asked for the orthogonal counterparts other than local multiplicity one: convergence, local period forms, period factorization and the multiplicity bounds for induced representations" (line 15); agrees with the contracts.
- C02 (§7.5 and Layer 7 dependencies omit GanGrossPrasadUnitaryGroups §3.11a) — repaired: "GanGrossPrasadUnitaryGroups §3.11a (unitary pairs); gap:induced-multiplicity-one and gap:distinction-upper-semicontinuity (orthogonal pairs)" (line 1077); line 1133 names §3.11a.
- C03 (gap:polynomial-eigenvalue-count derivable) — not repaired: the contract stands at line 1509; written again as C01 above, offered only.
- C04 (description omits the new supplier TwistedAutomorphicDescents) — repaired: the description now says "TwistedAutomorphicDescents is a new supplier of that roadmap" and lists the lines that cite §1.4.

## Verified sound

Supplier citations of the changed sections, each opened at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 | NoncompactQuantumSymmetry Layer 3, item 1 | yes, "Layer 3: M0 — Smooth vectors…", item 1 | yes: Nelson operator `N = 1 − Σdπ(X_i)²`, essential self-adjointness, power cores | former label M0 |
| §2.4 | NoncompactQuantumSymmetry Layer 3 | yes | yes: Nelson operator | — |
| §3.1 | SymplecticGeometry ConvexityToric Layer 4 | yes, "Layer 4: Liouville and Duistermaat–Heckman" | yes: Liouville measure | former label T4 |
| §3.1 | SymplecticGeometry HamiltonianReduction R2 | yes, "R2: coadjoint orbits and the Kirillov–Kostant–Souriau form" | yes | unchanged citation in a changed line |
| §3.2 | NilpotentOrbits §1.1 | yes, "1.1 The adjoint quotient and the nilpotent scheme" | yes: `χ : 𝔤 → 𝔤//G` | former N1.1 |
| §3.2 | NilpotentOrbits §2.2 | yes | yes: nilpotent orbits inject into the finite set of weighted Dynkin diagrams | former N2.2; §2.4 builds the finite quotient |
| §5.3 | NilpotentOrbits §1.1 | yes | yes | — |
| §5.7 | GeometricMeasureTheory Layer 2 | yes, "Layer 2: rectifiability, area and coarea" | yes: coarea formula, §2.4 there | former G2 |
| §5.9 | GeometricMeasureTheory Layer 2 | yes | yes | — |
| §7.5 | GanGrossPrasadUnitaryGroups §3.11a | yes, "3.11a Bessel multiplicities of tempered inductions" | yes: bound by 1 and independence of λ for `I_λ` and `Ī_λ`, unitary pairs, nonarchimedean of characteristic zero | orthogonal pairs stay with the two contracts |
| §8.4 | NilpotentOrbits §2.1, §2.3 | yes, "2.1 Jacobson–Morozov in the group", "2.3 The regular orbit" | yes | former N2.1, N2.3 |
| Layer 7 Dependencies | GanGrossPrasadUnitaryGroups §3.11a | yes | yes | — |
| §0.2 | SmoothBanachRepresentations Layer 2, §2.1 | yes, "2.1 Finite regularity and real smooth topology" | yes: smooth vectors (`IsLieSmoothVector`, `lieSmoothVectors`) and their Fréchet topology, over ℝ or ℂ | unchanged citation in a changed line |
| §2.4 | LieHighestWeight Layers 3, 5 and 7 | yes: "Layer 3: enveloping algebra, Verma modules, and `L(λ)`", "Layer 5: opposition and invariant forms", "Layer 7: the center of `U(L)`, Harish-Chandra, …" | yes: PBW (3), the invariant form (5), the Harish-Chandra map with its ρ-translation and the Casimir eigenvalue `⟨λ+ρ,λ+ρ⟩−⟨ρ,ρ⟩` (7) | unchanged citation; the Casimir of the former Layer 5 resolves through that README's former-numbering table to Tau Ceti `TauCeti.casimirElement` |
| §3.1 | LieGroups Layer 1 | yes, "Layer 1: the adjoint representations `Ad` and `ad`" | yes: `Ad`, `ad` and their smoothness, from which the coadjoint action is taken | unchanged citation in a changed line |
| §5.3 | FormalConnectionsOpers F4.3 | yes, "4.3 The lower analytic dictionary, Chevalley–Kostant adapter and Drinfeld–Sokolov normal form (F4.3)" | yes: Chevalley restriction on `[𝔤,𝔤]` with the central-splitting adapter `𝔤 = 𝔷(𝔤) ⊕ [𝔤,𝔤]`, so reductive G × H with central factors is covered | unchanged citation in a changed line |
| §5.7 | DifferentialGeometry Layer 5 | yes, "Layer 5: integration and Stokes' theorem" | yes: integration of top forms (5.2) and densities (5.5a) | that README resolves a citation of 5.5 to 5.5a and 5.5b |
| §7.5 | SmoothRepresentationsOfLocalGroups SR.3.1–SR.3.3, SR.3a.2 | yes: "SR.3.1 Cuspidal support and finite length", "SR.3.2 The Bernstein decomposition and centre", "SR.3.3 Tempered representations and the conditional Langlands classification", "SR.3a.2 Uniform admissibility" | yes: cuspidal support, Bernstein components, tempered representations as summands of inductions from square-integrable data, uniform admissibility | unchanged citation; this pull request adds sections to that roadmap and alters none of these four |
| §8.4 | LieGroups Layer 1 | yes | yes: the adjoint action and centralizers through `Ad` | unchanged citation in a changed line |

Adversarial table: the diff changes no statement, only citations and one overview sentence; one row per statement the changed text cites or describes.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.2 `Δ^r : π^s → π^{s−2r}` iso, on the Nelson operator of the cited layer | ℝ translating on L²(ℝ) | Δ = 1 − d²/dx², symbol 1+ξ²; `(1+ξ²)^r` maps weight `(1+ξ²)^{s/2}` to `(1+ξ²)^{s/2−r}` isometrically | holds | none |
| §2.4(i) eigenvalue ≤ `C(1+\|λ_π\|²)` | SU(2), spin l; K = G, 𝔭 = 0 | Δ = 1 + l(l+1) = (l+½)² + ¾ ≤ 1 + \|λ\|²; `2Δ_K − 1 − C_𝔤` = 2Δ − 1 − (Δ − 1) = Δ | holds; agrees with nv21 arXiv §9.8 | none |
| §2.4(ii) `γ(sym p) − p` of degree ≤ r − 1 | sl₂, p the Casimir symbol, r = 2 | γ(C) = λ² − ρ²: difference the constant −1, degree 0 ≤ 1 | holds | none |
| §3.1 `ω_O = σ^d/(d!(2π)^d)`, dilation law | SU(2), sphere of radius r, d = 1 | KKS area 4πr, ω mass 2r; `t^{−1}·ω_{tO}` mass = t^{−1}·2tr = 2r | holds; `(2π)^{−1}` × Liouville as cited | none |
| §3.2 fibre count via NilpotentOrbits §2.2 | sl₂; sl₃ | sl₂: 2 nilpotent orbits; sl₃: diagrams (2,2), (1,1), (0,0), 3 orbits = partitions of 3 | finite; citation states it | none |
| §5.7, §5.9 coarea in charts | f(x,y) = x on the unit square | ∫ of fibre lengths = 1 = ∫ \|J f\| = 1 | agrees | none |
| §7.5 l injective on Ω, unitary case from §3.11a | P = U(W); E = F×F | P = U(W): no GL factor, reduces to §2.6, ≤ 1; split: I_λ irreducible, dimension 1 | covered for unitary pairs | none |
| §8.4 via NilpotentOrbits §2.3 | sl₂, e = E₁₂ | centralizer ℂe, dimension 1 = rank | regular; consistent | none |
| Overview sentence, line 15 | contracts at lines 1541–1555 | named on Part II: Ξ-integrability, polynomial tail (convergence); local period form; period factorization; induced bound, semicontinuity (induced) — 6 of 6; multiplicity one is TwistedAutomorphicDescents §1.4 | sentence true | none |

The rows for untouched statements stand as in the previous review, of `0bcebc6`.

- Source locators checked against the text: 2 seeded targets fall in changed passages. §2.4: nv21 arXiv v3 §9.8 (eigenvalue lemma, nv21-arXiv line 2592) and §9.9 (line 2614), content agrees; §3.1: arXiv §6.1 with (6.1) (lines 1389–1421), content agrees. The other 13 seeded targets lie in untouched text and were not rechecked.
- Cross-roadmap citations resolved at this head: 19 (table above). GanGrossPrasadUnitaryGroups §3.11a read in full; its Needs line changed since `0bcebc6`, its statement covers the use.
- Folder change since `0bcebc6`: 22 lines, README only; `Suggested.lean` unchanged. Against the merge base: 48 lines, 0 headings removed, 1 added, 0 layers removed or retitled.
- Dependency check: `depcheck: 35 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration with `lake env lean`: seven `declaration uses sorry` warnings, nothing else; no `set_option`. Probes not rerun: the Lean file is unchanged and the elaborated signatures show 0 lost binders.
- Files changed by the pull request against `main`: 58, all `README.md` or `Suggested.lean` of its own 51 roadmap folders; nothing else.
- Pull request text: the sentence on this roadmap (orthogonal-multiplicity-one becomes TwistedAutomorphicDescents §1.4, a new supplier) agrees with the head.

Overlap check: read AutomorphicSpectralTheory, AutomorphicSpectralTheoryPartII and AutomorphicFormsOnReductiveGroups (the closest lists), and GanGrossPrasadUnitaryGroups, NilpotentOrbits, NoncompactQuantumSymmetry, GeometricMeasureTheory and SymplecticGeometry for the cited ids; nothing shared: each object the change touches is cited from one owner. No open pull request drops an id this README cites; the other open pull requests that touch this pull request conflict only in other folders or merge cleanly. The three ids that two pull requests add to one supplier are not cited by this README.

Source independence: changed passages only. 12 changed lines compared with the 6 supplier READMEs they cite and with 1 external source (nv21, arXiv v3, at 2 locators); none shared beyond formulas. Largest share: nv21, 127 of the parenthesised locators. Arrangement not compared: the diff adds, removes or reorders no layer. The published nv21 text and its table of contents could not be read.

Research link: the roadmap plans the microlocal calculus on unitary representations of Nelson and Venkatesh and their asymptotic formula for smoothly weighted Gan–Gross–Prasad periods (Acta Math. 226, 2021), resting on Rossmann's character formula (1978) and Ratner's theorems; from the README's summary and references and from nv21 §§9, 19 and 20 as read.

## Not verifiable

- nv21, published version: the cached publisher PDF yields no text. The arXiv version numbers its lemmas within subsections, so the lemma numbers (Lemmas 9.5–9.6) and printed pages (pp. 41–42, 77–78) of the two sampled passages were not checked; their content and equation numbers were.
- Seeded sample: 13 of its 15 targets lie outside the changed passages and were not checked this round.

## Source issues

- **Misprint** in nv21 at §6.1, equation (6.1) (arXiv v3; printed p. 42 as the README cites it): the source says the test function is smooth and compactly supported on the Lie algebra; it should be on the dual `𝔤^∧`, where the orbit over which it is integrated lies; affects nothing.

## For the human reviewers

- **Not tested.** nv21 holds the largest share of the README's locators (127). Its published text could not be read; arXiv v3 was read at five places over two rounds, so lemma numbers, printed pages and the table of contents were not compared.
