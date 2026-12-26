### 1.5 Shear form of orthogonalisation

Let `K` be a complete ultrametric normed field and `E` an ultrametric seminormed `K`-space. For
`C≥1`, a finite family `b` of `E` is `C`-orthogonal if `‖a_i‖‖b_i‖≤C‖Σ_j a_j b_j‖` for all scalars
`a` and every `i`, that is `TauCeti.IsTOrthogonalFamily K (1/C) b`. A shear of a finite family
`x=(x_1,…,x_m)` is a family `y` with each `y_i−x_i` in the span of the `x_j` with `j<i`.

Target: (a) for every `C>1`, every finite family of `E` has a `C`-orthogonal shear, and an initial
segment of the family that is `C′`-orthogonal for some `C′<C` can be kept unchanged; (b) if `K` is
spherically complete (`TauCeti.SphericallyCompleteSpace`), `C=1` is allowed: every finite family has
a `1`-orthogonal shear, keeping any initial segment that is `1`-orthogonal; (c) a shear of a basis
is a basis, the change of basis being unitriangular, with the same initial spans. This extends the
orthogonal bases of §1.3 to the form in which a given family is changed by a unitriangular matrix,
and to spherically complete fields.

Route: induction on the length. Given a shear `y_1,…,y_(i−1)` of the first `i−1` vectors with
constant `D`, choose `z` in their span with `‖x_i−z‖` at most `λ` times the distance from `x_i` to
that span, for some `λ>1` (a finite-dimensional span is closed modulo the vectors of norm `0`, so a
distance `0` is attained), and put `y_i=x_i−z`. For a combination `s` of the earlier `y_j`,
`‖a_iy_i+s‖≥‖a_i‖·dist(y_i,span)≥λ⁻¹‖a_iy_i‖`, and then `‖s‖≤λ‖a_iy_i+s‖` by the ultrametric
inequality, so the new family is `λD`-orthogonal; the factors `λ` are chosen with product times the
constant of the kept segment below `C`. Over a spherically complete `K` the distance is attained
(`Submodule.exists_infDist_eq_dist_of_sphericallyComplete`, in the separation quotient when `E` is
only seminormed), and `TauCeti.IsTOrthogonalFamily.finCons` keeps the constant `1`. For `C>1` and
no kept segment, `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` gives a family with the
same initial spans; dividing each member by its coefficient at `x_i`, and taking `0` where `x_i`
lies in the span of the earlier vectors, gives a shear with the same constant. *Needs:*
`TauCeti.IsTOrthogonalFamily`, `TauCeti.IsTOrthogonalFamily.finCons`,
`Submodule.exists_infDist_eq_dist_of_sphericallyComplete`,
`TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq`, `TauCeti.SphericallyCompleteSpace`.

**Checks.**

- Over `ℚ_p` with the max norm on `ℚ_p²`, `x=((1,1),(1,1+p))` is not `1`-orthogonal:
  `‖x_2−x_1‖=‖p‖<1=‖x_1‖`. Its shear `y=((1,1),(0,p))` is: `‖a_1y_1+a_2y_2‖` is
  `max(‖a_1‖,‖a_1+a_2p‖)≥max(‖a_1‖,‖a_2p‖)`.
- A `1`-orthogonal family is its own shear for every `C≥1`, and (a) and (b) keep it.
