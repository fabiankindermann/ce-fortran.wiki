<pre>
<span class="fsub">function</span> log_normalCDF(<span class="inp">x</span>, <span class="opt">mu</span>, <span class="opt">sigma</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Calculates the cumulative distribution function<br />
$$<br />
F(x) = frac{1}{2} cdot left[1 + text{erf}left(frac{log(x)-tildemu}{sqrt{2tildesigma^2}}right)right] enspace text{with} enspace text{erf}(x) = frac{2}{sqrt{pi}}cdot int_{-infty}^{x} e^{-t^2} dt<br />
$$<br />
of the log-normal distribution with mean (mu) and variance (sigma^2) using<br />
$$<br />
tilde sigma^2 = logleft(1 + frac{sigma^2}{mu^2}right) quad text{and} quad tilde mu = log(mu) &#8211; frac{tilde sigma^2}{2}.<br />
$$</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x</span></code><br />
The point where to evaluate the cumulative distribution function of the log-normal distribution.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: mu</span></code><br />
The mean of the distribution. If not present, the function uses (mu = e^{0.5}). Note that this input variable needs to be strictly greater than zero.</li>
<li><code><span class="opt">real*8 :: sigma</span></code><br />
The variance (sigma^2) of the distribution. If not present, the function uses (sigma^2 = ecdot (e-1)). Note that this input variable needs to be strictly greater than zero.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: log_normalCDF</code><br />
The value of the cumulative distribution function at <code>x</code>.</li>
</ul>
<h2>References</h2>
<ul>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Toral, R. &#038; Colet, P. (2014). <span style="font-style: italic">Stochastic Numerical Methods: An Introduction for Students and Scientists</span>. Weinheim: Wiley.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog02_15.f90</code></li>
</ul>
</li>
</ul>
