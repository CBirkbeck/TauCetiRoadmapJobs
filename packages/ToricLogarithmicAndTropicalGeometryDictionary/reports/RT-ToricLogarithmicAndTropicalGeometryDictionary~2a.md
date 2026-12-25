<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45200#issuecomment-8071287201 -->
Red team round 2 pass a (claude) of 199ffcb

Verdict: accepted

**Source independence:** 11 passages compared with 5 sources, none shared beyond formulas and lists of hypotheses; largest share `mihatsch-delta-forms-lubin-tate` and `acgs-punctured-log-maps`, 38 each of about 250 source mentions in the layers (then `chan-leung-ma-fukaya-conjecture`, 31); contents compared with `mihatsch-delta-forms-lubin-tate` (§§1–4), `acgs-punctured-log-maps` (§§2–3, Appendix C) and `chan-leung-ma-fukaya-conjecture` (§§2.1–2.4): independent (Layer 7 puts weights and balancing before supercurrents, Layer 5 puts tropical maps before punctured curves, and Layer 3 puts the fan ring before the tropical manifold, none in its source's order).

**Research link:** The sections are the definitions in which Chan–Leung–Ma (2025), Gross–Siebert (2026), Mihatsch (2024), Hanlon–Hicks–Lazarev (2024), Alexeev–Arguz–Bousseau (2025), Iribar López (2026) and Yang Li (2025) state their main theorems; this rests on the README's Downstream consumers and on the texts of the first and third, which I read.

**Scope:** mainstream mathematics — refereed: Borisov–Chen–Smith (J. Amer. Math. Soc. 18, 2005), Geraschenko–Satriano (Trans. Amer. Math. Soc. 367, 2015), Gross–Siebert (J. Amer. Math. Soc. 39, 2026), Mihatsch (Duke Math. J. 173, 2024), Chan–Leung–Ma (Forum Math. Pi 13, 2025); venues from the manifest's DOIs, not opened at publishers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Round 2. The three findings of round 1 are repaired at this head and the repairs
introduced no error that I could find: I recomputed every changed statement and reread the new
passages of 4.3, 4.4, 5.4 and 5.5 against their sources. The full pass, run again on all 36
numbered sections, the Conventions, the added unit and the five Lean declarations, gives no finding.
Accepted; two small corrections and one format note, none blocking.

Source independence: 11 passages compared with 5 sources, none shared beyond formulas and lists of hypotheses; largest share `mihatsch-delta-forms-lubin-tate` and `acgs-punctured-log-maps`, 38 each of about 250 source mentions in the layers (then `chan-leung-ma-fukaya-conjecture`, 31); contents compared with `mihatsch-delta-forms-lubin-tate` (§§1–4), `acgs-punctured-log-maps` (§§2–3, Appendix C) and `chan-leung-ma-fukaya-conjecture` (§§2.1–2.4): independent (Layer 7 puts weights and balancing before supercurrents, Layer 5 puts tropical maps before punctured curves, and Layer 3 puts the fan ring before the tropical manifold, none in its source's order).

Research link: The sections are the definitions in which Chan–Leung–Ma (2025), Gross–Siebert (2026), Mihatsch (2024), Hanlon–Hicks–Lazarev (2024), Alexeev–Arguz–Bousseau (2025), Iribar López (2026) and Yang Li (2025) state their main theorems; this rests on the README's Downstream consumers and on the texts of the first and third, which I read.

Scope: mainstream mathematics — refereed: Borisov–Chen–Smith (J. Amer. Math. Soc. 18, 2005), Geraschenko–Satriano (Trans. Amer. Math. Soc. 367, 2015), Gross–Siebert (J. Amer. Math. Soc. 39, 2026), Mihatsch (Duke Math. J. 173, 2024), Chan–Leung–Ma (Forum Math. Pi 13, 2025); venues from the manifest's DOIs, not opened at publishers.

## The findings of round 1 at this head

| finding | state | witness at this head |
|---|---|---|
| pass a, F01 (P2): existence and uniqueness of the normalized section cited for every field | repaired | 4.3, lines 889–891: "That such a section exists and is unique for k algebraically closed and compact, positive and simple `(B, P)` is a cited statement (Chan–Leung–Ma, Theorem 2.20, over ℂ, from GS I, Theorem 5.2, over an algebraically closed field)". 4.1, lines 813–815, qualifies Proposition 4.25 the same way. Checked: `gross-siebert-log-degeneration-data-i` lines 5051–5052 (Theorem 5.2), 4722–4724 (Proposition 4.25, "positive", "if and only if"), 4189–4191 (k algebraically closed from §4 on). |
| pass a, F02 (P2): `Σ(X)` called a generalized cone complex of ConeComplexesAndSubdivisions §6.1 for every fine log stack | repaired | 5.4, lines 1173–1177: "The diagram need not be finite … So the diagram is finite, and `Σ(X)` is a generalized cone complex of ConeComplexesAndSubdivisions §6.1, exactly when X has finitely many log strata". 5.5, lines 1203–1205, takes diagrams "that need not be finite" and says a family uses only cones and arrows. The supplier's §6.1 still reads "a finite diagram D of cones"; ACGS, Appendix C, impose no finiteness (`acgs-punctured-log-maps` lines 5459–5461). The new Check (countably many points) is the instance of the finding. |
| pass b, F01 (P2): the log structure of slab functions defined in neither 4.3 nor 4.4 | repaired | 4.4, lines 923–948, the paragraph *The log structure of the central fibre*: domains `V(v)_m`, the functions `h_m`, the relation with `f_vρ`, the twisted inclusion and the pull-back; 4.3, lines 886–889, now points to it. Compared with `chan-leung-ma-fukaya-conjecture` lines 826–852, (2.11)–(2.13): the relation, the choice of `m₊` and `m₀` and the independence statement agree. Recomputed below. |
| pass a, C01 and pass b, C03: the stacky-fan unit cited by layer on three Needs lines | partly repaired, the rest settled | The Dependencies paragraph of Layer 1 (lines 301–305) cites `ConeComplexesAndSubdivisions §2.5`. The Needs lines of 1.1–1.3 keep the layer form; the repair's reason holds (an id of a unit that main does not have yet is refused on a Needs line, and the layer form gives the same edge). Nothing to do before the port. |
| pass a, C02 | repaired | Needs of 1.3 (line 289) and 2.1 (line 367) list WeightedBlowUps §7.1; Needs of 4.3 (line 911) lists ScatteringDiagrams §6.3 (a Check); 3.2 (lines 495–498) now says what §9.1 supplies. I read §9.1: its complexes are finite posets of lattice polytopes with every face the image of exactly one cell, and its first Check is the circle of two segments, as 3.2 says. |
| pass a, C03 | repaired | 2.2, lines 377–379: "the paragraph before Corollary C, for toric varieties, and Corollary C, for smooth projective toric varieties". |
| pass a, C04 | repaired | 4.3, lines 902–906: w a unit in the slab algebra, a coordinate of `V_ρ(v) = Spec k[w]` on the chart, vertex point `w = 0`. |
| pass a, N01 | left to the port, as the note said | the unit still carries the inline bibliographic entry. |
| pass a, N02 | repaired | 3.1, line 424: "there for a fan with convex support". |
| pass b, C01 | repaired | 4.4, lines 953–957 define `Z_ρ`, `Z_(τ,i)` and the numbering; agrees with `chan-leung-ma-fukaya-conjecture` lines 866–879. |
| pass b, C02 | repaired | 6.2, lines 1315–1317: contact orders and puncture evaluation "are invariants of the map, not further data". |
| pass b, N01 | repaired | 5.3, line 1126: "chart `σ : Q → A`"; model (iii) has `t = σ(ρ_q)`. |
| pass b, N02 | disputed, reason holds | the two comparisons are not prerequisites; both sections exist (AnabelianGeometryAndNonabelianChabauty §3.2, LogCalabiYauPairs §2.2) and are named in Scope and ownership. |
| pass b, N03 | not applied, no finding | the Lean statement over a field equals 4.4's. |

No repair introduced an error. After the insertions I recounted the ordinal pointers ("the two
Checks above" in 3.1, "for the last Check" in the Needs of 3.6, "first bullet below" in 5.2, "the
one below" in 4.4): each still points where it says.

## C01 — The manifest's locators for two sources do not list what the README now cites from them

A reader who goes from `sources.toml` to the text finds fewer locators than the README uses. For
`gross-siebert-log-degeneration-data-i` the manifest has "… Definition 3.25; Proposition 4.25;
Theorem 5.2", while 4.4 cites Theorem 3.22 and its proof, Theorem 3.27 and Definitions 4.23 and 4.24
(lines 941–946), and 4.3 cites §§3–5. For `chan-leung-ma-fukaya-conjecture` the manifest has
"§2.4, (2.7)–(2.17)", while the third Check of 4.4 cites (2.18)–(2.19) (line 993). Add these
locators to the two entries; the keys and everything else stay.

## C02 — The domains `V(v)_m` are attributed to GS I, Definition 4.23, but stand in the paragraph after it

In 4.4 (line 941) the closure of the locus where `z^m` does not vanish is cited as "GS I,
Definition 4.23, for the domains `V(v)_m`". Definition 4.23 defines a normalized section
(`gross-siebert-log-degeneration-data-i` lines 4693–4701); the chart `p ↦ h_p z^p` with `h_p`
invertible on the closure of `{z^p ≠ 0}` is in the paragraph that follows it (lines 4702–4706), and
the same domains appear as the complements of the supports in Proposition 3.14 (lines 3422–3432).
Write "GS I, the paragraph after Definition 4.23 (and Proposition 3.14)".

## N01 — At the port, the Needs lines of 1.1–1.3 take `ConeComplexesAndSubdivisions §2.5`, and the unit's journal reference moves to the supplier's References (both already recorded by the repair for the maintainer).

## The adversarial pass

### Suggested.lean (5 declarations; no `variable`, `include` or section block, every binder explicit)

| declaration | context | instances tried, values on each side | result |
|---|---|---|---|
| `fanRing` (abbrev, real body) | `R` commutative ring, `i : N →+ V`, `C : Set (PointedCone ℝ V)` | `C = ∅`: generators `X 0 − 1` and `X 0`, so `1 = 0`, ring 0 (README: zero ring). Two rays of ℝ, `N = ℤ`: `X 1 · X (−1) = 0`, `X a X b = X (a+b)` for same sign, ring `R[x, y]/(xy)`. `i = 0`, `C = {⊥}`: all relations `X p X q = X (p+q)`, ring `R[N]` | equals 3.1 |
| `exists_fanRing_projections` | `hC : C.Finite`; `hface`: `(σ ⊓ τ).IsFaceOf σ` for all pairs | `π σ` on each relation: `X 0 − 1 ↦ single 0 1 − 1 = 0`; `X p`, `i p` in no cone, `↦ 0`; p, q in τ with `i p ∈ σ`, `i q ∉ σ`: left side 0, and `i (p+q) ∈ σ` would put `i (p+q)` in `σ ⊓ τ`, a face of τ (`hface τ σ`), hence `i q ∈ σ`, so right side 0 too; no common cone: not both in σ. Injectivity: every monomial reduces to 0 or one `X p`; `x = Σ a_p X p` over the support, each such p lies in a maximal cone (finite family), where `π σ x = Σ_(i p ∈ σ) a_p single p 1`, so `a_p = 0`, also for `i` not injective (basis indexed by N). `C = ∅`: ring 0, conclusion `x = 0` | true as typed; equals 3.1, third bullet |
| `IsStrictlyConvexOnFan` (def, real body) | explicit binders | two rays of ℝ, `φ = max(0, n)`: on `σ = ℝ_(≥0)`, `l = n`, at `m = −1`: `−1 < 0` ✓; `φ = min(0, n)`: on `σ = ℝ_(≤0)`, `l = n`, at `m = 1`: `1 < 0` false ✓. The cone of 3.4's last Check with only the lattice point 0: every `l = c·n` qualifies, `c < φ 1` for all c fails | the notion of 3.4 on lattice points |
| `localModelAlgebra` (def, real body) | explicit binders | `φ = max(0, n)`: generators `(m, h)`, `h ≥ max(0, m)`; `(0, 1) = (−1, 0) + (1, 1)` | equals `k[P_v]` of 4.4 |
| `exists_localModel_centralFibre` | `hC`, `hface`, `hconv`, `hφ`, `q` with `hq` | Monomials of the subalgebra: `(Σ m_j, Σ h_j)`; the sum is in the support (`hconv`, a union of cones); with σ maximal containing `i (m+m′)` and l its additive map, `φ (m+m′) = l m + l m′ ≤ φ m + φ m′`, equality iff both in σ. So the monomials are exactly `(m, h)`, `h ≥ φ m`, and f is multiplicative: common cone gives equality and `X m X m′ = X (m+m′)`; no common cone gives strict inequality and `X m X m′ = 0`. Unit: C nonempty gives `φ 0 = l 0 = 0`, `f 1 = X 0 = 1`. Kernel: `(m, h)`, `h > φ m`, is `q · (m, h−1)`; the `X m` are independent by the previous theorem. `φ = \|n\|`: `k[x, y, q]/(xy − q²)`, mod q `k[x, y]/(xy)` ✓. `C = ∅`: subalgebra k, `hq` unsatisfiable, vacuous | true as typed; equals 4.4, first bullet |

None follows by one tactic or one library lemma, none mirrors a Check, none restates a definition.
I ran no Lean; I compared the five recorded elaborated types with 3.1, 3.4 and 4.4: no binder lost,
nothing changed. Headlines (the four bullets of the Summary): the fan-ring embedding and the central
fibre are stated; the dense torus, the pull-back from basic maps, `d′[α] = [d′α]` and the weight
identities are named in the module docstring with the missing carriers, and I confirmed at the pin
what the docstring says the library has (diagonalizable group schemes under
`TauCeti/AlgebraicGeometry/GroupScheme/Diagonalizable`, quotient stacks of group actions under
`TauCeti/CategoryTheory/Sites/Descent/Action`, prelog rings, rank-one points of adic spectra) and
lacks (no log structure on a scheme, no analytification of varieties, no coarse moduli space).

### README statements (values recomputed this round)

| statement | instances tried | values | result | change |
|---|---|---|---|---|
| 4.4 new: relation `f_vρ = h_(m₀)²/(h_(m₀−m₊) h_(m₀+m₊))` | restrict to `V_ρ(v)`, extend `h` on `K_vσ±` to homomorphisms `g_±` of `Λ_v` | right side `= g₋(m₊)/g₊(m₊)`; `g₊ = g₋` on `Λ_ρ` since `K_vρ` spans it; so replacing `m₊` by `m₊ + a`, `a ∈ Λ_ρ`, or `m₀` by `m₀ + b` changes nothing | "does not depend on these choices" ✓ | none |
| 4.4 new: twisted inclusion `z^m ↦ h_m z^m` | two rays of ℝ, `m = 1`, `m′ = −1`; m, m′ in one cone | no common cone: `z^m z^(m′) = 0` on both sides; common cone: `h_m h_(m′) z^(m+m′) = h_(m+m′) z^(m+m′)` on `V(v)_(m+m′)`, 0 off it | a ring homomorphism ✓ | none |
| 4.4 new Check (twist) | `f = 1`; `f = 1 + w` | `h = 1`: `1 = 1` ✓; `1 = 1 + w` forces `w = 0` on an open subset of the line, impossible | ✓ | none |
| 4.4 model at Z | focus-focus, `τ = ρ`, `l = p = r = 1`, `ψ₀ = max(0, m)`, `ψ₁ = max(0, −m)` | generators `(1,1,0)`, `(−1,0,1)`, `(0,1,0)`, `(0,0,1)`, relation `XY = qu`; `u ↦ 1 + w` gives `xy = t(1 + w)`, the model of 4.3 | ✓ | none |
| 4.4 toric monoid, generic fibre | `(m, h)`, `(−m, −h)` in `C_v` | `0 ≥ φ(m) + φ(−m) > 0` unless `m = 0`; `(0, 1)` interior, so `q` inverts `P_v` | ✓ | none |
| 5.4 new: finiteness | countably many `Spec k`; nodal cubic; `(𝔸¹, 0)` | infinitely many zero cones; 3 strata; ray with its vertex | ✓ | none |
| 3.2 new: §9.1 comparison | two-segment circle; `[0,1]ⁿ` translates | finite, bounded, each vertex the image of one cell ✓; infinitely many cells, excluded | ✓ | none |
| 1.1 non-strict Check | `ℤ → ℤ ⊕ ℤ/2`, `1 ↦ (1, 1)` | dual `(x, y) ↦ (x+y, 2y)`, det 2, `H⁰ = 0`, `H¹ = ℤ/2`; `(1, 0) =` image of `(1, 0)`, so `L^*` maps to 0 | `𝔸¹ × Bμ₂` ✓ | none |
| 1.1 Checks | ℙⁿ; `N = 0`; `β(a, b) = a + b` | coker ℤ by `Σ a_i`; `β^* : 0 → ℤ`, `G = 𝔾_m`; coker `ℤ²/(1,1)`, weights `(1, −1)` | ✓ | none |
| 1.3, general `H⁰`, `H¹` | β with finite cokernel | `H⁰ = Hom(coker β, ℤ) = 0`; `0 → Ext¹(coker β, ℤ) → H¹ → (ker β)^* → 0` | `DG(β)` ✓ | none |
| 1.3 Checks | ℙ(1,2); `(6,4)` | `ℤ²/(2,−1) ≅ ℤ` by `a + 2b`, stabilizer of `[0:1]` is `μ₂`; `ℤ³/⟨(2,−3,0),(1,0,2)⟩ ≅ ℤ` by `(6,4,−3)` | ✓ | none |
| 2.1, smooth fan whose rays do not generate N | rays `±(1,0)`, `±(1,2)` in `ℤ²` | `coker β^* ≅ ℤ² ⊕ ℤ/2`, yet the stabilizer on the chart of a ray is `D(ℤ/(1)) = 1`, invariants `{m : m₁ ≥ 0}` | toric stack `= X(Σ, R)` ✓ | none |
| 2.1, 2.2 Checks | `ℙ¹ × ℙ¹`; Koszul on ℙⁿ; `S/B^k` | `S/(x₀,x₁)` killed by `(x_i y_j)`, `y₀` injective; `H₀ = S/B`; `S~ = O ≠ 0` | ✓ | none |
| 3.4 uniqueness route and its Check | upper half-plane with the ray of `e₁`; `ℤ → ℝ²`, `1 ↦ e₁` | ray maximal, free value at `(0,1)`; the cone of `±e₁ + e₂` contains only the lattice point 0 | ✓ | none |
| 3.7 Check | `κ = 1, 2` | segment `[0, κ]`, elementary iff `κ = 1` | ✓ | none |
| 5.2 node Check | `B ×_(𝒜_ℕ) 𝒜_(ℕ²)` | `(x, y) ↦ xy`, `(s, t) ↦ st`; fibre over the closed point `[V(xy)/ker]`, weights `(1, −1)` | ✓ | none |
| 6.2 (−1)-curve | degree of `f^*O(−D)` on `D` | `+1`, so `O_C(−u p)` of degree 1 forces `u = −1` | ✓ | none |
| 7.1, 7.2 | `F(x) = 2x` | `4φ(2x)` integrates to `2∫φ`; `∫_([ℝ, 2µ]) η = 2∫φ = ∫ f^*η` | ✓ | none |
| 7.3 | `[α]`; half-line; `α ∧ [β]` | `(−1)^(2(deg α + 1)) ∫ d′α ∧ η`; `−∫₀^∞ g′ = g(0)`; `(−1)^(ab)(−1)^(ab) ∫ α ∧ β ∧ η` | ✓ | none |
| 7.5, 8.2 last Check | `L ∩ (H + (0, ε))` | `ε > 0`: `(ε, ε)` on `e₁ + e₂`, `\|det(e₁, e₁+e₂)\| = 1`; `ε < 0`: `(0, ε)` on `−e₂`, weight 1; `1 + x + y`: minimum of `0, a, b` twice gives rays `e₁`, `e₂`, `−e₁−e₂` | ✓ | none |
| 8.1 Check | `f = x(x−1)` | `ζ_(0,r)`, `ζ_(1,r)`, `r < 1`: `−log r`; `ζ_(0,r)`, `r > 1`: `−2 log r` | two to one over `(0, ∞)` ✓ | none |
| 8.3 normalisations | `ord_E`, `N_E`, m | here `(ord + m(1 − N))/N`, Mustaţă–Nicaise `(ord + m)/N`, difference m; `t^a`: both `+a`; `ω^⊗r`: both `×r`; Tate curve `0` and `1` | ✓ (`mustata-nicaise-weight-functions` lines 863–866) | none |
| addition 2.5 | `1 ↦ (1,1)` into `ℤ ⊕ ℤ/2`; `β = m` | coker `ℤ/2` by `b − a`; coker `ℤ/m`, ℤ for `m = 0` | ✓ | none |

The other sections were reread against their Checks with no value differing from round 1's table.

### Supplier citations of the Needs lines

Each section was opened at main, or at the open head named by the section check, this round.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ConeComplexesAndSubdivisions Layer 2 (stacky fans) | yes, as the added unit 2.5 | yes | Layer 2 on main ends at 2.4; 2.5 is free |
| 1.1 | WeilConjectures §6.2 | yes | yes: any commutative ring, empty fan, torus by the character grading | |
| 1.1 | GroupSchemesOverABase §§1.1 and 1.4 | yes | yes: kernel `D_S(M/φ.range)`, injective φ | |
| 1.1 | SchemeAndStackFoundations §1.21 | yes | yes: torsors with equivariant maps | |
| 1.2 | AnalyticToricGeometryPartII §1.3 | yes | yes: `φ_q`, `q ≥ 1`, coefficients fixed | |
| 1.2 | ConeComplexesAndSubdivisions Layer 2 (stacky fans) | yes, unit 2.5 | yes: multiplication by ℓ | |
| 1.3 | ConeComplexesAndSubdivisions Layer 2 (stacky fans) | yes, unit 2.5 | yes | |
| 1.3 | ConeComplexesAndSubdivisions §2.4 | yes | yes: finite-index subgroups `N'_a ⊆ N_a` | |
| 1.3 | SchemeAndStackFoundations §§1.21 and 1.23 | yes | yes | |
| 1.3 | WeightedBlowUps §0.3 | yes | yes: degree-zero part, arbitrary base change | |
| 1.3 | WeightedBlowUps §7.1 | yes | yes (a Check) | |
| 1.3 | GroupSchemesOverABase §1.4 | yes | yes | |
| 1.3 | WeilConjectures §6.2 | yes | yes | |
| 2.1 | WeightedBlowUps §§0.2 and 0.3 | yes | yes | |
| 2.1 | WeightedBlowUps §7.1 | yes | yes (a comparison) | |
| 2.1 | SchemeAndStackFoundations §1.22 | yes | yes | |
| 2.1 | GroebnerGeometry §4.10 | yes | yes: `ℙᴺ_A`, any ring | |
| 2.1 | MinimalModelProgramDictionary §5.1 | yes, open head | yes: normal, class group finitely generated | |
| 3.1 | ScatteringDiagrams §1.1 | yes | yes | |
| 3.1 | ToroidalEmbeddings §1.1 | yes | yes: `Spec R[P]`, `AddMonoidAlgebra` | |
| 3.2 | ScatteringDiagrams §§1.1, 1.5 and 1.6 | yes | yes: "pairwise intersections empty or a single common face" | |
| 3.2 | ConeComplexesAndSubdivisions §§7.1 and 9.1 | yes | yes | |
| 3.3 | ScatteringDiagrams §§1.5 and 6.3 | yes | yes | |
| 3.4 | ConeComplexesAndSubdivisions §§4.1 and 7.3 | yes | yes | |
| 3.4 | ScatteringDiagrams §1.5 | yes | yes | |
| 3.7 | ScatteringDiagrams §1.5 | yes | yes | |
| 4.3 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | |
| 4.3 | ScatteringDiagrams §4.4 | yes | yes: `N_b = S[Λ_b][X,Y]/(XY − q)` | |
| 4.3 | ScatteringDiagrams §6.3 | yes | yes (a Check) | |
| 4.4 | ToroidalEmbeddings §1.1 | yes | yes: the log structure of `P → R[P]` | |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.3 | yes | yes: log smoothness | |
| 4.4 | CrystallineCohomology §CR.5:log-algebra.4 | yes | yes | |
| 5.1 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | |
| 5.1 | CrystallineCohomology §CR.5:log-algebra.2 | yes | yes | |
| 5.1 | SchemeAndStackFoundations §§1.18 and 1.19 | yes | yes | |
| 5.2 | ToroidalEmbeddings §§1.1 and 3.4 | yes | yes | |
| 5.2 | CrystallineCohomology §CR.5:log-algebra.3 | yes | yes | |
| 5.3 | CrystallineCohomology §§CR.5:log-algebra.1–CR.5:log-algebra.3 | yes | yes | |
| 5.4 | ConeComplexesAndSubdivisions §6.1 | yes | yes, for finitely many strata, as 5.4 now says | |
| 5.4 | ToroidalEmbeddings §§3.4 and 8.1 | yes | yes | |
| 5.5 | ConeComplexesAndSubdivisions §§1.1 and 6.1 | yes | yes | |
| 5.5 | TropicalAndBerkovichArithmetic §3.1 | yes | yes | |
| 6.1 | CrystallineCohomology §CR.5:log-algebra.1 | yes | yes | |
| 6.3 | ToroidalEmbeddings §3.2 | yes | yes | |
| 6.6 | SchemeAndStackFoundations §1.18 | yes | yes | |
| 7.2 | TropicalAndBerkovichArithmetic §4.4 | yes | yes | |
| 7.2 | ScatteringDiagrams §1.1 | yes | yes | |
| 7.4 | TropicalAndBerkovichArithmetic §4.4 | yes | yes | |
| 8.1 | TropicalAndBerkovichArithmetic §§0.22, 4.1 and 4.4 | yes | yes: `⟨trop(x), u⟩ = −log\|χ^u(x)\|` | |
| 8.2 | TropicalAndBerkovichArithmetic §4.1 | yes | yes | |
| 8.3 | NormalizedLinksAndModelFunctions §§2.4, 3.1, 5.1 and 5.4 | yes, open head | yes: `Sk(𝒳)`, the retraction | |
| 8.3 | TropicalAndBerkovichArithmetic §0.22 | yes | yes | |
| 8.4 | MinimalModelProgramDictionary §§0.4 and 3.2 | yes, open head | yes | |
| 8.4 | NormalizedLinksAndModelFunctions §§5.1 and 5.4 | yes, open head | yes | |

No list of another roadmap's sections stands after a singular or bare opener on any Needs line or in
any Dependencies paragraph: every list carries `§§`, and the range of 5.3 is read with its start.

### The dependency and section checks

    depcheck: 134 roadmaps, 644 edges, 0 problem(s)

The section check, in words (its printed lines carry pull-request numbers): the citations of
MinimalModelProgramDictionary and NormalizedLinksAndModelFunctions, which are not on main, were read
against the heads of the open pull requests that add them (at 392e33b and 2a6a106), and it reports
0 findings against main at e5a3ddf0b84b (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line).

No UPWARD or CYCLE line. Every supplier is on main or earlier in the merge order, and none is on the
list of roadmaps never to cite.

## Verified sound

- Declarations read: 5 of 5 (the whole file, 137 lines). Four Mathlib imports, each present at the
  pin. No `set_option`, no `lemma`, no sorry'd data, no placeholder, no process comment.
- Targets read: 36 numbered sections, the Conventions, the added unit (the whole README, 2137 lines).
- Locators verified this round: 24, in 5 sources (Chan–Leung–Ma (2.7)–(2.19), Theorem 2.20 and the
  paragraph before (2.16); GS I Theorems 3.22, 3.27, 5.2, Proposition 3.14, Definitions 4.23, 4.24,
  Proposition 4.25 and the opening of §4; ACGS Definitions 2.1 and 2.22, the paragraph after 2.22,
  Appendix C with Propositions C.4 and C.9; Mustaţă–Nicaise (4.2.3), Proposition 4.2.4; Mihatsch
  §1.1 and §1.3). One is placed a paragraph early (C02). The 181 locators of round 1 were not
  reopened where the text did not change.
- Checks tested: all 138 read (134 in the README, 4 in the unit); 41 recomputed (table above);
  none false, none vacuous, none a restatement of its definition.
- Sibling citations checked: 55 rows above; every section present, at main or at the open head.
  Pinned declarations: the 14 Tau Ceti names and the Mathlib names of the contracts, found at the
  pins (`TauCeti.Toric.stanleyReisnerIdeal` and `IsNonface` in
  `TauCeti/Geometry/Toric/Delzant/FacetRing/Basic.lean`, `nsmulHom`, `nsmulHom_one`, `nsmulHom_mul`
  in `TauCeti/Geometry/Toric/Algebraic/Fan/Power.lean`, `PrestableMap` and `IsStableMap` under
  `TauCeti/AlgebraicGeometry/Curves/StableMaps`).
- Ownership, by object, over every roadmap on main, the completed ones and the 136 open heads:
  stacky fans, toric stacks, fantastacks, Artin fans, punctured maps and curves, stable log maps,
  log curves, superforms, δ-forms, virtual resolutions, tropical manifolds, open gluing data, slab
  functions, weight functions of pluricanonical forms, Kontsevich–Soibelman and essential skeleta.
  No second owner: ScatteringDiagrams mentions a slab function once in an example,
  NormalizedLinksAndModelFunctions and LogCalabiYauPairs name weight functions and log curves as
  excluded, ToroidalEmbeddings and LocalUniformization only in reference titles. No roadmap cites
  this one yet. No other pull request or package adds a section to Layer 2 of
  ConeComplexesAndSubdivisions.
- The addition: the unit takes the id 2.5 after 2.4, in the form of 2.4, with no gap and no record
  line; its four facts follow from 1.4 and 2.4 of the supplier and the cited declarations. The pull
  request changes only the package folder.
- Policy: no pull-request number, process word, machine path or gap wording in the README, the
  Lean file or the unit.
- Filed text: 27 sections compared (the scope paragraph and the 26 definitions of board issue 41468, the rules as one); departures: none. The sections the repair touched (open gluing data, slab function, local model, tropical map, punctured map, virtual resolution, monoid ring, integral tropical manifold, toric stack, toric Deligne–Mumford stack) carry their filed statements; the filed "it determines a log structure on X₀ ∖ Z … log smooth over the standard log point" is carried in 4.3 with its construction in 4.4, and the filed third Check of the local model stands as `corrected:` by round 1, pass b, F01, which I checked against Chan–Leung–Ma (2.14) and (2.18)–(2.19). That the log structure depends on the polarization, as 4.3 now says, is right: `φ` and `2φ` at a node give the monoids of `xy = q` and `xy = q²`.

## Not verifiable

- Olsson, *Logarithmic geometry and algebraic stacks*: recorded as uncertified; its four locators
  (Definition 5.1, Corollary 5.8, §5, Proposition 5.17) were not read.
- The statements 4.4 cites from GS I, Theorem 3.22 and its proof (existence of the `h_m`, uniqueness
  up to a homomorphism, gluing): I read the theorem's statement and Proposition 3.14, and checked
  the uniqueness claim on components and across codimension-one strata; I did not follow the proof.
- Kim, Abramovich–Chen, Yang Li and Gross–Siebert, *Intrinsic mirror symmetry*: not reopened this
  round.
- The elaboration of `Suggested.lean`: I ran no Lean and relied on the recorded elaborated types.

## Source issues

- **Gap** in chan-leung-ma-fukaya-conjecture at §2.4, (2.11)–(2.13), printed pp. 17–18: the source takes `h_m` on the locus where `z^m` is a unit and then imposes (2.13) on `V_ρ(v)`, where `z^(m₀±m₊)` vanishes; it should use the closure of the nonvanishing locus, as Gross–Siebert do; affects nothing.

## For the human reviewers

- The venues on the `Scope:` line come from the DOIs and venue fields of `sources.toml` and the running heads of the cached texts; no publisher's page was opened.
- The locators follow the arXiv versions listed under References; the published numbering of Chan–Leung–Ma and of Mihatsch was not compared.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "199ffcb4955211867d5e870a42eaf122a2415364", "job": "RT-ToricLogarithmicAndTropicalGeometryDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
