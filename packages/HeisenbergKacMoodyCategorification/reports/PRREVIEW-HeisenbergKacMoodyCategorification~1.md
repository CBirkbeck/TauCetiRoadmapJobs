# Review of HeisenbergKacMoodyCategorification (pull request #9332 at 8574235)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the folder has no `Suggested.lean`, so the roadmap has no acceptance test and nothing could be built or elaborated. I found no false statement in the mathematics: every Check and worked example I recomputed agrees with its section, the sampled locators hold in the arXiv texts, and the three places where the README departs from the printed sources are correct (the sources are wrong there). There are four small corrections and one format note, none blocking, and two points for the human reviewers.

## R01 (P2) — The roadmap folder has no `Suggested.lean`, so its headline theorems are neither stated nor declared not statable.

A roadmap's `Suggested.lean` is its acceptance test: it states the headline theorems that are statable against the pinned Mathlib and Tau Ceti, and its module docstring names each one that is not statable and the carrier it lacks. Without the file an implementer cannot tell which of Theorem A (§2.2), Theorem B (§4.2), the converse theorem (Layer 5) and the crystal computations (§§6.1–6.4) are meant to be tested, and the targeted build of the roadmap's module has nothing to build.

The tree at this head holds `TauCetiRoadmap/HeisenbergKacMoodyCategorification/README.md` and `metadata.toml` only. I searched the pinned Mathlib and Tau Ceti for the carriers of the headlines: neither has the Heisenberg category, the Kac–Moody 2-category, or locally finite abelian and Schurian module categories with an action (the pinned Tau Ceti's `Heisenberg` files are about Heisenberg groups). So I expect none of the four headlines to be statable today.

The smallest change: add `TauCetiRoadmap/HeisenbergKacMoodyCategorification/Suggested.lean` in the usual form (module docstring, `namespace TauCetiRoadmap.HeisenbergKacMoodyCategorification`), whose docstring lists Theorem A, Theorem B, the converse and the four crystal statements as not statable at the pins and says what each lacks. A file that states nothing is correct when nothing is statable. If a statement is wanted, the one statable result is the root-by-root Hensel factorization of Layer 0 (BSW-HKM Corollary 2.4) over a finite-dimensional local algebra, on top of `Ideal.existsUnique_monic_mul_eq`; it is a lemma, not a headline, so it is optional.

## C01 — In §2.1 the locator "(4.15)" does not point at the inversion matrix.

§2.1 (line 147) says "the matrix of BSW-HKM (4.15), formed from the projected crossing and coloured cups, is an isomorphism". In arXiv:1907.11988v2, (4.15) is a display inside the proof of Theorem 4.11 (p. 32) giving the image of the sideways crossing; the matrix that is an isomorphism `E_iF_i ⊕ Id^(⊕(−h)) ⇒ F_iE_i` is the unnumbered display in the statement of Lemma 4.9 (p. 27). Cite "the matrix of BSW-HKM Lemma 4.9" (and Lemma 4.10 for `h ≥ 0`). I did not have the Selecta numbering; if it differs, say which version the numbers are from.

## C02 — In §6.3 "by §2.1 for `Rep(G_r)`" names this roadmap's inversion maps, where simple heads are meant.

§6.3 (line 556) says "`E_iL_r(λ̄)` has a simple head by §2.1 for `Rep(G_r)`". A bare §2.1 is this roadmap's section on the inversion maps, which says nothing about heads. The fact used is the simple-head theorem of AbelianKacMoodyCategorifications §2.1 (which the `*Needs:*` line does list), applied to the Kac–Moody action that Theorem A (§2.2 here) gives on `Rep(G_r)`. Write "by AbelianKacMoodyCategorifications §2.1, applied to the action §2.2 gives on `Rep(G_r)`".

## C03 — §4.1 uses the weight decomposition of `mod-H_Z(m|n)` over any `k`, while §4.2 says the proof avoids Theorem A there.

§4.1 is stated for an arbitrary field with `Z/J = k` and says the vacuum "lies in **weight** `ν−μ`" and that "its spectrum under those words is `I`"; its `*Needs:*` line lists §§2.2–2.3. Weights and spectrum are defined (Conventions, §1.2) only for a categorification whose simples have endomorphism algebra `k`. §4.2 then says the descent from `k̄` "avoids applying Theorem A to the module category of `H_Z(m|n)` before its simple objects are known to split". A reader cannot tell whether §4.1 is to be proved over `k` or over `k̄`. One sentence in §4.1 would settle it: either that §4.1 is proved for `k` algebraically closed and used through §4.2's descent, or that the eigenfunctor statements (`End(E_iP) ≅ Z[v]/(μ_i)` and its companions, which need only the Chinese remainder idempotents) hold over `k`, and the weight and spectrum statements are read after §4.2.

## C04 — The pull request's description omits two source corrections the README makes, and that the new roadmap has no Lean file.

Under "Errors in the sources that the roadmaps correct" the description lists, for this roadmap, only BSW-up Lemmas 6.1 and 6.4. The README also asserts (i) in §3.2 that uniqueness fails in the class of BSW-up Lemma 7.5 as printed, with a counterexample, and (ii) in the Conventions and Layer 5 that BSW-HKM Theorem 5.22 needs square roots that need not exist, with a characteristic-two counterexample. Both are correct (see Source issues) and belong in that list. The description also says `CyclotomicHeckeAlgebras/Suggested.lean` is "the only changed Lean file" without saying that the five new roadmaps come without a `Suggested.lean`; R01 changes that.

## N01 — Three `*Needs:*` lines omit a section their text uses directly.

§6.4's text cites "CyclotomicHeckeAlgebras §§1.8–1.10" but its `*Needs:*` line lists §§1.9–1.10 only; §6.3 applies Theorem A to `Rep(G_r)` but lists §6.2 and not §2.2; Layer 5's last sentence and Check use §1.2, which is not listed. Each is reached through a listed section, so no edge is wrong; listing them makes the lines match the text.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | HeisenbergCategories §§1.1–1.2, Layer 2 | yes | yes | §1.1 read (presentations at `A=k`); §1.2 and Layer 2 by heading and opening |
| 1.1 | AbelianKacMoodyCategorifications §§0.1–0.2 | yes | yes | finiteness regimes, sweet functors, invertibility lemma |
| 1.2 | HeisenbergCategories §1.2, Layer 2 | yes | yes | derived relations, bubble slides |
| 1.2 | AbelianKacMoodyCategorifications §0.2 | yes | yes | blocks separated by central characters |
| 2.1 | HeisenbergCategories §1.2, Layer 2 | yes | yes | symmetry `Ω` is in §1.2 "Derived relations and symmetry" |
| 2.1 | AbelianKacMoodyCategorifications §0.2 | yes | yes | reduction to simples |
| 2.2 | CyclotomicHeckeAlgebras §§1.1, 1.8 | yes | yes | completed affine isomorphism, no closure condition on `J`, `q ≠ 1` |
| 2.2 | TwoKacMoodyAlgebras §§1.2–1.4, §3.1 | yes | yes | headings and openings read |
| 2.2 | AbelianKacMoodyCategorifications §§1.1–1.2, §2.1 | yes | yes | (KM1)–(KM3), type A `Q_ij` equal to BSW-up Theorem 4.2's |
| 3.1 | AbelianKacMoodyCategorifications §1.2 | yes | yes | bubble identities in the BSW-up §2 normalization |
| 3.2 | AbelianKacMoodyCategorifications §§0.1–0.2, §1.2 | yes | yes | nilpotent non-leading coefficients |
| 4.1 | HeisenbergCategories §§4.1–4.2 | yes | yes | `H_Z(m|n)`, `End(∅)=Z`, `H^m_d(Z) ≅ End(E^d)`, `t² = m(0)/n(0)` |
| 4.2 | AbelianKacMoodyCategorifications §3.2 | yes | yes | `H_Z(μ|ν)` with `Z/J = k`, universal property, upper bound |
| 4.2 | HeisenbergCategories §4.2 | yes | yes | exact rank `ℓ^d d! dim Z` |
| 4.3 | CyclotomicHeckeAlgebras §§0.5, 1.3–1.4, 1.8–1.9 | yes | yes | tower, compatibility at one normalization |
| 4.3 | KLRAlgebras §1.3 | yes | yes | rescaling `ψ ↦ κψ` with `κ_ij κ_ji` reversing the sign |
| 5 | AbelianKacMoodyCategorifications §§0.1–0.2, §1.2, §3.2 | yes | yes | bubble–dot relation gives monic `ν_i` |
| 5 | TwoKacMoodyAlgebras §4.1 | yes | yes | lowest-weight cyclotomic 2-representation (used in the Check) |
| 6.1 | AbelianKacMoodyCategorifications §§2.1–2.2, §3.1 | yes | yes | |
| 6.1 | SymmetricGroupBlocks §§1.2–1.3, §1.5, §§2.1–2.2, §2.4 | yes | yes | `D_λ ≅ D^{λ′} ⊗ sgn` found; others by heading |
| 6.1 | ModularSchurWeyl Layers 1–2 | yes | yes | `L(λ) ↦ D_λ` or `0` |
| 6.1 | FockSpacesAndUglovCanonicalBases §§1.2–1.3 | yes | yes | vacuum component, integer-content crystal |
| 6.2 | AbelianKacMoodyCategorifications §§2.1–2.2, §2.4 | yes | yes | §2.4 is stated for lower finite highest weight categories, which is what §6.2 supplies |
| 6.2 | KacMoodyPartII §0.3 | yes | yes | Kashiwara's rule; agrees with the signature rule on `++` and `−+` |
| 6.2 | ReductiveGroups §9C, §10A, §10B, §10D | yes | yes | by heading and opening |
| 6.2 | ModularSchurWeyl Layer 0 | yes | yes | |
| 6.2 | StratifiedAlgebras §S8.2 | yes | yes | nested on main under `RepresentationTheory/`; split quasi-hereditary over every field |
| 6.3 | AbelianKacMoodyCategorifications §2.1 | yes | yes | see C02 |
| 6.3 | ReductiveGroups §9C, §10B, §10E | yes | yes | §10E read: restricted weights, twists, Steinberg |
| 6.4 | HeisenbergCategories §3.2, §4.2 | yes | yes | tower action of charge `−a`; Karoubi comparison at `g=1` |
| 6.4 | AbelianKacMoodyCategorifications §§2.1–2.2, §3.1 | yes | yes | perfect bases, Berenstein–Kazhdan comparison |
| 6.4 | TwoKacMoodyAlgebras §4.1 | yes | yes | |
| 6.4 | CyclotomicHeckeAlgebras §§0.4–0.6, 1.7, 1.9–1.10 | yes | yes | §1.9 has induction as `F_j`, as §6.4 says |

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Layer 0 lemma and Check | `Z=k[ε]/(ε²)`, `f=u²−ε` | `(a+bε)² = a²+2abε ≠ ε`; `f_0=u²−ε` | agrees with BSW-HKM Lemma 2.2, Cor. 2.3–2.4 | none |
| Layer 0 square-root lift | two lifts `a,b` of one residue root, `2 ∈ kˣ` | `a+b ≡ 2a₀` unit, `(a+b)(a−b)=0` | unique | none |
| 1.1 eigenfunctors | locators | Lemmas 4.1–4.2 and (4.7)–(4.8) present in §4.1 | holds | none |
| 1.2 bubbles and Check | symmetric-group vacuum | `m=u`, `n=1`, `O=u⁻¹` of degree `κ=−1`; `φ−ε=−1` | `wt=−Λ_0`; `f(0)=t²g(0)` as Lemma 4.3 | none |
| 1.2 weight shift | two-cycle `i⁺=i⁻` | `(u−i)²/(u−i⁺)²` gives `2Λ_i−2Λ_(i⁺)` | equals `α_i` | none |
| 2.1 inversion maps | `h≤0`, `h≥0` | directions match Lemmas 4.9, 4.10 | holds | C01 |
| 2.2 Theorem A | dot formulas; `Q_ij` | `x−i`, `x/i−1`; `Q` of BSW-up Thm 4.2 equals supplier's | holds | none |
| 2.3 generator test | BSW-up Lemma 5.1 | both `m_P`, `n_P` in source | holds | none |
| 3.1 second adjunction | locators | Thm 7.1, (7.9)–(7.10), Cor. 7.2–7.3, (7.29)–(7.30), Thm 8.3, (8.27)–(8.28) present | holds | none |
| 3.2 factorization and Check | `k[ε]/(ε²)`, ratio `1` | `(1+ε/u)(1−ε/u)=1`; `1−ε/(v+1)=1−εv⁻¹+εv⁻²−…` | in Lemma 7.5's class, not in `1+v⁻¹J[v⁻¹]`; smaller class unique by Hensel | none |
| 4.1 data and Checks | char 2, `m=u−(1+ε)`, `n=1`; `k=ℝ`, `Z=ℂ`, `m=n=1` | `m(0)/n(0)=1+ε`, squares lie in `k`; `E=F=0`, simple `ℂ` | both Checks true | C03 |
| 4.2 Theorem B | rank; descent | `(deg m)^d d! dim Z` is Cor. 5.14; `Z⊗k̄` local, residue `k̄` | holds | none |
| 4.3 corner and Check | `m=u`, `n=1`, `d=2` | `μ=Λ_0`, `κ=−1`, both sides dimension `1²·2!=2` | holds | none |
| Layer 5 central unit | simple root `α_j`; two-cycle | `(−j)⁻²(−q²j)(−q⁻²j)=1`; `(−j)⁻²j²=1` | character trivial on `Q` | none |
| Layer 5 slide at `u=0` | `(u−X)²/((u−q²X)(u−q⁻²X))` | `X²/X²=1` | `cE_i=E_ic` consistent | none |
| Layer 5 Check | char 2, `q²` of order 3, dots translated by `ε` | `z=q+q²=1≠0`; `κ=−1`; `g=O_P f=1`; `t_P²=−(1+ε)=1+ε` | no `t` in `Z`; contradicts printed Thm 5.22 | none |
| 6.1 and Check | char 2, `d=2`; restricted-shape step | only `(2)` is 2-regular; `α_0+α_1=0` in `X`; shifted gap `p` forces `+` at `j+1` | holds | none |
| 6.2 coproduct identity | `n=2` centrality; general cross terms | `[e_12,z₂]=0`; cross terms `H⊗H−Ω` | `Ω=λ_j`, raw `Ω=1−n−λ_j`, down dot `λ_j−1` | none |
| 6.2 Checks | `GL_1`, char 5 and char 3 | `E_0k_0=k_1`; raw `Ω=−1`, dot `0`; char 3: dot `−1`, printed rule gives `0` | README right, source wrong | none |
| 6.2 crystal rule | `GL_2`: `−+`, `++`; char 2 `V⊗det` | `−+` gives `ẽ=0`; `++` raises row 2; head of `V⊗V⊗det` is `det²` | agrees with Kashiwara rule and Losev's data | none |
| 6.3 Frobenius kernels | `GL_3`, `p=2`, `r=1`; restricted range | `(2,1,0)≡(0,1,2)` mod 2, both weights of `L(ρ)`; `1≤λ_j−λ_(j+1)≤p^r` | holds; BSW-up Thm 6.5 | C02 |
| 6.4 and Checks | `m=u(u−1)`, `m=u²` | `k[x]/(x(x−1))=k×k`; `k[x]/(x²)` local | holds; Brundan Thm 1.7, BSW-qH Thm 9.5, Rem. 9.6 present | N01 |

- Source locators checked against the text: 47 (BSW-HKM 24, BSW-up 17, Losev 3, BSW-qH 2, Brundan's Heisenberg paper 1), all in the arXiv versions.
- Library declarations opened at the pin: `Ideal.existsUnique_monic_mul_eq` (`TauCeti/RingTheory/Henselian/Factorization.lean`), `TauCeti.HenselianLocalRing.exists_pow_eq_of_residue_pow_eq` (`TauCeti/RingTheory/Henselian/Basic.lean`); both exist with the hypotheses the README uses.
- Cross-roadmap citations resolved: 33 rows above, over 11 roadmaps (7 at this pull request's head, 4 on main).
- Dependency check, run by me: `depcheck: 168 roadmaps, 944 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the pull request's own folders.
- Elaboration: none possible, there is no Lean file (R01). `metadata.toml`: `topic = "math.RT"`, `core = true`, correct.
- Downstream use: Theorem A, 6 clauses: Heisenberg categorification → HeisenbergCategories §§1.1–1.2, Layer 2 and AbelianKacMoodyCategorifications §§0.1–0.2; splitting hypotheses → Conventions; eigenfunctors → §1.1; weight categories → §1.2; 2-representation → TwoKacMoodyAlgebras §§1.2–1.4, 3.1; formulas → §2.2 with BSW-HKM Thm 4.11.
- Downstream use: Theorem B, 5 clauses: `Z`, `m`, `n`, `t` → §4.1; `H_Z(m|n)` → HeisenbergCategories §4.1; `μ_i, ν_i` → Layer 0; `H_Z(μ|ν)` → AbelianKacMoodyCategorifications §3.2; `θ` on generators → §2.2. Crystal of `Rep(GL_n)`, 4 clauses: action → §6.2; crystal → AbelianKacMoodyCategorifications §§2.1–2.2; tensor rule → KacMoodyPartII §0.3; identification → AbelianKacMoodyCategorifications §2.4. In Lean: nothing, see R01.
- Filed text: none found.

Overlap check: read TensorProductAlgebrasAndKnotHomology, TwoKacMoodyAlgebras, CyclotomicHeckeAlgebras, GeometricKLRAlgebras, SymmetricGroupBlocks; nothing shared (SymmetricGroupBlocks leaves categorical branching to a planned roadmap; TensorProductAlgebrasAndKnotHomology owns Losev–Webster tensor product categorifications, not Losev's highest weight `sl₂` rule, which AbelianKacMoodyCategorifications §2.4 owns).

Source independence: 12 passages compared with 3 sources (BSW-HKM, BSW-up, Losev), none shared beyond forced statements; largest share BSW-HKM, 28 of 66 named locators; contents compared with BSW-HKM: §§1.1–2.2 follow its §§4.1–4.4 in order, forced by the `*Needs:*` chain 1.1 → 1.2 → 2.1 → 2.2; the other layers are arranged independently.

Research link: Theorems A and B and the converse are the main results of Brundan–Savage–Webster (2020); Layer 3 and §§6.1–6.3 are from their 2026 update; §6.2 uses Losev (2013). They feed modular branching and block equivalences for symmetric groups (Chuang–Rouquier 2008). Rests on the README's references and the sources read.

Scope: mainstream mathematics — representation theory; headlines in Brundan–Savage–Webster, Selecta Math. 26 (2020) 74 (arXiv journal reference) and J. Pure Appl. Algebra 230 (2026) 108315 (Crossref); Losev, Math. Z. 274 (2013) (Crossref). The pull request's author is a coauthor of the first two; both are refereed.

## Not verifiable

- The Lean form, the `#check` comparison of signatures with the README and the one-tactic probe: there is no `Suggested.lean`.
- The Selecta and J. Pure Appl. Algebra numbering of the two main sources: I read the arXiv versions (1907.11988v2, 2508.14378v1) only.
- Jantzen II.3.15 and II.3.17, Berenstein–Kazhdan Theorem 5.37 and Brundan's Lemma 5.1 on centers: not opened; checked only as BSW-up cites them (its Theorem 6.5 and §5 give the same numbers).
- That the upward-crossing formulas of BSW-HKM Theorem 4.11 and BSW-up (4.22) are the same normalization: read both, did not compute the comparison.

## Source issues

- **Error** in BSW-up (arXiv:2508.14378v1) at Lemma 6.1, p. 21, and Lemma 6.4, p. 23: the source says the removal for `F_i` occurs when `λ_j − 1 ≡ −n − i`, the raw Casimir eigenvalue; it should be `λ_j − 1 ≡ i`, as adjointness to `E_i` and its own (6.4) require; affects a stated result.
- **Error** in BSW-up (arXiv:2508.14378v1) at Lemma 7.5, p. 33: the source says the factors are unique among rational functions with expansion in `u^h + u^(h−1)J⟦u⁻¹⟧`; it should restrict to ratios of monic polynomials reducing to powers of `u`, since `(1+ε/u)(1−ε/u)=1` over `k[ε]/(ε²)`; affects a stated result.
- **Error** in BSW-HKM (arXiv:1907.11988v2) at Theorem 5.22, pp. 46–49: the source says `t` acts as a square root of `m(0)/n(0)` in `Z`; it should assume such a central square root, which fails for `1+ε` in `k[ε]/(ε²)` in characteristic two; affects a stated result.

## For the human reviewers

- §§1.1, 1.2, 2.1, 2.2 cover the same ground, in the same order, as BSW-HKM §§4.1–4.4. The `*Needs:*` chain forces the order and the author is a coauthor of that paper; I raised no finding.
- The README states three results in a form that contradicts the printed sources (see Source issues). My computations agree with the README each time; a specialist's confirmation of the Layer 5 square-root hypothesis would be worth having.
