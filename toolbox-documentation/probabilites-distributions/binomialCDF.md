
<pre>
<span class="fsub">function</span> binomialCDF(<span class="inp">k</span>, <span class="inp">n</span>, <span class="inp">p</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Calculates the cumulative distribution function<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=F(k) = \begin{cases}0 &#038; \text{for } k \lt 0\\\sum_{i=0}^k \begin{pmatrix}n\\ i\end{pmatrix}\cdot p^i\cdot (1-p)^{n-i} \enspace&#038; \text{for } k \in \{0, 1, \ldots, n\}\\1 &#038; \text{for } k \gt n\end{cases}"></p>
of the binomial distribution with <img src="https://render.githubusercontent.com/render/math?math=n"> draws and a probability <img src="https://render.githubusercontent.com/render/math?math=p"> to draw a value of <img src="https://render.githubusercontent.com/render/math?math=1">.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">integer :: k</span></code><br />
The point where to evaluate the cumulative distribution function of the binomial distribution.</li>
<li><code><span class="inp">integer :: n</span></code><br />
The number of independent draws. Note that this input parameter can not be negative.</li>
<li><code><span class="inp">real*8 :: p</span></code><br />
The probability that a value of <img src="https://render.githubusercontent.com/render/math?math=1"> is drawn in each experiment. Note that this input parameter needs to be in the interval <img src="https://render.githubusercontent.com/render/math?math=[0; 1]">.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: binomialCDF</code><br />
The value of the cumulative distribution function at <code>k</code>.</li>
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
