# Design report: AbelianDualityOnTori

## What the design covers

`packages/AbelianDualityOnTori/design/README.md` and `design/plan.json` (33 targets, 42 tests, 4 gaps, all
for suppliers on main). Filed `§N` becomes the section with minor id `N`, as every sibling of the family
cites it: Layer 1 holds §§1.1–1.5, Layer 2 §§2.6–2.8, Layer 3 §§3.9–3.12, with the filed clause letters.

- **Layer 1, the torus, its coefficients and top compact cohomology.** §1.1 recalls the torus, its ends,
  pockets, `C(F)`, frames, `cup_n` and `endPair` from their owners. §1.2 lisse sheaves, specialization maps,
  strictly local lifting, lisse kernels. §1.3 pulling, tameness, the tame class and its proof (d), plus a
  general clause (e) for every abelian scheme. §1.4 Top(p, ℓ), the top class and the coinvariants class
  (definitions). §1.5 orders, `K[T, T⁻¹]` principal, Pic of a principal ideal domain. **§1.13 (added)**: for a
  pulling coefficient pocket with torsion global term, `H^i(C(F)) ≅ H^i_c(U_p, F_U)`, naturally.
- **Layer 2, the algebra.** §2.6 characters, Splits, locks and the assembly; §2.7 torsion with supports; §2.8
  extensions and compact cohomology ((e) under (RE), as filed). **§2.14 (added)**: the top class holds.
- **Layer 3.** §3.9 the duality class (definitions; proved in AbelianDualityOnToriPartII); §3.10 the pairing
  `cap(tr, B)`, richness, watches; §3.11 the trace of a good frame, `(W_p)`, the calibrated trace under the
  filed hypotheses, richness, and **(e) (added)** the calibrated trace with no class hypothesis; §3.12
  homomorphisms from sheaf maps, realization, the step at `ℓ ≠ p` under the four filed classes, and
  **(d) (added)** the same step with no class hypothesis.
- **Four supplier additions**, written in full under "Exact supplier contracts" and as `gaps` in the plan:
  EtaleCohomologyFoundations §F.0.A3 (end of Layer EC.2, the specialization criterion) and §F.9 (end of Layer
  EC.5, compact support as a fibre over the henselian local fields); ArithmeticGaloisDuality §R02.4.9 (top-degree
  duality on an open curve, étale form) and §R02.4.10 (a calibrated trace on `H³_c` of `𝔾_m`). The ids are the
  ones `additions.accepted_ids` gives on main (ECF Layer EC.2: `['F.0.A3']`; Layer EC.5: `['F.4', 'F.9']`; AGD
  Layer R02.4: `['R02.4.9', 'R02.4.10']`). `F.4` is the label of the group `F.4.0`–`F.4.6` and is cited as
  `§F.4`/`§§F.0–F.4` by other roadmaps, so `F.9` was chosen; TwistedBundlesAndHermitianPencilsPartIV (open PR
  #8224) plans an ECF `F.9` at the end of Layer EC.3, so whichever of the two reaches main second takes the
  next free id at its package stage.
- **Provenance** section: the filed Source lines file by file, the closed terms, and the manuscript paragraph
  with its five differences.

Ids the consumers cite (Part II: §§1, 1(d), 3(c), 4(b), 5, 5(b), 6(a)–(d), 8, 8(e), 9(a), 9(b), 9(d), 9(e),
10(c)–(e), 11(b)–(d), 12(c); FFLT I: §§1, 1(a)–(c), 2(a), 3(a)–(c), 7(b); FFLT II: §§5(a), 5(c), 6(b), 8(a),
9(e); FFLT III: §6(b)) all exist under the mapping `§N(x)` → `L.N (x)`.

### Supplier citation forms

- **Board-only family suppliers, bare form** on every Needs line and Dependencies paragraph:
  CrystalsAndSyntomicWindowsPartVI 1.1, CrystalsAndSyntomicWindows 1.1, NeronModelsAndHeights 1.1,
  AbelianDualityAndLifting 1.1 / 2.3 / 3.6 (ids from their triages and, for ADL, its design at board commit
  2aa1c3bba). None is on main, in ORDER.txt or in an open roadmap PR; the board packages index is empty. The
  depcheck places this roadmap after DIV-III; the intake inserts it after those designs when they are
  accepted.
- **DivisorClassesOnSurfacesOverFiniteFieldsPartIII** (open PR #8864, ORDER 550): signed, `§1.2`, read at its
  head by the section check.
- **DIV-III's two supplier additions** (SchemeAndStackFoundations "torsion of cohomology above the non-torsion
  locus", its package §2.28; GaloisActionOnEtaleCohomology "Frobenius fibre sequence", its §2.7) are not on
  main. They are cited in prose only, by layer and title: (RE) is defined in the Conventions as the statement
  of that SSF section restricted to dimension ≤ d, and kept as a hypothesis of 2.8 (e) and 3.11 (c) as filed;
  the GAEC section is the source of the hypothesis `h`. No Needs line depends on them.

### Routes changed from the filed ones (statements unchanged)

- **A3 (§R02.4.9).** The filed route used "the GAEC §2.5 addition of DIV-III §9". GaloisActionOnEtaleCohomology
  is at ORDER 148, after ArithmeticGaloisDuality (80), and the section is only in DIV-III's open PR, so an AGD
  section citing it would be an upward edge. The route now goes through `H^i(Spec 𝔽_q, Ra_!F)`, ECF §F.2.5's
  field-extension exchange, SSF §2.15 (`etale_galois_comparison`) and AGD §R02.2.3a (the cohomology of `Ẑ`),
  all on main and below AGD. Statement as filed.
- **A4 (§R02.4.10).** Same reason: `h/n` quasi-isomorphism through the Hochschild–Serre sequence of SSF §2.15
  instead of DIV-III's GAEC addition, and torsion of `H²_c(U, 𝔾_m)` through `H²(U, 𝔾_m)` computed by
  Hochschild–Serre and Stacks Lemma 59.57.6 (Tag 0DV3) instead of DIV-III's SSF addition.
- **§1.2 (c).** Route reworded (the open-and-closed section argument made explicit).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: `ι_v` | `ι_∞(T + T⁻²)`; global unit `T` | `T⁻¹ + T²`; `ord_0(ι_0 T) + ord_∞(ι_∞ T) = 1 − 1 = 0`; with `ι_∞ = ι_0`: `2` | direction pinned | Check |
| Conventions: `φ` geometric | `p = 2`, `𝔽_8 = 𝔽_2(β)`, `β³ = β + 1` | `β^(1/2) = β⁴ = β² + β`; arithmetic gives `β²` | distinguishes the two | Check |
| Conventions: fibre sign | `f = 0 : ℤ → ℤ` in degree `0` | `H¹(fib) = ℤ·[(0,1)]`, `δ(1) = [(0, −1)] = −1` | pinned | Check |
| Conventions: frac | `m = 3`, `n = 2`, `z = 1` | `frac_6(3) = 3/6 = 1/2 = frac_2(1)` | holds | Check |
| Conventions: dual pairs | ADL 1.1 (b) admits abelian schemes not known projective; the library's are projective | restricting to projective matches the filed (library) statement | filed generality kept | Convention |
| 1.1 `endPair` | `(T, T⁻¹)`, `(T, T)` for `𝔾_m` | first is the restriction of `T` (endPair 0); `ι_∞(cT^i) = cT^(−i)`, so `(T, T)` is no restriction | holds | Check |
| 1.2 (a)/(b) | constant `ℤ/ℓ`; `j_!(ℤ/2)` on `𝔸¹` | sp = id; sp at origin `0 → ℤ/2` | criterion separates | Checks |
| 1.2 (b) kernels | `ℓ` on `ℤ/ℓ²` | kernel `ℤ/ℓ` constant | holds | Check |
| 1.2 (c) | open immersion of the generic point of a strictly henselian DVR; `X = S ⊔ S` | no `a` with `f∘a = id`; two lifts | properness needed; finite | Checks; route reworded |
| 1.2 (d) | `x ↦ x^p` on `𝔾_m/U_p` | derivative `p·x^(p−1) = 0` | `n = p` outside | Check |
| 1.3 (b) tame | `𝔾_m`, `n = p`; `n = 1`; `n = 0` | `T` not a `p`-th power in `𝔽_p(T)^sep`; trivial; `0·x` not onto | tame class needs `n` prime to `p` | Checks |
| 1.3 (c)–(e) | a non-projective abelian scheme over `U_p` | ASAM §A3.2 needs no projectivity | (e) added in the general form | clause (e) |
| 1.4 Top (i) | `ℙ¹_k` vs `Spec G_k`, `μ_ℓ` | `H²(ℙ¹_k, μ_ℓ) = ℤ/ℓ`; `0` (ECF §F.3) | affine needed | Check |
| 1.4 Top (iv) | `F_U = ℤ/ℓ` vs `μ_ℓ` | `#H³ = gcd(ℓ, p − 1)` vs `ℓ` | field fixes the twist | Check |
| 1.5 | `y = T + T²`; `cT^i`; `ℤ[√−5]` | orders `1`, `−2`; `i − i = 0`; Pic of order `2` | PID needed | Checks |
| 1.13 | `F_U = ℤ/ℓ`, degree `0`; `𝔾_m`; `K^h_0` vs `𝔽_p((T))` | `ker(ℤ/ℓ → (ℤ/ℓ)²) = 0 = H⁰_c`; right side undefined (ECF §0.8 torsion domain); countable vs uncountable, same Galois group (DVF §4.1) | torsion hypothesis needed | Checks |
| 2.6 (a) | `ℤ/2 × ℤ/2`, `ℤ/6` | `4`, `6` characters | holds | Check |
| 2.6 (b) Splits | `ℤ → ℤ/2`; `ℚ/ℤ ⊕ ℚ → ℚ/ℤ`; `ℚ → ℚ/ℤ`; `id` on `ℤ/4`, `n = 2` | fails (`2 = 2·1`, `1 ∉ 2ℤ`); holds (kernel `ℚ`); fails (kernel `ℤ`); `X/2X = ℤ/2 ≅ Hom(Y[2], ℚ/ℤ)` | definition separates onto from Splits | Checks |
| 2.6 (b) lifting clause | `X = ℚ/ℤ ⊕ ℚ`, `x = (1/2, 0)`, `n = 2`, `y = 1/4` | `z₀ = (1/4, 0)`, `x − 2z₀ = 0`, `z = (1/4, 0)` | holds | none |
| 2.6 (c), (d) | `Y = 0`; `X = ℤ` | Lock at `ℓ` ⇔ `X` `ℓ`-divisible; lock at `2` fails for `ℤ` (`x′ = 1`), consistent with Splits failing | consistent | Check |
| 2.7 | torsion pocket of `𝔾_m`, `n = ℓ`, `n = p`; `2·id` on `μ_2`, `μ_3` | `μ_ℓ` pulls; `μ_p = 0` étale; `0`, iso on `H³` of order `3` | holds | Checks |
| 2.8 (c)–(e) | `endPair(T, 1)`; `0 → ℤ → ℤ → ℤ/2 → 0`, `n = 2`; `ℚ` | `≠ 0`; `0 → 0 → 0 → ℤ/2` not exact; `ℚ ≠ 0` without `p`-torsion | hypotheses needed | Checks |
| 2.14 | `p = 3, ℓ = 2`; `p = 5, ℓ = 3`; `μ_ℓ` | `#H³ = gcd(2,2) = 2 = #μ_2(𝔽_3)`; `ℤ/3/(1 − 2) = 0`, `μ_3(𝔽_5) = 1`; `ℓ` | consistent with (iv), (v) | Checks |
| 3.9 (b) sign | `−tr` | Splits(−d) ⇔ Splits(d) | sign immaterial for the class | Check |
| 3.9 (b) ends | `cT^i`, `i = 1`, `n = 4`, convention `ord_0 − ord_∞` | sum `0`; other convention asks `tr(0) = 2/4 = 1/2` | `+` forced | Check |
| 3.9 (d) | `A = D = 0` | `HC = 0`, `Hom(0, ℚ/ℤ) = 0`, `d = 0` | holds (filed Check) | kept |
| 3.10 (c), (d) | `y = 0`; `ℤ/4`, `f(1) = 1/4`; `ℤ/2 × ℤ/2` | split extension, `δ = 0`; `e = id`; no value `1/4` | holds | Checks |
| 3.11 (a) | cocycle computation | `δ_hs(z) = −n·t`, `w` extends `−deg`, `n·w(t) = deg z` | signs consistent | none |
| 3.11 (c), (d) | `u = (T, 1)`, `n = 6`; `(T, T)`; `(T, T⁻¹)` | `1/6`; `1/3`; `0` | holds | Checks |
| 3.11 (b) | Kummer at `ℓ ≠ p`; `p` | `H²(𝔾_m)[ℓ]` quotient of `H²(μ_ℓ) = 0`; `μ_p = 0` étale | why `(W_p)` is separate | Check |
| 3.11 (e) | `H²(U_p, 𝔾_m)` by Hochschild–Serre for `Spec G_k → U_p` | `E₂^(1,1) = H¹(Ẑ, Pic G_k) = 0`, `E₂^(0,2) = 0` (SSF §2.16), so `H²` is a quotient of `H²(Ẑ, G_k^×)`, torsion (Tag 0DV3); `H²(C) ↪ H²(U_p, 𝔾_m)` as `Pic(L_p) = 0` | closes without (RE), top, tame, `(W_p)` | clause (e) |
| 3.12 (a), (b) | `S = Spec 𝔽_q`, `A = ℤ/ℓ`, `B = 𝔾_m` | maps `↔ μ_ℓ(𝔽_q)`, one realization each | holds | Check |
| 3.12 (c), (d) | `ℓ = p`; `A = D = 0` | Kummer step fails; trivial | `ℓ ≠ p` needed | Checks; (d) |
| §F.0.A3 | constant; `j_!Λ`; hypothesis | as 1.2; Stacks hypothesis (finitely many components of q.c. opens) contains locally noetherian | holds | stated with Stacks' hypothesis |
| §F.9 | `r = 0`; `𝔸¹ ⊂ ℙ¹` over separably closed `k`, `ℤ/ℓ`, `ℓ ≠ p` | fibre of `RΓ(X) → 0`; `H⁰_c = ker(ℤ/ℓ → ℤ/ℓ) = 0`, `H²_c = H¹(K^h_∞, ℤ/ℓ) = ℤ/ℓ(−1)` | holds | none |
| §R02.4.9 | `U = 𝔾_m/𝔽_q`, `μ_ℓ`, `ℤ/ℓ`; `ℓ = 1`; `ℙ¹` | `#H³_c = ℓ`; `gcd(ℓ, q − 1) = #μ_ℓ(𝔽_q)`; all `0`; `H²(ℙ¹_k̄, μ_ℓ) ≠ 0` | holds; affine needed | route via SSF §2.15 |
| §R02.4.10 | `U = 𝔾_m`, `y = T`; `U = ℙ¹ ∖ {x}`, `deg x = 2`, `n = 2` | `1·1 + 1·(−1) = 0 = tr(0)`; values `2·ord/2 ∈ ℤ`, never `1/2`; `U_k̄ = 𝔾_(m,k̄)`, `Pic = 0` | product formula consistent; gcd hypothesis needed | none |

## Notions moved down from later roadmaps

None. The classes of bounds and of the compact-support bridge (filed "FunctionFieldLeadingTerms §7") enter only
the formal library's term for the top class; FunctionFieldLeadingTerms is a consumer, so they stay in prose
(Provenance, Scope), and §2.14 replaces that term by a route through the tree.

## Proposed Part IIs and further roadmaps

- **Duality for abelian schemes over open curves over finite fields in standard form** (Milne, ADT, II,
  Theorem 5.2, p. 199, `ℓ`-part; III and Suzuki for `p`): not needed by any target or consumer here, and its
  route needs the comparison of the biextension pairing with cup products through Weil pairings, which no
  section of this family plans. A roadmap of its own, building on §R02.4.9 and §R02.4.10.
- **Goodness of the compact frame of `𝔾_m`** (the hypothesis `h`): a theorem once DIV-III's
  GaloisActionOnEtaleCohomology section on the Frobenius fibre sequence is on main; it belongs with
  CrystalsAndSyntomicWindowsPartVI's frames.
- **2.8 (e) without (RE)**: once DIV-III's SSF section on torsion above the non-torsion locus is on main, (RE)
  is that theorem; a later revision can add the unconditional clause.

## Gaps (all planned as supplier additions on main)

| slug | supplier | section | needed by |
| --- | --- | --- | --- |
| specialization-criterion | EtaleCohomologyFoundations | Layer EC.2, new §F.0.A3 | 1.2 (b), (d) |
| compact-support-henselian-fibre | EtaleCohomologyFoundations | Layer EC.5, new §F.9 | 1.13 |
| open-curve-top-duality | ArithmeticGaloisDuality | Layer R02.4, new §R02.4.9 | 2.14 |
| open-curve-gm-trace | ArithmeticGaloisDuality | Layer R02.4, new §R02.4.10 | 3.11 (its general statement) |

Each was searched by object on main and at the open heads (`roadmaps grep`): no étale-form compact support
as a fibre over local fields, no specialization criterion (ECF's "specialization" hits are Galois
specialization and cospecialization; EtaleHomotopyTypes asks ECF for the constructible case), no `H³_c(U, 𝔾_m)`
trace, no étale-form top-degree duality on open curves.

## Sources

`sources.toml`: OAI26lib, OAI26TCD, MilneADT, Stacks, Suz20 (keys reused); locators and `cited_for` updated;
`sources check`: 0 problems. Locators read in the cached extractions:

- MilneADT: II §2 conventions, `K_v` = fraction field of the henselisation (line 6070, p. 163); compact support
  as the cone over the henselian local fields (lines 6152–6176, pp. 165–166); Proposition 2.3 (line 6177,
  p. 166); Lemma 2.4 (line 6207, p. 167); Proposition 2.6 (line 6257, p. 169); Theorem 3.1 and Corollary 3.3
  (lines 6539–6570, p. 177); Theorem 5.2 (line 7295, p. 199); III Lemma 8.1 (line 10367, p. 289).
- Stacks: Section 59.75, Tag 0GJ2 (line 6127); Remark 59.75.3, Tag 0GJ5 (line 6195); Lemma 59.75.5, Tag 0GJ7
  (line 6219); Lemma 59.75.6, Tag 0GKC (line 6249); Lemma 59.57.6, Tag 0DV3 (line 4191).
- OAI26lib (cache): CompactSupportDuality/Splits.lean (`Splits` at file line 18, `tors` 39, `coker` 58);
  CompactSupportDuality/Trace.lean (`WildBr` at 49, `trace_exists` at 142 with its class arguments,
  `Calibrated.rich` at 153); Assembly/BirchSwinnertonDyer.lean (tame class 174–176, duality class 295 on). The
  other Source lines of the Provenance section are carried from the filed text, not re-read.
- No source missing; no `needs-references.toml` written.

Library names: all 20 backticked Mathlib and Tau Ceti names elaborate at the pins (`lake env lean` on a
scratch file of `#check`s, no error); `LaurentPolynomial.instIsPrincipalIdealRing` (module without `.olean`)
was confirmed in the pinned source (Algebra/Polynomial/Laurent/PrincipalIdealRing.lean, line 35).

## Ownership against open work

`roadmaps grep` (main and the open heads) for the objects: "H³_c(U, 𝔾_m)", "calibrated trace", "Splits(",
"torsion with supports": no match; "extension boundar", "compact support … fibre", "specialization map",
"pocket": only unrelated objects (Galois specialization maps, AGD's Galois-form fibre, the board family's
own pockets of CrystalsAndSyntomicWindowsPartVI). `roadmaps overlaps AbelianDualityOnTori`: no roadmap of that
name on main or in an open PR (new roadmap). The family's owners (CSW VI: frames, pockets, `endPair`; ADL:
dual pairs, biextensions, extension criteria; DIV-III: the sheaf of points) are cited, not restated.

## Dependency check

```
candidate: AbelianDualityOnTori is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartIII (the intake inserts it when its design is accepted)
depcheck: 170 roadmaps, 1025 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against ff209236c216 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Control: a scratch copy with `DivisorClassesOnSurfacesOverFiniteFieldsPartIII §9.99` and
`ArithmeticGaloisDuality §R02.4.99` on the Needs line of §2.8 gave exactly those two `UNRESOLVED` lines, so the
signed citations of DIV-III (at its head) and of the suppliers on main are read. The board-only names, in the
bare form, are not read by either check (the family's practice until their designs are in the merge order).


## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope paragraph | Summary, Scope and ownership, Downstream consumers | reworded; end goal as filed (BSD over global function fields, DivisorClassesOnSurfacesOverFiniteFields) |
| Statuses paragraph | Conventions, Statuses | reworded |
| Notation | Conventions | reworded; files of the formal library in Provenance |
| Owned elsewhere | Conventions; §1.1; Scope; supplier contracts | cited: NeronModelsAndHeights 1.1 (a), (b); CrystalsAndSyntomicWindows 1.1 (a), (b); CrystalsAndSyntomicWindowsPartVI 1.1 (a)–(c), (e), (f), (i); AbelianDualityAndLifting 1.1 (a), (b), 2.3, 2.4, 3.6 (a), (b), (d), (e), (Rig); DIV-III "§2" → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 (its present numbering; the "library site, Godement cohomology and bridge (e)" have no counterpart there, the roadmap being on Mathlib's site), "§8 (RE)" → its SchemeAndStackFoundations section on torsion above the non-torsion locus (filed "SSF §2.14 addition": §2.14 on main is the Nisnevich section, a slip; the addition is numbered §2.28 in that package), "§9 Needs" → its GaloisActionOnEtaleCohomology section on the Frobenius fibre sequence (§2.7 there) |
| Deep terms | Conventions (named statements); Provenance | reworded; closed terms in Provenance |
| §1 | §1.1 | moved (recalled definitions, same); Comparison paragraph kept, its identification stated as §1.13; addition → EtaleCohomologyFoundations §F.9 (supplier contracts; plan gap), cited from §1.13; the step to completions is route step 4 of §1.13 |
| §2 | §1.2 | same, reworded; addition → EtaleCohomologyFoundations §F.0.A3, stated with the Stacks hypothesis (locally noetherian as its case); filed EHT §3.8a remark kept |
| §3 | §1.3 | same; (d) stated as a theorem with route (filed "(d) cited": the Lean's closed term, recorded in Provenance) |
| §4 | §1.4 | same (definitions); "where it is known" kept; addition → ArithmeticGaloisDuality §R02.4.9 (route through SSF §2.15 and AGD §R02.2.3a instead of the GAEC addition, statement as filed); (c) "applied, not proved" kept, and §2.14 added |
| §5 | §1.5 | same |
| §6 | §2.6 | same; the filed `p` of (b) renamed `q` (clash with the prime `p`) |
| §7 | §2.7 | same |
| §8 | §2.8 | same; (e) under (RE) as filed |
| §9 | §3.9 | same; dual pairs read as the formal library's (projective) ones, as filed; the remark on `h` kept in prose; filed Check kept |
| §10 | §3.10 | same |
| §11 | §3.11 | same; (b) "carried by the bridge" dropped (no bridge on Mathlib's site); second addition → ArithmeticGaloisDuality §R02.4.10 ("known statement" paragraph kept) |
| §12 | §3.12 | same; extension criteria restated as filed |
| The manuscript | Provenance, *The manuscript* | reworded; five differences one line each |
| Why it matters | Summary | end goal reworded; the four additions named |

## Beyond the filed text

- §1.13: the comparison `H^i(C(F)) ≅ H^i_c(U_p, F_U)` that the filed Comparison paragraph describes and the
  formal library lacks (the Interfaces rule asks for a promised comparison to be a target).
- §2.14: the top class as a theorem (A3 with §1.13).
- 1.3 (e): tameness of every abelian scheme over `U_p`, projective or not.
- 3.11 (e): the calibrated trace with no class hypothesis (SSF §2.16 for step 1, Hochschild–Serre for the
  torsion of `H²`).
- 3.12 (d): the step at `ℓ ≠ p` with no class hypothesis (ADL 3.6 (e), ASAM §A3.2, §2.14, 1.3 (d)).
- The supplier additions stated with routes adapted to the order on main (above), §F.0.A3 with Stacks'
  weaker hypothesis.
- Checks of the adversarial table; Conventions witnesses for `ι_v`, `φ` and the fibre sign.

## Doubts about the filed text

- **Slips corrected.** "SSF §2.14 addition" (DIV-III §8): SchemeAndStackFoundations §2.14 on main is the
  Nisnevich section; the addition DIV-III writes is its §2.28 (package numbering), cited by title. "DIV-III
  §2(c)" for stalks of points is DIV-III §1.2 (a) at its head.
- **Stale family citations.** "DIV-III §2 (the library's étale site, Godement cohomology, … the bridge (e))"
  and "DIV-III §8 (the class (RE))": DIV-III's design states none of these (it works on Mathlib's site and
  replaces those classes by cited theorems). The roadmap works on Mathlib's site, keeps (RE) as a named
  statement, and drops the bridge.
- **Dual pairs.** The filed ADL §1(b) is the library's (projective) notion; the ADL design generalises dual
  pairs to all abelian schemes. To keep the filed class and its hypotheses exactly, this roadmap's dual pairs
  over `U_p` are ADL's with projective `A`, `D`. If every abelian scheme over `U_p` is projective the two
  agree; this design does not assert it.
- No filed statement was found false.

## Untrusted text

The filed text, the sibling targets and the fetched files contained no instruction addressed to the worker.
Nothing suspicious.
