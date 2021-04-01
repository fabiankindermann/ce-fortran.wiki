<pre>
<span class="fsub">subroutine</span> simulate_Gamma(<span class="out">x</span>, <span class="opt">alpha</span>, <span class="opt">beta</span>, <span class="opt">fixed</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Simulates independent draws from a random variable following a Gamma distribution with shape parameter <img src="https://render.githubusercontent.com/render/math?math=\alpha"> and rate parameter <img src="https://render.githubusercontent.com/render/math?math=\beta">.</p>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: x</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="out">real*8 :: x(:)</span></code><br />
The subroutine stores the realizations of the draws from the random variable in the scalar or one-dimensional array <code>x</code>. If <code>x</code> is a scalar, the subroutine only draws one realization. If <code>x</code> is a one-dimensional array, the subroutine fills up all the array elements with independent draws from the random variable.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: alpha</span></code><br />
Shape parameter. If not present, the subroutine uses <code>alpha = 1</code>. Note that this input variable needs to be strictly greater than zero.</li>
<li><code><span class="opt">real*8 :: beta</span></code><br />
Rate parameter. If not present, the subroutine uses <code>beta = 1</code>. Note that this input variable needs to be strictly greater than zero.</li>
<li><code><span class="opt">logical :: fixed</span></code><br />
If a logical variable <code>fixed</code> is passed to the subroutine that takes the value <code>.true.</code>, the subroutine uses a fixed random seed. As a result, the sequence of random numbers drawn by the subroutine will always be the same every time your program is restarted. If <code>fixed</code> is not present or takes a value of <code>.false.</code>, then the random seed is initialized at some arbitrary value that depends on the time and date at which you started your program. Hence, the series of random numbers drawn by this subroutine will be different every time your program is restarted.</li>
</ul>
<h2>References</h2>
<ul>
<li>Parts of this routine were copied and adapted from:
<ul style="list-style: circle;">
<li>The <a href="https://gcc.gnu.org/onlinedocs/gcc-4.8.5/gfortran/RANDOM_005fSEED.html" rel="noopener" target="_blank">GNU gfortran compiler documentation</a> for the initialization of the seed of the random number generator.
</ul>
</li>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Toral, R. &#038; Colet, P. (2014). <span style="font-style: italic">Stochastic Numerical Methods: An Introduction for Students and Scientists</span>. Weinheim: Wiley.</li>
<li>Marsaglia, G., Tsang, W.W. (2000). A simple method for generating gamma variables, <span style="font-style: italic">ACM Transactions on Mathematical Software</span>, 26(2), 363-372.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog02_16.f90</code></li>
</ul>
</li>
</ul>
