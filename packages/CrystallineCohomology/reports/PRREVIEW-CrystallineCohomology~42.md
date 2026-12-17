# Review of CrystallineCohomology (pull request #4856 at 1fc8d0f)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 126 lines that changed since `86a2d65` found no finding. The pull request's own new change to this folder is the repair of the previous small correction (the route of §CR.3.6 now gives the Hodge-cohomology argument over every base ring); the other changed lines are main's text, which arrived by merging main (weak formal schemes, their products, differentials, log structures and blow-ups in CR.6, citing AdicSpacesPartIV §§F1.5, F1.8–F1.10, F1.17–F1.18), and they hold. Two small corrections and one format note (carried over), none blocking; nothing is left for a human to decide.

## C01 — Another open pull request rewrites the same parenthesis of §CR.3.6, and the description does not say so

In the proof sketch of the *Crystalline projective-bundle formula* (lines 3610–3612) this head replaces "the de Rham cohomology of projective space over any ring in (a)" by "by the argument of (a) …, which holds over every base ring: H^j(ℙ^r_T,Ω^i) vanishes for i≠j …". The open pull request "Repair stale citations in the Kato Euler-system dependencies" replaces the same words at its head by a citation of the Stacks project's de Rham computation for projective space over the base ring `Γ(T,O_T)`, so the two heads conflict in this README. The description lists that pull request among those that also change the folder and says the second to merge is rebased on the first, which settles the order; it would help whoever rebases to add, after "In CrystallineCohomology the route of §CR.3.6 cites the argument of §CR.3.5 (a), valid over every ring", that the other pull request rewrites the same parenthesis and that one of the two wordings is kept (both are true; they can also be combined).

## C02 — *Rigid cohomology of smooth strata* cites AdicSpacesPartIV F1.9 for the differentials of a general weakly complete finitely generated algebra, which F1.9 states for weak completions `S†`

In lines 11509–11510, "`Ω¹_(B/A₀) = ⊕_i B dY_i/(dJ)` (AdicSpacesPartIV F1.9, *dagger-differentials*)" is written for `B = A₀⟨Y⟩†/J` with an arbitrary ideal J. F1.9 (AdicSpacesPartIV, lines 4435–4437) gives the integral module only as `Ω^1_{S†/O_K}` for the weak completion of a finitely generated `O_K`-algebra S, and its presentation formula is stated for `K`-dagger algebras `W_n/I`. Nothing is false, since the README writes the module out by its formula and the formula is the evident integral form of F1.9's; a reader who follows the pointer finds a narrower statement. The smallest repair is to say "defined by the presentation formula of F1.9, applied over A₀". The passage is main's text, not part of this pull request's own change to the folder.

## N01 — Two *Needs:* lines name a layer of SchemeAndStackFoundations where they could name the sections

In the *Needs:* lines of Layer CR.3:duality (line 7440 and following, and the later one of the same layer) the items read "SchemeAndStackFoundations Layer 2 (*Coherent Grothendieck duality*, …)". The italic titles are not headings of that roadmap; the statements are in its §§2.18–2.19, and citing those would match the citation of §2.18 in Layer CR.3.

## Previous findings

The previous review, of `86a2d65`, had no finding. Its other remarks:

- C01 — repaired: "by the argument of (a) of *Proper smooth tests and a crystalline torsion surface*, which holds over every base ring: H^j(ℙ^r_T,Ω^i) vanishes for i≠j and is free of rank one on the i-th power of the Hodge class".
- N01 — not repaired: "SchemeAndStackFoundations Layer 2 (*Coherent Grothendieck duality*, from which this target constructs the coherent external-product and counit comparison)"; written again as N01.

## Verified sound

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| CR.6 *Rigid cohomology of smooth strata* (*Needs:*, text) | AdicSpacesPartIV F1.5 (*weak-completion-universal-property*) | yes: `### F1.5`, the tagged unit | yes: (a) `O_K[Y]→S†` extends uniquely to `O_K⟨Y⟩†`, (b) unique extension `S†→B`; gives the pushout | any characteristic; used in mixed characteristic |
| same | AdicSpacesPartIV F1.9 (*dagger-differentials*) | yes: `### F1.9` | partly: `Ω^1_{S†/O_K}` for weak completions; presentation formula for `W_n/I` | C02 |
| same | AdicSpacesPartIV F1.7, F1.8–F1.10 | yes: `### F1.7`–`### F1.10` | yes: dagger spaces, dagger–rigid comparison, de Rham complex, supports | as before, range now in the contract |
| same; CR.6.5 *Log rigid Hyodo–Kato cohomology* | AdicSpacesPartIV F1.17 | yes: `### F1.17 weak formal schemes` | yes: `Spwf(A)`, reductions `𝔛_m`, flat = no π-torsion, étale via the `𝔛_m`, closed immersions, π in the Jacobson radical | |
| same; CR.6.5 | AdicSpacesPartIV F1.18 | yes: `### F1.18 dagger generic fibres of weak formal schemes` | yes: `𝔛_K`, specialisation map, dagger tubes | |
| CR.6.5 (*Needs:*) | AdicSpacesPartIII Layer R2 | yes, as in the earlier reviews | yes | unchanged |
| CR.7.4 (*Needs:*; this pull request's addition, unchanged) | AdicSpacesPartIII Layer R2 | yes, as in the earlier reviews | yes | no new edge |
| CR.3.6 | EnhancedDerivedSheaves Layer E1 (derived pushforward) | yes: `### E1.4`, *Enhanced pullback and pushforward of ringed topoi* | yes: `Rf_∗` for a morphism of ringed topoi, by K-injective derivation | *Needs:* line unchanged by the diff; on main |
| CR.3.6 | SchemeAndStackFoundations §5.4 (`projectiveBundle`) | yes: `### 5.4 Projective bundles and Chern classes` | yes: `projectiveBundle E` for E locally free of rank e+1, `O(1)`, the tautological quotient, the dual-convention comparison | on main |
| CR.6.4 | AdicSpacesPartIII Layer R2 (*Generic fibres*; *Specialisation, tubes and rig-points*; tubes) | yes: `### R2.3`, `### R2.4` | yes: generic fibres of formal schemes, the specialisation map, tubes `]T[` of locally closed subsets | on main |
| CR.6.4 | AdicSpacesPartIV Layer R4 (*The étale site on the analytic carriers*) | yes: `### R4.1` | yes: the étale site of a locally noetherian analytic adic space | on main |
| CR.6.4 | AdicSpacesPartIV F1.5, F1.7, F1.8–F1.10, F1.17–F1.18 | yes: the seven `### F1.n` headings | yes, F1.9 partly (C02) | the rows above give each section |
| CR.6.4 | DerivedDeRhamCohomology §PD.6 (*Universal base-compatible divided power envelope*) | yes: `### PD.6`, the bold-labelled unit of that title | yes: the envelope of an ideal of an algebra over a divided power ring, compatible with the base's divided powers | on main; earlier in the merge order |
| CR.6.4 | EnhancedDerivedSheaves Layer E1 (*The enhanced derived category*; *Derived sheaf tensor*) | yes: `### E1.3` and the unit *Derived sheaf tensor* of `### E1.4` | yes: `D∞` of a ringed site with homotopy category Mathlib's `DerivedCategory`; the tensor functor on `D∞(O)` for commutative O | on main |
| CR.6.4 | EnhancedDerivedSheaves Layer E2 (descent) | yes: `### E2.6 Hypercovers and descent` | yes: bounded-below hypercover descent on any topos, unbounded on a replete one | on main |
| CR.6.4 | SchemeAndStackFoundations Layer 2 | yes: `## Layer 2: sites and scheme cohomology` | yes at the level cited: the layer holds cohomology of sheaves on sites and schemes; the citation names no section | a layer citation, as in N01 |
| CR.6.4 | SchemeAndStackFoundations Layer 4 (alterations) | yes: `### 4.16 Alterations`, `### 4.19 de Jong's alteration theorem over a field` | yes: alterations (proper, dominant, generically finite) and de Jong's theorem over a field | on main |

AdicSpacesPartIV at this head is identical to main's.

| target | instances tried | values computed (README side / other side) | result |
|---|---|---|---|
| CR.3.6 route, Hodge cohomology of `ℙ^r_T` | r=0; r=1; T=Spec of any ring A | r=0: `H^0(O)=A`. r=1: `H^0(O)=A`, `H^1(Ω¹)=A`, `H^1(O)=H^0(Ω¹)=0`; de Rham free on 1, h, zero in degree 1 / README: same | holds |
| Flatness over `Spwf(A₀)` | B noetherian, π in Jacobson radical | every `B/π^m` flat over `A₀/π^m` ⇔ B flat over A₀ (local criterion, B π-adically separated) ⇔ no π-torsion / README: same | holds |
| Pushout `(B ⊗_C B′)†` | B=B′=C; C=A₀, B=A₀⟨Y⟩†, B′=A₀⟨Y′⟩† | B=B′=C: quotient by `b−b′` gives B. Free case: `A₀⟨Y,Y′⟩†`, coproduct by F1.5 (a); mod `π^m`: `(A₀/π^m)[Y,Y′]` / README: `B/π^m ⊗ B′/π^m` | holds |
| `R† = A₀⟨Y,T⟩†/𝔞̃` | R=B[T]/(fT−1); 𝔞=0 | `A₀⟨Y,T⟩†/(J,fT−1)` = F1.17's `B_f^†`; mod `π^m`: `(A₀/π^m)[Y,T]/𝔞̄ = R/π^m` / README: same | holds |
| Check: `A₀⟨t,x⟩†/(tx)` | π-torsion; reduction over `k[t]` | `πf=txg` ⇒ `ḡ=0` in `k[t,x]` ⇒ `f∈(tx)`: no π-torsion. `t·x=0`, `x≠0` in `k[t,x]/(tx)`: t-torsion, not flat / README: same | holds |
| Check: `x−π` on `Spwf(A₀⟨x,y⟩†)`, t=xy | on `D(x̄ȳ)`; at the origin | `x(1−πyT)=x−πxyT=x−π`, unit. Modulo `(x,y)`: `−π∈A₀`, nonzero non-unit; `u·x^a y^b` is a unit (a=b=0) or lies in `(x,y)` / README: same | holds |
| Description, counts | body at this head | 135+43=178 (title 178); new units: 27 roadmaps, sum 106; diff against merge base: 51 `README.md`, 13 `Suggested.lean` | holds |

The rows for the other statements stand as in the previous review, of `86a2d65`.

- Change since `86a2d65`: README 67 lines, `PROGRESS.md` 7, `STATUS.md` 52. Against main the folder differs only in the README (101 insertions, 5 deletions): §CR.7.4 with its list lines, and the three lines of the §CR.3.6 route. The CR.6 passages, the supplier-contract entry for AdicSpacesPartIV, the Layer CR.6 dependency line, `PROGRESS.md` and `STATUS.md` are main's. No layer added, removed or retitled; no Lean declaration changed.
- Supplier sections opened (5): AdicSpacesPartIV F1.5 (universal property), F1.9, F1.17, F1.18 read in full; headings of F1.7, F1.8, F1.10, F1.11 confirmed.
- Source locators: the changed passages add none (they cite supplier sections); 0 opened.
- Pull request text against this head: "In CrystallineCohomology the route of §CR.3.6 cites the argument of §CR.3.5 (a), valid over every ring" holds (the target of (a) lies in §CR.3.5); the list of new units has "CrystallineCohomology: §CR.7.4"; the shared-folders line names both other open pull requests that change this folder; "Every cited roadmap is on main" holds for this folder.
- Overlap check: read DerivedDeRhamCohomology, PrismaticCohomologyPartIV, AInfCohomology; nothing shared. No cited id dropped or defined only by an open revision; one other open head conflicts in this README (C01).
- Supplier order: `depcheck: 41 roadmaps, 145 edges, 0 problem(s)`; no upward or cyclic edge; no supplier gap declared.
- Automatic checks: all passed (the bare `import Mathlib` is a note). Elaboration of `TauCetiRoadmap/CrystallineCohomology/Suggested.lean`: the two `sorry` warnings (lines 49 and 82) only; file unchanged since `86a2d65`, signatures as before.
- Files outside the folder (diff against the merge base): 64 files, each a `README.md` or `Suggested.lean` of one of the 51 roadmap folders the pull request names as its own. Of the 15 seeded sample targets none lies in the changed passages.

Source independence: changed passages only; they carry no new source locator, so 0 passages were compared with a source (the weak-formal-scheme text was not set beside Grosse-Klönne §1.1, which is not in the cache); largest share and contents as in the earlier reviews; no layer added, removed or reordered.

Research link: §CR.7.4 is the Berthelot–Ogus comparison (1983, 2.9, as KMPS cite it) that Kisin–Madapusi Pera–Shin (Duke Math. J. 2022, Proposition 1.3.7) use for lift-independent crystalline tensors; the roadmap's Hyodo–Kato comparison (Hyodo–Kato 1994) underlies semistable p-adic Hodge theory. Rests on the README and KMPS pp. 17–18.

Scope: mainstream mathematics — arithmetic geometry; headline targets in Illusie, Ann. Sci. ÉNS (4) 12 (1979), Hyodo–Kato, Astérisque 223 (1994), Gros, Mém. SMF 21 (1985) (Numdam identifiers), Ekedahl, Ark. Mat. 22 (1984) (text read). No cited author matches the pull request's author; this change adds no target; Tau Ceti already has Dieudonné complexes.

## Not verifiable

- Grosse-Klönne, *Frobenius and monodromy operators in rigid analysis, and Drinfel'd's symmetric space*, §1.1, p. 7, against the weak-formal-scheme sentences that arrived from main: not opened in this re-review; the changed sentences cite AdicSpacesPartIV, not this source.
- The Stacks project lemma that the other open pull request cites for the de Rham cohomology of projective space (C01): not opened; no change is asked on its account.
- Berthelot–Ogus, *F-isocrystals and de Rham cohomology I*, Invent. Math. 72 (1983), 2.9: paywalled and not held (as in the previous reviews).
- The date "27 January 2021" and "Duke Math. J. 171 (2022)" in the reference entry for Kisin–Madapusi Pera–Shin: the author PDF's text prints neither (as in the previous reviews).

Automatic checks set aside as false positives: none failed at this head.

## Source issues

- none

## For the human reviewers

- none
