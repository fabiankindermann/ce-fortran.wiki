
<pre>
<span class="fsub">subroutine</span> normal_discrete(<span class="inp">n</span>, <span class="out">x</span>, <span class="out">prob</span>, <span class="opt">mu</span>, <span class="opt">sigma</span>, <span class="opt">rho</span>)
<<<<<<< HEAD
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>This subroutine calculates the nodes and weights for an approximation of a two-dimensional normal distribution with mean<br />
$$<br />
mu = begin{bmatrix} mu_1\ mu_2end{bmatrix} quad text{and} quad Sigma = begin{bmatrix} sigma_1^2 &#038; rho sigma_1 sigma_2\ rho sigma_1 sigma_2 &#038; sigma_2^2end{bmatrix}.<br />
$$<br />
We can use these nodes and weights, for example, to calculate moments as<br />
$$<br />
Ebig[f(x_1, x_2)big] = int_{-infty}^inftyint_{-infty}^infty varphi_{mu, Sigma}(x_1, x_2) cdot f(x_1, x_2)  dx_1dx_2 approx sum_{i=0}^n w_i cdot f(x_i)<br />
$$<br />
with<br />
$$<br />
varphi_{mu, Sigma}(x_1, x_2) = frac{1}{2pisigma_1sigma_2sqrt{1-rho^2}} cdot expleft[-frac{1}{2(1-rho^2)}cdot left(frac{(x_1-mu_1)^2}{sigma_1^2} + frac{(x_2-mu_2)^2}{sigma_2^2} &#8211; frac{2rho(x_1-mu_1)(x_2-mu_2)}{sigma_1sigma_2}right)right].<br />
$$</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">integer :: n(2)</span></code><br />
An integer array of length 2 that indicates how many discretization points should be used in each of the two dimension of the normal distribution.</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: x(:, :)</span></code><br />
A two-dimensional array into which the subroutine stores the nodes for the Gauss-Hermite approximation. Along the first dimension, this array needs to have the length <code>n(1)*n(2)</code>. Along the second dimension, the size needs to be <code>2</code>.</li>
<li><code><span class="out">real*8 :: prob(:)</span></code><br />
A one-dimensional array into which the subroutine stores the weights or probabilities for the Gauss-Hermite approximation. Note that <code>prob(:)</code> needs to have exactly the the length <code>n(1)*n(2)</code>.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: mu(2)</span></code><br />
An array of length 2 that hands over the means (mu_1) and (mu_2) in each dimension. If not present, the mean is set to a value of 0.</li>
<li><code><span class="opt">real*8 :: sigma(2)</span></code><br />
An array of length 2 that hands over variances (sigma_1^2) and (sigma_2^2) in each dimension. If not present, the variance is set to a value of 1. Both variances must be greater than or equal to zero, otherwise the subroutine throws an error message.</li>
<li><code><span class="opt">real*8 :: rho</span></code><br />
The correlation coefficient of the two-dimensional normal distribution. If not present, the correlation coefficient is set to a value of 0.</li>
</ul>
<h2>References</h2>
<ul>
<li>Parts of this routine were copied and adapted from:
<ul style="list-style: circle;">
<li>the Matlab codes provided in the <a href="http://www4.ncsu.edu/~pfackler/compecon/toolbox.html" rel="noopener" target="_blank">CompEcon toolbox</a> of Mario Miranda and Paul Fackler</li>
</ul>
</li>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Miranda, M. &#038; Fackler, P. (2002). <span style="font-style: italic">Applied Computational Economics and Finance</span>. Cambridge: MIT Press.
<li>Stoer, J. &#038; Bulirsch, R. (2002). <span style="font-style: italic">Introduction to Numerical Analysis</span>. New York: Springer Text in Applied Mathematics.</li>
<li>Press, W.H., Teukolsky, S.A., Vetterling, W.T. &#038; Flannery, B.P. (1992). <span style="font-style: italic">Numerical Recipes in Fortran 90: The Art of Parallel Scientific Computing</span>, 2nd edition. Cambridge: Cambridge Univeristy Press.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog10_04.f90</code></li>
<li><code>prog10_05.f90</code></li>
<li><code>prog10_06.f90</code></li>
</ul>
</li>
</ul>
=======
</pre>
<h2>Description:</h2>
<p>This subroutine calculates the nodes and weights for an approximation of a two-dimensional normal distribution with mean<br />
$$<br />
mu = begin{bmatrix} mu_1\ mu_2end{bmatrix} quad text{and} quad Sigma = begin{bmatrix} sigma_1^2 &#038; rho sigma_1 sigma_2\ rho sigma_1 sigma_2 &#038; sigma_2^2end{bmatrix}.<br />
$$<br />
We can use these nodes and weights, for example, to calculate moments as<br />
$$<br />
Ebig[f(x_1, x_2)big] = int_{-infty}^inftyint_{-infty}^infty varphi_{mu, Sigma}(x_1, x_2) cdot f(x_1, x_2)  dx_1dx_2 approx sum_{i=0}^n w_i cdot f(x_i)<br />
$$<br />
with<br />
$$<br />
varphi_{mu, Sigma}(x_1, x_2) = frac{1}{2pisigma_1sigma_2sqrt{1-rho^2}} cdot expleft[-frac{1}{2(1-rho^2)}cdot left(frac{(x_1-mu_1)^2}{sigma_1^2} + frac{(x_2-mu_2)^2}{sigma_2^2} &#8211; frac{2rho(x_1-mu_1)(x_2-mu_2)}{sigma_1sigma_2}right)right].<br />
$$</p>
<h4><span class="inp">Input arguments:</span></h4>
<ul style="list-style: none;">
<li><code><span class="inp">integer :: n(2)</span></code><br />
An integer array of length 2 that indicates how many discretization points should be used in each of the two dimension of the normal distribution.</li>
</ul>
<h4><span class="out">Output arguments:</span></h4>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: x(:, :)</span></code><br />
A two-dimensional array into which the subroutine stores the nodes for the Gauss-Hermite approximation. Along the first dimension, this array needs to have the length <code>n(1)*n(2)</code>. Along the second dimension, the size needs to be <code>2</code>.</li>
<li><code><span class="out">real*8 :: prob(:)</span></code><br />
A one-dimensional array into which the subroutine stores the weights or probabilities for the Gauss-Hermite approximation. Note that <code>prob(:)</code> needs to have exactly the the length <code>n(1)*n(2)</code>.</li>
</ul>
<h4><span class="opt">Optional arguments:</span></h4>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: mu(2)</span></code><br />
An array of length 2 that hands over the means (mu_1) and (mu_2) in each dimension. If not present, the mean is set to a value of 0.</li>
<li><code><span class="opt">real*8 :: sigma(2)</span></code><br />
An array of length 2 that hands over variances (sigma_1^2) and (sigma_2^2) in each dimension. If not present, the variance is set to a value of 1. Both variances must be greater than or equal to zero, otherwise the subroutine throws an error message.</li>
<li><code><span class="opt">real*8 :: rho</span></code><br />
The correlation coefficient of the two-dimensional normal distribution. If not present, the correlation coefficient is set to a value of 0.</li>
</ul>
<h2>References</h2>
<ul>
<li>Parts of this routine were copied and adapted from:
<ul style="list-style: circle;">
<li>the Matlab codes provided in the <a href="http://www4.ncsu.edu/~pfackler/compecon/toolbox.html" rel="noopener" target="_blank">CompEcon toolbox</a> of Mario Miranda and Paul Fackler</li>
</ul>
</li>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Miranda, M. &#038; Fackler, P. (2002). <span style="font-style: italic">Applied Computational Economics and Finance</span>. Cambridge: MIT Press.
<li>Stoer, J. &#038; Bulirsch, R. (2002). <span style="font-style: italic">Introduction to Numerical Analysis</span>. New York: Springer Text in Applied Mathematics.</li>
<li>Press, W.H., Teukolsky, S.A., Vetterling, W.T. &#038; Flannery, B.P. (1992). <span style="font-style: italic">Numerical Recipes in Fortran 90: The Art of Parallel Scientific Computing</span>, 2nd edition. Cambridge: Cambridge Univeristy Press.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog10_04.f90</code></li>
<li><code>prog10_05.f90</code></li>
<li><code>prog10_06.f90</code></li>
</ul>
</li>
</ul>
>>>>>>> fc22323299d9604855bbe128cbd32fbaedd1617e
