# Review of CyclotomicHeckeAlgebras (pull request #9332 at 8574235)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 385 changed lines since `f248789`. Accepted: the new sections (§0.5 the tower, §0.6 the eigenvalue lemma, §§1.8–1.10 the completed affine isomorphism, its compatibility with the tower and the quotients without the spectral hypothesis), the changed passages of §§0.4, 1.2, 1.3, 1.4 and 3.4, and the two new Lean declarations were recomputed and read against their sources and suppliers, and no statement was found false or unsupported. There are three small corrections (a supplier missing from the contracts, one equation number, one sentence of the description) and one format note, none blocking. One fact is noted for the human reviewers.

## C01 — The new supplier FockSpacesAndUglovCanonicalBases is cited on the *Needs:* line of §3.4 but appears nowhere else in the README

A reader of `## Exact supplier contracts` finds no entry for it, and §3.4's text still describes the bar involution for `e > 0` only as "constructed from Uglov's twisted Fock space and Yvonne's stability theorem (GDN §§3.11–3.12, Proposition 3.24)", so nothing says what is taken from each cited section. The other side does say it: the scope paragraph of FockSpacesAndUglovCanonicalBases reads "This roadmap supplies Uglov's wedge bar (§4.3) and the twist (§1.5) for that construction in CyclotomicHeckeAlgebras §3.4."

A subsection `### From TauCetiRoadmap.FockSpacesAndUglovCanonicalBases` with that one sentence (§4.3 the stabilized bar involution and its unitriangularity, §1.5 the comparison `θ` with `F(Λ)` for charges with `s_b − s_(b+1) > 2D`, for §3.4) would close it. It would also be the place to say that the two roadmaps cite each other only through distinct sections (§§3.2–3.3 here are used by its §1.5, which §3.4 here uses), since a reader who sees both `### From` headings will ask.

## C02 — Brundan's display cited in §0.5 as "(24)" is numbered (1.24) in the arXiv version the README says it follows

§0.5 (line 314) and the References entry (line 1208) cite "Brundan, *Heisenberg category*, (24)" for the bimodule isomorphism. In arXiv:1709.06589v3 the display `H^f_n ⊗ H^f_n ⊕ ⊕_r H^f_n → H^f_(n+1)` carries the number (1.24) (Bru17 line 312), with the reference to Kleshchev's Lemma 7.6.1 directly after it, as the README says. Conventions state that numbers are those of the arXiv versions, so the locator should read (1.24). I could not read the journal's full text to see whether it numbers the display otherwise.

## C03 — The description names only HeisenbergKacMoodyCategorification as the user of the new sections

"New sections, which HeisenbergKacMoodyCategorification §§2.2, 4.3 and 6.4 use" is true of those three sections, but at this head HeisenbergCategories §0.2 also lists "CyclotomicHeckeAlgebras §§0.1–0.3, 0.5–0.6" on its *Needs:* line. The sentence would be right as "which HeisenbergKacMoodyCategorification §§2.2, 4.3 and 6.4 and HeisenbergCategories §0.2 use".

## N01 — Three new *Needs:* lines mix a section and a layer, or two sections, after one roadmap name

`KLRAlgebras §1.3, Layer 2` (§1.8), `KLRAlgebras Layer 3, §6.2` (§1.9) and `FockSpacesAndUglovCanonicalBases §1.5, §4.3` (§3.4). The repository's parser reads all three correctly at this head (the edges it derives are KLRAlgebras §1.3 and Layer 2; KLRAlgebras Layer 3 and §6.2; FockSpacesAndUglovCanonicalBases §§1.5 and 4.3, not this roadmap's own Layer 2, §1.5 or §4.3), so nothing is lost; the house form is `KLRAlgebras §1.3 and KLRAlgebras Layer 2`, `KLRAlgebras Layer 3 and KLRAlgebras §6.2`, `FockSpacesAndUglovCanonicalBases §§1.5 and 4.3`.

## Previous findings

The previous review was of this folder in another pull request; its repairs are in the text on `main` and stand at this head.

- R01 — repaired: §2.3 grades the Specht module by "the vectors `v^𝔱 = ψ_(w_𝔱) z_λ` … (BKW (4.2) and Corollary 4.6".
- R02 — repaired: the *Needs:* line of §3.4 still reads "KacMoodyPartII §§1.4, 5.3 and 5.5; GeometricKLRAlgebras §3.6; QuantumEnvelopingAlgebras §1.2", now preceded by the Fock citation.
- C01 — repaired: §0.4 orders Tau Ceti's cell datum "by the order dual of the lexicographic order of partitions …, which refines dominance".
- C02 — repaired: §3.4 cites "GDN §3.9, after Hypothesis 3.7 … and Brundan–Kleshchev, *The degenerate analogue of Ariki's categorification theorem* §2.3".

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.4 | TemperleyLieb §5.1 | yes, on main | yes | cellular algebras; line unchanged |
| 1.3 | KLRAlgebras §6.2 | yes, on main | yes | finite-dimensionality over a field; `EᵢFⱼ ≅ FⱼEᵢ`, `EᵢFᵢ ≅ FᵢEᵢ ⊕ Id^(⊕[n]ᵢ)` over a field (Kang–Kashiwara 5.1, 5.2) |
| 1.8 | KLRAlgebras §1.3 | yes, on main | yes | rescaling `y ↦ μy`, `ψ ↦ κψ` or `μ⁻¹ψ`; `μ = −1` gives the stated signs |
| 1.8 | KLRAlgebras Layer 2 | yes, on main (no numbered sections) | yes | polynomial representation `−∂_r`, `P(y_(r+1), y_r)s_r`; basis; centre `Pol(ν)^(Sₙ)` |
| 1.9 | KLRAlgebras Layer 3 | yes, on main (no numbered sections) | yes | concatenation `R(ν) ⊗ R(ν′) → R(ν + ν′)` |
| 1.9 | KLRAlgebras §6.2 | yes, on main | yes | `Fᵢ`, `Eᵢ` on `R^Λ` |
| 1.10 | KLRAlgebras §6.2 | yes, on main | yes | `R^Λ(ν)` finite-dimensional over a field |
| 3.4 | FockSpacesAndUglovCanonicalBases §1.5 | yes, at this head (added by this pull request) | yes | comparison `θ` with `F(Λ)`, for `s_b − s_(b+1) > 2D` |
| 3.4 | FockSpacesAndUglovCanonicalBases §4.3 | yes, at this head | yes | stabilized bar, unitriangular for dominance |
| 3.4 | KacMoodyPartII §§1.4, 5.3 and 5.5 | yes, on main | yes | unchanged citations |
| 3.4 | GeometricKLRAlgebras §3.6 | yes, on main | yes | unchanged citation |
| 3.4 | QuantumEnvelopingAlgebras §1.2 | yes, on main | yes | unchanged citation |

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 0.5 freeness of `H^f_(n+1)` over `H^f_n` | ranks, `ℓ = 0`, `ℓ = 1, n = 1` | `ℓ(n+1) · ℓⁿn! = ℓ^(n+1)(n+1)!`; `ℓ = 0`: `0 = 0`, `ι_0 : k → 0` not injective, as stated; basis `T₁, 1` | holds | none |
| 0.5 commutation `X_(n+1)^a T_n = T_n X_n^a + (q−1)X_(n+1)(…)/(…)` | Bernstein with `g = X_n^a`; `a = 1`; degenerate `a = 1` | `a = 1`: `X_(n+1)T_n = T_nX_n + (q−1)X_(n+1)`; degenerate: `x_(n+1)s_n = s_nx_n + 1`; both the defining relations | holds | none |
| 0.5 Mackey map | ranks; `ℓ = 2, n = 1`; `ℓ = 1`, `f = X − c` | `ℓn·ℓⁿn! + ℓ·ℓⁿn! = ℓ^(n+1)(n+1)!`; `4 + 4 = 8`; `X₂ = q⁻¹cT₁² = c + c(1 − q⁻¹)T₁` | holds; BSW18 lines 1181–1190 | none |
| 0.6 `Θ_r`, `Θ_r X_(r+1) = X_r Θ_r`, `Θ_r²` | relations `TX = YT − (q−1)Y`, `TY = XT + (q−1)Y` | `ΘY = (X − Y)T + (q−1)Y = XΘ`; `Θ² = 1 + q² − qu − qu⁻¹ = (1 − qu)(1 − qu⁻¹)`, `u = YX⁻¹` | holds; equals BK08 (4.10) `T(1 − XY⁻¹) + 1 − q` | none |
| 0.6 `θ_r` degenerate | `sy = xs + 1`, `sx = ys − 1` | `θy = xs(x − y) + x = xθ`; `θ² = 1 − (x − y)²` | holds; BK08 (3.10)–(3.12) | none |
| 0.6 eigenvalue bound `\|m\| < n` | `ℓ = 1`, `f = X − 1`, `n = 2, 3`, trivial module | `X₂ = q`, `X₃ = q²`; `n = 2`: `q^(±1)`; induction gives `\|m\| < r` | holds, sharp | none |
| 1.2 no idempotent for `e = 2` | `q = −1`; characteristic `2` | `1 + q = 0`; `2 = 0` | true | none |
| 1.3 dimension count | Cartan columns of `A_∞`, `A_(e−1)^(1)`, `e = 2`; `Λ = 2Λ₀`, `n = 2` | `2 − 1 − 1 = 0`, `2 − 2 = 0`; `EⁿFⁿv = ℓⁿn!v`; `4 + 2 + 2 = 8`, `4 + 4 = 8` | holds | none |
| 1.3 "replaces Theorems 3.3, 4.3, Lemmas 3.4, 3.5" | BK08 §§3.4–3.5, 4.4–4.5 | 3.2/4.2: relations hold in `H`; 3.3/4.3: converse; 3.4–3.5: `σ` factors, mutually inverse | as described | none |
| 1.8 action of `Φ_r`, `φ_r` on the sign-induced module | `i_r ≠ i_(r+1)`; `i_r = i_(r+1)`; degenerate | `(X_r − qX_(r+1))/(X_(r+1) − X_r)·g^s`; same times `(g^s − g)`; degenerate `N = (x_r − x_(r+1) − 1)/(x_(r+1) − x_r)` | holds; Web13 (3.11) | none |
| 1.8 `A_r^𝐢` a unit | `i = j`; `j = qi` (also `e = 2`); `i = qj`; neither | constant terms: `(q − 1)`-type nonzero; `q/(1 − q)`; `j(1 − q²)/(i − j)`; `(j − qi)/(i − j)`; degenerate `i = j`: `1 + y_(r+1) − y_r` | units | none |
| 1.8 Check `n = 2`, `𝐢 = (1, q)` | `b = 1 + y` | `X₂ − qX₁ = q(y₂ − y₁)`; `Q_(1,q)(y₁, y₂) = −(y₁ − y₂) = y₂ − y₁`; BK08 (4.19) agrees | holds | none |
| 1.8 normalization automorphism `y ↦ −y` | `ψ²`, dot–crossing, braid relation; 0, 1, 2 arrows | `Q(−u, −v) = (−1)^(d_ij + d_ji)Q`; sign product `ε(i,j)ε(j,i) = −1, +1, +1`; braid defect sign matches | automorphism; KLRAlgebras §1.3 with `μ = −1` | none |
| 1.9 Check | `ℓ = 1`, `f = X − 1`, `n = 0, 1` | `e(1) ↦ e(1,q) + e(1,q⁻¹)` since `e(1,1) = 0`; `dim H^f_1 = Σ_j Λ_j = ℓ` | holds | none |
| 1.10 `f(X₁)e(𝐢)` a unit times `y₁^(Λ_(i₁))e(𝐢)`; Check `J = {1}` | `X₁ − i₁ = i₁(b(y₁) − 1)`; `n = 2` | other factors have nonzero constant term; `1_J = e(1,1) = 0`, `R^Λ_2 = 0` | holds | none |
| Lean `exists_tower` (both) | `n = 0`; index conventions | `H_0 = k → k[X]/(f)`, basis `X₀^r`, needs `0 < natDegree`; filter `p.1 ≤ i` gives `T_j ⋯ T_n` in order | agrees with §0.5 | none |
| 3.4 new supplier edge | section graph | §§3.2–3.3 → Fock §1.5 → §3.4; Fock §4.3 does not cite this roadmap | no cycle | C01 |

- Source locators checked against the text: 14 (BK08 (3.10)–(3.12), (3.27), (3.42), (4.10)–(4.12), (4.19), (4.38), (4.43), Theorems 3.2–3.3, 4.2–4.3, Lemmas 3.4–3.5; Web13 §3.3, Lemma 3.9, Theorem 3.10; BSW18 (6.5)–(6.6); Bru17 (1.24); KK11 Theorems 5.1–5.2; Rou08 Theorems 3.16, 3.19, Corollaries 3.17, 3.20).
- Library declarations opened at the pin: `OrzechProperty.bijective_of_surjective_endomorphism` (`Mathlib/RingTheory/OrzechProperty.lean`), `CommRing.orzechProperty` (`Mathlib/RingTheory/FiniteType.lean`), `AdicCompletion` (`Mathlib/RingTheory/AdicCompletion/Basic.lean`), `Module.Flat`, `AlgebraicClosure`, `TauCeti.BalancedTensorProduct` (`TauCeti/LinearAlgebra/TensorProduct/Balanced/`).
- Cross-roadmap citations resolved: 12 (the table above), plus AffineHeckePolynomialRepresentations §1.3, cited in the prose of §1.8 (it defines the representation with `T_i·1 = t`).
- Dependency check: `depcheck: 168 roadmaps, 947 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: 15 `sorry` warnings and nothing else. The two added theorems carry `hf`, `hf₀`, `hpos` in their own signatures; neither closes by one tactic (each needs the basis theorem of §0.3), decided by reading.
- Record: no layer or item removed; the heading of §0.4 loses three words, its id and subject stay, and no roadmap links to the old anchor; the eigenvalue lemma keeps its statement and both Lean names in §0.6. Fingerprint kinds read at both ends: 0.4 (states less, nothing it rests on is lost), 1.2, 1.3, 1.4, 3.4 (statements unchanged, proof remarks and *Needs:* only): `editorial` is right for all five.
- External claim checked: the repository named under "Existing formalizations" exists, and its README lists `BrundanKleshchev.brundanKleshchev_symmetricGroup` and `BrundanKleshchev.brundanKleshchev_hecke` for level one and every `e ≥ 2`, as the README says.
- Downstream use: HeisenbergKacMoodyCategorification §§2.2, 4.3, 6.4 and HeisenbergCategories §0.2 cite §§0.5, 0.6, 1.8–1.10; each cited id exists at this head with the statement their supplier paragraphs describe.
- Filed text: none found.

Overlap check: read KLRAlgebras, GeometricKLRAlgebras, TwoKacMoodyAlgebras, SymmetricGroupBlocks (main) and FockSpacesAndUglovCanonicalBases, HeisenbergKacMoodyCategorification, HeisenbergCategories (this pull request); the tensor-product Fock space `F(Λ)` stays here and Uglov's charged Fock spaces are owned by FockSpacesAndUglovCanonicalBases, which says so; nothing else shared. Another open pull request touches this folder and merges cleanly with this one.

Source independence: changed passages only; 8 passages compared with 5 sources (BK08, Web13, BSW18, Bru17, KK11), none shared beyond formulas; largest share GDN, as in the earlier reviews; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: §§0.5, 1.8–1.10 are the cyclotomic tower and the completed isomorphism (Rouquier 2008; Webster 2020) that Brundan–Savage–Webster (2020) use to make Heisenberg categories act on cyclotomic Hecke modules; README §§0.5, 1.8 and the sources read.

Scope: mainstream mathematics — added statements are in Webster, Algebraic Combinatorics 3 (2020) and Brundan, Algebraic Combinatorics 1 (2018), venues verified on the publisher's pages; Brundan–Savage–Webster, Algebra Number Theory 14 (2020) and Kang–Kashiwara, Invent. Math. 190 (2012), as the README gives them; Rouquier's preprint alongside.

## Not verifiable

- Kleshchev, *Linear and projective representations of symmetric groups*, Lemma 7.6.1 (§0.5, through Brundan): the book was not opened; Bru17 line 317 confirms that Brundan refers to it for the isomorphism.
- The printed numbering of Brundan's display in Algebraic Combinatorics 1 (C02): only the arXiv version was read.
- Lusztig's book §§24.1 and 27.3 (§3.4): carried from the earlier reviews; the passage is unchanged.

## Source issues

- **Error** in Rou08 at Corollaries 3.17 and 3.20, printed pp. 30–31: the source says the cyclotomic quotients are isomorphic for every finite `I`; it should be the summand of the Hecke quotient supported on `Iⁿ`, or assume all eigenvalues lie in `I`; affects a stated result.

## For the human reviewers

- The README's new paragraph "Existing formalizations" points to a Lean repository owned by the pull request's author (Apache-2.0, one commit); no target, status or `Suggested.lean` declaration rests on it.
