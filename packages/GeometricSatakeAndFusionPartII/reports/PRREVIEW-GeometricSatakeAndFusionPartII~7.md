# Review of GeometricSatakeAndFusionPartII (pull request #4856 at 0eb9d1b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 17 changed lines since `cc01c42`. The change adds §7.9 and two list sentences that name it. §7.9 states that at a very special parahoric the parahoric μ-admissible set has a unique maximal element, so the geometric special fibre of the normal minuscule local model is irreducible, hence integral. The combinatorial step, the two Checks, the KZ locators and the three supplier citations were checked, and §7.9 is stated for every p, beyond KZ's p > 2, which the route through §7.6 supports. There is no finding. Six small corrections are not blocking: three concern the change (a sentence that treats an orbit as an `O_E`-scheme, a *Needs:* line that leaves out the special-fibre comparison it reaches through §7.8, and a description that does not mention §7.9) and three concern untouched text. Two format notes are not blocking either. Nothing is left for a human to decide.

## C01 — §7.9 says the open orbit of the maximal element "is" the smooth open of §3.7, but that open is an `O_E`-scheme and the orbit is its geometric special fibre

A reader who follows the sentence to §3.7 looks for a subvariety of the special fibre and finds a smooth open subscheme of the integral model. The last sentence of the statement (line 999) reads: "The open orbit of that maximal element is the smooth open of §3.7." In §3.7 (line 501), `M^(wn,∘)` is an open subscheme of `M^wn` that is smooth over `O_E`, and its geometric special fibre is the union of the maximal admissible orbits. At very special level those orbits are a single orbit, because the route puts every `t_λ` in one `W_K`-double coset. For hyperspecial GL₂ and μ = (1,0), the orbit is `P¹` over `k̄` and the smooth open is `P¹` over `O_E`.

The smallest repair is: "The open orbit of that maximal element is the geometric special fibre of the smooth open of §3.7."

## C02 — The *Needs:* line of §7.9 (line 1008) leaves out the comparison that lets the route read the special fibre of the §7.6 model as the admissible locus

For the model of §7.6, the route takes the topological description of the geometric special fibre from GeometricSatakeAndFusion GS4 §4.17 "as in §7.8". GS4 §4.17 describes the reduced special fibre of the v-sheaf `M^v`. Passing from `M^v` to the scheme of §7.6 needs DiamondsAndVStacksPartII §D11.4: the reduction of the kimberlite is the perfection of the special fibre. §7.8 lists §D11.4 on its *Needs:* line (line 995), but §7.9 lists neither §D11.4 nor §7.8. An implementer who works from §7.9's *Needs:* line alone will not find that input.

Adding "§7.8" or "DiamondsAndVStacksPartII §D11.4" to the line would do. The Layer 7 Dependencies already name §D11.4, so the sentence the change adds there needs nothing more.

## C03 — The description does not mention this roadmap's new §7.9, or that ShimuraVarietiesPartII now cites it in place of `gap:local-models`

A reader of the description cannot tell that this roadmap gains a section. Its "New units" table lists fifteen suppliers, none of them GeometricSatakeAndFusionPartII, and the text never names this roadmap. At this head, the pull request adds §7.9 here, with a sentence in the Layer 7 Dependencies (line 1016) and one in Downstream consumers (line 1095). In ShimuraVarietiesPartII, sixteen lines cite "§§3.1, 7.6 and 7.9" or §7.9 where `main` has `gap:local-models`.

A table row "GeometricSatakeAndFusionPartII | §7.9" and one sentence would fix this, for example: "In ShimuraVarietiesPartII, gap local-models, declared on GeometricSatakeAndFusionPartII, becomes a citation of its new §7.9, which states that the geometric special fibre of the normal minuscule local model is integral at very special level, for every p." The supplier count in the first bullet would then go up by one.

## C04 — Untouched text: README, `## Exact supplier contracts`: 42 declared supplier gaps remain

`main` already had these gaps before this pull request, which is not asked to close them. The README has 43 `gap:` labels, one of which is the placeholder `gap:name` in Conventions. The repair for each, in a separate pull request, is the one this pull request applies to ShimuraVarietiesPartII's `gap:local-models`: state the statement in the supplier as a new section at the end of the layer the contract names and cite it, or state it in this roadmap when it is special to it.

## C05 — Untouched text: `Suggested.lean`, module docstring (line 12): "no loop group" is false at the pinned Tau Ceti

A reader who checks the docstring's list of missing carriers will find a loop group in the library. The pinned Tau Ceti (`f98bd9c`) declares `TauCeti.HopfAlgebra.loopGroup`, the formal loop group functor of an affine group given by a Hopf algebra, in `TauCeti/Algebra/AlgebraicGroup/LoopGroup/Basic.lean`. Statability is unaffected, since every headline still needs a parahoric group scheme, an affine flag quotient or a Witt loop space. Replacing "no loop group" with "only the equal-characteristic formal loop group `TauCeti.HopfAlgebra.loopGroup`, with no Witt-vector or twisted loop group and no quotient by the positive loop group" makes the sentence true.

## C06 — Untouched text: README, "From Mathlib" and "From Tau Ceti" (lines 1123 and 1127): the stated pins are not the ones in the manifest

The paragraphs say "Use the pin 1b1ccf4…" and "Use the pin 2fd255d…", but `lake-manifest.json` pins Mathlib at `9a422c5` and Tau Ceti at `f98bd9c`. The file line numbers given after each declaration also drift with every commit. Dropping the hashes and the line numbers, and keeping each declaration's name and file, would make both paragraphs true at any pin.

## N01 — §7.9 writes `t_μ` and "the Weyl orbit of μ", where the RG2.4.3 it cites writes `μ̄ ∈ X_*(T)_I` and `W₀·μ̄`. For ramified groups the image of the absolute orbit is larger: for ramified U₃ and μ = (1,0,0) it contains a torsion class. §7.9 also writes `Adm^K(μ)` for the set of double cosets, where RG2.4.3's `Adm^F(μ)` is `W_F Adm(μ) W_F ⊂ W̃`. Writing `μ̄`, `W₀·μ̄` and "the image of `Adm(μ)` in `W_K\W̃/W_K`" would match the supplier. Also, "p.43" and "p.49" lack the space used elsewhere in the README.

## N02 — Untouched text: README throughout: 117 lines give locators by line number in a text extraction (for example "KZ line 952; AGLR line 2214" in §7.8, and "GORGL line 643" in the supplier contracts). No reader can resolve these; the theorem numbers and printed pages beside them already locate the statements. §7.9 has none. This is for a separate pull request.

## Verified sound

The previous AI review of this folder (of another pull request, at 55cb48f) had no findings. Its C01, about §7.5 still citing GS0 §0.38, is repaired on `main`: no "0.38" remains, and the route of §7.5 cites GS0 §0.40. Its remarks on the docstring, the pins, the inherited gaps and the line-number locators still hold, and appear again above as C04–C06 and N02. Its C02 concerned that pull request's description.

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| §7.9 unique maximal element; Check 1 | hyperspecial GL₂, μ=(1,0) | `Adm(μ)={t_(1,0),t_(0,1),τ}`; `s₁t_(1,0)s₁=t_(0,1)`; τ in the same double coset; 1 class; fibre `P¹` | holds; Check true | none |
| same; Check 2 | Iwahori GL₂, μ=(1,0) | `W_K=1`; 3 classes, 2 maximal of length 1; fibre two `P¹` meeting in 1 point; RG2.3.4: alcove barycentre not very special | Check true; agrees with §3.7 Check 2 | none |
| same, degenerate | μ=0; split rank-1 torus, μ=1 | `Adm(0)={1}`, fibre `Spec k̄`; `Adm={t₁}`, `W_K=1`, fibre a point | holds | none |
| same, hypothesis | unramified SU₃, special vertex not very special (RG2.3.4 Check) | `|W_K|=2`, `|W₀|=6`; `W_K`-orbits on `W₀·μ̄`, μ=(1,0,0): 2 | transitivity fails, so "very special" is used, not "special" | none |
| same, p | p=2, wildly ramified groups | KZ assumes p>2 (§4.1); route: §7.6 (every p) and `W_K≅W₀` (p-free); PZ Cor. 8.4 (arXiv): same argument, x special over F̆ | generality supported | none |
| route: maximal elements | ramified U₃, μ=(1,0,0); `X_*(T)_I≅ℤ⊕ℤ/2` | `W₀·μ̄={±ē₁}`; image of absolute orbit `{ē₁,−ē₁,ē₂}`, `ē₂` torsion, `ℓ(t_ē₂)=0` | only the relative reading is true; the text forces it | N01 |
| "open orbit is the smooth open" | hyperspecial GL₂ | orbit `P¹_k̄`; §3.7 open `P¹_(O_E)`; special fibre of the open = orbit | true after "geometric special fibre of" | C01 |
| §7.9 special fibre of the §7.6 model | Needs line against route | route: GS4 §4.17 and D11.4 ("as in §7.8"); Needs: §4.17 only | input reached only through §7.8 | C02 |
| §7.9 for the §3.1 model | standard range | §3.4: special fibre = reduced admissible union, Bruhat closure relations (KZ §5.2.1 p. 48: Schubert union indexed by `Adm({μ})_J`) | holds | none |
| added Dependencies sentence (line 1016) | §7.9's cross-roadmap needs | GS4 §4.17 already listed; RG2.3.4 and RG2.4.3 named by the sentence; 0 other content | true; names only §7.9's needs | none |
| added consumers sentence (line 1095) | ShimuraVarietiesPartII at this head | 16 citing lines; lines 343 and 1021 use integrality at very special level; ShimuraVarietiesPartII named once here; order 222 < 397 | true; no back-citation | none |
| KZ locators | Thm 4.4.4, p. 43; §5.2.1, p. 49 | Thm 4.4.4 on printed p. 43 (KZ line 1895); proof: single extremal element at very special level (KZ lines 1901–1903); p. 49: `t_μ` unique maximal (KZ line 2170) | match | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.9 | GeometricSatakeAndFusion GS4 §4.17 | yes, on `main` (unchanged by this pull request) | yes: the reduced special fibre of `M^v` is `A_(𝒦,μ)`, for any connected parahoric, with no minuscule or tame hypothesis | passage to the §7.6 scheme by D11.4 (C02) |
| §7.9 | ReductiveGroupsPartII RG2.3.4 | yes, on `main` (*very-special-parahoric*) | yes: very special means special over F̆; for vertices of a σ-stable alcove, `W_K≅W₀` over F̆ | |
| §7.9 | ReductiveGroupsPartII RG2.4.3 | yes, on `main` (*admissible-set*) | yes: the maximal elements of `Adm(μ)` are the `t^(x(μ̄))`, x ∈ W₀; `Adm^F(μ)` and its image in double cosets | notation (N01) |

- Downstream use: integral geometric special fibre of the normal minuscule local model at very special level (§7.9, as ShimuraVarietiesPartII uses it), 5 clauses: very special parahoric → RG2.3.4; `Adm(μ)` and its maximal translations → RG2.4.3; `W_K≅W₀` → RG2.3.4 (van Hoften's condition) and RG2.4.1 *specialVertex_fixer_bijective*; normal model with geometrically reduced special fibre → §§3.1, 7.6; special fibre as a union of Schubert varieties with closure relations → §3.4, and GS4 §4.17 with GS0 §0.37 and DiamondsAndVStacksPartII §D11.4 (through §7.8, C02).
- Source locators checked against the text: 4. These are KZ Theorem 4.4.4 with its proof (p. 43), KZ §5.2.1 (pp. 48–49), KZ's standing p > 2 at the start of §4.1, and PZ Corollary 8.4 in the version read, which KZ cites as PZ13 Corollary 9.4. AGLR Lemma 3.15 and Theorem 6.16 were also read for the inputs of §3.4 and GS4 §4.17. No target of the seeded sample falls in changed or affected text, and the README flags no locator as unverified.
- Library declarations opened at the pins: `TauCeti.HopfAlgebra.loopGroup` (`TauCeti/Algebra/AlgebraicGroup/LoopGroup/Basic.lean`); the pins in `lake-manifest.json` (Mathlib `9a422c5`, Tau Ceti `f98bd9c`).
- Cross-roadmap citations resolved: 3 (table above), plus the 16 lines of ShimuraVarietiesPartII that cite §7.9. Id 7.9 is not mentioned in the README at the merge base, and none of the seven open pull requests that change this roadmap (#4186, #4189, #4349, #4355, #4396, #4628, #4629) adds a §7.9 or conflicts in this README.
- Dependency check: `depcheck: 30 roadmaps, 148 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. Nothing changes outside the pull request's own folders. The automatic checks all passed.
- Elaboration of `Suggested.lean` (`lake env lean`): exit 0, no output. The file declares nothing and the change adds no declaration. §7.9 is not a headline, and it is not statable at the pins (there is no Iwahori–Weyl group, affine flag or local model).
- Record against the merge base: no layer, item or heading is removed or retitled. The change adds 15 lines (the §7.9 unit) and appends a sentence to the ends of two lines (1016 and 1095); the rest of the old text is unchanged. The unit sits at the end of Layer 7, before `### Examples`, with no record line and no gap.
- Overlap check: read DiamondsAndVStacksPartII, FiniteFlatGroupsAndIntegralPadicHodgeTheoryPartII, GeometricSatakeAndFusion and ShimuraVarietiesPartII (scope and ownership, and the sections cited). Irreducibility of the special fibre at very special level is stated only in §7.9: ShimuraVarietiesPartII asked for it on `main` as `gap:local-models` and now cites it. GS4 §4.17 owns the admissible special fibre, and RG2.4.3 owns admissible sets. Nothing else is shared.
- Source independence: changed passages only. 4 passages (the §7.9 statement, its route, its Checks and the two added list sentences) were compared with 2 sources (KZ pp. 43, 48–49; PZ Corollary 8.4), and they share nothing beyond standard terms ("unique maximal element"). The largest share is KPZ, with 88 of 431 source mentions (theorem, section, page and line references counted together; KZ has 32). Contents were not compared, since no layer is added, removed or reordered.
- Research link: §7.9 is the local integrality at very special level that Kisin–Zhou (2025, KZ Theorem 4.4.4 and §5.2.1) use for the ordinary locus and Kottwitz–Rapoport strata, following Pappas–Zhu (2013). Its generality at every p rests on the Gleason–Lourenço normality theorem (GL 2024) of §7.6. This rests on the README and on KZ and PZ, which were read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
