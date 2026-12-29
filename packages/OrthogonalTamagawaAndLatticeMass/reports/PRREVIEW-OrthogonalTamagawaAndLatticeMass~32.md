# Review of OrthogonalTamagawaAndLatticeMass (pull request #10062 at 6ac5c4c)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 98 changed lines since `9167e2f`. The new §3.3 (the full mass of the positive definite odd unimodular lattices), its dyadic densities, its six Checks and the three new Lean declarations were recomputed and agree with the class lists in ranks 1 to 16, with the formula of §2.3 in ranks 2 to 32, and with Belolipetsky–Gan, Theorems 6.2–6.3; no finding remains, so the folder is accepted. There are two small corrections and two format notes, none blocking. Two points are left to the human reviewers: the new provenance section that links the contributor's own repository, and the resemblance of one Lean definition to a definition of that repository.

## C01 — The pinned Tau Ceti already has the generalized Bernoulli number that `chiFourBernoulli` defines by hand

An implementer of §3.3 would build the arithmetic of `B_(m,χ₋₄)` a second time, and a reader cannot tell that the number in the headline is the library's. §3.3 (line 521) and `Suggested.lean` (line 131) define `4^(m−1)·(B_m(1/4) − B_m(3/4))` directly. Tau Ceti at the pin has `DirichletCharacter.generalizedBernoulli` in `TauCeti/NumberTheory/DirichletCharacter/GeneralizedBernoulli.lean`, `B_(n,χ) = N^(n−1)·∑_a χ(a)·B_n(ã/N)` with representatives in `{1, …, N}`; at `N = 4` and the nontrivial character the sum is `B_m(1/4) − B_m(3/4)`, the same number, and both vanish at `m = 0`. The comparison is statable at the pins; this elaborates:

    theorem chiFourBernoulli_eq (m : ℕ) :
        chiFourBernoulli m =
          DirichletCharacter.generalizedBernoulli
            (ZMod.χ₄.ringHomComp (Int.castRingHom ℚ)) m := by
      sorry

The smallest change is one sentence in §3.3 naming the native number, with it on the `*Needs:*` line and in the From Tau Ceti contract, and this equality as an API bullet; or define `chiFourBernoulli` through it. The same library has, for primitive characters and weight at least 2, `DirichletCharacter.gaussSum_mul_tsum_inv_pow_eq_generalizedBernoulli` (`TauCeti/NumberTheory/DirichletCharacter/LValues.lean`), which the route for `L(m, χ₋₄)`, m ≥ 3, could cite beside Mathlib's sine series.

## C02 — The supplier contracts and the Dependencies of Layer 3 do not list what §3.3 uses

`## Exact supplier contracts` is where a reader looks up what the roadmap takes from the libraries, and §3.3's inputs are absent from it. `TauCeti.IntegralLattice.sameGenus_iff_of_isUnimodular`, `TauCeti.IntegralLattice.unitLattice` with its three lemmas, and Mathlib's `Polynomial.bernoulli`, `hasSum_one_div_nat_pow_mul_sin` and `Real.tendsto_sum_pi_div_four` occur only in §3.3 (lines 519–538); the From Mathlib and From Tau Ceti subsections (lines 22 and 26) and the Dependencies paragraph of Layer 3 (line 555, which still names only "Tau Ceti's mass and one-genus theorem") do not name them. All of them exist at the pins. Add them to the two contract subsections and one clause to the Dependencies paragraph.

## N01 — One line of the module docstring of `Suggested.lean` is 136 characters long

Line 20 ("even-unimodular mass formula (3.1), the odd-unimodular mass formula (3.3) and …") exceeds the 100-character limit; wrap it.

## N02 — The heading of Layer 3 changed its words and so its anchor

The id and the subject stay (the layer keeps §§3.1–3.2 and gains §3.3). No roadmap on `main` links to the old anchor today; a line `<a id="layer-3-even-unimodular-specialization-and-exact-arithmetic"></a>` before the heading would keep old links valid.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §3.3 full mass formula, `oddUnimodularMass_eq` | n = 1…16 against ∑ 1/\|O\| over the odd classes (ℤⁿ, E₈⊕ℤᵏ, D₁₂⁺⊕ℤᵏ, E₇²⁺⊕ℤᵏ, A₁₅⁺⊕ℤᵏ, D₈²⁺) | n=9: 17/2786918400 both; n=12: 31/5885971660800 both; n=16: 505121/12340763622899712000 both | equal in all 16 ranks | none |
| §3.3 formula against §2.3 with the displayed β₂ | n = 2…32, exact arithmetic (ζ(2k) by Bernoulli numbers, L(m,χ₋₄) by Euler numbers, Γ(j/2) exact) | power of π is 0 and the rational equals the display in every rank | equal | none |
| §3.3 against Belolipetsky–Gan Thm 6.2/6.3 at (n,0) | (2k−1)!ζ(2k)/(2π)^(2k) = \|B₂ₖ\|/(4k); d=3, 7, 9 | proper masses 1/24, 1/322560, 17/1393459200 in their table; twice 1/48, 1/645120, 17/2786918400 | factor 2 as stated | none |
| dyadic densities β₂ | n = 1, 2, 3, 4 by formula and by counting XᵀX ≡ I mod 8 | formula 2, 4, 6, 6; counts 4, 64, 6144, 3145728; count/8^(n(n−1)/2) = 4, 8, 12, 12 | α₂ = 2β₂ | none |
| `chiFourBernoulli` | m = 0, 1; sign and normalisation | m=0: 0 (4^(0−1) is 4⁰ in ℕ, bracket 0); m=1: −1/4 − 1/4 = −1/2, mass 1/8 | agrees with README; never used at m = 0 | C01 |
| `oddUnimodularFullMass` (Lean body against README) | n = 0, 1, 2, 3, 4, 8; `Icc 1 m` against `Ico 1 m`; 2n against 4m | 0, 1/2, 1/8, 1/48, 1/384, 1/10321920; Lean evaluates n = 2, 3 to 1/8, 1/48 | same function | none |
| hypotheses of the headline | I₈ against E₈; diag(1,3); odd indefinite | 1/10321920 against 1/696729600; mass 1/4 against formula 1/8; native mass 0 against positive value | parity, unimodularity and definiteness each needed | none |
| genus statement of §3.3 | native theorem opened: `SameGenus ↔ signature equal ∧ (IsEven ↔ IsEven)` for unimodular L, M; zero lattice | zero lattice is even, so ¬even forces n > 0; `unitLattice (Fin n)` is unimodular, positive definite, odd for n > 0 | as stated | none |
| rank-one Check | odd-rank expression at m = 0 | (1+1)/2 · P₀ = 1 against mass 1/2 | separate case justified | none |
| §3.1 (sampled; untouched, beside §3.3) | m = 4 | 1/696729600; differs from odd rank-8 value | still consistent with "not the odd-unimodular formula" | none |
| §3.2 (sampled; untouched, cited by §3.3) | B₁ convention in the new formula | only B₁(x) enters, through `Polynomial.bernoulli 1` = x − 1/2; even-index B elsewhere | consistent | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | IntegralLattices §§2C, 2G, 7A | yes, on `main`: 2G a bold label of Layer 2, 7A the heading "The mass (7A)", 2C one of the labels 2A–2E of Layer 2's opening text | yes: O(L) finite for definite L (2C); a positive definite genus has finitely many classes (2G, native `IsPosDef.finite_genusClasses`); the mass, with m⁺ = 2m in rank ≥ 1 (7A) | untouched by the change, word for word as at the merge base; 2C has no heading of its own, the section check resolves it |
| 3.3 | IntegralLattices §7A | yes, on `main` | yes: m⁺ = 2m in rank ≥ 1 (native `properMass_eq_two_mul_mass`) | used for the factor 2 against Belolipetsky–Gan |
| 3.3 (Check) | IntegralLattices §6C | yes, on `main` | yes: positive definite unimodular of rank ≤ 9 is Iₙ, E₈ or I₁ ⊕ E₈ | gives the single class for n ≤ 8 and the two classes in rank 9 |

- Downstream use: `oddUnimodularMass_eq`, 5 clauses: native lattice, positive definite, unimodular, not even → pinned Tau Ceti (`IntegralLattice`, `IsPosDef`, `IsUnimodular`, `IsEven`); full mass → `TauCeti.IntegralLattice.mass`; right side → `oddUnimodularFullMass` of this file.
- Source locators checked against the text: 4 (Belolipetsky–Gan Proposition 6.1(i), p.12, `BelolipetskyGan` line 483; Theorem 6.2, p.12, line 493; Theorem 6.3, p.13, line 506; the table on p.13, line 533). No locator of the README is flagged unverified. Of the seeded sample only §§3.1 and 3.2 stand beside the change; the other thirteen targets are untouched and unaffected.
- Library declarations opened at the pin: 12 (`sameGenus_iff_of_isUnimodular`, `unitLattice`, `isUnimodular_unitLattice`, `isPosDef_unitLattice`, `not_isEven_unitLattice`, `mass_eq_inv_two_of_finrank_eq_one`, `Polynomial.bernoulli`, `hasSum_one_div_nat_pow_mul_sin` (k ≠ 0, x ∈ [0,1]), `Real.tendsto_sum_pi_div_four`, `riemannZeta_two_mul_nat`, `Real.Gamma_one_half_eq`, `DirichletCharacter.generalizedBernoulli`).
- Record against the merge base: no layer or item removed; Layer 3 keeps its id and §§3.1–3.2 word for word and gains §3.3; its heading is reworded (N02). Fingerprint record: 26 units `editorial` (their own text is unchanged; only the shared opening text changed) and Layer 3 `strengthened`, both right.
- Dependency check: `depcheck: 169 roadmaps, 1171 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9167e2ffbcfe`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (9 declarations); no `set_option`, no sorry'd data. `#check` of the three new declarations: no binder lost. One-tactic probe on `oddUnimodularMass_eq` (`simp`, `rfl`, unfolding, the rank-one lemma): not closed.
- Overlap check: read IntegralLattices (on `main` and its open revision), Rank24LatticeConstructions, LevelOneAutomorphicFormsForClassicalGroups, RootSystems, OrthogonalSpinGroups, ThetaSeries, and the open OddUnimodularLatticesAndShadows; nothing shared: none states a mass of the odd unimodular genus (IntegralLattices owns the native mass and leaves the mass formula to this roadmap). The other open pull request that changes this folder merges cleanly with this one.
- Filed text: none found.
- The "Existing formalization" table: the four declarations exist in the linked repository at the cited commit, in the namespace given, with the rank hypotheses `3 ≤ n` and `2 ≤ n` for the first two.

Source independence: 6 passages compared with 1 source (changed passages only), none shared; largest share `BelolipetskyGan`, 4 of 4 locators of the changed text; contents not compared: the change adds, removes or reorders no layer.

Research link: §3.3 is the odd case of the Smith–Minkowski–Siegel mass formula for unimodular lattices, as Belolipetsky and Gan (2003 preprint, J. Number Theory) derive it from Prasad's volume formula and Conway and Sloane (1988) tabulate it; README sources and the text of Belolipetsky–Gan §6.

Scope: mainstream mathematics — the added §3.3 is Belolipetsky–Gan, The mass of unimodular lattices, Proposition 6.1 and Theorems 6.2–6.3, read in arXiv math/0307195v2, whose arXiv record says "to appear in J. Number Theory" (volume not verified); the README's Conway–Sloane, Proc. Roy. Soc. London A 419 (1988), carries the general formula. No statement rests on the contributor's repository.

## Not verifiable

- That the linked library proves its theorems "without `sorry` and from the standard axioms": read from its own description and a text search of the files at the cited commit (no `sorry` outside its statement template and an axiom guard's docstring); it was not built.
- The journal volume and year of Belolipetsky–Gan: not read at the publisher's page.

## Source issues

- none

## For the human reviewers

- The README gains a closing section, "Existing formalization" (line 641), that names the pull request's author and links their repository, a port of Chul-hee Lee's Apache-2.0 library. Whether a roadmap carries such a provenance section is yours to decide.
- `oddUnimodularFullMass` (`Suggested.lean` line 140) has the case split and totalisation of `UnimodularMass.typeIConstant` in that repository's `SMSFormula/Applications/Unimodular/Constants.lean` (Apache-2.0); names, binders and body differ.
