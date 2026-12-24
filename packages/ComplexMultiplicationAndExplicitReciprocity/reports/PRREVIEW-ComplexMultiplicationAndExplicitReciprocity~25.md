# Review of ComplexMultiplicationAndExplicitReciprocity (pull request #4629 at ff00df2)
**Verdict:** accepted

**Summary.** An incremental re-review of the 132 lines changed in the folder since `7bbc75a`. All of them come from the merge of `main` (the new §§1.4, 1.6 and 4.6, their contracts, `core = true`, the generated status files); the pull request's own change to this folder is still the seven citations that name AutomorphicGaloisRepresentationsPartII §AG2.0.4 in place of the layer AG2.0, and the section is on `main` with the three names cited. Accepted: no finding, no small correction, two format notes carried on untouched text; nothing is left for a human to decide.

## N01 — Untouched text: README, §1.2 "Serre tensoring by a CM ideal", line 154: `cmSerreTensor M A` is in code font but is declared nowhere

`Suggested.lean` has no declaration of that name, so a reader takes a proposed name for a declaration. "which we call the CM Serre tensor", or the name without code font, would fix it.

## N02 — Untouched text: README, lines 79 and 107 (§0.2) and 158–175 (§1.2): target titles are used as lower-case noun phrases

"a non-galois quartic CM type and its reflex supplies …", a sentence opening "the conductor-three Gaussian order is …", and several times "serre tensoring by a CM ideal". Each would read correctly with the title quoted or capitalised as in its heading.

## Previous findings

The previous review had no finding and no small correction. Its other remarks at this head:

- N01 — not repaired: `cmSerreTensor M A` stands in code font at line 154. Untouched text, carried as N01.
- N02 — not repaired: the lower-case title phrases stand at lines 79, 107 and 158–175. Untouched text, carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §4.1 (the pull request's changed citations; statement unchanged): `r_{l,η}(χ⁻¹)` of §AG2.0.4 has arithmetic Frobenius value `j(ψ_A(v))` | `y²=x³−x` over `ℚ(i)`, prime above 5; variant without the inverse | `#A(𝔽₅)=8`, `a₅=−2`; `π=−1+2i`: trace −2, norm 5. Without inverse: `π⁻¹+π̄⁻¹=−2/5` | Pass: the inverse is needed | None |
| §1.4 (from `main`), Check 1: `α(x,y)=(−x,iy)` has `[α]=i` | `y²=x³−x` | `(iy)²=−y²`, `(−x)³+x=−(x³−x)`: on the curve. `d(−x)/(2iy)=(−1/i)ω=iω`. Conjugate: `(−x,−iy)=−α`, scalar `−i` | Pass | None |
| §1.6 (from `main`): `ρ_ζ` is the change of variables `u=ζ`; kernel of `1−ρ_ζ` has order 3 | `y²=x³+b`, `y²=x³+1` | `a₆↦ζ⁻⁶a₆=a₆`; `(ζ⁻²x,ζ⁻³y)=(ζx,y)`; `ω↦ζω`. Fixed points: `x=0`, `y=±1`, and `O`: 3 = `N(1−ζ)=1+1+1` | Pass | None |
| §4.6 (from `main`): level `|D_K|·N(f(ψ))`, `a_ℓ`, and `η̄=η^∨(1)` | `y²=x³−x`, `K=ℚ(i)`, `ℓ=5,7` | `f(ψ)=(1+i)³`: `4·8=32`, the conductor of the curve. `−1+2i≡−1+6≡0` mod `(5,i−3)`, and `−1+2i−1=i(2+2i)`. `a₅=−2=6−8`; `a₇=0`, `#A(𝔽₇)=8`. `ηη̄(Frob_v)=N(v)`; `det Ind η̄ = det Ind η^∨·χ_cyc²` | Pass | None |

The rows for the other statements stand as in the previous review, of `7bbc75a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 (lines 481, 487, 489), Layer 4 Dependencies (593), Scope and ownership (776), Exact supplier contracts (908, 938) | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, on `main` (heading at line 433 of its README); this pull request does not change that folder | yes: `AlgHeckeChar.galoisChar`, `galoisChar_local` (`v∤l`) and `galoisChar_mul` are in its API list, lines 441, 442, 445 | the only citations the pull request changes in this folder |
| §4.6 (*Needs:* line, from `main`) | GL2AutomorphicRepresentationsAndTransfer §§R16.2.13, R16.3.5, R16.5.3, R16.6.1 and R17.4.16 | yes, on `main` and at this head (headings at lines 543, 655, 972, 1002, 2552 of its README); this pull request does not change that folder | yes: R17.4.16 gives `AI_{K/F}(θ)` cuspidal iff `θ≠θ^σ`, local parameters by local induction, central character `η_{K/F}·θ` restricted, `L_F(s,AI θ)=L_K(s,θ)`; R16.2.13 gives `Ind((z/|z|)^m)`↦`D_{m+1}` (`m=1`: `D₂`); R16.3.5 gives `c(π)=a(r_π,N_π)`; R16.5.3 gives `L(s,π_f)=L_f(s+(k−1)/2)`; R16.6.1 the newform of level the conductor, with `D_k` | number fields `K/F` cover `K/ℚ`; weight `k=2` is inside `k≥2` |
| §4.6 (*Needs:* line, from `main`) | AutomorphicGaloisRepresentations §1.5 | yes, on `main` and at this head (heading at line 1312 of its README); the pull request changes that folder, but no line of §1.5 | yes: the cohomological factor `M_g` with geometric good polynomial `X²−a_pX+ψ(p)p^{k−1}`, so geometric Frobenius has trace `a_ℓ` at good `ℓ`; its arithmetic dual is the classical representation | the convention §4.6 uses (`M_f≅Ind η^∨`, twist by `(1)`) agrees with it |
| §4.6 (*Needs:* line, from `main`) | ArithmeticGaloisRepresentations §§3.5, 5.1 and 5.3 | yes, on `main` and at this head (headings at lines 2833, 3338, 3390 of its README); this pull request does not change that folder | yes: §3.5 states the local induction formula for the conductor of `Ind_{G_L}^{G_K} V`; §5.1 the density of Frobenius lifts; §5.3 that equal characteristic polynomials on a dense set give isomorphic semisimplifications | §3.5 asks characteristic `≠p` and finite wild image, met by a character with complex or `ℓ≠p` coefficients |

- Folder against `7bbc75a`: 132 lines, in `README.md`, `PROGRESS.md`, `STATUS.md` and `metadata.toml`, all brought by the merge of `main`. Folder against the merge base `b25317f`: 7 lines replaced by 7 in the README, all citations of §AG2.0.4; no heading, layer or Lean declaration removed, added or retitled. `Suggested.lean` is unchanged.
- Title and description: the general sentence, that citations of a single section's title or object now name that section and the rest stay layer citations, describes this folder's change exactly; no entry names this roadmap and none is owed. "91 READMEs and 15 `Suggested.lean` files" recounted at this head: 91 and 15, plus the classification file. No supplier is added or dropped for this roadmap.
- Changes outside the folder: `README.md` and `Suggested.lean` files of roadmap folders that are the pull request's own, and its fingerprint-change record; nothing else.
- `metadata.toml` has `topic = "math.NT"` and `core = true` (from `main`).
- `Suggested.lean` elaborates with `sorry` warnings only (lines 72 and 95).
- Automatic checks: all passed. Dependency check output: `depcheck: 110 roadmaps, 515 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. Section check output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Overlaps: no other open pull request changes this roadmap; no id is dropped on either side. ReductiveGroups §3A.8 and SchemeAndStackFoundations §§0.32–0.34 are added by this pull request and by other open ones (the second to merge renumbers its addition and its citations); the description says so, and this roadmap cites none of them.
- Seeded sample: §§1.4, 1.6 and 4.6 lie in text the merge brought from `main` and are computed in the table; they cite no source locator except BT §3.1 p.6 in §4.6, read in the earlier review. The other sampled targets are unchanged and stand as read in the earlier full review.
- Filed text: none found.

Overlap check: read ComplexMultiplicationAndExplicitReciprocityPartII, NonordinaryCMSpecialValues, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared by the change. The one object it touches, the Galois avatar of an algebraic Hecke character, is owned by AutomorphicGaloisRepresentationsPartII §AG2.0.4 and cited here.

Source independence: changed passages only; the pull request's change alters a supplier citation only, so 0 passages needed comparison; largest share MilneCM; arrangement not compared, since the pull request adds, removes or reorders no layer.

Research link: Layer 4's attached character, `L(E/K)=L(ψ)L(ψ̄)` and the Tate-module splitting are inputs of Burungale–Tian's rank-zero `p`-converse (BT, arXiv 2025, Annals 2026, proof of Theorem 1.1); Layers 2–3 state explicit CM reciprocity (MilneCM §9). Rests on the README's References and on BT read at p.6.

Scope: mainstream mathematics — number theory. Verified through Crossref and Numdam: Shimura, Acta Math. 141 (1978); Gross–Zagier, Invent. Math. 84 (1986); Yang, Math. Ann. 329 (2004); Kato, Astérisque 295 (2004). Streng's reciprocity law is an arXiv preprint resting on Shimura's refereed law. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made by the automatic checks; the kinds the pull request's record gives were not judged. The description's counts of fingerprint changes (2468 sections, 86 roadmaps, 2420 editorial) were not recomputed; the record has 48 entries marked strengthened, as the description says.

## Source issues

- none

## For the human reviewers

- none
