# Review of DeformationAndDerivedPatchingAlgebra (pull request #5277 at 010f360)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 32 changed lines since `d2ef351`. The change adds §4.8 (reducedness, normality, Cohen–Macaulayness and regularity of generic fibres of completed tensor products of `O`-flat coefficient rings) and §4.9 (minimal primes under a finite coefficient extension, and geometrically integral components), with one downstream-consumer sentence and two reference lines. It is accepted with no finding: both sections state what Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (Appendix A) and Hu–Paškūnas (Appendix A) prove at the pages given, all six Checks compute correctly, and CompletedCohomologyAndLocalGlobalCompatibilityPartII §2.1 uses the two sections within their hypotheses. There are four small corrections and one format note, none blocking: two on §4.9 (a step of its route that its *Needs:* line does not name, and a clash with Mathlib's `GeometricallyIntegral`), one on the description, and two remarks on untouched text. Nothing is left for the human reviewers.

## C01 — §4.9's route for (2) uses a power-series subring over which `A` is finite, and the *Needs:* line names nothing that provides it

The route sentence (line 984) says that the bound in (2) is "the generic degree of `A` over a power series subring `O[[x_1,…,x_d]]` over which it is finite". The *Needs:* line (line 994) lists §§1.12, 1.14, 4.6 and native going down, lying over and minimal primes. Hu–Paškūnas take the subring from Cohen's structure theorem in mixed characteristic, which none of the listed items states, so an implementer following the route has no listed input for its central step.

The roadmap can already supply it. Send the `x_i` to lifts of a system of parameters of `A/πA`. Then §4.1 makes `A` finite over `O[[x_1,…,x_d]]`, because `A/(π,x_1,…,x_d)` has finite length, and the map is injective because both sides have dimension `d+1` and the source is a domain. Adding "§4.1, applied to a system of parameters of `A/πA`" to the *Needs:* line would close this.

## C02 — "Geometrically integral" in §4.9 is weaker than Mathlib's `AlgebraicGeometry.GeometricallyIntegral`, and with Mathlib's notion part (3) is false

Line 984 defines `A` to be geometrically integral when `A⊗_O O′` is a domain for every finite `E′/E`. This is Hu–Paškūnas's notion (pp. 48–49) and the one §4.6 uses. Mathlib's `AlgebraicGeometry.GeometricallyIntegral` (`Mathlib/AlgebraicGeometry/Geometrically/Integral.lean`), applied to `Spec A → Spec O`, asks that the fibre over every field-valued point be integral, the special fibre included. The two differ on `A=O[[x,y]]/(xy−π)`: every `A⊗_O O′=O′[[x,y]]/(xy−π)` is a normal local domain (a hypersurface, regular in codimension one), while its special fibre `k′[[x,y]]/(xy)` is reducible after every extension, so for Mathlib's notion no `E′` as in (3) exists. One clause after the definition would keep an implementer from using the library predicate, for example "this is not Mathlib's `AlgebraicGeometry.GeometricallyIntegral`, which also constrains the special fibre".

## C03 — The description's note on statements that rest on a cited source omits §§4.8–4.9

The note "Statements that are targets resting on a cited source or named as targets, not derived in the unit" lists units of five roadmaps and not these two, although each says of its statement that "it is not derived in this section". Adding "DeformationAndDerivedPatchingAlgebra §4.8 (Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin, Proposition A.1 and Corollary A.2) and §4.9 (Hu–Paškūnas, Lemmas A.2–A.5)" would make the note complete. The rest of the description now agrees with this head for this folder: the table of new units has its row, 23 README files and 3 Lean files change, and CompletedCohomologyAndLocalGlobalCompatibilityPartII keeps no declaration.

## C04 — Untouched text: §3.2 (line 522) and the supplier contracts (line 1968) cite `IsRegularLocalRing.globalDimension_le`, which neither pinned library declares

The pinned Tau Ceti has `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim` in `TauCeti/RingTheory/RegularLocalRing/ProjectiveDimension.lean`; naming that declaration would fix both lines. The text is the same on `main`, so this belongs in a separate pull request.

## N01 — Untouched text: §2.5's source line (line 420) cites SchemeAndStackFoundations §§4.3–4.4 "contracts above", but they are listed below

They are in the SchemeAndStackFoundations entry of the supplier contracts (line 1967), which stands after §2.5. "below" would be accurate. For a separate pull request.

## Previous findings

- The previous review had no finding. Its small corrections: C01 (the *Needs:* line of §4.9) and C02 (Mathlib's `GeometricallyIntegral`) are not repaired, the folder's text being the same as at the head it read, and are repeated above under the same numbers. C03 (the description) is partly repaired: the row, the file count and the sentence on the consumer's declarations are right, and the note on cited-source statements is still incomplete (C03 above). C04 (no order against #5289) is repaired: the description's shared-folder list now names #5289 for this folder and says that whichever of the two merges second is rebased onto the first; the two heads still conflict in this README (§1.17, a consumer paragraph and a reference line there), with no id in common. C05 and N01, on untouched text, stand and are C04 and N01 above.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result |
|---|---|---|---|---|
| §4.8 setting and statement vs CEGGPS Prop. A.1, Cor. A.2 | CEGGPS16 lines 3304–3324 | source: complete local Noetherian, `O`-flat, residue `k`; P ∈ {reduced, regular, CM, normal}; localisations at `px`, `py`, `pxy` | README line 970: same category, properties and localisations | match |
| §4.8 "in particular reduced" | `x=y=1`, `A`, `B` reduced | `A[1/p]`, `B[1/p]` reduced, so `(A⊗̂B)[1/p]` reduced | `A⊗̂B` is `O`-flat, embeds in it: reduced | holds |
| §4.8, P = regular | `A=O[[X]]`, `B=O[[Y]]` | factors regular after inverting `p` | `O[[X,Y]][1/p]` regular | holds |
| §4.8, degenerate `x` | `x` nilpotent | `A[1/px]=0` has every P | `(A⊗̂B)[1/pxy]=0` | holds vacuously |
| §4.8 Check 2 | `O[[x,y]]/(x²−p,y²−p)`, also `p=2` | `(x−y)(x+y)=p−p=0` | `x±y≠0` in the basis `1,x,y,xy`; generic fibre `E(√p)²` reduced | true |
| §4.8 Check 3 | `A=k[[x]]`, `B=O[[y]]/(y²−π)` | `A⊗̂B=k[[x,y]]/(y²)` | `y≠0`, `y²=0` | true |
| §4.9 preamble | `A′=A⊗_O O′` | `A′/m_A A′=O′/πO′`, Artinian local with residue `k′` | `A′` local, finite free over `A` | holds |
| §4.9 (1) vs HP Lemma A.2 | HuPaskunas18 lines 2699–2710; `A=O[[u,v]]/(uv)` | source: minimal primes of `A′` are those over minimal primes of `A`; equidimensional iff | README: same; example has `(u)`, `(v)`, quotients of dimension 2 | match |
| §4.9 (2) vs HP Lemmas A.3, A.4 | `A=O[[x]]/(x²−π)`, `d=0` | bound: generic degree 2 over `O` | over `E(a)`, `a²=π`: exactly 2 minimal primes | holds |
| §4.9 (3) vs HP Lemma A.5 | same `A`, `E′=E(a)` | 2 minimal primes, the maximum; quotients `O′` | `O′⊗_{O′}O″=O″`, a domain for every `E″` | holds |
| §4.9 (3), "every finite extension of such an `E′`" | `E″⊇E′` maximising | by (1) the count does not drop from `A′` to `A″` | by (2) it is bounded, so `E″` maximises too | true |
| §4.9 definition vs Mathlib | `A=O[[x,y]]/(xy−π)` | every `O′[[x,y]]/(xy−π)` a normal domain | special fibre `k′[[x,y]]/(xy)` reducible | C02 |
| §4.9 Check 1 | `x²−π=(x−a)(x+a)` over `O′` | `x+a↦2a≠0` mod `(x−a)`: two primes | quotients `O′` | true |
| §4.9 Check 2 | `O[[u,v]]/(uv)` | `π∤uv`: `O`-flat; minimal primes `(u)`, `(v)` | quotients `O[[v]]`, `O[[u]]`, dimension 2 | true |
| §4.9 Check 3 | `A=k[[x]]`, ramified `E″/E′` | reduced quotient of `A⊗O′` is `k′[[x]]` | `(O″/π′O″)[[x]]` has the nilpotent `π″` | true |
| Line 1901, consumer sentence | consumer §2.1, `R∞≅R□⊗̂_O A` | factors reduced, `O`-flat, residue `k` (its line 97) | §4.8 gives reducedness, §4.9(3) the extension (its lines 99, 108) | true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.8 | SchemeAndStackFoundations §0.17 | yes, on `main`, heading "0.17 Depth, Cohen–Macaulay modules and Serre's conditions" | yes: `Module.SatisfiesSerreS`, `Ring.SatisfiesSerreR`, Cohen–Macaulay rings, Serre's normality criterion | already in this roadmap's supplier contracts |
| §4.8 | §1.12 (this roadmap) | yes | yes: the completed tensor product on the joint maximal ideal | — |
| §4.9 | §§1.12, 1.14, 4.6 (this roadmap) | yes | yes: completed tensor, finite algebras over a complete local base, the geometric-integrality notion | the power-series subring is not listed (C01) |
| Downstream consumers, line 1901 | CompletedCohomologyAndLocalGlobalCompatibilityPartII §2.1 | yes, at this head | yes: §2.1 and its supplier contracts cite §§4.8–4.9 for reducedness and the splitting extension | — |

- Downstream use: consumer §2.1, 3 clauses: `R∞=R□⊗̂_O A` → LocalGaloisDeformationRings §F.0.1; reducedness and `O`-flatness of `R∞` → §4.8; finite enlargement making each `A/𝔭` geometrically integral → §4.9(3).
- Source locators checked against the text: 4 (CEGGPS Proposition A.1 p. 82 and Corollary A.2 p. 83, proofs to p. 84; Hu–Paškūnas Lemmas A.2–A.5 pp. 49–50, definition pp. 48–49; Böckle–Iyengar–Paškūnas, proof of Lemma 6.3, which applies Hu–Paškūnas Lemma A.5 and CEGGPS Corollary A.2). Of the 15 seeded targets only §4.9 lies in changed or affected text; the README flags no locator as unverified.
- Library at the pins: Mathlib `AlgebraicGeometry.GeometricallyIntegral` (`Mathlib/AlgebraicGeometry/Geometrically/Integral.lean`), `Algebra.HasGoingDown.of_flat` (`Mathlib/RingTheory/Ideal/GoingDown.lean`), `Ideal.exists_ideal_over_prime_of_isIntegral` (`Mathlib/RingTheory/Ideal/GoingUp.lean`); Tau Ceti `TauCeti.IsRegularLocalRing.globalDimension_eq_ringKrullDim`. Neither library states §4.8 or §4.9.
- Cross-roadmap citations resolved: 2 (SchemeAndStackFoundations §0.17 on `main`; CompletedCohomologyAndLocalGlobalCompatibilityPartII §2.1 at this head).
- Supplier addition: §§4.8–4.9 are the next free ids after §4.7, at the end of Layer 4 before its Examples; the merge-base README names neither id. Each has a *Needs:* line, no record line, and cites only sources that the two added reference lines give. The one old line changed (1901) grows by one consumer sentence, which is true and names only the consumer and the sections it uses. Of the 9 layers at the merge base none is removed or retitled.
- Dependency check: `depcheck: 28 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` is unchanged; elaboration exits 0 with 18 `sorry` warnings and nothing else. §§4.8–4.9 are supporting results, not headlines, and need no signature.
- Untouched text the change could affect: §4.6 (its geometric-integrality hypothesis is the notion §4.9 defines) and §5's sentence that radicality in a completed tensor needs geometric reducedness (consistent: §4.8 is over characteristic-zero generic fibres). No contradiction.

Overlap check: read DirectSummandsAndBigCohenMacaulay, DeformationAndDerivedPatchingAlgebraPartII and LocalGaloisDeformationRings (main and this head), IntegralClosureOfIdealsAndReductionsPartII (#4686); nothing shared. LocalGaloisDeformationRings §F.0.1 takes geometric integrality as a hypothesis and does not state the splitting extension or reducedness of completed tensor products, so §§4.8–4.9 are owned here.

Source independence: 7 passages compared, changed passages only (§4.8's statement, its remark on localisation, Check 2; §4.9's definition, statements (1)–(3), route sentence, Check 1), with 3 sources (CEGGPS16, HuPaskunas18, Böckle–Iyengar–Paškūnas); longest shared run 7 words, a mathematical statement (CEGGPS16 line 3316); the change's 3 locators are one per source. Arrangement not compared: no layer is added, removed or reordered.

Research link: §§4.8–4.9 are the commutative algebra with which Böckle–Iyengar–Paškūnas (2023, Lemma 6.3) describe the components of the patched ring `R∞=R□⊗̂A` of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016); the roadmap is the algebra of Taylor–Wiles–Kisin patching. Rests on the README's summary and references and on the proof of Lemma 6.3, read.

## Not verifiable

- none

## Source issues

- **Misprint** in HuPaskunas18 at Appendix A, opening paragraph, p. 48: the source defines its category as local Noetherian `O`-torsion-free algebras with residue field `k`, without completeness; it should say complete local Noetherian, as the proof of Lemma A.3 uses Cohen's structure theorem for complete local rings; affects nothing.

## For the human reviewers

- none
