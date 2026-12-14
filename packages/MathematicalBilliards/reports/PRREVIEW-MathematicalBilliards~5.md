# Review of MathematicalBilliards (pull request #6303 at ca3a4ca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 267 changed lines since `c5d46a6`. It is accepted with no finding: the added sections (§§4.5, 5.7, 10.6–10.13), the changed §10.1 Check, the §10.2 sentence, Layer 11's Dependencies, the build guide, Scope and the supplier contracts were recomputed on the instances below, and every library name and cross-roadmap citation they use was opened at the pins, on `main` or at this head. There are five small corrections, none blocking (two on the description, one on a statement that holds only after a change of cone chart, one on the new sections' lack of sources, one on untouched text), and no format note. One point is left for the human reviewers: the new flat-surface sections could not be compared with MasurTabachnikov2002.

## C01 — "Translation surfaces are exactly the half-translation surfaces with a translation atlas" holds only after a change of cone chart

A reader who formalises the first API item of §10.6 ("Translation surfaces are exactly the half-translation surfaces whose charted space on `X ∖ Σ_X` has `HasGroupoid` for the translation groupoid"), or the sentence added to §10.2 ("Translation surfaces are the half-translation surfaces of §10.6 whose atlas on `X ∖ Σ_X` is a translation atlas"), with the cone charts as data, as both definitions give them, finds it false. On `ℂ/(ℤ + iℤ)` marked at `0`, take the local inverses of the quotient map as charts and the cone chart `φ([z]) = −z` with `n = 2`: the branch `(2/2)φ = −z` lies in the maximal half-translation atlas and the atlas is a translation atlas, but `φ¹/1 = −z` is not in the maximal translation atlas, so these data are not a structure of §10.2 with `k = 1`.

The route of the same item already says what is true ("if `ε = −1`, replace `φ` by `ηφ` with `η^{k_p} = −1`"), and the first Check of §10.12 computes this very instance. The statements would agree with them after adding, in both sentences, "after replacing the cone chart `φ` at each `p` by `ηφ` for a suitable `η` with `η^{n_p} = 1`".

## C02 — The description does not say that MathematicalBilliards gains two supplier roadmaps

A reader of the dependency graph has to know when a roadmap on `main` takes new suppliers. The head adds `### From TauCetiRoadmap.ComplexManifolds` (§§7.2, 7.5) and `### From TauCetiRoadmap.ComplexKahlerGeometry` (§4.1) to the supplier contracts, both in §10.12's `*Needs:*` line, and §10.11 now also needs GeometricTopology §1.7. The description's MathematicalBilliards bullet names only the §10.1 Check and Layer 11's Dependencies, and its bookkeeping bullet says only that supplier contracts "name the new sections and their library material". One sentence would do: "MathematicalBilliards §10.12 adds ComplexManifolds (§§7.2, 7.5) and ComplexKahlerGeometry (§4.1) as suppliers, and §10.11 needs GeometricTopology §1.7."

## C03 — The description understates the theorems that Layer 10 gains

The description says that theorems a definition needs "are stated as targets, listed under the open points", and for this roadmap the open points list only §10.12's sign of a closed path and its measure. The head also asks for proofs of: the maximal-cylinder theorem of §10.10 (for `Σ_X ≠ ∅`, every cylinder lies in a unique maximal one, with frontier finitely many saddle connections); the equivalence in §10.12 of a translation atlas, trivial signs `ε_γ` and `q = ω ⊗ ω`, with the two inverse constructions between half-translation structures and quadratic differentials with at most simple poles; the covering statement for `X̃` and the injectivity of `H₁(X ∖ Σ_X; ℤ_X) → Γ_X` for odd `n_p` in §10.13; and the evenness criterion and cone-disc area of §10.6. One line under the open points naming these would make the description match the head.

## C04 — The ten new sections give no source and do not say that their statements are the roadmap's own

The older units either give a locator or say that the statement or route is made here (§10.1: "the characterisation is proved here"; §10.5: "the route below through an action of `ℂ` is the construction here"). Sections 4.5, 5.7 and 10.6–10.13 do neither; the only source keys on added lines are the two older ones on the §10.2 line. So a reader cannot tell which statements are standard (the dictionary of §10.12, the maximal cylinders of §10.10) or where to check them. Either cite the standard statements at a locator (MasurTabachnikov2002, already cited by §§10.2 and 10.5 for flat structures, is the natural candidate; its text could not be read here, so the locator is the author's to give), or add a clause per section saying that the statement and route are the roadmap's own.

## C05 — Untouched text: README, 37 source locators end in line numbers of a text extraction

Locators such as "ChaikaForni2026, Section 2, p. 5, lines 168–176" (§§10.1, 10.2) and "BialyMironov2022, Section 2, p. 4, lines 154–161" (§2.1) give positions in an extraction that only the project holds; neither paper prints line numbers, so a reader with the paper cannot find them. In a separate pull request, drop the "lines N–M" parts and keep the section, theorem and printed page. The instance on the §10.2 line stands on a line this pull request extends, but the change did not write the locator.

## Verified sound

| Statement | Instances tried | Left side computed | Right side computed | Result | Change |
|---|---|---|---|---|---|
| §4.5 definition and non-injective case | `f = \|x\|`, `U = (−2, −1)`; rotation by `1/2`, `U = (0, 1/4)` | `fⁿ(U) = (1, 2)`, `n ≥ 1`, misses `U` | `f(U) = f²(U)`; rotation: `f(U) = (1/2, 3/4)`, `f²(U) = U` | wandering without disjoint images; `n = 1` test insufficient | none |
| §4.5 complement of `nonwanderingSet` | §4.4 definition; `−3/2` for `\|x\|` | neighbourhood `V` missing all `fⁿ(V)` has wandering interior | wandering open set is such a neighbourhood of each point | both inclusions hold | none |
| §4.5 rotation Check | arc of radius `ε`, `N > 1/ε` | `N + 1` points in `N` arcs of length `1/N` | `1 ≤ n ≤ N`, `nα` within `1/N < ε` of `ℤ` | `fⁿ(x) ∈ U` | none |
| §5.7 relation form | `U = X`; `T`-invariant `U` | `R ≤ ker F` iff generated equivalence `≤ ker F` | `F(Tx) = F(x)` on `U` | agrees with `Set.EqOn` | none |
| §5.7 non-constancy on `W` | `P = cQ`; `P = 0`; `int W ∩ U_Q` | `P − cQ` vanishes on a nonempty open set | hence `P = cQ` (`c = 0` included) | equivalence true | none |
| §5.7 pencil of lines Check | `y/z`, `x/z`, `z/z` | `y/z = c` on `[x : c : 1]` | `x/z = 0, 1` at `[0:0:1]`, `[1:0:1]`, one leaf | Check true | none |
| §5.7 time reversal | `x = I u`, `Tx = I u′` | `u′ = I T I u = T⁻¹u`, so `u = T u′` | `F u′ = F u` with `u, u′ ∈ U` | true, no invariance needed | none |
| §5.7 circular table | `δ`, `cos δ`, `(δ − π/4)²`, `S = {0 < δ ≤ π/4}` | `d cos δ = −sin δ dδ ≠ 0` | `2(δ − π/4) dδ = 0` on the curve | Check true | none |
| §10.6 / §10.2 translation vs half-translation | torus marked at `0`, `φ = −z`, `n = 2` | `(2/2)φ = −z` in half-translation atlas | `φ¹/1 = −z` not in translation atlas | true only after `φ ↦ ηφ` | C01 |
| §10.6 cone-disc area | `n`; `n = 2k`; `n = 1` | `∫₀^r 2πρ^{n−1} dρ = 2πrⁿ/n` | `πr^{2k}/k` of §10.3; sector `(π/2)(2√r)² = 2πr` | agrees | none |
| §10.6 pillowcase | `ℂ/(2ℤ + 2iℤ)` by `−z` | fixed classes `0, 1, i, 1 + i`; `2(z²/4)^{1/2} = ±z` | area `4/2 = 2`; `{\|φ\| < r}` area `π·4r/2` | Check true | none |
| §10.6 Klein bottle | `g = conj z + 1/2` | `g² = z + 1` | `conj z + c` free iff `Re c ≠ 0` | free, non-orientable | none |
| §10.7 cone orders, flows, Checks | punctured disc; singular leaves; torus | difference constant, both vanish at `p`; windings `k_p`, `k_{h(p)}` | `h` maps `Σ` and its leaves to the same, identity there | true for all `t, x` | none |
| §10.8 periods of marked tori | `f(x, y) = x + τy`; twist `(x + y, y)` | `1`, `τ` | `1`, `1 + τ` | markings separated | none |
| §10.9 marked torus | `p + qi`; `(1, 0)`, `(2, 0)`, `(0, 0)` | interior lattice points iff `gcd > 1` | `gcd(1, 0) = 1`; `[0, 2]` meets `1` | Check true | none |
| §10.10 octagon | side `1`, `s = 1/√2` | circumferences `1 + √2`, `(1 + 2u) + (1 + 2(s − u)) = 2 + √2` | moduli `√2 − 1`, `(√2 − 1)/2`; areas `1 + √2` twice | sum `2(1 + √2)` | none |
| §10.10 pillowcase | `[x + iy]` on `C_{2,1}` | `Im(−z) + 2 ∈ (1, 2)`: injective | `[x + i] = [2 − x + i]`: boundary runs twice over length `1` | frontier length `2` | none |
| §10.10 `(ℂ/ℤ) ∖ {[0]}` | bands `a < Im z < b` | containing `(0, 1)` forces `a = 0` | every `b ≥ 1` allowed | no maximal cylinder | none |
| §10.11 counts | marked torus; octagon; pillowcase | `E = 6g − 6 + 3V`, `F = 4g − 4 + 2V` | `(1, 3, 2)`, `(1, 9, 6)`, `(4, 6, 4)`; `χ = 0, −2, 2` | true | none |
| §10.11 self-crossing side | side crossing itself | adjacent triangle's interior would meet a side | excluded by the disjointness clause | definition consistent | none |
| §10.12 normal form | `g = z^m u`, `m ≥ −1` | `((m+2)/2)∫√g = z^{(m+2)/2} Σ a_k (m+2)/(m+2+2k) z^k` | `v(0) = a₀ ≠ 0` | cone chart with `n = m + 2` | none |
| §10.12 pillowcase pole | `w = z²/4` | `dw² = w dz²`, so `dz² = dw²/w` | `∫_{\|w\|<r} \|w\|⁻¹ = 2πr`; `ε_γ = −1` | true | none |
| §10.12 examples | `z dz²`; `z² dz²`; `z⁻² dz²` | `(2/3)z^{3/2}`, `n = 3`; `z²/2`, `n = 4` | `log z`, area diverges | true | none |
| §10.13 period of a cylinder | `â = [γ̂] − [ν ∘ γ̂]`; pillowcase `c = 2` | `hol = cθ − (−cθ) = 2cθ` | `Z = cθ`; `±2` | true | none |
| §10.13 odd `n_p` | circle, monodromy `−1` | chain map `−2` on `ℤ` | kernel `0` | injectivity holds | none |
| §10.13 pillowcase rectangle | `[0, 2] × [1/2, 1]` | vertical sides `[iy] = [2 + iy]` | top `[x + i] = [2 − x + i]` runs there and back | class `0` in `H₁(X)`, `H₁(X, Σ)`; `Z = ±2` | none |
| Layer 11 Dependencies | `*Needs:*` of §§11.1–11.4 | cite §10.2, §10.3, §10.4 only | "Layers 7–9; §§10.2–10.4" | covers them | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §10.12 | ComplexManifolds §7.2 | yes, on main | yes: tensor products and tensor powers of holomorphic bundles are holomorphic | supplier |
| §10.12 | ComplexManifolds §7.5 | yes, on main | yes: `K_M`, identified with alternating maps of degree `n` | supplier |
| §10.12 | ComplexKahlerGeometry §4.1 | yes, on main | yes: holomorphic sections with local frame, transition, restriction | supplier |
| §10.11 | GeometricTopology §1.7 | yes, on main | yes: compact smooth surfaces and genus | supplier already listed |
| §4.5 | ArithmeticDynamics §2.28a | yes, at this head | yes: Fatou components and wandering domains | prose contrast |
| §5.7, Scope | DGFloer §6.0, item *First integrals* | yes, on main | yes: `df(X) = 0` iff constant along integral curves | prose |
| §5.7, Scope | SymplecticGeometry/IntegrableSystems Convention 4 | yes, main and head | yes: `{g, f} = 0`, `TauCeti.SmoothTwoForm.IsFirstIntegral` | prose |
| §10.8 | TeichmullerGeometry §0.4 | yes, on main | yes: markings | prose |
| §10.12 | ArithmeticDynamics §3.16 | yes, main and head | yes: rational `q dz²`, mass for simple affine poles | prose |
| §10.13 | DifferentialGeometry 2.4 | yes, on main | yes: orientation double cover | prose contrast |

- Previous review of this folder at the same head: no finding; its four small corrections stand unrepaired (the head is unchanged) and are C02–C05 here.
- Change: one file, 253 insertions and 14 deletions; no layer or item removed, retitled or renumbered; ids 4.5, 5.7, 10.6–10.13 are new; nothing changed outside the pull request's own folders.
- Library declarations opened at the pins: 19 Mathlib names and 30 Tau Ceti names of the new `*Needs:*` lines and contracts, all present in the files the contracts name (for example `smulGroupoid_le` in `TauCeti/Geometry/Manifold/SMulGroupoid.lean`, `TopPair.twistedHomology` in `TauCeti/AlgebraicTopology/Singular/Twisted/Relative.lean`, `IsCoveringMap.signHomologyToCover`, `TauCeti.IsRegularPoint`, `AnalyticAt.meromorphicOrderAt_eq`).
- Cross-roadmap citations resolved: 10, in 8 roadmaps (table above); none broken.
- Source locators checked against the text: the one on a changed line (§10.2, ChaikaForni2026 Section 2, printed p. 5, `ChaikaForni2026 line 168`): supports "integrated charts". The sampled §§10.7 and 10.11 carry no locator.
- Automatic checks: all passed; the bare `import Mathlib` note is unchanged text. Dependency check output: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged by this pull request): exit 0, nine `sorry` warnings and nothing else; the 18 elaborated signatures show no lost binder.
- Headline theorems and downstream use: the change adds definitions with their well-definedness targets and no declaration; `Suggested.lean` and its docstring are untouched.

Overlap check: read CircleHomeomorphismsAndDenjoy, IntegrableSystems, ClassicalErgodicTheory, HyperbolicDynamicsAndThermodynamicFormalism, TeichmullerGeometry, HardSphereDynamicsAndKineticLimits; nothing shared. TeichmullerGeometry uses quadratic differentials only as sections of `K_X^⊗2` and defines no flat structure; first integrals of IntegrableSystems and DGFloer are the infinitesimal notion, of which §5.7 is a stated variant; ArithmeticDynamics §2.28a owns Fatou wandering domains, a different notion. No other roadmap, on main or open, states half-translation surfaces, saddle connections or the translation double cover.

Source independence: changed passages only; 6 passages compared with 3 sources (ChaikaForni2026 Section 2 and its saddle-connection passage, Herman1983 I.3.4.3, BialyMironov2022 Section 1), none shared; largest share BialyMironov2022, 16 of 86 locators; arrangement not compared, no layer being added, removed or reordered. MasurTabachnikov2002 could not be read.

Research link: §§10.8–10.10 define the holonomy, saddle connections and cylinders that Chaika–Forni (2020) use for weak mixing of polygonal billiards, and the README's Downstream consumers name a roadmap on Kerckhoff–Masur–Smillie (1986) as a consumer of Layers 10–11; this rests on the README and on ChaikaForni2026.

## Not verifiable

- MasurTabachnikov2002 (settled as uncertified): not readable, so the wording and the standard statements of §§10.6–10.12 were not compared with it.
- The description's account of how the text was checked (second readers, repair rounds): not checkable against the head.

## Source issues

- none

## For the human reviewers

- Not tested: §§4.5, 5.7 and 10.6–10.13 cite no source; their wording was compared only with ChaikaForni2026, Herman1983 and BialyMironov2022. MasurTabachnikov2002, the text closest to §§10.6–10.12, is uncertified and was not read.
