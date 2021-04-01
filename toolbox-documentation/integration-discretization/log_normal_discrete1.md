
<pre>
<span class="fsub">subroutine</span> log_normal_discrete(<span class="out">x</span>, <span class="out">prob</span>, <span class="opt">mu</span>, <span class="opt">sigma</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>This subroutine calculates the nodes and weights for an approximation of a one-dimensional log-normal distribution with mean <img src="https://render.githubusercontent.com/render/math?math=\mu"> and variance <img src="https://render.githubusercontent.com/render/math?math=\sigma^2">. We can use these nodes and weights, for example, to calculate moments as<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=E\big[f(x)\big] = \int_{-\infty}^\infty\ \frac{1}{\sqrt{2\pi\tilde \sigma^2}} \cdot \exp\left[-\frac{1}{2}\cdot \left(\frac{\log(x)-\tilde \mu}{\tilde \sigma}\right)^2\right] \cdot f(x)\ dx\ \approx\ \sum_{i=0}^n w_i \cdot f(x_i)"></p>
with<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=\tilde \sigma^2 = \log\left(1 + \frac{\sigma^2}{\mu^2}\right) \quad \text{and} \quad \tilde \mu = \log(\mu) &#8211; \frac{\tilde \sigma^2}{2}."></p>
It therefore uses the Gauss-Hermite quadrature method. </p>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: x(:)</span></code><br />
A one-dimensional array into which the subroutine stores the nodes for the Gauss-Hermite approximation.</li>
<li><code><span class="out">real*8 :: prob(:)</span></code><br />
A one-dimensional array into which the subroutine stores the weights or probabilities for the Gauss-Hermite approximation. Note that <code> prob(:)</code> needs to have exactly the same size as <code>x(:)</code>.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: mu</span></code><br />
The mean <img src="https://render.githubusercontent.com/render/math?math=\mu"> of the log-normally distributed random variable. If not present, the mean is set to a value of <img src="https://render.githubusercontent.com/render/math?math=e^{0.5}">. Note that this input variable needs to be positive.</li>
<li><code><span class="opt">real*8 :: sigma</span></code><br />
The variance <img src="https://render.githubusercontent.com/render/math?math=\sigma^2"> of the log-normally distributed random variable. If not present, the variance is set to a value of <img src="https://render.githubusercontent.com/render/math?math=e\cdot (e-1)">. This input value must be greater than or equal to zero, otherwise the subroutine throws an error message.</li>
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
<li><code>prog05_02.f90</code></li>
<li><code>prog05_03.f90</code></li>
<li><code>prog05_04.f90</code></li>
<li><code>prog05_05.f90</code></li>
</ul>
</li>
</ul>
