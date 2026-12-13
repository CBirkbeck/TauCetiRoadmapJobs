# Review of FarguesFontaineDiamonds (pull request #4629 at 233ef48)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 120 changed lines since `66d1f26`. Each of the 27 rewritten *Needs:* lines and both rewritten supplier citations was checked against the head. Every new section id points to the section whose title the old text named, and none points forward. No supplier input was lost. The four inputs the change adds (AdicSpaces §6.4 in F4.3, two Mathlib lemmas in F4.8, F0 in F4.9, AdicCoefficientsAndComparisons L0 in F5.4) exist at the pins or at this head and state what each section uses. Accepted with no finding, no small correction and two format notes that do not block; nothing is left for a human to decide.

## N01 — Nine rewritten supplier items cite a whole layer for an object that one section owns

In F1.2, F1.3, F1.4, F2.3, F2.7 and F3's chart restriction, eight items read "DiamondsAndVStacks, Layer D6 (…)". Each names a single target: *spd-of-a-tate-pair* is §D6.1, *untilt-descent-along-v-covers* §D6.2, *spd-is-a-spatial-diamond* §D6.3, *gluing-and-the-diamond-functor* §D6.4 and *etale-site-comparison* §D6.5. In the same way, F5.4's new "AdicCoefficientsAndComparisons, Layer L0 (completed tensor)" is §L0.3 at this head. F3 already cites §D6.5 and contract item 6 cites §§L0.1–L0.3. Citing these ids too would let a worker take one section.

## N02 — F4.8's new Mathlib item names only two of the declarations its route uses

The route gets injectivity from `AntilipschitzWith.injective` and uniform continuity from `norm_mul_le`, but only "Algebraic suppliers" names them. The *Needs:* line could list them next to `AddMonoidHomClass.antilipschitz_of_bound` and `AntilipschitzWith.isClosed_range`.

## Verified sound

The previous review of this roadmap (of the pull request that added it) raised no finding, so there was nothing to repair.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| F4.8, normed-ring step via the two new Mathlib lemmas | `B=ℤ_p`, `ξ=p` | `‖pb‖=p⁻¹‖b‖`, so `c=p⁻¹`, `K=c⁻¹=p`; `‖b‖≤p·p⁻¹‖b‖` holds with equality; range `pℤ_p` is the closed ball of radius `p⁻¹`, closed | Agrees | None |
| F4.8, degenerate and junk cases | `ξ=0` in `ℚ_p`; `c=0`; zero ring | `ξ=0`: `c·‖1‖≤0` fails for every `c>0`. `c=0`: `(0:ℝ≥0)⁻¹=0` gives `K=0`, and `‖1‖≤0` is false. Zero ring: every `c` works and the range `{0}` is closed | `c>0` is needed and stated | None |
| F4.8, lemma hypotheses at the pin | `AntilipschitzWith.isClosed_range` | Needs `CompleteSpace` on the source and `UniformContinuous f`; the README gives completeness and `norm_mul_le` (Lipschitz constant `‖ξ‖`) | Covered | None |
| F4.3 primitive equation (new AdicSpaces §6.4 item) | `F=completion(𝔽_p((t^{1/p^∞})))`, `ϖ=t`, `t^♯=p` | `ϖ^♯=p` divides `p`; `θ(a)=p/p=1`, `a=1`, `ξ=p−[t]`; `θ(ξ)=p−p=0` | Agrees | None |
| AdicSpaces §6.4 supplies the change of `ϖ` | `ϖ′=ϖ^p` | the value of `[ϖ′]` is the `p`-th power of that of `[ϖ]`, so `D([ϖ′])=D([ϖ])`; §6.4's last paragraph proves that the same topology, the same opens and the same Frobenius hold | States what is used | None |
| F4.9, new F0 item | The route's "F0 transports choices" | F0 opening: the chart comparison is compatible with §6.4 choice transport; Algebraic suppliers: uniqueness of the F0 `ℚ_p` factorization makes the `ϖ`-changes `ℚ_p`-linear | Agrees | None |
| F5.4, new L0 item (completed tensor) | `Λ=ℤ_ℓ`, `I=(ℓ)`, unit ⊗ unit | Level n: `ℤ/ℓ^n ⊗^L_{ℤ/ℓ^n} ℤ/ℓ^n = ℤ/ℓ^n`; `Rlim` of surjective transitions is `ℤ_ℓ` (no `lim¹` term); §L0.3 is the completed tensor product | Agrees | None |
| Scope: "Vector-bundle classification is VectorBundlesAndIsocrystals §4.2" | VectorBundlesAndIsocrystals at this head and on main | Head: §4.2 "Classification and Hom/Ext calculations" holds the geometric classification (FS Theorem II.2.14). Main: the same subsection without an id, which this pull request adds | 1 of 1 | None |
| Contract item 6: §§L0.1–L0.3 | AdicCoefficientsAndComparisons at this head | L0.1 `derived-I-complete-etale-category`, L0.2 `adic-coefficient-limit`, L0.3 `completed-tensor-and-colimits`: 3 of 3, in order; L0.4–L0.6 (six operations, main theorems, rational lattices) are outside the item | Agrees | None |
| 27 rewritten *Needs:* lines | Old "F<k>, the <title>" items against the new ids | 49 internal ids, each the section whose heading carries the old title; 0 missing, 0 forward; external items lost 0, added 4 | Agrees | None |
| The roadmap as a record | README at `66d1f26` against this head | Layers F0–F5: same ids and titles; 31 subsection headings identical apart from the new id prefix; section tags 0 and 0; links to the old anchors: 0 on main and 0 at this head | Nothing removed or renumbered | None |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| F1.1 | PerfectoidSpaces §P1.16 (Witt vectors of perfect plus ring) | yes, *witt-vectors-of-perfect-plus-ring* in P1.16 | yes | unchanged item |
| F1.1 | PerfectoidSpaces §P1.17 | yes, *fontaine-theta-comparison-with-mathlib* | yes | unchanged item |
| F1.1 | PerfectoidSpaces §P1.18 (integral elements under tilting) | yes, *rings-of-integral-elements-under-tilting* in P1.18 | yes | unchanged item |
| F1.2 | DiamondsAndVStacks Layer D6 (spd of a Tate pair) | yes, §D6.1 | yes | N01 |
| F1.2 | DiamondsAndVStacks Layer D6 (gluing, diamond functor) | yes, §D6.4 | yes | N01 |
| F1.2 | PerfectoidSpaces §P1.22 | yes, *marked-untilt* | yes | |
| F1.3 | PerfectoidSpaces §P2.12 | yes, *tilting-slice-equivalence* | yes | |
| F1.3 | PerfectoidSpaces §P2.11 | yes, *perfectoid-spaces-and-glued-tilting* | yes | |
| F1.3 | DiamondsAndVStacks Layer D6 (untilt descent) | yes, §D6.2 | yes | N01 |
| F1.4 | DiamondsAndVStacks Layer D6 (étale-site comparison) | yes, §D6.5 | yes | N01 |
| F1.4 | DiamondsAndVStacks Layer D6 (spd is spatial) | yes, §D6.3 | yes | N01 |
| F1.5 | AdicSpaces §6.4 | yes | yes, independence of `ϖ` | |
| F2.1 | AdicSpaces Layer 6 | yes | yes, Witt Frobenius and radius | |
| F2.2 | AdicSpaces Layer 6 | yes | yes, wandering charts | unchanged line |
| F2.2 | AdicEtaleGeometry §A1.16 | yes, *yoneda-adic-fibre-products* in A1.16 | yes | unchanged line |
| F2.3 | DiamondsAndVStacks Layer D6 (gluing) | yes, §D6.4 | yes | N01 |
| F2.4 | AdicSpaces Layer 6 | yes | yes | unchanged line |
| F2.4 | DiamondsAndVStacks Layer D6 (étale-site comparison) | yes, §D6.5 | yes | unchanged line |
| F2.4 | DiamondsAndVStacks Layer D6 (gluing) | yes, §D6.4 | yes | unchanged line |
| F2.5 | DiamondsAndVStacks §D0.26 | yes, *groupoid-quotients-and-two-fibre-products* | yes | |
| F2.5 | DiamondsAndVStacks §D4.3 | yes, *atlas-characterisation-of-diamonds* | yes | |
| F2.6 | DiamondsAndVStacks §D0.26 | yes | yes | |
| F2.7 | AdicSpaces §6.4 | yes | yes | |
| F2.7 | DiamondsAndVStacks Layer D6 (étale-site comparison) | yes, §D6.5 | yes | N01 |
| F2.7 | AdicSpaces Layer 6 | yes | yes | |
| F3, chart restriction | DiamondsAndVStacks §D6.5 | yes | yes | |
| F3, chart restriction | DiamondsAndVStacks Layer D6 (gluing) | yes, §D6.4 | yes | N01 |
| F3, Frobenius descent | DiamondsAndVStacks §D0.26 | yes | yes | |
| F4.1 | AdicSpacesPartII §R0.8 | yes | yes | unchanged line |
| F4.2 | PerfectoidSpaces §P1.22 | yes | yes | |
| F4.2 | PerfectoidSpaces §P1.21 | yes, *untilts-classified-by-primitive-ideals* | yes | |
| F4.2 | PerfectoidSpaces §P1.16 (primitive degree-one ideals) | yes, *primitive-degree-one-ideals* | yes | |
| F4.3 | PerfectoidSpaces §P1.18 | yes, *fontaine-theta-and-primitive-kernel* | yes, `ξ=p+[ϖ♭]α` | |
| F4.3 | AdicSpaces §6.4 | yes | yes, change of `ϖ` | new item |
| F4.4 | AdicSpacesPartII §R0.3 | yes | yes | unchanged line |
| F4.4 | AdicSpacesPartIII §R3.5 | yes, *split-injection-completed-base-change* | yes | unchanged line |
| F4.5 | PerfectoidSpaces §P1.20 | yes | yes | |
| F4.5 | PerfectoidSpaces §P2.3 | yes | yes | |
| F4.5 | PerfectoidSpaces §P2.2 | yes | yes | |
| F4.5 | PerfectoidSpaces §P1.24 | yes, Frobenius `R/π→R/π^p` criterion | yes | |
| F4.6 | PerfectoidSpaces §P1.7 | yes, *spectral-norm-under-sharp* in P1.7 | yes | |
| F4.6 | PerfectoidSpaces §P1.3 | yes, spectral gauge | yes | |
| F4.6 | PerfectoidSpaces §P2.2 | yes | yes | |
| F4.7 | AdicSpaces Layer 6 | yes | yes | |
| F4.8 | PerfectoidSpaces §P2.3 | yes | yes | |
| F4.8 | AdicSpacesPartII §R0.8 | yes, *closed-adic-subspaces-and-embeddings* | yes | |
| F4.9 | AdicSpacesPartII §R0.8 | yes | yes | |
| F4.12 | DiamondsAndVStacks §D0.26 | yes | yes | |
| F5.1 | DiamondsAndVStacks §D6.5 | yes | yes | unchanged line |
| F5.1 | DiamondEtaleCohomology Layer C2 | yes | yes | unchanged line |
| F5.2 | DiamondEtaleCohomology Layer C2 | yes | yes | |
| F5.3 | DiamondEtaleCohomology §C3.2 | yes | yes: `Rf∗` exact and limit-preserving, `RΓ=RHom(Λ_Y,−)` | |
| F5.3 | EnhancedDerivedSheaves §E3.4 | yes | yes | |
| F5.4 | DiamondEtaleCohomology §§C3.8, C3.11 | yes | yes, symmetric monoidal with unit `Λ_Y` | |
| F5.4 | EnhancedDerivedSheaves §E3.4 | yes | yes | |
| F5.4 | AdicCoefficientsAndComparisons Layer L0 (completed tensor) | yes, §L0.3 | yes | new item; N01 |
| F5.5 | AdicCoefficientsAndComparisons Layer L0 | yes, §§L0.1–L0.2 | yes | |
| F5.5 | EnhancedDerivedSheaves §E3.4, Layer E4 | yes | yes | |
| F5.6 | AdicCoefficientsAndComparisons Layer L0 | yes | yes | |

- Automatic checks: every check passed at this head. The one note, a bare `import Mathlib` in an unchanged file, concerns form only.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FarguesFontaineDiamonds/Suggested.lean` exits 0 with no warning. The file is unchanged and has no declarations, so there is no binder comparison and no one-tactic probe.
- Dependency check: `depcheck: 34 roadmaps, 146 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Every supplier is on main, and AdicCoefficientsAndComparisons precedes this roadmap in the merge order.
- Library declarations opened at the pin: `MonoidHomClass.antilipschitz_of_bound`, whose additive form is `AddMonoidHomClass.antilipschitz_of_bound` (`Analysis/Normed/Group/Uniform.lean`:141); `AntilipschitzWith.isClosed_range` (`Topology/MetricSpace/Antilipschitz.lean`:188); `AntilipschitzWith.injective` (same file, :106); `AddMonoidHom.mulLeft` (`Algebra/Ring/Basic.lean`:57).
- Cross-roadmap citations resolved: the 59 supplier items above, VectorBundlesAndIsocrystals §4.2 and AdicCoefficientsAndComparisons §§L0.1–L0.3. Incoming citations of this roadmap (RationalAnalyticPrismatization §F2 and §F4, VectorBundlesAndIsocrystals Layer F4, RelativeFarguesFontaine F4, AutomorphicGaloisRepresentationsPartII F0–F4) are layer citations and still resolve.
- Source locators: none is added or changed. The ten seeded targets are the bold label "API", which carries no source locator.
- Other open pull requests: #5417 also touches this folder, but its copy of the README is identical to main's, so the two do not conflict.

Overlap check: read RelativeFarguesFontaine, DiamondEtaleCohomology, AInfCohomology, AdicCoefficientsAndComparisons, DiamondSixOperations. The change adds no object. The owners are unchanged: the fixed-field `ℚ_p` diamond comparison and untilt Cartier divisors are FarguesFontaineDiamonds F1–F4 (RelativeFarguesFontaine cites F4 as its supplier); adic coefficients are AdicCoefficientsAndComparisons L0; discrete coefficients are DiamondEtaleCohomology. Nothing has two owners.

Source independence: changed passages only. The 31 headings, 27 *Needs:* lines and 2 supplier citations carry no source wording or locator, so 0 passages were compared with 0 sources. No layer is added, removed or reordered, so the arrangement was not compared again.

Research link: F1–F4 state Fargues–Scholze (2021), Propositions II.1.17–II.1.18: the curve's diamond is `(S×Spd ℚ_p)/φ^ℤ` and untilts are Cartier divisors. That paper uses them for `Div¹` and `Bun_G`. F5 specializes Scholze (2017), Propositions 14.15 and 26.2. This rests on the README's statements and its sources FS and ECD.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
