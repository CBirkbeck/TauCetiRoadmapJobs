# Review of TopologicalManifolds (pull request #7231 at 315fed4)
**Verdict:** accepted

**Summary.** Accepted: the orientation restriction now excludes the counterexample to Kirby's lemma, and the two stable stems now have an explicit supplier target. Both previous blocking findings are repaired; no new finding, small correction or format note remains. The deferred metadata correction and the three existing matters for human reviewers remain, including the unavailable Kirby–Siebenmann text.

## Deferred findings

- D01 — stands

## Questions for the author

- In §4.3 of `TauCetiRoadmap/TopologicalManifolds/README.md`, lines 740–742, the concordance relative to `U × ℝˢ` already forces `σ = ρ` throughout `U`. Which form does KS Essay I Theorem 5.1 give for “near any closed subset of `U`”? FNOP Theorem 4.16 gives extension throughout `U`; the book remains unavailable. This is the previous question, not a blocking finding.

## Previous findings

- R01 — repaired: §3.2 now requires orientation preservation and oriented smooth/PL atlases (lines 342–357); §4.1 corrects the orientations of `α` and `k` (590–594, 641–646); §4.3 uses orientable chart models (743–746).
- R02 — repaired: §§3.4 and 6.2 cite StableHomotopyKTheory §7.36 for the stems (423, 995), retaining StringOrientation §2.3 for Pontryagin–Thom; both Needs lines, layer dependencies, supplier contracts and the description agree.
- C01 — not repaired: deferred (D01).

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §3.2 stable atlases | oriented charts; Möbius band | Oriented transitions have degree +1; the Möbius seam has degree −1; every stable transition has degree +1. | The oriented qualification excludes the obstruction. | R01 repaired |
| §3.2 Kirby's lemma and new Check | shear on `T²`; coordinate reflection; `T⁰` | Shear determinant = degree = 1; reflection determinant = degree = −1; point has identity and empty determinant 1. | Reflection is excluded; zero-dimensional case holds. | R01 repaired |
| §3.2 normalized lift | lift `H(x+k)=H(x)+k` | `H(x+k)−(x+k)=H(x)−x`; displacement bounded by its maximum on `[0,1]ⁿ`. | Normalizing by determinant-one maps preserves orientation and gives the bounded lift. | R01 repaired |
| §3.4 framed filling of a homotopy 5-sphere | `S⁵`; nonzero Arf obstruction | `π₅ˢ=0`; `D⁶` has obstruction 0; adding the punctured Lie-framed product changes 1 to `1+1=0` in `ℤ/2`. | Stem is now a target of the cited supplier. | R02 repaired |
| §4.1 punctured-torus immersion | initially negative local degree | `deg(r∘α)=(−1)(−1)=+1`; `deg(g∘α)=(+1)(+1)=+1`. | The smooth local maps used for stability preserve orientation. | R01 repaired |
| §4.1 lifted torus comparison | `n=5`; negatively oriented initial `k` | Cover degree `2⁵=32`; reflected `k` has degree +1; `deg(k⁻¹∘f̃)=(+1)(+1)=+1`. | Corrected Kirby lemma applies. | R01 repaired |
| §4.3 orientation in chart induction | nonorientable `M=ℝP²×ℝ³`, dimension 5 | `w₁(M)=a≠0`; restriction to every coordinate chart is 0; `w₁(M×ℝ)=pr* a`. | Local models avoid a global stable atlas; detailed KS induction remains unchecked. | R01 repaired; source limitation retained |
| §6.2 framed homotopy 6-sphere | bounding sphere; Lie-framed `S³×S³` | `π₆ˢ=ℤ/2` has two elements; obstruction values 0 and 1 give a bijection; `L₇(ℤ)=0`. | Both the stem and the obstruction value have cited targets. | R02 repaired |
| §4.1 Lean reflection alternative | `n=5`, `v=e₁`, `h` reflection in `v⊥` | `h(v)=−v`; `h²=id`; determinant −1 becomes +1; the empty list witnesses stability of id. | Unchanged Lean statement agrees with the repaired orientation convention. | none |

The rows for untouched statements stand as in the previous review, of `a92d2cd`.

- Change coverage: 129 changed README lines; no added layer, new theorem target or source, no Lean changes, and no changes outside this folder. Scope is carried forward for these repairs.
- Source checks: FNOP Definition 4.2 (pp. 27–28), Theorems 4.3 (p. 28), 4.16 (pp. 33–34), and 3.5(2) with its proof (pp. 18–19); seeded targets §3.4 and §4.1 checked where changed. Other sampled sections change only supplier wording or are untouched.
- Supplier checks: the citations below were opened on main or at the named open heads. StableHomotopyKTheory §7.36 at #7227 explicitly proves both stems; StringOrientation §2.3 supplies framed Pontryagin–Thom. No new object is planned twice by these repairs.
- Pinned library definitions opened: Mathlib `Analysis/InnerProductSpace/Projection/Reflection.lean:42` and `:52`; Tau Ceti `Geometry/Manifold/LocallyFlat/Annulus/Basic.lean:105` and `:196`. Reflection is `2·projection−id`; the annulus index is sphere dimension.
- Automatic checks: all worker checks passed, including the targeted build, dependency check, section check and supplier-gap check; no failure was set aside.
- Independently run dependency check: `depcheck: 60 roadmaps, 221 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against f50dae0cdcdd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: direct `lake env lean` succeeded with ten `sorry` warnings only; a separate copy with `#check @name` for all 14 declarations also succeeded. No required binder is lost; the affected orientation statement retains `5 ≤ n` and `v ≠ 0`. No changed declaration requires a new padding probe.
- Pull request text: title, description and generated dependency blocks agree with this head; the description explicitly attributes §7.36 to #7227 and lists it as merging first. The rewritten Needs wording was manually resolved below; the passing section check alone does not certify those open-supplier references.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SurgeryTheory §2.1 | yes | yes | microbundle carrier |
| 1.1 | GeometricTopology §1.1 | yes | yes | collars |
| 1.3 | SurgeryTheory §2.1 | yes | yes | PL classifiers and comparisons |
| 1.3 | TopologicalKTheory T1.5–T1.6 | yes | yes | Grassmannian classifiers |
| 1.3 | GeneralizedCohomology §§2.9–2.10 | yes | yes | topological-group classifiers and fibres |
| 1.4 | SurgeryTheory §§3.1–3.2 | yes | yes | spherical fibrations and reduction groups |
| 1.4 | FourManifolds §3.6 | yes | yes | stable BTOP map and G/TOP |
| 1.4 | TangentialBordism §4.3 | yes | yes | Thom–Wu classes |
| 1.4 | AlgebraicTopology §6.4 | yes | yes | duality |
| 2.1 | DiffeomorphismGroupsOfThreeManifolds §1.1 | yes | yes | metric ANRs and CW type |
| 2.1 | AlgebraicTopology §8.11 | yes | yes | CW-type comparisons |
| 2.2 | SurgeryTheory §2.2 | yes | yes | stable normal PL microbundles |
| 2.2 | GeometricTopology §1.1 | yes | yes | boundary collars |
| 3.2 | GeometricTopology §§1.1 and 2.2 | yes | yes | collars and Schoenflies |
| 3.4 | TopologicalKTheory T7.1 | yes | yes | π₄(O)=0 |
| 3.4 | StringOrientation §2.3 | yes | yes | framed Pontryagin–Thom only |
| 3.4 | StableHomotopyKTheory §7.36 | yes | yes | π₅ˢ=0; added by #7227 |
| 3.4 | SurgeryTheory §§3.3, 5.1, 6.2, 8.4, 8.5 and 11.1 | yes | yes | smoothing, surgery and Arf correction |
| 3.4 | WhiteheadTorsionAndSCobordism §§1.2 and 5.4 | yes | yes | Wh(1)=0 and dimension-six h-cobordism |
| 3.4 | GeometricTopology §11.3 | yes | yes | Whitehead triangulation |
| 3.5 | SurgeryTheory §§1.1, 1.2, 2.3, 3.3 and 6.1 | yes | yes | PL position, neighbourhoods, transversality, smoothing, surgery |
| 3.5 | TangentialBordism §8.4 | yes | yes | low-dimensional bordism |
| 3.5 | WhiteheadTorsionAndSCobordism §§1.2 and 5.4 | yes | yes | simply connected h-cobordisms |
| 4.1 | SurgeryTheory §§1.5, 2.3 and 13.3 | yes | yes | PL Poincaré, transversality, degree-2ⁿ torus cover |
| 4.1 | GeometricTopology §§2.2, 2.3 and 11.3 | yes | yes | Schoenflies, annulus interface, triangulation |
| 4.2 | SurgeryTheory §1.4 | yes | yes | PL s-cobordism |
| 4.2 | WhiteheadTorsionAndSCobordism §§1.3 and 5.4 | yes | yes | free-abelian Wh vanishing and smooth s-cobordism |
| 4.2 | GeneralAlgebraicKTheory §10.12a | yes | yes | polynomial and Laurent K₀ invariance |
| 4.2 | GeometricTopology §2.2 | yes | yes | Schoenflies |
| 4.4 | SurgeryTheory §3.3 | yes | yes | Hirsch–Mazur smoothing classification |
| 4.4 | GeometricTopology §11.3 | yes | yes | smooth/PL compatibility |
| 5.1 | SurgeryTheory §§1.4, 3.2, 13.2 and 13.3 | yes | yes | PL s-cobordism, delooping, tori and coverings |
| 5.1 | WhiteheadTorsionAndSCobordism §1.3 | yes | yes | Wh of free abelian groups |
| 5.1 | GeneralizedCohomology §2.8 | yes | yes | infinite-loop construction |
| 5.1 | AlgebraicTopology §8.8c | yes | yes | Eilenberg–Mac Lane models |
| 5.4 | SurgeryTheory §§13.1–13.3 | yes | yes | PL torus structures and covering action |
| 6.1 | SurgeryTheory §3.3 | yes | yes | Γ groups and smoothings |
| 6.1 | GeometricTopology §§1.4 and 3.3 | yes | yes | connected sums and disc isotopy |
| 6.1 | WhiteheadTorsionAndSCobordism §§1.2 and 5.4 | yes | yes | simply connected smooth h-cobordism |
| 6.1 | PseudoIsotopy §3.4 | yes | yes | π₀ Diff⁺(Sⁿ⁻¹) and Γₙ for n≥6 |
| 6.2 | TopologicalKTheory T7.1 | yes | yes | π₅(O)=π₆(O)=0 |
| 6.2 | StringOrientation §2.3 | yes | yes | framed Pontryagin–Thom only |
| 6.2 | StableHomotopyKTheory §7.36 | yes | yes | π₆ˢ=ℤ/2; added by #7227 |
| 6.2 | SurgeryTheory §§3.3, 5.1, 7.6, 8.4 and 11.1 | yes | yes | smoothing, normal maps, L₇=0 and Arf value |
| 6.2 | WhiteheadTorsionAndSCobordism §§1.2 and 5.4 | yes | yes | simply connected smooth h-cobordism |
| 6.2 | AlgebraicTopology §8.9 | yes | yes | relative obstruction theory |
| 6.3 | SurgeryTheory §§3.2, 3.3, 3.4, 8.5 and 11.1 | yes | yes | fibres, smoothing, G/PL and obstruction formulas |
| 6.3 | TopologicalKTheory T7.1 | yes | yes | Bott periodicity |
| 6.3 | GeneralizedCohomology §5.6 | yes | yes | rational homotopy comparison |
| 6.3 | AlgebraicTopology §8.8d | yes | yes | Hurewicz modulo torsion |
| 6.3 | IndexTheory §7.2 | yes | yes | signature theorem |
| 6.5 | SurgeryTheory §§1.5 and 3.3 | yes | yes | PL sphere recognition and smoothing |
| 6.5 | GeometricTopologyPartII §12.1 | yes | yes | higher-dimensional E₈ plumbing |
| 6.5 | IndexTheory §§7.2 and 7.5 | yes | yes | signature and Â-integrality |
| 7.1 | SurgeryTheory §1.3 | yes | yes | PL handle decompositions |
| 7.2 | WhiteheadTorsionAndSCobordism §4.3 | yes | yes | Chapman’s theorem |
| 7.2 | SurgeryTheory §§4.1–4.2 | yes | yes | simple Poincaré complexes and PL case |
| 7.2 | AlgebraicTopology §6.4 | yes | yes | Poincaré–Lefschetz duality |
| 7.3 | SurgeryTheory §§1.3–1.4 | yes | yes | PL handles and s-cobordism |
| 7.3 | WhiteheadTorsionAndSCobordism §§1.1, 5.4 and 5.5 | yes | yes | Whitehead group and smooth realization/classification |
| 7.4 | SurgeryTheory §1.5 | yes | yes | PL Poincaré for n≥6 |
| 7.4 | GeometricTopology §2.2 | yes | yes | Schoenflies |
| 7.5 | GeometricTopologyPartII Layer 10 | yes | yes | lens-space diffeomorphism criterion |
| 7.6 | WhiteheadTorsionAndSCobordism §1.1 | yes | yes | Whitehead quotient |
| 7.6 | GeneralAlgebraicKTheory §§7.4, 10.3, 10.10, 10.11, 10.13 and 13.7 | yes | yes | products, Bass spectrum, negative groups |
| 7.6 | StableHomotopyKTheory §7.27 | yes | yes | Atiyah–Hirzebruch spectral sequence |
| 8.3 | SurgeryTheory §2.3 | yes | yes | PL transversality |
| 8.3 | TangentialBordism §§3.1–3.4 and 5.1 | yes | yes | bordism operations and collapse |
| 8.3 | GeneralizedCohomology §2.7 | yes | yes | represented theories |
| 8.3 | GeometricTopology §1.1 | yes | yes | collars |
| 8.4 | SurgeryTheory §1.1 | yes | yes | PL general position |
| 8.4 | AlgebraicKTheory §§4.3–4.4 | yes | yes | covering dimension and extension |
| 9.1 | SurgeryTheory §§3.4, 4.1, 4.3, 5.1 and 5.2 | yes | yes | low G/PL groups, Spivak data, normal invariants |
| 9.2 | SurgeryTheory §§2.5, 6.1, 6.2, 8.1–8.5, 9.1, 9.2 and 10.1–10.4 | yes | yes | immersion and surgery inputs with relative forms |
| 9.3 | SurgeryTheory §§8.5 and 11.1 | yes | yes | additivity and simply connected obstruction values |
| 9.3 | WhiteheadTorsionAndSCobordism §1.2 | yes | yes | Wh(1)=0 |

Here SurgeryTheory and its StableHomotopyKTheory §7.36 addition are read at #7227; WhiteheadTorsionAndSCobordism at #7153; PseudoIsotopy at #7162; GeometricTopologyPartII at #3784; DiffeomorphismGroupsOfThreeManifolds at #4019. Other citations use main. Section 4.3 has only internal prerequisites. These rows verify the supplied statements, not every proof in the supplier roadmaps.

Overlap check: read SurgeryTheory (#7227), WhiteheadTorsionAndSCobordism (#7153), FourManifolds (main and #7220), GeometricTopology (main, #7219 and #3784), and HomotopySpheres (main). SurgeryTheory owns the microbundle carrier, PL surgery and PL tori; WhiteheadTorsionAndSCobordism owns smooth s-cobordism and Chapman; GeometricTopology owns Schoenflies and low-dimensional annuli; FourManifolds owns the dimension-four case and stable G/TOP comparison. The high-dimensional TOP variants remain here. The unchanged homotopy-sphere overlap is retained for humans below. The new stem citation imports StableHomotopyKTheory's target and introduces no second owner.

Source independence: changed passages only; four orientation passages compared with FNOP's Definition 4.2 and Theorems 4.3 and 4.16, one source, with no copied expression identified. Largest share remains KS, about 52 of about 150 locator mentions. Contents not compared again: no layer was added, removed or reordered. Direct wording and proof-route comparison with KS and Kirby remains unavailable.

Research link: the headline targets are the foundational theorems of Kirby–Siebenmann (1977), Kirby (1969) and Edwards–Kirby (1971) that four-manifold topology builds on (Freedman–Quinn 1990; Friedl–Nagel–Orson–Powell use them throughout). Rests on the README and on FNOP.

Scope: mainstream mathematics — geometric topology; headline targets in Kirby–Siebenmann, *Foundational Essays*, Annals of Mathematics Studies 88, Princeton University Press 1977, Kirby, Ann. of Math. 89 (1969), and Edwards–Kirby, Ann. of Math. 93 (1971); the two journal records seen through their DOIs this round, the publisher's page in the previous round. No cited author matches the pull request's author.

## Not verifiable

- Kirby–Siebenmann, *Foundational Essays* (Princeton University Press, 1977): no legal open text available in the supplied source collection, as in the previous review. KS locators not quoted by FNOP, including the detailed chart induction of Essay I §5, remain unchecked.
- Kirby, *Stable homeomorphisms and the annulus conjecture*, Ann. of Math. 89 (1969): the previous access attempt was paywalled and no text is supplied. The orientation repair was checked by degrees and FNOP, not against Kirby's pp. 577–579.

## Source issues

- none

## For the human reviewers

- **Homotopy spheres stated twice.** HomotopySpheres is on the never-cite list. This README §§3.4, 6.1–6.2 therefore states `Θ_n`, `Θ₅=0` and `Θ₆=0`; HomotopySpheres on main also states `Θ_n` and `Θ₆=0`. A human decides which stands.
- **Inputs of FourManifolds owned by a later roadmap.** FourManifolds §§3.4 and 3.6 address punctured-torus, BTOP, TOP/PL and ks gaps to GeometricTopology. This later roadmap supplies them in §§1.3, 3.1–3.2, 5.1–5.2 while citing FourManifolds §§3.4 and 3.6.
- **Not tested against KS.** Kirby–Siebenmann's book has the largest share of locators and remains unavailable; direct wording and arrangement checks against it remain incomplete. FNOP supplies only some statements and quotations.
