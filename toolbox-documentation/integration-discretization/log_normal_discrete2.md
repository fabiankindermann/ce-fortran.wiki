
<pre>
<span class="fsub">subroutine</span> log_normal_discrete(<span class="inp">n</span>, <span class="out">x</span>, <span class="out">prob</span>, <span class="opt">mu</span>, <span class="opt">sigma</span>, <span class="opt">rho</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>This subroutine calculates the nodes and weights for an approximation of a two-dimensional log-normal distribution with mean<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=\mu = \begin{bmatrix} \mu_1\\ \mu_2\end{bmatrix} \quad \text{and} \quad \Sigma = \begin{bmatrix} \sigma_1^2 &#038; \rho \sigma_1 \sigma_2\\ \rho \sigma_1 \sigma_2 &#038; \sigma_2^2\end{bmatrix}."></p>
The use of this subroutine is very similar to the use of <code>normal_discrete (two-dimensional)</code> and <code>log_normal_discrete (one-dimensional)</code>.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">integer :: n(2)</span></code><br />
An integer array of length 2 that indicates how many discretization points should be used in each of the two dimension of the log-normal distribution.</li>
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
An array of length 2 that hands over the means <img src="https://render.githubusercontent.com/render/math?math=mu_1"> and <img src="https://render.githubusercontent.com/render/math?math=mu_2"> in each dimension. If not present, each mean is set to a value of <img src="https://render.githubusercontent.com/render/math?math=e^{0.5}">. Note that both entries of this input variable need to be positive.</li>
<li><code><span class="opt">real*8 :: sigma(2)</span></code><br />
An array of length 2 that hands over variances <img src="https://render.githubusercontent.com/render/math?math=\sigma_1^2"> and <img src="https://render.githubusercontent.com/render/math?math=\sigma_2^2"> in each dimension. If not present, the variance is set to a value of <img src="https://render.githubusercontent.com/render/math?math=e\cdot (e-1)">. Both variances must be greater than or equal to zero, otherwise the subroutine throws an error message.</li>
<li><code><span class="opt">real*8 :: rho</span></code><br />
The correlation coefficient of the two-dimensional log-normal distribution. If not present, the correlation coefficient is set to a value of 0.</li>
</ul>
<h2>References</h2>
<ul>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Miranda, M. &#038; Fackler, P. (2002). <span style="font-style: italic">Applied Computational Economics and Finance</span>. Cambridge: MIT Press.
<li>Stoer, J. &#038; Bulirsch, R. (2002). <span style="font-style: italic">Introduction to Numerical Analysis</span>. New York: Springer Text in Applied Mathematics.</li>
<li>Press, W.H., Teukolsky, S.A., Vetterling, W.T. &#038; Flannery, B.P. (1992). <span style="font-style: italic">Numerical Recipes in Fortran 90: The Art of Parallel Scientific Computing</span>, 2nd edition. Cambridge: Cambridge Univeristy Press.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog05_04.f90</code></li>
</ul>
</li>
</ul>
