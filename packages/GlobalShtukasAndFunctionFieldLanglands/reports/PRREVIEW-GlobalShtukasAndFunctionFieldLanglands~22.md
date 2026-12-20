# Review of GlobalShtukasAndFunctionFieldLanglands (pull request #7284 at 79dc593)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 82 changed lines since `7bd4391`. The change replaces 48 citations of AutomorphicLFunctionsAndLocalFactors §AL.3 in the README by citations of §AL.0.6.1 and of the targets §§AL.3.10.2–AL.3.10.13; each was opened in the supplier at this head, and each cited target exists and states what the citing passage uses. Accepted with no finding; there are three small corrections (one supplier-contract line that places *Curve additive analysis* in the wrong section, five `*Needs:*` lines that still name a supplier target by title alone, and a textual conflict with another open pull request) and no format note. Nothing is left for a human to decide.

## C01 — The supplier contract lists *Curve additive analysis* as a target of §AL.3.10, but it is §AL.0.6.1

In `## Exact supplier contracts`, under *From TauCetiRoadmap.AutomorphicLFunctionsAndLocalFactors* (line 2375), the changed line now reads "§AL.3.10, section *Curve arithmetic and the unramified pure realization*: the targets *Curve additive analysis* (…), *Curve bundle slopes and Harder–Narasimhan filtrations*, …". A reader who opens §AL.3.10 for the adeles, the residue character and the self-dual measures finds its first target to be §AL.3.10.2: *Curve additive analysis* is §AL.0.6.1, in Layer AL.0 (heading `#### AL.0.6.1 Curve additive analysis` of the supplier), and the eight other lines this change repoints for it (Conventions, §§0.7, 0.13, 7.10, the Layer 0 and Layer 7 Dependencies, Scope and ownership) say so. The other targets the line names are in §AL.3.10.

The smallest change: open the list with "§AL.0.6.1, *Curve additive analysis* (…); §AL.3.10, section *Curve arithmetic and the unramified pure realization*: the targets *Curve bundle slopes …*", leaving the rest as it is.

## C02 — Five `*Needs:*` lines name a supplier target by its title only, so the section-level prerequisite is not on the line

The purpose of the change is that each section's needs name the supplier sections used. In §2.1 (line 902) the line reads "AutomorphicLFunctionsAndLocalFactors §AL.3.10.8, *Two-leg unramified shtukas* (…) and *Leveled shtukas and ramified rank induction* (compatible full N-trivializations)": the second target is §AL.3.10.13, which the statement of §2.1 uses (its API bullet at line 887 cites "§§AL.3.10.8, AL.3.10.13"), but the line carries no id for it. While it cited §AL.3 the whole layer was covered; now a reader of the ids takes §2.1 to need only §AL.3.10.8, and §AL.3.10.8 does not need §AL.3.10.13. Writing "§§AL.3.10.8 and AL.3.10.13, *Two-leg unramified shtukas* (…) and *Leveled shtukas and ramified rank induction* (…)" repairs it.

The same form occurs in §§6.1, 6.2, 6.3 and 7.11 (lines 1977, 1997, 2009, 2265): "§AL.3.10.13, the global GL_r correspondence (*Leveled shtukas and ramified rank induction*, …; *Function-field local factors, multiplicity one and converse theorem*; the unramified pure realization theorem)" names §AL.3.10.3 and §AL.3.10.14 by title. There nothing is lost in substance, since §AL.3.10.13 rests on §AL.3.10.3 through §AL.3.10.12 and §AL.3.10.14 is its specialization to `D=0`; but §7.11's proof uses the norm-twist laws of §AL.3.10.3 directly (line 2241), so "§§AL.3.10.3 and AL.3.10.13" would be the exact citation on line 2265.

## C03 — The head conflicts with open pull request #6711 on the Layer 2 Dependencies line, and no order is stated

A trial merge of this head with the head of #6711 (*GlobalShtukasAndFunctionFieldLanglands: five definition sections*, read at `6bcea1d`) conflicts in one place, the Dependencies paragraph of Layer 2 (line 1182): this pull request rewrites its "§AL.3" to "§§AL.3.10.7, AL.3.10.8, AL.3.10.13", and #6711 changed the same line against its own older base. The README of #6711 at that head is word for word the README on `main`, so nothing of its text is lost if this pull request merges as it stands and #6711 is then rebased on `main`. A sentence in the description saying so would spare the next reader the comparison.

## Verified sound

Previous findings: none to check. The earlier report on this roadmap is of another pull request (#7026) and had no finding, small correction or format note.

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| Conventions (line 31): `χ(a) = ρ(Art(a)⁻¹)` "as in §§AL.3.10.2 and AL.3.10.4" | `χ = ζ^deg`, ζ a primitive cube root of 1, degree-one place of P¹ | README: geometric-Frobenius value `χ(π_v) = ζ`; §AL.3.10.2 Check: geometric value ζ, arithmetic `ζ⁻¹`, polynomial `1−ζT`; §AL.3.10.4 requires the same equation at ramified places | agree | none |
| §0.5 Remark and Needs: vector-bundle HN theory is §AL.3.10.5 | `O(a)⊕O(b)` on P¹, a>b; `O(a)⊕O(a)` | §AL.3.10.5: slopes a, b and semistable resp.; README §0.5 on GL_2: same filtration; torsion sheaves (slope +∞) not in §AL.3.10.5, as README says | agree | none |
| §0.6 Remark and Needs: openness and finite type are §§AL.3.10.6, AL.3.10.7 | `O⊕O ⇝ O(1)⊕O(−1)`; `O(a)⊕O(−a)`, a unbounded | §AL.3.10.6: rank-one vertex 0→1, locus below a bound open; §AL.3.10.7: fixed polygon gives finite type, unbounded a escapes | each half in the section cited for it | none |
| §§0.7, 0.13, 7.10: adeles, Haar measure, residue character from §AL.0.6.1 | P¹, `ω = dt` | §AL.0.6.1: `div(dt) = −2∞`, conductor-degree sum `−2 = 2g−2`, quotient volume `q^(g−1) = q⁻¹`; README §0.13 uses vol 1 on integral adeles and 2g−2 | agree | none |
| §0.11: rank-one reciprocity is §§AL.3.10.2, AL.3.10.4 | D = 0; wild Artin–Schreier character, break m | §AL.3.10.4 at D=0 recovers §AL.3.10.2; least modulus m+1; inversion arithmetic→geometric recorded in both, as README line 305 asks | agree | none |
| §2.1 (line 889): the §AL.3.10.8 diagram `E→E′←E″`, `τE≃E″`, as the right shtuka with partition ({p},{z}) | r = 1; general r | §AL.3.10.8: `E→E′` cokernel on the pole graph, `E″→E′` on the zero graph, `(Id×Frob)*E≅E″`; VL Remark 2.2(b), printed p. 53: ω₁=(1,0,…,0) zero, ω₂=(0,…,0,−1) pole, `Cht^({2},{1})` right shtukas | first modification at the pole on both sides; agree | none |
| §2.2 Check (line 941): §AL.3.10.7's modified-bundle degree, α = 1/2 | `E=E″=O²`, `E′=O(x)⊕O` on P¹ | sub-diagram `O→O(x)`: `0 + ½·1 = ½`; whole: `0 + ½·1 = ½`; centred height `½ − ½·½ = ¼`; source-bundle height 0 | ¼ ≠ 0 as the Check says; §AL.3.10.7 has the index-α degree | none |
| §§6.1–6.3, 7.11: the GL_r correspondence, pair factors, temperedness from §AL.3.10.13 | r = 1; D = 0 | §AL.3.10.13: rank one at arbitrary D is modulus reciprocity; irreducible, finite-order determinant, weight 0; L/ε of pairs (VI.9(ii)) completed at each rank; D=0 is §AL.3.10.14 | states what is used | C02 |
| §7.10: local constants, norm twist, product formula from §AL.3.10.3 | trivial line; tame character | §AL.3.10.3: `ε(D⊗|·|^s) = q_v^(−(a(D)+n(ψ)dim V)s) ε(D)`; trivial line exponent `n(ψ)`, tame `1+n(ψ)`; product formula and highly ramified twists stated | states what is used | none |
| Supplier contract line 2375 | heading of each named target | *Curve additive analysis* = §AL.0.6.1; the ten other named targets = §§AL.3.10.2–AL.3.10.8, AL.3.10.11–AL.3.10.13; pure realization = §AL.3.10.14 | one target under the wrong section | C01 |

Citations of other roadmaps on the `*Needs:*` lines of the sections the change touches (each supplier read at this head; all are on `main`; the pull request does not alter any of the cited sections' statements):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.5 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.5 | yes | yes: slope, semistability, HN filtration, polygon | |
| §0.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.6 | yes | yes: semicontinuity, openness of bounded loci | |
| §0.6 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.7 | yes | yes: finite type at fixed degree and polygon | |
| §0.7 | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes: completion-valued adeles, idele comparison | |
| §0.11 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.2 | yes | yes: unramified reciprocity, `χ(a)=ρ(Art(a)⁻¹)` | |
| §0.11 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.4 | yes | yes: reciprocity with modulus | |
| §0.13 | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes: volume-one Haar measure, Riemann–Roch quotient volume, canonical degree | |
| §2.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.8 | yes | yes: `TwoLegShtuka`, base change, central translation, Hecke, partial Frobenii | §AL.3.10.13 named by title only (C02) |
| §2.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.7 | yes | yes: modified-bundle polygon truncations | |
| §2.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes | yes: truncations of leveled two-leg shtukas | |
| §6.1 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes | yes: the correspondence at every level | titles of §§AL.3.10.3, AL.3.10.14 without ids (C02) |
| §6.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes | yes | as §6.1 |
| §6.3 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes | yes: irreducible, weight 0, uniqueness | as §6.1 |
| §7.10 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.3 | yes | yes: local constants, norm twists, highly ramified twists, product formula | |
| §7.10 | AutomorphicLFunctionsAndLocalFactors §AL.0.6.1 | yes | yes: residue character of a differential | |
| §7.11 | AutomorphicLFunctionsAndLocalFactors §AL.3.10.13 | yes | yes: all-place L/ε of pairs | §AL.3.10.3 used at line 2241, by title on the line (C02) |
| §0.5 | SchemeAndStackFoundations Layer 1 (§§1.1, 1.15–1.16, 1.18–1.21) | yes | yes: descent, torsors, contracted products, algebraic and Deligne–Mumford stacks, inertia, quotient stacks | citation untouched by the change |
| §0.5 | SchemeAndStackFoundations Layer 3 | yes | yes: curves, divisors and Picard objects | citation untouched by the change |
| §0.7 | AutomorphicSpectralTheory §6.22a | yes | yes: rank-n bundles ≃ `[GL_n(F)\GL_n(𝔸_F)/K]`, finite stabilizer `Aut(E)(𝔽_q)` | used for GL_n at empty level only, as the line says |
| §0.7 | ArithmeticGaloisDuality §R02.3.2 | yes | yes: ideles as a restricted product, idele class group, degree | the cited title is the bold label opening the section |
| §0.7 | FunctionFieldArithmetic §6.1 | yes | yes: adelic points of an affine group, `G(K)` discrete, finite stabilizers in compact opens | |
| §0.7 | ReductiveGroupsPartII §RG2.3.7 | yes | yes: *lang-theorem*, `H¹(F_q, H) = 1` for smooth connected `H` | |
| §0.7 | SchemeAndStackFoundations §4.1 | yes | yes: formal smoothness, the lifting criterion, torsors of lifts | |
| §0.11 | FunctionFieldArithmetic §0.3 | yes | yes: `Cl(F) ≅ Pic(X) ≅ Pic_{X/k}(k)`, compatibly with degree | |
| §0.11 | JacobianChallenge Layers D and F | yes | yes: relative Picard functor and Jacobian (D); Abel–Jacobi map (F) | |
| §0.11 | SchemeAndStackFoundations §3.7 | yes | yes: the Picard stack, degree components, automorphisms, Abel maps | |
| §0.11 | ReductiveGroupsPartII §RG2.3.7 | yes | yes: Lang surjectivity for smooth geometrically connected finite-type groups, applied to Pic⁰ | |
| §0.13 | AutomorphicSpectralTheory §6.22a | yes | yes: orbit mass `1/|Aut(E)(𝔽_q)|` with `vol K = 1` | |
| §0.13 | FunctionFieldArithmetic §§5.1, 5.3 | yes | yes: zeta series, Euler product, point counts; rationality and class number | |
| §2.2 | ReductiveGroups Layers 0–1, 3–4 and 6 | yes | yes: functor of points, representations, quotients, diagonalizable groups, reductive groups | citation untouched by the change |
| §2.2 | SchemeAndStackFoundations §§1.1, 1.15–1.16 | yes | yes: descent, torsors, contracted products | citation untouched by the change |
| §2.2 | AlgebraicCurves §§12B–12C | yes | yes: normalization of ℙ¹ in a function field; morphisms and the anti-equivalence | written "Layer 12B–12C" on the line; the units are sections of Layer 12 |
| §6.1 | DeligneWeightsAndPurity §5.5 | yes | yes: finite geometric monodromy in rank one, finite-determinant twist | read at this head; this pull request changes one line of that folder, not §5.5's statement |
| §6.3 | DeligneWeightsAndPurity Layer DWP.7 (§§7.8, 7.12, 7.15) | yes | yes: weights of `R^i f_!`, purity of the image `H^i_c → H^i`, purity for proper smooth varieties | |
| §7.10 | FunctionFieldArithmetic §2.2 | yes | yes: self-dual Haar measures of a nonzero differential | |
| §7.10 | LanglandsParameterStacks §1.13 | yes | yes: Weil–Deligne parameters `(φ₀, N)` | |
| §7.11 | SmoothRepresentationsOfLocalGroups §§SR.2.1–SR.2.2 | yes | yes: smooth and compact induction; Jacquet functors and parabolic induction | |
| §7.11 | SmoothRepresentationsOfLocalGroups §SR.3.1 | yes | yes: cuspidal support and finite length | |
| §7.11 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes | yes: targets *segment-representations*, *wd-raw-parameters*, *wd-parameter-operations*, *wd-frobenius-semisimplification*, *classical-llc-normalization* all present | |

- Source locators checked against the text: 1 (VL Remark 2.2(b), printed p. 53, VL line 2794, for §2.1, the one section of the seeded sample the change touches). The other fourteen sampled sections are untouched and unaffected; the README flags no locator as unverified.
- Supplier sections opened: 13 of AutomorphicLFunctionsAndLocalFactors (§AL.0.6.1 and §§AL.3.10.2–AL.3.10.8, AL.3.10.11–AL.3.10.15), against all 48 replaced citations on 41 lines; and the sections behind the 23 citations of ten other roadmaps tabled above, each found under its id.
- The record: 8 layers at the merge base and at this head; no heading, item or declaration removed, added or retitled; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 52 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/GlobalShtukasAndFunctionFieldLanglands/Suggested.lean` exits 0 with no message; the file has no declaration, so there is nothing to `#check` or probe.
- Files outside the folder: the pull request changes 26 README files, one in each of this folder and the 25 other roadmap folders that are its own; nothing else.
- Pull request text: the title and the first bullet ("Replace whole-layer and multi-layer citations across `AL.0`–`AL.5` with the specific results each roadmap uses") describe this folder's change; it revises a roadmap on `main`, removes or renumbers no section, removes no declaration and changes no supplier. `metadata.toml` has `core = true`.
- Automatic checks: all passed.

Overlap check: read HeckeStacksAndLocalShtukas, GlobalShtukasAndFunctionFieldLanglandsPartII, SheafTheoreticSmithTheory and AutomorphicLFunctionsAndLocalFactors; nothing shared (the two-leg GL_r carriers and the GL_r correspondence stay with AutomorphicLFunctionsAndLocalFactors §§AL.3.10.8 and AL.3.10.13, which this roadmap cites).

Source independence: changed passages only; the change alters citation tokens and no prose; 1 passage (§2.1's sentence on the right-shtuka presentation) compared with 1 source (VL Remark 2.2(b)), none shared. Largest share VL, not recounted; contents not compared, since no layer is added, removed or reordered.

Research link: the headline targets are V. Lafforgue's global parameterization (2018), Genestier–Lafforgue's local parameterization (2017), L. Lafforgue's correspondence for GL_r (2002), Xue's finiteness and smoothness theorems and Yun–Zhang's work on shtukas and L-functions (2017, 2019). Rests on the README's statement of purpose and its sources VL, GeL, LL, Xue-I, Xue-S, YZ.

Scope: mainstream mathematics — V. Lafforgue, J. Amer. Math. Soc. 31 (2018); L. Lafforgue, Invent. Math. 147 (2002); Yun–Zhang, Ann. of Math. 186 (2017); venues as verified from Crossref records in the earlier review of this roadmap. The change repoints citations and adds no section, target or source.

## Not verifiable

- Whether `6bcea1d` is still the head of #6711: the trial merge of C03 used the copy of that head held with this checkout.

## Source issues

- none

## For the human reviewers

- none
