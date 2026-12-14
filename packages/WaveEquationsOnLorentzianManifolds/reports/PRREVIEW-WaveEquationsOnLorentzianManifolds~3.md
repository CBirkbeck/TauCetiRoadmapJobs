# Review of WaveEquationsOnLorentzianManifolds (pull request #5808 at a722f80)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. The targets drawn from the five openly readable works now carry theorem numbers, every one of which exists in the arXiv text and concerns the section it is attached to, the sentences saying the sources were unchecked are gone, and the remaining works are declared general references. The new sentence in §4.2 on uniformity under shrinking is correct, and Layer 10 now states its boundary with RelativisticQuantumFieldTheory §1.4. There are two small corrections (locators placed at the wrong statement) and one format note, none blocking; two points are left for the human reviewers.

## C01 — Two locators name an input of the route, not the statement

In §3.3 (line 483) the identity `P(Σ_{k≤K}V^kR(2 + 2k)) = δ_p + (PV^K_p)R(2K + 2, p)` is attributed to Bär, Ginoux and Pfäffle, Lemmas 1.5.5–1.5.6. Those lemmas give the `P`-compatible connection and the product rule `P(fs) = fPs − 2∇_{grad f}s + (□f)s`, which the route uses; a reader who opens them finds no formal fundamental solution. The series is their Definition 2.2.1, and the identity for the partial sum is equation (2.13) of §2.4 (with `N − 1` for `K`), after the computation (2.1)–(2.4) of §2.1. Cite those, and keep Lemma 1.5.6 for the route.

In the same way, the Uniqueness item of §6.3 (line 791) is their Corollary 3.2.4; Lemma 3.2.2 is the local representation formula it is deduced from. Adding the corollary to the list is enough.

## C02 — Sbierski's four theorems are all cited at §12.1, and §§12.2–12.3 cite the paper bare

§12.1 (line 1355) cites Theorems 2.1, 2.36, 2.44 and 2.50 for the construction, while §12.2 and §12.3 say only "Sbierski 2015", which the opening paragraph now tells the reader to take as a general reference. Only Theorem 2.1 is the construction (an exact solution within `μ` in energy of a beam supported near `γ`). Theorem 2.36 (the energy of the beam on `Σ_τ` tends to `−g(N, γ̇)` at `γ ∩ Σ_τ`) and Theorem 2.44 (the same for the exact solution, localised to a neighbourhood) are §12.2's statement; Theorem 2.50 (no bound on the time integral of the localised energy when `∫ −g(N, γ̇) dτ = ∞`) is §12.3's, with Theorem 2.48 its pointwise companion. Move the numbers to the sections they state.

## N01 — The dimension convention of Bär, Ginoux and Pfäffle is not stated

Their `n` is the spacetime dimension, the README's `n + 1`: a reader who opens Lemma 1.2.2 finds `Re α > n` and `γR(α) = α(α − n + 2)R(α + 2)` beside the README's `Re α > n − 1` and `α(α − n + 1)`. One clause where the arXiv numbering is announced (line 48, or the References) would save the comparison.

## Previous findings

- R01 — repaired: numbers stand at §§1.2, 2.1–2.2, 3.1–3.3, 4.1, 4.3, 6.3, 7.2, 8.1–8.3, 9.1–9.2, 10.1–10.3, 12.1; "cited as general references for the topic of the section" replaces "not checked". Two placements: C01, C02.
- C01 — repaired: §10.1, "On Minkowski space these are RelativisticQuantumFieldTheory §1.4's; this section states them on globally hyperbolic spacetimes"; §1.4 is in the *Needs:*, the Dependencies, the Scope list and the contract list.
- N01 — repaired: §1.2, "Lemmas 1.5.5–1.5.6, where it is the `P`-compatible connection".
- Question on §4.2 (uniformity for odd `N`) — answered: "by the uniqueness of §4.1, `F_±(x)` on a smaller `Ω″ ⊆ Ω′` of §4.1 is the restriction of `F_±(x)` on `Ω′`"; checked below.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §4.2, new sentence: restriction and uniformity | `Ω″ ⊆ Ω′` both as in §4.1; `□ + m²`, `N = 3` | `J_{Ω″}(x) = J_Ω(x) ∩ Ω″ = J_{Ω′}(x) ∩ Ω″`, so the restriction is supported there and is unique; series sums to `cos(m√Γ)/(2π√Γ)`, zero at `√Γ = π/(2m)` | restriction argument holds; shrinking is needed, as stated | none |
| §2.1–2.2 against Lemma 1.2.2, Proposition 1.2.4 | `n → n + 1` in the source's formulas | source `C = 2^{1−α}π^{(2−n)/2}/(Γ(α/2)Γ((α−n)/2+1))`, factor `α(α−n+2)`; shifted: `π^{(1−n)/2}/(Γ(α/2)Γ((α−n+1)/2))`, `α(α−n+1)` | agree with README (BGP08 lines 565–600, 663–675) | N01 |
| §3.3 against equation (2.13) | `K = N − 1`; `K = 0`, `□` flat | source: `δ_x + (PV^{N−1})R(2N, x)`; README: `δ_p + (PV^K)R(2K + 2, p)`; `K = 0`: `δ₀ + 0` | agree (BGP08 line 2141); Lemmas 1.5.5–1.5.6 do not state it | C01 |
| §3.1–3.2 against Lemma 1.3.19, Proposition 1.4.2, Lemma 2.2.2 | shift `n → n + 1` | source `□Γ − 2n`, `V⁰ = μ^{−1/2}Π`, `V^k = −kμ^{−1/2}Π∫₀¹…`; README `□Γ_p − 2N`, same formulas | agree (lines 1261, 1325, 1795) | none |
| §4.3 against Theorem 2.6.4 | — | source: `u_± ∈ C^∞`, `Pu_± = v`, `supp u_± ⊆ J^Ω_±(supp v)`, defined by `F^Ω_±(x)[φ]` paired with `v` | supports the first item; `G_±Pf = f` and duality are the README's route | none |
| §§6.3, 7.2 against Theorems 3.2.11–3.2.12 | — | existence, uniqueness, `supp u ⊆ J(K)`; continuity `D ⊕ D ⊕ D → C^∞` | agree (lines 3664, 3721); uniqueness itself is Corollary 3.2.4 (line 3379) | C01 |
| §§8.1–8.2 against Corollary 3.4.3, Lemma 3.4.4, Theorem 3.4.7 | — | unique `G_±`; `∫(G*_±φ)ψ = ∫φ(G_∓ψ)`; complex exact when globally hyperbolic, ending at `C^∞_sc` | agree; the final surjection is the README's own route through §6.3 | none |
| §8.3, §9 against Bär 2015 | Definitions 3.1–3.2, Theorem 3.8, Corollaries 3.9, 3.12, 3.15, Lemma 3.17, Theorem 3.22, Example 3.16, Definition 5.1, Theorems 5.3, 5.6, 5.9 | all present (Bär 2015 lines 529–855, 735, 945–1322); Definition 5.1 allows an indefinite fibre metric, README restricts to definite and says why | agree | none |
| §10.3 against Bär 2015, Example 3.5 | `G = (m^{−2}dδ + 1)G̃` | `(δd + m²)(m^{−2}dδ + 1) = δd + dδ + m²` since `δd dδ = 0`; `δ` of the equation gives `m²δA = δj` | agree with the Constraint item and `Q = □_H + m²` | none |
| §10.1 against RelativisticQuantumFieldTheory §1.4 | flat case | §1.4: `F = dA`, `A ↦ A + dχ`, source constraint `∂_μJ^μ = 0`, gauge-fixed normally hyperbolic operator; here `δj = 0`, `□_HA = j` | same objects on Minkowski space; boundary stated | none |
| §12.1–12.3 against Sbierski | Theorems 2.1, 2.36, 2.44, 2.48, 2.50 | 2.1 construction; 2.36, 2.44 energy limit `−g(N, γ̇)`; 2.50 divergent time integral | all exist; three belong to §§12.2–12.3 | C02 |

The rows for untouched statements stand as in the previous review, of `0149797`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | PseudodifferentialOperators P1.0 | yes | yes | differential operators between bundles, principal symbols and the density transpose; the README says P1.0's Riemannian `∇*∇` is not used |
| §1.2 | LocalVariationalFieldTheory §6.3 | yes | yes | owns `|det g|^{1/2}|dx|`, divergence and integration by parts for every nondegenerate signature |
| §1.2 | SmoothBundlesConnections B3.1–B3.3 | yes | yes | principal connections and induced connections on associated bundles |
| §1.2 | SemiRiemannianFoundations §2.4 | yes | yes | Levi-Civita connection of a nondegenerate metric |
| §2.1 | LorentzianGeometry §1.2 | yes | yes | time cones; the isometries preserving each cone are the orthochronous subgroup, of index two |
| §2.2 | RelativisticQuantumFieldTheory §1.8 | yes | yes | prose comparison only (the massless cone distributions); not in the *Needs:* line |
| §3.1 | SemiRiemannianFoundations §3.4 | yes | yes | normal domains and the Gauss lemma, used for `grad Γ_p` and `g(grad Γ_p, grad Γ_p) = −4Γ_p` |
| §3.1 | LorentzianGeometry §5.1 | yes | yes | in a convex neighbourhood, `q ∈ J^+(p, U)` iff `exp_p^{−1}q` is future causal |
| §3.1 | ComplexKahlerGeometry §§5.1, 5.11 | yes | yes | densities, test sections, distributional sections; action of differential operators on them |
| §3.1 | LocalVariationalFieldTheory §6.3 | yes | yes | `dV_g` and divergence, as for §1.2 |
| §3.2 | SemiRiemannianFoundations §§3.3–3.4 | yes | yes | regularity of the geodesic flow and exponential map; normal domains |
| §3.2 | SmoothBundlesConnections B3.3, B5.0 | yes | yes | induced connections; unique horizontal lifts of paths, giving parallel transport |
| §3.3 | ComplexKahlerGeometry §§5.1, 5.11 | yes | yes | as for §3.1 |
| §4.1 | LorentzianGeometry §§5.1, 7.2 | yes | yes | local causal structure of convex neighbourhoods; domains of dependence and Cauchy surfaces |
| §4.1 | ComplexKahlerGeometry §§5.1, 5.11 | yes | yes | as for §3.1 |
| §4.2 | RelativisticQuantumFieldTheory §1.8 | yes | yes | prose comparison only (Huygens' principle for the massless cone); not in the *Needs:* line |
| §4.3 | ComplexKahlerGeometry §§5.1, 5.11 | yes | yes | as for §3.1 |
| §6.3 | LorentzianGeometry §§7.2–7.3, 7.6 | yes | yes | Cauchy surfaces; global hyperbolicity, compactness and splitting; domains of dependence in subsets |
| §7.2 | LorentzianGeometry §7.3 | yes | yes | Bernal–Sánchez splitting with a Cauchy temporal function |
| §7.2 | ComplexKahlerGeometry §5.1 | yes | yes | the topologies of the test and smooth sections |
| §8.1 | RelativisticQuantumFieldTheory §1.1 | yes | yes | `E_R`, `E_A` on Minkowski space with `PE = EP = id` and causal supports; comparison |
| §9.1 | LinearHyperbolicCauchyProblems §§6.4–6.5 | yes | yes | Cauchy problem in `Hˢ` and finite speed for symmetric hyperbolic systems on `ℝ × ℝⁿ` |
| §9.1 | PseudodifferentialOperators P1.0 | yes | yes | principal symbols of first-order operators between bundles |
| §9.2 | PseudodifferentialOperators P1.0 | yes | yes | as for §9.1 |
| §9.2 | LocalVariationalFieldTheory §6.1 | yes | yes | the global Dirac bundle with its curved Dirac operator |
| §9.2 | RelativisticQuantumFieldTheory §§1.3, 2.14 | yes | yes | gamma matrices with `{γ^μ, γ^ν} = 2η^{μν}`, `S_R = −(iγ·∂ + m)E_R`; the Dirac adjoint |
| §10.1 | RelativisticQuantumFieldTheory §1.4 | yes | yes | Maxwell operator, gauge transformations, Lorenz gauge and source constraint on Minkowski space; cited for comparison only |
| §10.1 | LorentzianGeometry §§2.2, 7.3 | yes | yes | Cauchy temporal function and splitting (§7.3, in *Needs:*); the Schwarzschild exterior of the Check (§2.2) |
| §10.1 | DifferentialGeometry Layer 6 | yes | yes | de Rham cohomology with homotopy invariance (item 6.3) |
| §10.2 | LocalVariationalFieldTheory §6.1 | yes | yes | Hilbert stress tensor of the Maxwell field |
| §12.1 | SemiRiemannianFoundations §§3.2–3.4 | yes | yes | geodesic spray and flow, its regularity, normal domains |
| §12.1 | LinearHyperbolicCauchyProblems Layer 13 | yes | yes | prose comparison only (geometric optics with real phases); not in the *Needs:* line |

- Source locators checked against the text: 24 in Bär–Ginoux–Pfäffle (arXiv:0806.1036v1), 14 in Bär 2015 (arXiv:1310.0738v2), 3 in Pfenning (arXiv:0902.4887v3), 1 in Sanders–Dappiaggi–Hack (arXiv:1211.6420), 5 in Sbierski (arXiv:1311.2477v2); all exist, 2 misplaced (C01), 3 at the wrong section (C02).
- Seeded sample, where it falls in the change: §§2.1, 3.1, 3.2, 3.3, 4.3, 6.3, 7.2, 8.2, 8.3, 10.3, 12.1 checked as above; §§2.3, 5.1, 5.2, 6.2 are unchanged.
- Cross-roadmap citations resolved: the 32 rows above, each cited section opened on main (all ten suppliers are on main); no citation of the README is unresolved on main or at the open heads.
- Elaboration: `Suggested.lean` is unchanged and elaborates with 20 `sorry` warnings and nothing else beyond its two `#check` lines.
- Dependency check: `depcheck: 28 roadmaps, 120 edges, 0 problem(s)`.
- No change outside the folder; no `set_option`, no sorried data, no machine path.
- The title and description were read against this head: the supplier list (§§1.1–1.4 of RelativisticQuantumFieldTheory), the note on arXiv numbering, 7 definitions and 20 theorems all match; nothing to correct.

Overlap check: read LorentzianGeometry, CompressibleEulerEquationsPartII and EinsteinConstraintEquations; nothing shared, as in the previous review. Flat Maxwell theory is RelativisticQuantumFieldTheory §1.4's, now stated in §10.1.

Source independence: changed passages only; 6 passages compared with 3 sources (Bär–Ginoux–Pfäffle Lemma 1.5.5, Definition 2.2.1, Theorem 2.6.4; Bär 2015 Example 3.5; Sbierski Theorems 2.1, 2.36), none shared; largest share Bär–Ginoux–Pfäffle, 15 of 65 source citations; no layer added, removed or reordered, so the contents comparison stands: independent.

Research link: the layers state the local and global theory of Bär, Ginoux and Pfäffle (2007), the Green-hyperbolic operators of Bär (2015), the Maxwell theory used by Pfenning (2009) and Sanders, Dappiaggi and Hack (2014), and the Gaussian-beam obstruction of Sbierski (2015) to local energy decay on black-hole spacetimes; from those texts as read.

## Not verifiable

- Friedlander 1975, Günther 1988, Ringström 2009, Alinhac 2010, Christodoulou 2000, Hawking–Ellis 1973, Riesz 1949, Dimock 1982, Christodoulou 1986, Ralston 1969 and 1982, Penrose 1965: no legal open copy, as in the previous review; the README now cites them as general references.

Automatic checks set aside as false positives: the section comment "Contracts consumed from Tau Ceti and Mathlib" in the Lean file was counted as a heading with no declaration under it; it heads the `#check` lines that pin library declarations.

## Source issues

- none

## For the human reviewers

- **Not tested.** Eleven of the sixteen cited works could not be read, among them every source given for §§5.1–5.3, 6.1–6.2, 7.1, 7.3 and 11.1–11.3; the README cites them as general references, and the description says the author checked no source.
- **Scope.** The description states that five proof routes follow no cited source (§§1.2, 4.2, 6.3, 8.2, 9.2); the statements are standard, the routes are the drafting model's.
