# Review of SU2ModuleCategoriesAndFullCentreRealization (pull request #6919 at 1b42e9c)
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental re-review. The repairs preserve the coefficient conventions and correctly restrict the noncommutative D algebras to odd rank. One small correction makes the projector definition explicit; there are no format notes. The three open suppliers still require the maintainers’ merge-order decision.

## C01 — The source pointer for the Hom-space projector skips the induced-map construction

In §3.5 of `TauCetiRoadmap/SU2ModuleCategoriesAndFullCentreRealization/README.md`, lines 421–423, “the projector of [FRS1] (5.34) on Hom(A ⊗ U,V)” leaves the reader to supply precomposition. Equation (5.34) defines P_U in End(A ⊗ U); Definition 5.5, (5.54), and the paragraph before (5.55) define its action on the Hom space. Write “define p_loc(U,V)(λ) = λ ∘ P_U, with P_U as in (5.34).” The fixed-point space and Z_FRS formula then stay exactly as written. This is a source-pointer clarification, not a change to the coefficient theorem. See [FRS1, arXiv v2](https://arxiv.org/abs/hep-th/0204148v2), printed pp. 85 and 90–91.

## Previous findings

The preceding report had no blocking findings. Its seven small corrections are accounted for below; its previously closed R01 remains closed.

- R01 — repaired: §§3.5–3.6 still state the general coefficient and module-rank theorems used by §§3.1–3.2; no citation to nonexistent FullCentresAndModularInvariants §§2.3–2.4 has returned.
- C01 — repaired: `metadata.toml` now includes `core = true` after `topic = "math.QA"`.
- C02 — repaired: the module docstring says “Integer matrices are used below” and names the unavailable algebra and coefficient interfaces for §§3.5–3.6.
- C03 — partly repaired: §3.5 now defines the local fixed-point spaces and Z_FRS; only the explicit induced-map formula remains to clarify (C01 above).
- C04 — repaired: §3.5’s needs line now cites PivotalSpherical §§3.1, 3.4 and BraidedFusionAndModularData §2.1.
- C05 — repaired: the supplier contracts now list PivotalSpherical, BraidedFusionAndModularData, and FiniteTensorAndExactModuleCategories §§1.1–1.2.
- C06 — repaired: §2.4 now says “For D_r with r odd and for E7, retain their noncommutative algebra structures”.
- C07 — repaired: §2.2 cites TensorMoritaAndCentres §§0.1–0.2, and its contract identifies §0.2 as supplying algebra Morita witnesses.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.4 D commutativity | D₄, D₅, D₆; levels 4, 6, 8 | c(V_l,V_l) = exp(3πil/2) = 1, −1, 1; commutativity requires 1 on the nonzero product to V₀ | odd rank is the noncommutative case | repaired |
| §3.5 local projector | A = Mat₂(ℂ), U = V = ℂ; λ(a) = a₁₁ | P(a) = tr(a)I/2; pλ = tr/2; p²λ = tr/2; λ ≠ pλ | idempotence and a nonlocal map distinguished | C01 clarifies the map |
| §3.5 local fixed space | same algebra; λ(a) = a₁₂; V = 0 | pλ = 0; fixed space for V = ℂ has dimension 1, matching Z₀₀ = 1; for V = 0 both dimensions vanish | agrees | none |
| §3.5 Z_FRS and dual index | A = 𝟙 in the pointed ℤ/3 category | Z_FRS = K = [[1,0,0],[0,0,1],[0,1,0]]; M = KC = I₃; K₁₂ = 1, M₁₂ = 0 | required dual retained | none |
| §3.5 normalized S input | ℤ/3 Fourier matrix S_ij = exp(2πiij/3)/√3 | S² = C; numerical maximum error < 6.2×10⁻¹⁶; unnormalized square is 3C | supplier normalization gives the stated identity | none |
| §3.5 composition pairing | S = ℂ, X = ℂ²; f = (1,2), g = (3,4) | g∘f = 11; pairing = 1·3 + 2·4 = 11; standard-basis Gram matrix = I₂ | supplied pairing is nondegenerate | none |
| §3.6 use of new Z_FRS definition | A = 𝟙 in pointed ℤ/3 | three simple modules; Tr(CZ_FRS) = Tr(I₃) = 3, whereas Tr(Z_FRS) = 1; each character multiplicity = 1 | new definition preserves rank conversion | none |
| §2.2 algebra Morita witness | Mat₂(ℂ) and ℂ with column/row bimodules | column ⊗ℂ row ≅ Mat₂: dimensions 4 = 4; row ⊗Mat₂ column ≅ ℂ: dimensions 1 = 1 | §0.2 supplies the required notion | repaired |

Rows for untouched statements stand as in the previous review of e0683a3.

Supplier citations of changed sections and the directly affected §3.6:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | TauCetiRoadmap.SU2ModularInvariantClassification §0.1 | yes, #6867 | yes | height and label conventions |
| 0.2 | GraphSpectra §3.2 | yes, main | yes | connected-graph Perron theorem |
| 0.2 | LineSystemsAndSwitching §§2.2, 2.4 | yes, main | yes | simple-graph classification and Coxeter index |
| 0.2 | TauCetiRoadmap.SU2ModularInvariantClassification §3.4 | yes, #6867 | yes | eigenvalue multisets, including repeated D exponents |
| 2.2 | FiniteTensorAndExactModuleCategories §§3.1–3.2 | yes, main | yes | internal End and both reconstruction hypotheses |
| 2.2 | TensorMoritaAndCentres §§0.1–0.2 | yes, main and #6631 | yes | relative tensors, module functors and bimodules |
| 2.4 | QuantumGroupsAtRootsOfUnity §§2.2–2.3 | yes, main | yes | braiding and twist |
| 3.1 | TensorMoritaAndCentres §1.3 | yes, #6631 | yes | both induction functors with explicit constraints |
| 3.1 | FullCentresAndModularInvariants §§2.1–2.2 | yes, #6689 | yes | vacuum coefficient and modular invariance |
| 3.1 | TauCetiRoadmap.SU2ModularInvariantClassification §4.1 | yes, #6867 | yes | label shift and inverse-twist comparison |
| 3.2 | TauCetiRoadmap.SU2ModularInvariantClassification §§0.1–0.2, 3.4 | yes, #6867 | yes | normalized S, physical matrices, exponent multiplicities |
| 3.2 | QuantumGroupModularData §4.3 | yes, main | yes | normalized sine orthogonality |
| 3.3 | FullCentresAndModularInvariants §§0.2, 1.1 | yes, #6689 | yes | left centres and algebra Morita transport |
| 3.3 | TauCetiRoadmap.SU2ModularInvariantClassification §§3.1–3.4 | yes, #6867 | yes | complete numerical classification |
| 3.5 | FullCentresAndModularInvariants §§0.2, 1.2, 2.1–2.2 | yes, #6689 | yes | Frobenius normalization, doubled centre, dual-index coefficients |
| 3.5 | TensorMoritaAndCentres §§0.1–0.3, 1.3 | yes, #6631 | yes | §0.3 and §1.3 exist only in the declared revision |
| 3.5 | FiniteTensorAndExactModuleCategories §§1.1–1.2, 3.1–3.2 | yes, main | yes | right modules, module functors, reconstruction |
| 3.5 | PivotalSpherical §§3.1, 3.4 | yes, main | yes | composition pairing and its perfectness |
| 3.5 | BraidedFusionAndModularData §2.1 | yes, main | yes | S² = dim(C)C before square-root normalization |
| 3.6 | FullCentresAndModularInvariants §§2.1–2.2 | yes, #6689 | yes | actual full-centre coefficients |
| 3.6 | FiniteTensorAndExactModuleCategories §§1.1–1.2, 3.1–3.2 | yes, main | yes | finite right-module category and its action |
| 3.6 | PivotalSpherical §§3.1–3.4 | yes, main | yes | dual bases and composition pairings |
| 3.6 | BraidedFusionAndModularData §§1.1, 2.1–2.2 | yes, main | yes | fusion characters, square identity, diagonalization |

- Source text checked at seven locators: O arXiv v1 Lemma 7 and Theorem 6; FRS1 arXiv v2 (5.34), Definition 5.5, Lemma 5.6/(5.59), Proposition 5.7 and (5.65); the changed seeded passages are §§2.4 and 3.5.
- Three pinned declarations opened: `TauCeti.homPairingOfBijective`, `TauCeti.IsSplitSimpleFamily.isPerfPair_homPairingOfBijective`, `TauCeti.IsSplitSimpleFamily.exists_homDual`, in `TauCeti/CategoryTheory/Linear/SplitSimpleFamily.lean`, lines 105, 344 and 352.
- Supplier audit: 23 table rows resolved; the additional §0.3 citation of TensorMoritaAndCentres §0.3 also resolves at #6631; the four changed supplier contracts agree with their owners.
- Four unchanged Lean declarations checked with `#check @name` in one probe: types agree with §§0.1–0.2, no binder lost; both direct elaboration and the probe succeed with only the existing `sorry` warning. The previous nontriviality probe stands.
- Automatic checks: the targeted build and supplier-gap check passed; the sole reported failure is the section check’s four unresolved revision-only citations, verified below. Dependency output: `depcheck: 154 roadmaps, 796 edges, 0 problem(s)`.
- PR title and description checked against the complete change: it adds this folder, removes no original target, and declares all three open suppliers. The old validation head is explicitly dated by its hash. No outside-folder change or uncommitted worktree change was found.
- Filed text: none found.

Section-check output, with repository-relative locations:

```text
UNRESOLVED: TauCetiRoadmap/SU2ModuleCategoriesAndFullCentreRealization/README.md:138: TensorMoritaAndCentres §0.3: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/SU2ModuleCategoriesAndFullCentreRealization/README.md:328: TensorMoritaAndCentres §1.3: not in the README
UNRESOLVED: TauCetiRoadmap/SU2ModuleCategoriesAndFullCentreRealization/README.md:481: TensorMoritaAndCentres §0.3: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/SU2ModuleCategoriesAndFullCentreRealization/README.md:481: TensorMoritaAndCentres §1.3: not in the README
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SU2ModularInvariantClassification (#6867 at 5e8397d); FullCentresAndModularInvariants (#6689 at 6ce8110)
sections: 4 finding(s) against ee162ca5dadf (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read FullCentresAndModularInvariants, SU2ModularInvariantClassification, TensorMoritaAndCentres, ConcreteFusionCategories (main and #6810), TypeAFusionReconstruction, FusionExtensionsAndBrauerPicard and FiniteTensorAndExactModuleCategories. Full-centre construction belongs to FullCentresAndModularInvariants; numerical A–D–E classification to SU2ModularInvariantClassification; module/bimodule equivalence to TensorMoritaAndCentres; reconstruction to FiniteTensorAndExactModuleCategories. The local-coupling comparison remains part of this roadmap’s §§3.5–3.6. The changed passages create no second owner; the two revision-only ids remain explicitly declared dependencies.

Source independence: changed passages only: 2 mathematical passages compared with 2 sources (O and FRS1), and 4 supplier-contract passages with their owners; no copied expression or reused table found. FRS1 has the largest share, 9 of 33 bracketed source citations before the bibliography. No layer was added, removed or reordered; the previous independent-arrangement assessment stands.

Research link: Layers 0–2 are the classification of module categories over the SU(2) fusion categories of Ostrik (2003) and Etingof–Ostrik (2004); Layer 3 compares it, through Fuchs–Runkel–Schweigert (2002) and Kong–Runkel (2008), with the Cappelli–Itzykson–Zuber classification. Rests on the README's references and the five texts read.

Scope: mainstream mathematics — Ostrik, Transformation Groups 8 (2003); Etingof–Ostrik, Mathematical Research Letters 11 (2004); Fuchs–Runkel–Schweigert, Nuclear Physics B 646 (2002); Kong–Runkel, Advances in Mathematics 219 (2008); venues from Crossref records, two reread now, two in the previous review. No source author is the pull request's author. Lowest rung: Tau Ceti's Perron–Frobenius.

## Not verifiable

- The complete section graph after composing the TensorMoritaAndCentres revision with main: the checker reads that existing roadmap on main; its two required sections were verified separately at #6631.
- The hosted validation results quoted for e0683a3 were not independently rerun on GitHub; local elaboration and dependency/section checks were run at this head.

Automatic checks set aside as false positives: the section check — its four UNRESOLVED lines concern TensorMoritaAndCentres §§0.3 and 1.3, both present with the required statements in `TauCetiRoadmap/TensorMoritaAndCentres/README.md` at #6631, explicitly named as a prerequisite in this PR’s description; the checker resolves that existing roadmap against main instead of its declared revision.

## Source issues

- **Misprint** in FRS1 at arXiv v2 §5.4, printed p. 92, immediately before (5.61): the source says the right action has codomain A; it should be A ⊗ V, as the displayed composite itself shows; affects nothing.

## For the human reviewers

- Three suppliers are open pull requests of the same author (FullCentresAndModularInvariants, SU2ModularInvariantClassification, and a revision of TensorMoritaAndCentres that alone defines the cited §§0.3 and 1.3). The description lists all three; the merge order is yours to set.
