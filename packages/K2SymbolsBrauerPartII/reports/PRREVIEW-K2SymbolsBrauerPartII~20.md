# Review of K2SymbolsBrauerPartII (pull request #7211 at 30b2650)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 18 changed lines since `f50dae0`. Checked: the nine changed passages (overview, the Needs lines of §§5.0b, 5.0c, 5.1 and 5.2, two paragraphs of §5.2, the scope paragraph and the KTheoryFiniteLocalFields contract), the untouched sections that cite KTheoryFiniteLocalFields §3.0a (which this pull request rewrites), the new supplier sections, Tate's Theorems 3.5 and 5.1, the record against the merge base, and the elaboration. The changed statements are true and the Tate locators hold. Two findings block, and both are about ownership rather than mathematics: (R01) the new citations make K2SymbolsBrauerPartII and SeveriBrauerVarietiesAndMerkurjevSuslin supply each other, a cycle at roadmap level although none exists between sections; (R02) the pull request gives the theorem of §2.4 a second owner in SeveriBrauerVarietiesAndMerkurjevSuslin §1.5. There are also four small corrections, one of them on untouched text, and one format note. Nothing is left for a human to decide.

## R01 (P2) — The change makes K2SymbolsBrauerPartII and SeveriBrauerVarietiesAndMerkurjevSuslin supply each other, so no merge order can place both

Supply between roadmaps must run one way. After this change K2SymbolsBrauerPartII consumes SeveriBrauerVarietiesAndMerkurjevSuslin, and that roadmap consumes K2SymbolsBrauerPartII, so neither can come before the other. The automatic dependency check passes only because it does not yet see the new roadmap, which is neither on main nor in the merge order.

**The citations in each direction.**
- **This roadmap cites the new one.** The changed Needs lines of §5.0b (line 615), §5.0c (line 629), §5.1 (line 711) and §5.2 (line 728) cite SeveriBrauerVarietiesAndMerkurjevSuslin §§1.6 and 3.2, and so does the contract at line 914.
- **The new roadmap cites this one.** In this same pull request, SeveriBrauerVarietiesAndMerkurjevSuslin cites this roadmap in five places:
  - §§2.1–2.2 in its §0.6 (its README line 350);
  - §§1.2–1.3 in its §1.1 (line 472);
  - §§1.2, 1.3 and 2.1–2.3 in its §1.5 (line 751);
  - §§2.1–2.2 in its §3.3 (line 1275);
  - its `### From K2SymbolsBrauerPartII` contract (line 1490).

  Its §3.2 needs its §§1.5 and 1.6.
- **No loop between sections.** Sections 1.2, 1.3 and 2.1–2.3 here need only EtaleCohomologyFoundations §F.0.3, K2SymbolsBrauer §10.32a, QuadraticFormInvariants §7B and Mathlib, never Layer 5. The merge order, however, is by roadmap.
- **The same edge closes two more loops** through suppliers that this pull request re-points to the new roadmap:
  - Section 1.1 here needs KTheoryFiniteLocalFields §3.0a, which now needs SeveriBrauerVarietiesAndMerkurjevSuslin §1.2.
  - Sections 5.0e and 5.3 here need ArithmeticKTheory §5.2. That section now uses KTheoryFiniteLocalFields §3.0b, which rests on SeveriBrauerVarietiesAndMerkurjevSuslin §3.2.

**Smallest repair.** Remove the new roadmap's edge to this one; that breaks all three loops at once. Everything it takes from here is already in the pinned Tau Ceti:
- `TauCeti.SymbolAlgebra`, with `TauCeti.SymbolAlgebra.isCentral`, `TauCeti.SymbolAlgebra.isSimpleRing`, `TauCeti.SymbolAlgebra.finrank_eq`, `TauCeti.SymbolAlgebra.baseChangeAlgEquivMatrix` and `TauCeti.symbolAlgebra_matrix_corner`. These have the relations, diagonal-and-shift matrices and corner of §§2.1–2.3 here.
- `TauCeti.ClassFieldTheory.kummerCupPairing`, which §1.3 here identifies with c_ζ.

The trivialization by ζ is one the new roadmap can construct on its own twists. With that edge gone, the lines this pull request changes here can stay as written. Dropping the citations here instead would leave the loops through KTheoryFiniteLocalFields and ArithmeticKTheory in place.

## R02 (P2) — The pull request gives the theorem of §2.4, that the class of A_ζ(a,b) is β_ζ{a,b}, a second owner in SeveriBrauerVarietiesAndMerkurjevSuslin §1.5

With two roadmaps planning the same theorem by the same proof, an implementer cannot tell which to build, and the two conventions can drift apart. The theorem had one owner, §2.4 here.

**How I know.**
- **The same theorem.** SeveriBrauerVarietiesAndMerkurjevSuslin §1.5 (its line 728) states `β_ζ{a, b} = [A_ζ(a,b)]`.
- **The same proof.** It proves it with the cochain f(g)=γ^{i(g)} and [d] = −c_ζ(κ(b)∪κ(a)) = c_ζ(κ(a)∪κ(b)) (lines 734–736). It passes to the reducible case through the corner of §2.3 here. This is §2.4 (lines 323–333) step for step.
- **The new roadmap says so itself.** Its scope paragraph (lines 1418–1423) says that both statements concern the same map.
- **This change makes the identification explicit.** The contract at line 914 now says that the h of this roadmap is the Galois symbol of SeveriBrauerVarietiesAndMerkurjevSuslin §1.2.
- **Recomputed.** In both texts δf(g,h) = d(g,h)·ζ^{j(g)i(h)}. Over ℚ₇ with m=3 and ζ≡2, the class of A_ζ(3,7) has invariant 1/3 in both.

**Repair: give the theorem one owner.** There are two ways:
- **With R01's direction** (the new roadmap supplies this one): §2.4 keeps its statement and checks. Its route becomes SeveriBrauerVarietiesAndMerkurjevSuslin §1.5, carried over by §1.1's dictionary.
- **If this roadmap stays the owner:** that §1.5 cites §2.4 here, and the cycle of R01 has to be broken from this side instead.

## C01 — The scope paragraph now attributes KTheoryFiniteLocalFields §§3.1–3.3, 7.3, 1.1 and 1.8 to SeveriBrauerVarietiesAndMerkurjevSuslin

In the scope paragraph (line 868), the inserted clause "SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 its bijectivity in degree two" stands before "§§3.1–3.3 the local K₂ norm-residue map and full-root splitting, §7.3 …, §1.1 … and §1.8 …". Those bare ids now read as the new roadmap's sections. That roadmap's §3.1 is Hilbert's Theorem 90 for K₂, and it has no §7.3 or §1.8.

Would read: "KTheoryFiniteLocalFields §3.0a owns the all-field norm-residue map on its Milnor carrier, §§3.1–3.3 the local K₂ norm-residue map and full-root splitting, §7.3 the finite-place completion transports, §1.1 finite K-theory coefficients and exactness, and §1.8 the early finite étale Chern operations; SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 owns the bijectivity of that map in degree two."

## C02 — The supplier contracts do not list SeveriBrauerVarietiesAndMerkurjevSuslin §1.6, which §5.2 uses

Section 5.2 cites the new roadmap's §1.6, injectivity of the degree-two symbol over number fields (lines 724 and 728). Neither the scope paragraph nor the contract at line 914 names it, so the supplier list is incomplete. One way to fix it is a `### From SeveriBrauerVarietiesAndMerkurjevSuslin` subsection naming:
- §1.2, the symbol that KTheoryFiniteLocalFields §3.0a's map is identified with;
- §1.6, used in §5.2;
- §3.2, used in §§5.0b, 5.0c, 5.1 and 5.2.

Adding §1.6 to the sentence at line 914 would also do.

## C03 — The description says the dependency graph stays acyclic, which holds between sections but not between roadmaps

The description says: "The sections that only use the symbol map keep citing §3.0a, so the dependency graph stays acyclic." Between sections this is true. Between roadmaps, K2SymbolsBrauerPartII and SeveriBrauerVarietiesAndMerkurjevSuslin cite each other (R01).

Would read: "…so the graph between sections stays acyclic", followed by how the cycle of R01 is broken once it is repaired.

## C04 — Untouched text: README §§2.1–2.3 and `Suggested.lean` — the pinned Tau Ceti now realises the symbol algebra, its splitting and its matrix corner

At the pin, Tau Ceti has the following, none of which §§2.1–2.3 name on an `*In Tau Ceti:*` line:
- `TauCeti.SymbolAlgebra`, the same three relations on `FreeAlgebra R (Fin 2)`;
- `TauCeti.SymbolAlgebra.basis` and `TauCeti.SymbolAlgebra.finrank_eq`;
- `TauCeti.SymbolAlgebra.isCentral` and `TauCeti.SymbolAlgebra.isSimpleRing`;
- `TauCeti.SymbolAlgebra.baseChangeAlgEquivMatrix`, whose `_one_tmul_x` and `_one_tmul_y` lemmas give exactly the diagonal and wrap-shift of §2.2;
- `TauCeti.symbolAlgebra_matrix_corner`.

`Suggested.lean` restates three of these results with `sorry` (`symbolAlgebra_isCentralSimple`, `symbolAlgebra_split`, `symbolAlgebra_matrix_corner`), on its own presentation of the same algebra.

For a separate pull request: name the declarations under each item; under the rule that a statement the pinned library proves is not restated with `sorry`, those three theorems would leave `Suggested.lean`.

## N01 — Two new mentions of SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 use a shorthand instead of the roadmap's name

The shorthands are "that roadmap's §3.2" (line 914) and "§3.2 there" (line 724). Writing "SeveriBrauerVarietiesAndMerkurjevSuslin §3.2" keeps them from being read as this roadmap's §3.2 or KTheoryFiniteLocalFields §3.2.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Overview l.15: SBV proves h an isomorphism | ℝ, m=2; 𝔽_q; ℚ, m=3 | ℝ: K₂/2=ℤ/2 on {−1,−1}, H²(ℝ,ℤ/2)=ℤ/2; 𝔽_q: 0 and 0; ℚ, m=3: symbol needs no root, SBV §3.2 neither | holds | none |
| §5.0b (sample), SBV §3.2 for applications | ℝ, ℓ=2; separably closed F | ℝ: K₂(ℝ){2}/D=ℤ/2 ≅ H²_cont(ℝ,ℤ₂(2)){2}=ℤ/2; separably closed: both quotients 0 | holds | none |
| §5.0c (sample), SBV §3.2 added | ℚ, ℓ=2; 𝔽₃(t), ℓ=2 | ℚ: injectivity from SBV §1.6 or §3.2; 𝔽₃(t): §1.6 is number fields only, §3.2 applies, and it is the one cited | holds | none |
| §5.1 (sample), SBV §3.2 added | ℚ₇, ℓ=3; 𝔽₂((t)), ℓ=3; ℂ | ℚ₇: both sides order gcd(3,6)=3; 𝔽₂((t)): H¹(𝔽₂,μ₃) order gcd(3,1)=1, target 0; ℂ: 0 and 0 | holds | none |
| §5.2 l.724: number field by SBV §1.6 (Tate 5.1), global by §3.2 | ℚ, ℓ=2; 𝔽₃(t), ℓ=2 | Tate 5.1 (p.268): bijective, every global field; SBV §1.6: number field, prime p, injective; 𝔽₃(t) only through §3.2 | holds | none |
| §5.2 l.722: finite iso is SBV §3.2 for KTFLF §3.0a's map | ℚ, ℓ^r=4 | Tate 5.1 is for ℓ prime only; SBV §3.2 covers every m invertible, so r≥2 is covered | holds | none |
| Contract l.914 vs KTFLF §3.0a at head | m=1; field restriction; transfer | KTFLF: cl diagonal = SBV §1.2 symbol, compatible with extension, transfer, m∣m′, localization; m≥2 there, m=1 here gives zero groups | holds | N01 |
| Scope l.868 | read list after inserted clause | §§3.1–3.3, 7.3, 1.1, 1.8 follow SBV: SBV §3.1 = Hilbert 90, no SBV §7.3 or §1.8; KTFLF §3.1 = full norm-residue map | ambiguous | C01 |
| R01: supply between this roadmap and SBV | section path from §5.2 | 5.2 → SBV 3.2 → SBV 1.5, 1.6 → here 1.2, 1.3, 2.1–2.3 → F.0.3, 10.32a, 7B; no return to Layer 5; roadmaps: two-cycle | cycle | R01 |
| R02: §2.4 vs SBV §1.5 | ℚ₇, m=3, ζ≡2; cochain recomputed | f(g)=γ^{i(g)}: δf=d·ζ^{j(g)i(h)} in both; Frob(α)/α≡3²≡2 so σ=Frob, inv=v(7)/3=1/3 in both | same theorem | R02 |
| §3.5 headline H₃(3,7)=ζ⁻¹ | ℚ₇, ζ≡2 | Art(3) on 7^{1/3}: ω(3)^{−6/3}=3^{−2}≡4≡ζ⁻¹ mod 7; agrees with invariant 1/3 above | holds | none |
| `symbolAlgebra_split` | m=2, L=ℂ, a=b=−1, α=i | X↦diag(i,−i), Y↦[[0,−1],[1,0]]: X²=Y²=−I, YX=[[0,i],[i,0]]=(−1)XY | holds | C04 |
| `symbolAlgebra_isCentralSimple` | ℝ, m=2, a=b=−1; char 2 | ℍ central simple, dim 4=2²; char 2: 1 not primitive of order 2, so vacuous, matching `IsUnit 2` | holds | C04 |
| `symbolAlgebra_matrix_corner` | m=4, a=c², c nonsquare | d=2, s=2; dims 16 = 2²·4 | holds | C04 |
| `conicSymbol_real_eq_neg_one_iff` | (0,0), (−1,0), (1,−5) | 0=1 unsolvable → −1, both ≤0; −x²=1 → −1, both ≤0; x=1,y=0 → 1, criterion false | holds | none |
| `conicSymbol_eq_hilbertSymbol` | ℚ, (3,−1) | (3,−1)₃=(−1/3)=−1, so 3x²−y²=1 unsolvable → −1 = Hilbert value | holds | none |
| §4.3 reciprocity | ℚ, {−1,−1}, m=2 | factors −1 at 2 and ∞, 1 elsewhere; product 1 | holds | none |
| §5.0d Picard sequence | ℚ, S={2,∞}, ℓ=2 | Pic(ℤ[1/2])=0; target {(0,0),(1,1)}; {−1,−1} ↦ (1,1) | holds | none |
| §5.5 Chern sign | conventions | θ₂♮=θ₂∘(ε·), ε=−1, c∘θ₂=+h, so c∘θ₂♮=−h | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.0b | KTheoryFiniteLocalFields §3.0a | yes, at this head | yes: the map, field diagonal of cl = Galois symbol | rewritten by this pull request |
| 5.0b | SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 | yes, this pull request | yes: bijective for every field, m invertible | R01 |
| 5.0c | K2SymbolsBrauer §10.32c | yes | yes: function-field finite generation, char-p divisibility | |
| 5.0c | K2SymbolsBrauer §11.2 | yes | yes: Dedekind localisation, boundary = tame symbol | |
| 5.0c | K2SymbolsBrauer §§12.2–12.3 | yes | yes: tame-kernel sequences | |
| 5.0c | ArithmeticKTheory §6.1 | yes, at this head | yes: positive even K-groups of O_{F,S} finite | unchanged section |
| 5.0c | ArithmeticKTheory §6.3 | yes | yes: real dyadic case | |
| 5.0c | KTheoryFiniteLocalFields §3.0a | yes | yes | |
| 5.0c | SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 | yes | yes, including function fields | R01 |
| 5.1 | KTheoryFiniteLocalFields §3.0a | yes | yes | |
| 5.1 | SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 | yes | yes: every ℓ^r, ℝ, ℂ, ℚ₂ | R01 |
| 5.1 | K2SymbolsBrauer §§5.13–5.15 | yes | yes: tensor-quotient divisibility, real positive-entry subgroup | |
| 5.2 | KTheoryFiniteLocalFields §3.0a | yes | yes | |
| 5.2 | SeveriBrauerVarietiesAndMerkurjevSuslin §1.6 | yes | yes: number field, prime p, injective | C02 |
| 5.2 | SeveriBrauerVarietiesAndMerkurjevSuslin §3.2 | yes | yes | R01 |
| contract l.914 | SeveriBrauerVarietiesAndMerkurjevSuslin §§1.2, 3.2 | yes | yes | R02 |

- **Source locators checked:**
  - Tate, Theorem 3.5 and its corollary, p.265 (tate lines 354–360).
  - Tate, Theorem 5.1, p.268, with its proof running to p.269 (tate lines 493–515).
  - Printed page numbers were read from the running heads.
- **Library declarations opened at the pin:**
  - `TauCeti.SymbolAlgebra` (Algebra/SymbolAlgebra/Basic.lean).
  - `isCentral` and `isSimpleRing` (CentralSimple.lean).
  - `baseChangeAlgEquivMatrix` (Split.lean).
  - `TauCeti.symbolAlgebra_matrix_corner` (Radical.lean).
  - `TauCeti.ClassFieldTheory.kummerCupPairing` (NumberTheory/ClassFieldTheory/Local/Symbol.lean).
- **Cross-roadmap citations resolved:** 16, the table above. KTheoryFiniteLocalFields §3.0a was read both at the merge base and at this head. Of the other KTheoryFiniteLocalFields sections this roadmap uses (§§1.1, 1.2, 1.8, 2.2, 3.1–3.3, 7.3), none is changed by this pull request.
- **Record:** at the merge base and at this head the README has the same 5 layers, with no heading or Lean declaration added, removed or retitled. All 18 changed lines are re-citations.
- **Automatic checks:** all passed. The dependency check reports 0 problems, but it counts neither roadmaps that are new in this pull request nor same-pull-request heads, so it cannot see R01's cycle.
- **Elaboration:** `lake env lean` on `Suggested.lean` gives the five `sorry` warnings and nothing else. All 8 elaborated signatures carry their binders explicitly.
- **Overlaps:** #5417 leaves this README unchanged, and no open pull request drops an id cited here.
- **Downstream-use check:** not made (review of a change).

Overlap check: read KTheoryFiniteLocalFields (main and this head), K2SymbolsBrauer (main), ArithmeticKTheory (main and this head) and SeveriBrauerVarietiesAndMerkurjevSuslin (this pull request). Shared objects and their owners:
- The degree-two norm-residue map: KTheoryFiniteLocalFields §3.0a, identified with SeveriBrauerVarietiesAndMerkurjevSuslin §1.2.
- Its bijectivity: SeveriBrauerVarietiesAndMerkurjevSuslin §3.2.
- β_ζ{a,b}=[A_ζ(a,b)]: owned twice, here §2.4 and SeveriBrauerVarietiesAndMerkurjevSuslin §1.5 (R02).
- The symbol algebra: §§2.1–2.3 here, realised in Tau Ceti.

Source independence: changed passages only: 9 changed passages compared with tate (Theorems 3.5 and 5.1, pp.265 and 268), no wording shared beyond theorem names; largest share weibel, 21 of 57 source mentions; contents not compared (no layer added, removed or reordered).

Research link: Layer 5 states Tate's theorems on K₂ of global fields (Tate 1976, Inventiones 36), which rest on the Merkurjev–Suslin theorem (1982) that SeveriBrauerVarietiesAndMerkurjevSuslin plans; Layers 2–4 are the cyclic-algebra and norm-residue dictionary of Weibel III.6.9–6.10. This rests on the README's statement of purpose and on tate §§3–5.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets rest on Tate, Inventiones Mathematicae 36 (1976), venue read from the scan's running heads, pp.257–274, and its GDZ record; and on Weibel, The K-book, AMS Graduate Studies in Mathematics 145 (2013).

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
