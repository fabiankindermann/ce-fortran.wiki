
<pre>
<span class="fsub">function</span> normalCDF_Inv(<span class="inp">x</span>, <span class="opt">mu</span>, <span class="opt">sigma</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Calculates the inverse of the cumulative distribution function<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=F^{-1}(x) = \mu + \sigma\sqrt{2}\cdot \text{erf}^{-1}\left(2x-1\right) \enspace \text{for} \enspace x \in (0, 1)"></p>
of the normal distribution with mean <img src="https://render.githubusercontent.com/render/math?math=\mu"> and variance <img src="https://render.githubusercontent.com/render/math?math=\sigma^2">.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x</span></code><br />
The point where to evaluate the inverse of the cumulative distribution function of the normal distribution. </li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: mu</span></code><br />
The mean of the distribution. If not present, the function uses <code>mu = 0</code>.</li>
<li><code><span class="opt">real*8 :: sigma</span></code><br />
The variance <img src="https://render.githubusercontent.com/render/math?math=\sigma^2"> of the distribution. If not present, the function uses <code>sigma = 1</code>. Note that this input variable needs to be strictly greater than zero.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: normalCDF_Inv</code><br />
The value of the inverse of the cumulative distribution function at <code>x</code>.</li>
</ul>
<h2>References</h2>
<ul>
<li>Parts of this routine were copied and adapted from:
<ul style="list-style: circle;">
<li>Fortran Code by John Burkardt available as <a href="https://people.sc.fsu.edu/~jburkardt/f_src/asa241/asa241.html" rel="noopener" target="_blank">Algorithm ASA241</a>.</li>
</ul>
</li>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Toral, R. &#038; Colet, P. (2014). <span style="font-style: italic">Stochastic Numerical Methods: An Introduction for Students and Scientists</span>. Weinheim: Wiley.</li>
<li>Wichura, M. (1988). Algorithm AS 241: The Percentage Points of the Normal Distribution. <span style="font-style: italic">Applied Statistics</span>, 37(3), 477-484.</li>
</ul>
</li>
</ul>
