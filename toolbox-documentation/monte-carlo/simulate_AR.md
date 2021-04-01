<pre>
<span class="fsub">subroutine</span> simulate_AR(<span class="inp">pi</span>, <span class="out">shocks</span>, <span class="opt">fixed</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Simulates a time series <img src="https://render.githubusercontent.com/render/math?math=z_t, t=0, \ldots, T"> of realizations from a discretized AR(1) process. Before being able to apply this simulation procedure, the process needs to be discretized into nodes <img src="https://render.githubusercontent.com/render/math?math=\{\hat z_i\}_{i=0}^n"> and a transition matrix <img src="https://render.githubusercontent.com/render/math?math=\pi = (\hat \pi_{ik})_{i,k=0}^n"> using the subroutine <a href="https://www.ce-fortran.com/discretize_ar/">discretize_AR</a> from the toolbox. The subroutine returns a series of indices <img src="https://render.githubusercontent.com/render/math?math=i_t, t=0, \ldots, T"> that was draw according to the transition matrix <img src="https://render.githubusercontent.com/render/math?math=\hat \pi">. It thereby assumes that <img src="https://render.githubusercontent.com/render/math?math=i_0 = \frac{n}{2} + 1">. To simulate the actual shock values, we just set <img src="https://render.githubusercontent.com/render/math?math=z_t = \hat z_{i_t}">.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">integer :: pi(:, :)</span></code><br />
The transition matrix calculated with the subroutine <a href="https://www.ce-fortran.com/discretize_ar/">discretize_AR</a> . Note that this matrix needs to be a square matrix, the rows of which sum up to 1.</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">integer :: shocks(:)</span></code><br />
The subroutine stores the realizations of the time series in the one-dimensional array <code>shocks</code>. Note that the output values are of integer type, as they denote the indices of the respective discretization nodes.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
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
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog09_03.f90</code></li>
<li><code>prog09_04.f90</code></li>
<li><code>prog09_05.f90</code></li>
<li><code>prog09_06.f90</code></li>
<li><code>prog09_07.f90</code></li>
<li><code>prog09_08.f90</code></li>
</ul>
</li>
</ul>
