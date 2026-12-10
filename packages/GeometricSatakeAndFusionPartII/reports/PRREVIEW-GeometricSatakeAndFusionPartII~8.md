# Review of GeometricSatakeAndFusionPartII (pull request #4856 at ccdc014)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 17 changed lines since `cc01c42`. The change adds §7.9 (at a very special parahoric the parahoric μ-admissible set has a unique maximal element, so the geometric special fibre of the normal minuscule local model is irreducible, hence integral) and two list sentences that name it. The combinatorial step, both Checks, the KZ locators, the three supplier citations and the generality at every p were checked again at this head, and there is no finding. Five small corrections do not block: two concern the change (a sentence that identifies an orbit in the special fibre with an `O_E`-scheme, and a *Needs:* line that omits the comparison its route reaches through §7.8) and three concern untouched text. There are two format notes, and nothing is left for a human to decide.

## C01 — §7.9 says the open orbit of the maximal element "is" the smooth open of §3.7, but that open is an `O_E`-scheme and the orbit is its geometric special fibre

A reader who follows the sentence to §3.7 looks for a subvariety of the special fibre and finds an open subscheme of the integral model. The last sentence of the statement (line 999) reads: "The open orbit of that maximal element is the smooth open of §3.7." In §3.7 (line 501), `M^(wn,∘)` is an open subscheme of `M^wn`, smooth over `O_E`, whose geometric special fibre is the union of the maximal admissible orbits; at very special level that union is one orbit, because the route puts every `t_λ` in one `W_K`-double coset. For hyperspecial GL₂ and μ = (1,0) the orbit is `P¹` over `k̄` and the smooth open is `P¹` over `O_E`.

The smallest repair is: "The open orbit of that maximal element is the geometric special fibre of the smooth open of §3.7."

## C02 — The *Needs:* line of §7.9 (line 1008) leaves out the comparison that lets the route read the special fibre of the §7.6 model as the admissible locus

For the model of §7.6 the route takes the description of the geometric special fibre from GeometricSatakeAndFusion GS4 §4.17 "as in §7.8". GS4 §4.17 describes the reduced special fibre of the v-sheaf `M^v`; the passage to the scheme of §7.6 is DiamondsAndVStacksPartII §D11.4 (the reduction of the kimberlite is the perfection of the special fibre), and the Schubert closure relations in the admissible locus are those of GS0 §0.37. §7.8 lists both on its *Needs:* line (line 995); §7.9 lists neither of them, nor §7.8, so an implementer working from §7.9's line alone does not find these inputs.

Adding "§7.8" to the line would do (or the two sections themselves). The Layer 7 Dependencies already name both, so the sentence the change adds there needs nothing more.

## C03 — Untouched text: README, `## Exact supplier contracts`: 42 declared supplier gaps remain

`main` had these before this pull request, which is not asked to close them. The README carries 43 distinct `gap:` labels, one of them the placeholder `gap:name` in Conventions. The repair for each, in a separate pull request, is the one this pull request applies to the local-models contract of ShimuraVarietiesPartII: state the statement in the supplier as a new section at the end of the layer the contract names and cite it, or state it in this roadmap when it is special to it.

## C04 — Untouched text: `Suggested.lean`, module docstring (line 12): "no loop group" is false at the pinned Tau Ceti

A reader who checks the docstring's list of missing carriers finds a loop group in the library: the pinned Tau Ceti (`f98bd9c`) declares `TauCeti.HopfAlgebra.loopGroup`, the formal loop group functor of an affine group given by a Hopf algebra, in `TauCeti/Algebra/AlgebraicGroup/LoopGroup/Basic.lean`. Statability is unaffected: every headline still needs a parahoric group scheme, an affine flag quotient or a Witt loop space. "Only the equal-characteristic formal loop group `TauCeti.HopfAlgebra.loopGroup`, with no Witt-vector or twisted loop group and no quotient by the positive loop group" would be true.

## C05 — Untouched text: README, "From Mathlib" and "From Tau Ceti" (lines 1123 and 1127): the stated pins are not the ones in the manifest

The paragraphs say "Use the pin 1b1ccf4…" and "Use the pin 2fd255d…", while `lake-manifest.json` pins Mathlib at `9a422c5` and Tau Ceti at `f98bd9c`. The file line numbers after each declaration also move with every commit. Dropping the hashes and the line numbers, and keeping each declaration's name and file, makes both paragraphs true at any pin.

## N01 — §7.9 writes `t_μ` and "the Weyl orbit of μ" where the RG2.4.3 it cites writes `μ̄ ∈ X_*(T)_I` and `W₀·μ̄`, and it leaves implicit that `W̃` and `W_K` are taken over F̆. For ramified groups only the relative reading is true: for ramified U₃ and μ = (1,0,0) the image of the absolute Weyl orbit in `X_*(T)_I` contains a torsion class that is not a maximal element. §7.9 also writes `Adm^K(μ)` for the set of double cosets, where RG2.4.3's `Adm^F(μ)` is the subset `W_F Adm(μ) W_F` of `W̃`. Writing `μ̄`, `W₀·μ̄` and "the image of `Adm(μ)` in `W_K\W̃/W_K`" would match the supplier. "p.43" and "p.49" lack the space used elsewhere in the README.

## N02 — Untouched text: README throughout: 117 lines give locators by line number in a text extraction (for example "KZ line 952; AGLR line 2214" in §7.8). No reader can resolve them; the theorem numbers and printed pages beside them already locate the statements. §7.9 has none. For a separate pull request.

## Verified sound

The previous AI review of this folder (at 0eb9d1b; the folder and the sections it cites are unchanged since) had no finding. Of its remarks: C01 ("The open orbit of that maximal element is the smooth open of §3.7.") not repaired, C01 above; C02 (the *Needs:* line of §7.9) not repaired, C02 above; C03 (the description did not name §7.9) repaired: the description's table of new units now has the row "GeometricSatakeAndFusionPartII | §7.9", its count of 23 suppliers includes it, and its ShimuraVarietiesPartII bullet says that every contract `main` declares there becomes a citation; C04–C06 and N01–N02 not repaired (untouched text, or form), C03–C05 and N01–N02 above.

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §7.9 unique maximal element; Check 1 | hyperspecial GL₂, μ=(1,0) | `Adm(μ)={t_(1,0),t_(0,1),τ}`; `s·t_(1,0)·s=t_(0,1)`; all in `W_K t_μ W_K`; 1 double coset; fibre `P¹` | holds; Check true | none |
| same; Check 2 | Iwahori GL₂, μ=(1,0) | `W_K=1`; 3 elements, 2 maximal of length 1; fibre two `P¹` meeting in 1 point; RG2.3.4 Check: alcove barycentre not very special | Check true; a real negative control | none |
| same, degenerate | μ=0; a torus | `Adm(0)={1}`, fibre `Spec k̄`; torus: `W₀=1`, `Adm={t_μ̄}`, fibre a point | holds | none |
| same, hypothesis | unramified SU₃, vertex special over F but not over F̆ (RG2.3.4 Check) | `|W_K|=2`, `|W₀|=6` over F̆; orbit `W₀·μ̄` of size 3 splits into 2 `W_K`-orbits | "very special" needed, "special" not enough | none |
| same, alternative derivation | §3.7 with §7.6 | maximal orbits `[λ]`, λ∈W₀·μ, dense in the special fibre (§3.7); one `W_K`-double coset ⇒ one dense orbit ⇒ irreducible | agrees with the route | none |
| same, p | p=2, wild ramification | KZ assumes p>2 (KZ lines 103, 1238, 2071); inputs here: §7.6 (every p), `W_K≅W₀` and RG2.4.3 (p-free) | generality supported | none |
| route: maximal elements | ramified U₃, μ=(1,0,0), `X_*(T)_I≅ℤ⊕ℤ/2` | `W₀·μ̄={±ē₁}`; image of the absolute orbit has a third, torsion class of length 0 | only the relative reading is true; RG2.4.3 states that one | N01 |
| "open orbit is the smooth open" | hyperspecial GL₂ | orbit `P¹_k̄`; §3.7 open `P¹_(O_E)`; its special fibre = the orbit | true after "geometric special fibre of" | C01 |
| §7.9 special fibre of the §7.6 model | Needs line against route | route: GS4 §4.17, D11.4, GS0 §0.37 (as §7.8); Needs: §4.17 only | inputs reached only through §7.8 | C02 |
| §7.9 for the §3.1 model | standard range | §3.4: special fibre = reduced admissible union with Bruhat closure relations; KZ §5.2.1: strata `t_λ`, λ dominant, λ≼μ (KZ line 2160) | holds | none |
| added Dependencies sentence (line 1016) | §7.9's cross-roadmap needs | GS4 §4.17 already on the line; sentence names RG2.3.4 and RG2.4.3 only; no statement, no gap | true; names only §7.9's needs | none |
| added consumers sentence (line 1095) | ShimuraVarietiesPartII at this head | 17 lines mention §7.9; §4.6 proof sketch (line 1021) uses integrality at very special level; merge order 222 < 397; this README names that roadmap once, here | true; no supplier edge back | none |
| KZ locators | Thm 4.4.4, p. 43; §5.2.1, p. 49 | Theorem 4.4.4 under running head 43 (KZ line 1895); proof: single extremal element at very special level (KZ lines 1901–1903); p. 49: `t_μ` unique maximal (KZ line 2170) | match | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.9 | GeometricSatakeAndFusion GS4 §4.17 | yes, on `main` (not changed by this pull request) | yes: reduced special fibre of `𝓜_{𝓚,μ}` is `A_{𝓚,μ}`, exactly the admissible Schubert strata, any connected parahoric, no minuscule or tame hypothesis | passage to the §7.6 scheme by D11.4 (C02) |
| §7.9 | ReductiveGroupsPartII RG2.3.4 | yes (*very-special-parahoric*) | yes: very special = special over F and over F̆; for vertices of a σ-stable alcove, the vertex Weyl group maps isomorphically onto the relative Weyl group over F̆ | |
| §7.9 | ReductiveGroupsPartII RG2.4.3 | yes (*admissible-set*) | yes: maximal elements of `Adm(μ)` are the `t^{x(μ̄)}`, x∈W₀; `Adm^F(μ)` and its image in double cosets | notation (N01) |

- Downstream use: integral geometric special fibre of the normal minuscule local model at very special level (§7.9, as ShimuraVarietiesPartII uses it), 5 clauses: very special parahoric → RG2.3.4; `Adm(μ)` and its maximal translations → RG2.4.3; `W_K≅W₀` over F̆ → RG2.3.4; normal model with geometrically reduced special fibre → §§3.1, 7.6; special fibre as a union of Schubert varieties with closure relations → §3.4, and GS4 §4.17 with GS0 §0.37 and DiamondsAndVStacksPartII §D11.4 (through §7.8, C02).
- Source locators checked against the text: 3 (KZ Theorem 4.4.4 and its proof, printed p. 43; KZ §5.2.1, printed p. 49; KZ's standing p > 2). No target of the seeded sample lies in changed or affected text, and the README flags no locator as unverified.
- Library declarations opened at the pins: `TauCeti.HopfAlgebra.loopGroup` (`TauCeti/Algebra/AlgebraicGroup/LoopGroup/Basic.lean`); the pins of `lake-manifest.json` (Mathlib `9a422c5`, Tau Ceti `f98bd9c`).
- Cross-roadmap citations resolved: 3 (table above), plus the lines of ShimuraVarietiesPartII that cite §7.9. The README at the merge base does not mention the id 7.9; no other open pull request adds a §7.9 here or conflicts in this README (#4186, #4189, #4349, #4355, #4396, #4628 and #4629 conflict with this pull request only in other folders).
- Dependency check: `depcheck: 30 roadmaps, 148 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Nothing changes outside the pull request's own roadmap folders. The automatic checks all passed.
- Elaboration of `Suggested.lean` (`lake env lean`): exit 0, no output. The file declares no theorem and the change adds no declaration; §7.9 is not a headline and is not statable at the pins (no Iwahori–Weyl group, affine flag variety or local model).
- Record against the merge base: no layer, item or heading removed or retitled; 15 added lines (the unit §7.9, at the end of Layer 7 before `### Examples`, with no record line and no gap) and a sentence appended to each of lines 1016 and 1095.
- Overlap check: read DiamondsAndVStacksPartII, FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, GeometricSatakeAndFusion, ShimuraVarietiesPartII; irreducibility of the special fibre at very special level is stated only in §7.9 (ShimuraVarietiesPartII cites it); the admissible special fibre is owned by GeometricSatakeAndFusion GS4 §4.17 and admissible sets by ReductiveGroupsPartII RG2.4.3, both cited; nothing else shared.
- Source independence: changed passages only; 4 passages (the §7.9 statement, its route, its Checks, the two added list sentences) compared with 1 source (KZ pp. 43, 48–49), none shared beyond the standard phrase "unique maximal element"; largest share KPZ (not cited by the change); contents not compared, as no layer is added, removed or reordered.
- Research link: §7.9 is the local integrality at very special level that Kisin–Zhou (2025, Theorem 4.4.4 and §5.2.1) use for normality, the ordinary locus and Kottwitz–Rapoport strata; its validity at every p rests on the Gleason–Lourenço normality theorem (2024) of §7.6. Rests on the README and on KZ, read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
