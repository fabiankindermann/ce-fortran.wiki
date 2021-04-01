<pre>
<span class="fsub">function</span> GammaCDF(<span class="inp">x</span>, <span class="opt">alpha</span>, <span class="opt">beta</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Calculates the cumulative distribution function<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=F(x) = \frac{\gamma(\alpha, \beta x)}{\Gamma(\alpha)}"></p>
of the Gamma distribution with shape <img src="https://render.githubusercontent.com/render/math?math=\alpha"> and rate <img src="https://render.githubusercontent.com/render/math?math=\beta">. <img src="https://render.githubusercontent.com/render/math?math=\gamma(x, y)"> denotes the lower incomplete gamma function.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x</span></code><br />
The point where to evaluate the cumulative distribution function of the Gamma distribution.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: alpha</span></code><br />
Shape parameter. If not present, the function uses <code>alpha = 1</code>. Note that this input variable needs to be strictly greater than zero.</li>
<li><code><span class="opt">real*8 :: beta</span></code><br />
Rate parameter. If not present, the function uses <code>beta = 1</code>. Note that this input variable needs to be strictly greater than zero.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: GammaCDF</code><br />
The value of the cumulative distribution function at <code>x</code>.</li>
</ul>
<h2>References</h2>
<ul>
<li>Parts of this routine were copied and adapted from:
<ul style="list-style: circle;">
<li>Fortran Code by John Burkardt available as <a href="https://people.sc.fsu.edu/~jburkardt/f_src/asa239/asa239.html" rel="noopener" target="_blank">Algorithm ASA239</a>.</li>
</ul>
</li>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Toral, R. &#038; Colet, P. (2014). <span style="font-style: italic">Stochastic Numerical Methods: An Introduction for Students and Scientists</span>. Weinheim: Wiley.</li>
<li>Shea, B. (1988). Algorithm AS 239: Chi-squared and Incomplete Gamma Integral, <span style="font-style: italic">Applied Statistics</span>, 37(3), 466-473.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog02_15.f90</code></li>
</ul>
</li>
</ul>
