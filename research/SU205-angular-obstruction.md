# SU205: angular identity and obstruction

For any entire F, U=|F|^2 and N=Im(-z F' conjugate(F)), differentiation at fixed radius gives d_theta U=2N.

The Laplacian identity is Delta N=-4 Im(z F'' conjugate(F')). A proposed sufficient route via superharmonicity (Delta N<=0) is not even necessary for polynomials with exclusively positive real roots. Take F=(1-z)(1-z/2). Then F'=z-3/2, F''=1, and Delta N=6 Im(z)>0 in the upper half-plane. Nevertheless N>=0 there, by the product formula N=Im(z) sum_j lambda_j product_(k != j)|1-z/lambda_k|^2 / lambda_j^2, with lambda_j=1,2.

This refutes a general implication from positive real roots to superharmonicity; it does not establish the sign of Delta N for xi. Angular monotonicity is an equivalent RH criterion, not an independent proof. SU205 remains OPEN. No Lean build or novelty audit performed.
