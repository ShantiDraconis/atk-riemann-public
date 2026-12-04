# SU187–SU190: theta moment transfer

Status: analytical derivation, not Lean-certified. RH remains open.

Let theta(x)=sum_{k in Z} exp(-pi k^2 x), h(t)=e^t sum_{k>=1} exp(-pi k^2 e^(4t)), t>=0. The standard modular identity theta(x)=x^(-1/2)theta(1/x) implies q(t)=e^t theta(e^(4t)) is even. Since q=e^t+2h, h'(0)=-1/2.

For p=pi k^2, (D^2-1) exp(t-p e^(4t))=(16p^2 e^(9t)-24p e^(5t)) exp(-p e^(4t)). Thus 8 Phi=(D^2-1)h for the kernel used in SU165. Termwise differentiation on compact intervals is justified by Gaussian domination; h and its derivatives decay superexponentially at +infinity.

Define J_n=int_0^infty t^(2n) h(t) dt and M_n=int_0^infty t^(2n) Phi(t) dt. Integration by parts twice yields
8 M_0=1/2-J_0,
8 M_n=2n(2n-1) J_(n-1)-J_n for n>=1.
In particular J_n<2n(2n-1) J_(n-1) by Phi>0.

For the normalized cosine transform F(z)=sum a_n z^n, a_n=(-1)^n M_n/((2n)! M_0), a_0=1, the formal identity F G=-F', G=sum m_n z^n, gives
m_n=-(n+1)a_(n+1)-sum_{j=1}^n a_j m_(n-j).
This uses the Fourier variable of this kernel; a positive rescaling does not affect Hankel positivity.

The exact moment transfer and coefficient recurrence do not establish universal Hankel positivity. In particular the J_n inequality is only a first-order moment inequality and is not a Gram factorization for m_n.

No claim of novelty or terminal RH proof. No Lean build run.
