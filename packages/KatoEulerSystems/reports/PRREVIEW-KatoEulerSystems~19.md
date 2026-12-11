# Review of KatoEulerSystems (pull request #5337 at 1f9774c)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 399 changed lines since `45dc7df`. I read the new sections 0.0, 3a.1–3a.4 and 4.0, the retitled 3.1 and every pointer the change redirects, against Kato's text at its locators and against each supplier section they cite. The reciprocity layer 3a matches Kato §§9–11 statement by statement, and the formula of 3a.1 agrees with LocalExplicitReciprocity §LER.2.2 at `h = 2` up to the sign the text itself flags. Three findings block: moving the classes here closes a loop of three roadmaps through CompletedCohomologyAndLocalGlobalCompatibility; section 4.0 is listed as a need of the very sections its own proof uses; and the CM clause of 4.0 rests on inputs that only a consumer of this roadmap states. There are six small corrections and two format notes; one licence question is left for a human.

## R01 (P2) — With PadicFamilies now a consumer, this roadmap, CompletedCohomologyAndLocalGlobalCompatibility and PadicFamilies supply each other in a loop

The stated aim of the move is that supply runs from the single-form theory to the family theory. It does not yet: no order of the three roadmaps puts every supplier before its consumer, so neither the merge order nor an implementer working roadmap by roadmap can place them.

The three edges, each read at this head and on `main`: section 2.3 here needs CompletedCohomologyAndLocalGlobalCompatibility §2.6 (its *Needs:* line, and "coefficient lattice … from CompletedCohomologyAndLocalGlobalCompatibility §2.6" in its first paragraph); that roadmap's §3.5a and three later sections need "PadicFamilies §§2.4–2.10" for the eigencurve charts; and PadicFamilies §§4.0.1–4.0.3 at this head read "*Needs:* KatoEulerSystems §0.0", "§§3a.3–3a.4", "§4.0". Before the change the first two edges pointed the same way as the third. A second loop of the same kind runs through the supplier contracts: `### From EllipticCurveModularityPartII` (line 3366) still lists that roadmap as a supplier, and its §6.0e needs "PadicFamilies §§4.0.1–4.0.3 for the raw classes, raw reciprocity and CM comparison", which are now pointers to §§0.0, 3a.3–3a.4 and 4.0 here. Section by section nothing is circular (CompletedCohomologyAndLocalGlobalCompatibility §2.6 does not use the eigencurve, and no *Needs:* line here cites EllipticCurveModularityPartII), so the defect is one of ownership, not of proof.

The second loop has a one-line repair: move the EllipticCurveModularityPartII entry out of Exact supplier contracts into Scope and ownership, where line 3079 already says the same, and list its §6.0e under Downstream consumers. The first needs a choice, and it is the author's: for instance let the family sections that consume this roadmap (PadicFamilies §§4.0, 4.5–4.8) live in a roadmap later than this one, or take the full-level classes of 2.3, which are the only user of the completed-homology comparison, out of this roadmap into one that follows both. Whichever is chosen, the description should name the resulting order.

## R02 (P2) — Section 4.0 is listed as a need of the sections its own proof uses, and its *Needs:* line names none of them

As one unit with one *Needs:* line, 4.0 cannot be built before 4.3, 5.1 or 7.2, which each list it, nor after them. An implementer following the lines is stuck.

4.0 states three things with different inputs. (a) The geometric zeta submodule is non-torsion: this needs the nonvanishing of 4.2, as 4.2 itself says ("the conclusion that the geometric zeta submodule is non-torsion is §4.0"), and 4.2 is not on the line. (b) The rank, torsion and height-one inequality for admissible non-CM pairs: Kato proves these in 13.8–13.14 from his Theorem 13.4, whose hypotheses are 4.1 and whose passage to Rubin's bound is 4.3 with EulerSystemsAndKolyvaginSystems §§8.37–8.38; but 4.3 and 4.4 list §4.0 as a need, and the line of 4.0 cites only §§2.5, 8.2, 8.6–8.7 there, which state hypotheses and the index, not the "derivative and singular–unramified comparison" the text says that roadmap supplies. (c) The ordinary Selmer bound (Kato Theorem 17.4): its proof in 17.13, pp. 279–280, uses 12.4, 12.5(2)–(4) and 16.6, that is 4.4, 5.1–5.3, 7.1–7.2 and the regulator comparison 6.2–6.4 here, while 5.1, 7.2 and 7.4 list §4.0. On `main` this text stood in another roadmap, so the circle was not visible; here it is. The first paragraph also still says the Kolyvagin derivative relations and the singular/unramified comparison are "proof targets here", against the third paragraph, which takes them from the supplier.

The smallest repair keeps the text and separates the clauses: give (a), (b) and (c) each its own *Needs:* line ((a): 0.0, 2.0–2.1, 3.3, 3a.4, 4.2; (b): (a), 4.1, 4.2a, 4.3 and §§8.37–8.38 of the supplier; (c): 4.4, 5.1–5.3, 6.2–6.4, 7.1–7.2, SelmerIwasawaCohomology §2.8, ModularSymbolsPadicLFunctions §§1.1, 2.5), make 4.3, 4.4 and 5.1 cite the non-torsion clause only, and drop "as proof targets here". Moving paragraph (c) to Layer 7 beside 7.4 as a unit of its own would do the same more plainly, if PadicFamilies §4.0.3 is repointed with it.

## R03 (P2) — The CM clause of 4.0 rests on Rubin's bound and Kato's elliptic-unit comparison, which only a consumer of this roadmap states

4.0 asks to "include the CM case through its induced-character decomposition and the corresponding elliptic-unit argument", and 4.1, 4.4 and 7.2 point to it for every CM statement. No section here states that argument and the *Needs:* line cites none.

Kato's proof (15.15–15.17, p. 265) uses three inputs: Rubin's theorem on the elliptic-unit Euler system (Kato's Theorem 15.2, p. 251), the descent from the ray tower to the cyclotomic one (Lemma 15.13 and 15.14, p. 264), and the identification of the elliptic zeta element with the modular one ((15.12.2) and (15.16.1)). On `main` these are stated in ModularIwasawaMainConjecturesPartII §§7.5–7.9 and 8.4, and that roadmap takes "the torsion and torsion-free rank-one results of KatoEulerSystems §4.4" as its input (its §7.8), which 4.4 here takes from §4.0. So the CM torsion statement is handed from 4.0 to 4.4 to that roadmap and back. Scope and ownership meanwhile excludes "the CM main conjecture beyond the elliptic-unit input that §4.0 uses" without saying what that input is.

Either state the input in 4.0 as its own targets with their locators (Rubin's bound in the form of Kato 15.2 and 15.6, the descent of 15.13–15.14, the comparison (15.12.2), with NonordinaryCMSpecialValues §2.6 for the reciprocity law of the elliptic units) and say how they differ from ModularIwasawaMainConjecturesPartII §§7.5–7.9; or restrict 4.0, 4.4 and 7.2 to non-CM forms and name that roadmap as the owner of the CM statements, which then no longer cites §4.4 for them.

## C01 — Two "there" lost their roadmap when the PadicFamilies citations became §0.0

In 2.1 (lines 653–655) "the p-level trace relation of §0.0. It is the relation of the conductor presentation of §2.4(a) there" and in 2.3 (line 780) "the Chern and transfer compatibilities of §0.0 and the compatibility of the moment map with traces in §2.6 there" now read as sections of this roadmap, which has no §2.4(a) or §2.6. They are EulerSystemsAndKolyvaginSystems §2.4(a) and CompletedCohomologyAndLocalGlobalCompatibility §2.6; name them.

## C02 — Section 0.1 uses "the uniqueness clause of §0.0", and §0.0 has none

0.1 (line 183 and its *Needs:* line) derives the smoothing identity from uniqueness of the theta unit. §0.0 lists the divisor, the norm identity and the Tate coefficient as properties and says that "fixing only the divisor does not fix the scalar", but never says that divisor and norm invariance together determine the unit (Kato 1.3, p. 121). One clause in §0.0 would supply it.

## C03 — Section 5.6 now cites the labelled law §3a.4, but its classes are two-index classes

The full-level classes of 2.3 are moments of the `c,c` symbols on the full-level tower; no label ξ or pushforward of 2.0 enters. The reciprocity 5.6 transports is the two-index law, so the *Needs:* line (line 2111), which on `main` cited the two-index section, should read §3a.3.

## C04 — §0.0 asks for the symbol on `Y(M,N)` for `M, N ≥ 1`, where Layer 1 says none exists at `M = 1`

§0.0: "For `M,N ≥ 1`, `M + N ≥ 5` … construct the ordered Beilinson symbol from the two units on the two-index level curve". Layer 1 (lines 384–385): at `M = 1` the index is `(0,0)`, "where no Siegel unit is defined". Kato's range `M, N ≥ 1` (8.1.1, p. 180) is that of the p-adic class, built from the symbols at levels `(Mpⁿ, Npⁿ)`, `n ≥ 1` (8.4, p. 182). Say so: the symbol for `M, N ≥ 2`, the class for `M, N ≥ 1` through the tower.

## C05 — The description leaves out two things a reader of the other roadmaps needs

It does not say that this folder drops PadicFamilies as a supplier and gains AlgebraicModularFormsAndSerreWeights and LocalExplicitReciprocity, nor that Layer 0 and section 3.1 are retitled. And six roadmaps the pull request does not touch still name PadicFamilies §§4.0.1–4.0.3 as owner (AutomorphicCongruences, BeilinsonFlach, EllipticCurveModularityPartII, ModularIwasawaMainConjecturesPartII, and the untouched lines of ModularIwasawaMainConjectures and NonordinaryCMSpecialValues, for instance "remain owned by PadicFamilies §4.0" in the former). The citations still resolve through the pointers, but EllipticCurveModularityPartII declares two contracts on PadicFamilies §§4.0.1–4.0.2 for the labelled classes and their reciprocity, which are §§2.0 and 3a.4 here; the description should say these are left for a later change, and Downstream consumers should list that roadmap's §6.0e.

## C06 — Nine other open pull requests change this README and conflict with this head; no order is stated

Eight are tree-wide renumbering or publishing changes. The ninth, "Close 21 declared supplier gaps, mostly of the Iwasawa theory…" (#5277), adds a section 4.10 after 4.7 and rewrites the scope sentence on EllipticCurveModularityPartII that this change deletes. Whichever merges second is rebased on the other; the description should say which, and keep 4.10 and its downstream line.

## N01 — The new sections write indices in TeX form inside code spans

`θ_{1,n}(e_{1,n})` in 3a.1 and `{}_{c,d}z^{(p)}_{1,N,m}(k,r,r′,ξ,S)` in 3a.4, where the rest of the README writes `c,d-z^(p)_(1,N,m)`; a reader searching for the class of 2.0 does not find it in 3a.4.

## N02 — The new reference stands above the sentence that introduces the list

Kato's 1999 paper is entered before "All statements here are paraphrases…" (line 3401) and without the locators used (Theorem 4.3.1 and §4.2.6); it belongs after the entry for the 2004 paper.

## Questions for the author

- 3a.1 says the general theorem carries `(−1)^(h−1)`, so `−1` at `h = 2`, while Kato's Proposition 10.12 has no sign and calls itself a special case. Which normalization absorbs the sign: the determinant isomorphism of Kato 1999 §4.2.6 against (10.9.3), or the order of the two units? I could not read the 1999 paper (no open copy), so I could not check that the comparison asked for is one that can hold.

## Verified sound

| statement | instances tried | values computed (each side) | result |
|---|---|---|---|
| 0.0, divisor of the theta unit | c = 5 | at 0: 25 − 1 = 24; at nonzero 5-torsion: −1; degree 25 − 25 = 0 | consistent with Check 1 and Conventions |
| 0.0, total twist | k = 2, r = 1; general | 2 − r + (k − 2) = k − r; gives 1 | agrees with Conventions |
| 0.0, conductor factor | k = 2, r = 1 | ℓ^(−r) = ℓ⁻¹, ℓ^(k−1−2r) = ℓ⁻¹: `1 − A/ℓ + B/ℓ`; bad prime `1 − A/ℓ` | Kato 8.7(2), p. 184: same two cases, ℓ ∤ Mpcd |
| 0.0, range of M, N | M = 1 | Kato 8.1.1: M, N ≥ 1 for the class; symbol at (Mpⁿ, Npⁿ); Layer 1: no unit at (0,0) | see C04 |
| 0.1 pointer to §0.0 | c = 5, 7 | 24 against 48; uniqueness used, not stated in §0.0 | see C02 |
| 3.1, dual exponential | 1 ≤ i ≤ k−1 | PadicHodgeRegulators §1.4: H¹(K,V) → Fil⁰D_dR(V); for V(i): F^iD; Kato (9.4.1) same range | holds |
| 3a.1, field 𝒦 | p ∤ MN | Kato 10.6: same ring, residue field 𝔽_p(ζ_N)((q^(1/M))), p-basis of one element; LER.2.1 predicts h − 1 = 1 | holds |
| 3a.1, formula | h = 2, s = (k−j−1, j−1); k = 2, j = 1 | LER.2.2: −p^(−mk)/(k−2)!·∏; Kato 10.12: +p^(−km)/(k−2)!·D^(k−j)·D^j; weight two: p^(−2m)·D·D | equal up to the flagged sign; see question |
| 3a.2, square | r′ in 1..k−1 | Kato (10.9.5): top H² → M_k(X(Mp^m,Np^m)) ⊗ ℚ_p, bottom (10.9.1) to O(Y_m); Prop. 11.7 | as stated |
| 3a.3, hypotheses | (r,r′) = (k−2,k−1) | Kato 9.5: one of r, r′ = k−1, prime(M) ⊂ prime(N), M ≥ 2 in that case; factors 1, linear, quadratic | same statement |
| 3a.3, Check 2 | k = 2, r = 1 | p^(−r) = p⁻¹ and p^(k−1−2r) = p⁻¹ | true |
| 3a.3, route | r = k−1; r′ = k−1 | Kato 10.13 uses 10.12; 10.14–10.17 the other case; 10.11 reduces 9.5 by 4.3, 4.4, 8.7 and injectivity | as stated |
| 3a.4, auxiliary level | ξ = a(A): (M,L); ξ ∈ SL₂(ℤ): (L,L) | prime(M) = S ∋ p so p divides M: factor 1, M ≥ 2; M divides L; L ≥ 4, resp. L ≥ 3 | conditions of 3a.3 hold; Kato 9.6–9.7 |
| 4.0, rational bound | height-one 𝔭 not over p | Kato 12.5(3): H² ≤ H¹/Z + H²_loc; exception (12.5.1) k = 2, not potentially good | same; stated for the geometric module |
| 4.0, integral clause | p = 2 | Kato 12.5(4): p ≠ 2 and SL₂(ℤ_p) in the image over ℚ(ζ_(p^∞)) | same hypotheses |
| 4.0, ordinary clause | proof inputs | Kato 17.13: 12.4, 12.5(2)–(4), 16.6, 17.11 | needs Layers 5–7; see R02 |
| 4.0, CM clause | proof inputs | Kato 15.15–15.17: Theorem 15.2 (Rubin), 15.13–15.14, (15.12.2), 13.5 | none stated or cited here; see R03 |
| 4.2 pointer to §4.0 | — | 4.0 states non-torsion of the geometric module | resolves; dependency see R02 |
| 7.2 and 4.4 pointers | pages | 15.13–15.14 p. 264, 15.15–15.17 p. 265, 17.4 p. 273 | locators correct |
| 5.3 | r in 1..k−1 | dual exponential of 3.1; labelled law 3a.4 = Kato 9.6–9.7; statement = Kato 12.5(1) | consistent |
| 5.6 Needs | class of 2.3 | `c,c` two-index symbols; law used is 9.5 | see C03 |
| `ellipticCyclotomicFiniteGeneration`, `ellipticCharacterPoints_finite` (unchanged) | m = 1 | adjoined set {1}, field ℚ: Mordell–Weil; χ trivial: E(ℚ) finite when F(1) ≠ 0 | consistent with 7.3, 7.9 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.0 | ModularCurvesPartII §§3.1–3.5, 5.17, 14.1–14.4a | yes, main | yes: level stacks, elliptic opens, weight coefficient systems | |
| 0.0 | AlgebraicModularFormsAndSerreWeights §6.2 | yes, main | yes: attachment with arithmetic Frobenius polynomial | convention transport stated in 0.0 |
| 0.0 | SelmerIwasawaCohomology §3.15 | yes, main | yes: étale cohomology of S-integers against `G_(F,S)` | |
| 0.0 | SchemeKTheoryOperations §§2.2–2.4, 3.6 | yes, main | yes: pullback, transfers, projection formula, unit loops | |
| 0.0 | K2SymbolsBrauer §§6.4, 6.7–6.9 | yes, main | yes: Steinberg symbol, identity, skew-symmetry | |
| 3.1 | PadicHodgeRegulators §1.4 | yes, main | yes: dual exponential into Fil⁰D_dR on a general base | |
| 3a.1 | LocalExplicitReciprocity §§LER.1.1–LER.1.2, LER.2.1–LER.2.2 | yes, this pull request | yes: periods, regulator, formula with sign (−1)^(h−1) | new folder of the same pull request |
| 3a.1 | AlgebraicModularFormsAndSerreWeights §§1.6–1.7 | yes, main | yes: Tate-chart basis, Kodaira–Spencer isomorphism | |
| 3a.1 | PadicHodgeRegulators §1.4 | yes, main | yes | perfect-residue comparison |
| 3a.2 | AlgebraicModularFormsAndSerreWeights §6.1 | yes, main | yes: filtered logarithmic de Rham comparison | |
| 3a.2 | ModularCurvesPartII §§6.1, 14.1–14.4 | yes, main | yes | |
| 3a.3 | ModularCurvesPartII §§6.1–6.2, 9.1–9.2 | yes, main | yes: degeneracy maps, diamond operators | |
| 3a.3 | ModularForms Layer 0 | yes, main | yes: character Eisenstein series | |
| 4.0 | EulerSystemsAndKolyvaginSystems §§2.5, 8.2, 8.6–8.7 | yes, main | partly: hypotheses and index only | bound is §§8.37–8.38; R02 |
| 4.0 | SelmerIwasawaCohomology §§2.8, 3.0–3.2 | yes, main | yes: Greenberg condition, Iwasawa cohomology, Shapiro | |
| 4.0 | ModularSymbolsPadicLFunctions §1.1 | yes, main | partly: period lines; the p-adic L-function is its §2.5 | R02 |
| Downstream consumers | PadicFamilies §§4.0, 4.5–4.8 | yes, this head | yes: §§4.0.1–4.0.3 point here | loop, R01 |
| 0.1 | ModularCurves §§2A, 5B | yes, main: its table of former layer ids maps them to 2.1 and 5.2 | by subject: multiplication maps and their degree; full ordered bases with fixed pairing | item as on main |
| 0.1 | ModularCurvesPartII §§3.14, 8.1–8.5 | yes, main | by subject: open uniformization at the level; generic models, function fields, descent | item as on main |
| 0.2 | ModularCurves §5B | yes, main, as 5.2 by the same table | by subject: full ordered bases with fixed pairing | item as on main |
| 0.2 | ModularCurvesPartII §§5.12, 5.15 | yes, main | by subject: cyclotomic structure of `X_H`; level maps between coarse curves | item as on main |
| 0.3 | ModularCurvesPartII §§3.14, 4.8, 5.8(c), 5.11, 6.1–6.2 | yes, main | by subject: Tate and analytic cusp parameters, cusps of `X_H`, compact comparison, cusp ramification | item as on main |
| 0.4 | ModularCurvesPartII §§3.15, 4.5, 9.1 | yes, main | by subject: compactified level maps and degrees, diamond operators, degeneracy maps | item as on main |
| 1.1 | EtaleCohomologyFoundations §0.8 | yes, main | by subject: proper supports and finite traces | item as on main |
| 1.1 | SchemeKTheoryOperations §§2.2–2.4 | yes, main | yes: pullback, transfers, base change and projection formula | read for 0.0 |
| 1.1 | K2SymbolsBrauer §6.9 | yes, main | yes: skew-symmetry and the symbol of a unit with itself | read for 0.0 |
| 1.1 | ModularCurvesPartII §§3.15, 5.15–5.16, 9.12 | yes, main | by subject: level maps, coarse quotients, finite-coefficient étale correspondence traces | item as on main |
| 1.1 | Polylogarithms §5.13 | yes, main | by subject: curve complexes, tame symbols, unramified regulators | item as on main |
| 1.2 | ModularCurvesPartII §§9.1–9.2, 9.12 | yes, main | yes for 9.1–9.2 (read for 3a.3); 9.12 by subject | item as on main |
| 1.2 | EtaleCohomologyFoundations §0.8 | yes, main | by subject: finite traces | item as on main |
| 1.2 | Polylogarithms §5.13 | yes, main | by subject: tame symbols | item as on main |
| 2.0 | ModularCurvesPartII §§3.15, 5.12, 5.15–5.16, 8.1–8.5, 9.12, 14.1 | yes, main | by subject; 14.1 (weight coefficient systems) read for 0.0 | item as on main |
| 2.0 | EtaleCohomologyFoundations §0.8 | yes, main | by subject: finite traces | item as on main |
| 2.0 | ArithmeticGaloisDuality §D7.3 | yes, main | by subject: admissible coefficients and continuous cochains | item as on main |
| 2.0 | AutomorphicGaloisRepresentations §§1.5–1.6 | yes, main | by subject: rank-two newform realisation, integral newform structures | item as on main |
| 2.1 | EulerSystemsAndKolyvaginSystems §§2.1–2.2, 2.4 | yes, main | by subject: Euler polynomials, module of Euler systems, conductor-indexed presentations | item as on main |
| 2.1 | AutomorphicGaloisRepresentations §§1.5–1.6 | yes, main | by subject: newform quotient and lattices | item as on main |
| 2.1 | SelmerIwasawaCohomology §§3.5, 3.15 | yes, main | 3.15 yes (read for 0.0); 3.5 by subject: universal norms unramified away from `p` | item as on main |
| 2.2 | ModularCurvesPartII §§9.1–9.2, 14.1, 14.8 | yes, main | 9.1–9.2, 14.1 yes; 14.8 by subject: Hecke operators with relative coefficients | item as on main |
| 2.2 | AutomorphicGaloisRepresentations §§1.2, 1.5 | yes, main | by subject: parabolic realisations, newform realisation | item as on main |
| 2.3 | CompletedCohomologyAndLocalGlobalCompatibility §2.6 | yes, main | yes: completed homology with coefficients recovers classical cohomology | read for R01 |
| 2.3 | ModularCurvesPartII §§9.1–9.2, 14.1 | yes, main | yes | read for 0.0 and 3a.3 |
| 2.3 | SelmerIwasawaCohomology §§3.1, 3.5 | yes, main | 3.1 yes (read for 4.0); 3.5 by subject | item as on main |
| 3.1 | ModularCurvesPartII §§6.1, 14.1–14.4 | yes, main | yes: compact comparison, parabolic cohomology, change of level | read for 3a.2 |
| 3.1 | AutomorphicGaloisRepresentations §§1.5, 4.5 | yes, main | by subject: newform realisation, coefficient-prime comparison | item as on main |
| 3.2 | ModularCurvesPartII §§3.14, 6.1 | yes, main | 6.1 yes; 3.14 by subject | item as on main |
| 3.2 | ModularForms Layer 0 | yes, main | yes: character Eisenstein series | read for 3a.3 |
| 3.3 | ModularForms §§8.0, 10D, Layers 7 and 9 | yes, main | by subject: arithmetic forms, level uniformisation, L-series convergence, newform twists | item as on main |
| 3.3 | ModularCurvesPartII §9.2 | yes, main | yes: diamond operators | read for 3a.3 |
| 3.3 | ModularCurves §5.1a | yes, main | by subject: multiplicative level and `Y_μ(N)` | item as on main |
| 3.3 | ModularSymbolsPadicLFunctions §§0.7, 1.1 | yes, main | 1.1 yes: period lines (read for 4.0); 0.7 by subject: period symbols, Eichler–Shimura | item as on main |
| 3.3 | AutomorphicGaloisRepresentations §§1.2, 1.5 | yes, main | by subject | item as on main |
| 3.4 | ModularCurvesPartII §§6.1, 9.1–9.2, 14.1, 14.12 | yes, main | yes but 14.12, by subject: modular symbols and the geometric lattice | item as on main |
| 3.4 | ModularForms Layer 7 | yes, main | by subject: L-series convergence | item as on main |
| 3.4 | Polylogarithms §5.13 | yes, main | by subject: unramified regulators | item as on main |
| 3a.1 | Kato §§10.1–10.9 | not a roadmap: the source locator Kato2004 §§10.1–10.9 | — | locators checked in the source |
| 4.1 | AutomorphicGaloisRepresentations §§1.5–1.6, 4.8, 7.5 | yes, main | by subject: irreducibility, Ribet–Momose large image | needs line and section as on main |
| 4.1 | ModularForms Layer 9 | yes, main | by subject: newform invariants and twists | as on main |
| 4.2 | ModularForms Layers 7 and 9 | yes, main | by subject | needs line as on main; only a pointer in the text changed |
| 4.2 | AutomorphicGaloisRepresentations §7.2 | yes, main | by subject: purity of the family | as on main |
| 4.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes, main | by subject: Rankin–Selberg nonvanishing on the boundary, the title the item quotes | as on main |
| 4.2 | GL2AutomorphicRepresentationsAndTransfer §R16.5.3 | yes, main | by subject: classical and unitary L-function normalization | as on main |
| 4.3 | EulerSystemsAndKolyvaginSystems §§2.5, 8.2, 8.6, 8.7, 8.37–8.38 | yes, main | yes: twists, Rubin's hypotheses, `ind_Λ`, the two divisibilities | read for R02 |
| 4.3 | SelmerIwasawaCohomology §3.2 | yes, main | yes: Shapiro's lemma | read for 4.0 |
| 4.4 | SelmerIwasawaCohomology §§3.0–3.1, 3.13 | yes, main | 3.0–3.1 yes; 3.13 by subject: finite generation and local Euler ranks | item as on main |
| 4.4 | ArithmeticGaloisDuality §§R02.4.3–R02.4.4 | yes, main | by subject: Poitou–Tate duality, finiteness and Euler characteristic | item as on main |
| 4.4 | PadicMeasuresIwasawaAlgebras §§4.2–4.3 | yes, main | by subject: structure of Λ-modules, Weierstrass theory | item as on main |
| 5.1 | ModularSymbolsPadicLFunctions §§0.2, 0.7 | yes, main | by subject: modular symbols, period symbols | item as on main |
| 5.1 | SelmerIwasawaCohomology §3.1 | yes, main | yes: Iwasawa cohomology | read for 4.0 |
| 5.1 | PadicMeasuresIwasawaAlgebras §4.6 | yes, main | by subject: characteristic ideals | item as on main |
| 5.2 | PadicMeasuresIwasawaAlgebras §4.6 | yes, main | by subject: characteristic ideals | item as on main |
| 5.3 | ModularSymbolsPadicLFunctions §1.1 | yes, main | yes: period lines and integral periods | read for 4.0 |
| 5.3 | SelmerIwasawaCohomology §3.7 | yes, main | by subject: twisting Iwasawa cohomology | item as on main |
| 5.6 | ModularSymbolsPadicLFunctions §0.8 | yes, main | by subject: rational Drinfeld–Manin splitting | item as on main |
| 5.6 | SelmerIwasawaCohomology §3.7 | yes, main | by subject: twisting Iwasawa cohomology | item as on main |
| 7.1 | ModularSymbolsPadicLFunctions §0.2 | yes, main | by subject: modular symbols and presentations | needs line as on main; only a pointer in the text changed |
| 7.2 | EulerSystemsAndKolyvaginSystems §§8.37–8.38 | yes, main | yes: Rubin's divisibility and its form up to a power of `p` | read for R02 |
| 7.2 | PadicMeasuresIwasawaAlgebras §4.6 | yes, main | by subject: characteristic ideals | item as on main |
| 7.4 | EllipticCurveModularity R29.6 | yes, main | by subject: converse, modularity, analytic continuation | item as on main |
| 7.4 | PadicHodgeRegulators §§8.22, 9.36 | yes, main | by subject: ordinary and multiplicative Coleman map, split multiplicative augmentation | item as on main |
| 7.4 | EllipticCurves Layers 4.5b and 7 | yes, main | by subject: global equation over a number field; Selmer groups and Sha | item as on main |
| 7.4 | ModularSymbolsPadicLFunctions §2.5 | yes, main | yes: the p-adic L-function of a small-slope refinement | read for R02 |
| 7.4 | EulerSystemsAndKolyvaginSystems §§8.16, 8.39 | yes, main | by subject: Iwasawa Poitou–Tate sequence, divisibility for the true Selmer group | item as on main |
| 7.4 | SelmerIwasawaCohomology §4.26 | yes, main | by subject: elliptic Bloch–Kato and classical Selmer | item as on main |
| 7.4 | PadicMeasuresIwasawaAlgebras §4.6 | yes, main | by subject: characteristic ideals | item as on main |
| 7.9 | SelmerIwasawaCohomology §§2.12a, 2.19–2.20, 4.9, 4.26 | yes, main | by subject: Kummer and Sha interfaces, Poitou–Tate for Selmer groups, Bloch–Kato condition | item as on main |
| 7.9 | AutomorphicGaloisRepresentations §6.1 | yes, main | by subject: weight-two Tate-module decomposition | item as on main |
| 7.9 | ModularCurvesPartII §16.2 | yes, main | by subject: the modular abelian variety `A_f` | item as on main |
| 7.9 | EllipticCurveModularity R29.4–R29.6 | yes, main | by subject: conductor and Euler factors, parametrisations, modularity | item as on main |
| 7.9 | HeightsRationalPointsAndObstructions §1.7 | yes, main | by subject: Mordell–Weil | item as on main |
| 7.9 | ModularForms Layers 7 and 9 | yes, main | by subject | item as on main |

In the rows from 0.1 on, "item as on main" means the change leaves that citation as the merge base has it (in those sections it only replaces a PadicFamilies pointer by §0.0, §3a.4 or §4.0); "by subject" means the cited section was found on main under that id and its subject is the one the item names, without a fresh reading of its hypotheses.

- Source locators checked against the text: 19 in Kato2004 (8.1.1, 8.4, 8.7, 8.9; 9.4.1, 9.5–9.7; 10.6–10.13 with (10.9.1)–(10.9.5); 11.7; 12.4, 12.5, (12.5.1)–(12.5.2); 15.2, 15.13–15.17; 17.4, 17.13), with the printed pages of every page range the change adds.
- Seeded sample: 0.1, 0.2, 0.3, 2.1, 4.0, 4.2 and 7.2 fall in changed or affected text and were checked (their pointers to §0.0 and §4.0, the pages they give); 4.2a, 4.7, 6.2, 6.6, 7.3 and 7.6–7.8 are untouched and unaffected.
- Roadmap sections opened: the first 17 citations of the table, read in full (the later rows were resolved by section heading on main, as the line under the table says); CompletedCohomologyAndLocalGlobalCompatibility §§2.6, 3.5a; EllipticCurveModularityPartII §6.0e and contracts; ModularIwasawaMainConjecturesPartII §§7.8–7.9; NonordinaryCMSpecialValues §§2.5–2.6 and scope; LocalExplicitReciprocity in full.
- Record: every layer and section id of the merge-base README is kept; Layer 0 and 3.1 are retitled with subjects kept and widened; no roadmap links to either old anchor; the removed supplier subsection and scope paragraphs described PadicFamilies' ownership.
- Earlier review (of another pull request, at 7dd32de): no findings; its remarks on a section 4.10 do not apply, that section not being on this branch; its remark on the EllipticCurveModularityPartII contract is taken up in R01.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 143 edges, 0 problem(s)`; it reads this roadmap's own edges, so the loop of R01 is not in its range.
- Elaboration of `Suggested.lean` (unchanged by the diff): only `declaration uses sorry`, at lines 50 and 75; the three elaborated signatures agree with 7.3 and 7.9. No file outside the pull request's five folders changes.
- Overlap check: read PadicFamilies, ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; the finite-level classes, reciprocity and geometric bounds: owner KatoEulerSystems after this change (PadicFamilies §§4.0.1–4.0.3 point here); Kato's CM comparison 15.13–15.17: claimed by §4.0 here and stated in ModularIwasawaMainConjecturesPartII §§7.5–7.9 (R03).

Downstream use: PadicFamilies §§4.0.1–4.0.3, 4 clauses: theta units, symbols, Chern moments and norm relations → 0.0; two-index law with three Euler operators → 3a.3; labelled and eigenform formulas → 3a.4; geometric cyclotomic bounds, CM case and ordinary bound → 4.0 (inputs of the last two: R02, R03).

Source independence: 6 passages compared with 1 source (changed passages only: 0.0 against Kato 1.3 and 8.4–8.7; 3a.1 against 10.6–10.12; 3a.2 against (10.9.5) and 11.9; 3a.3 against 9.5 and 10.11; 3a.4 against 8.9 and 9.6–9.7; 4.0 against 12.4–12.5 and 17.4), none shared beyond formulas and standard terms; largest share Kato2004, about 130 of the README's source locators; contents compared for the new Layer 3a: its order (local computation, comparison, two-index, labelled) is the order of proof, where Kato states 9.5–9.7 first and proves them in §§10–11: independent. Kato 1999 could not be read.

Research link: Layer 3a is Kato's explicit reciprocity law (Kato 2004, Theorems 9.5–9.7), deduced from his generalized law (Kato 1999, Theorem 4.3.1); it feeds the zeta morphism and bounds of Kato 2004 §§12–17, Nakamura (2023) and Burungale–Tian (2025). Rests on the README and Kato2004 §§9–10.

## Not verifiable

- Kato 1999, Theorem 4.3.1 and §4.2.6 (cited in 3a.1 and the References): paywalled proceedings, no open copy; checked only through Kato 2004, Proposition 10.12, which quotes it.

## Source issues

- none

## For the human reviewers

- **Licence.** `TauCetiRoadmap/LocalExplicitReciprocity/README.md`, References: Kato 1999 is linked to an archived copy on a seminar page of a third party, labelled "author manuscript". Section 3a.1 here relies on that paper; I did not open the copy.
