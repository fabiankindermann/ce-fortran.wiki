<pre>
<span class="fsub">subroutine</span> spline_interp(<span class="inp">x</span>, <span class="out">c</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>The subroutine <a href="https://www.ce-fortran.com/spline/">spline</a> interpolates one or multi-dimensional data using piecewise third order polynomial or spline function. It does so in one step, meaning that it calculates the parameters defining the interpolating spline and directly uses them to evaluate the resulting spline function at one or several points. Sometimes, it however proves useful to separate the steps of determining the spline and evaluating it. This can be the case when the same spline function shall be used several times in different locations of a program.</p>
<p>The subroutine <a href="https://www.ce-fortran.com/spline_interp/">spline_interp</a> together with the function <a href="https://www.ce-fortran.com/spline_eval/">spline_eval</a> therefore decompose the spline interpolation process into two steps. The subroutine <code>spline_interp</code> determines the parameters of the cubic spline function that interpolates the data <img src="https://render.githubusercontent.com/render/math?math=\{y_i\}_{i=0}^n"> that is located on either an equidistant grid of nodes or one with nodes of growing distance <img src="https://render.githubusercontent.com/render/math?math=\{x_i\}_{i=0}^n">, see <a href="https://www.ce-fortran.com/grid_cons_equi/">grid_Cons_Equi</a> or <a href="https://www.ce-fortran.com/grid_cons_grow/">grid_Cons_Grow</a>. To this end, it calculates an array of coefficients <code>c</code> that contains all necessary information about the spline function. Note that for the calculation of these coefficients, no information about the interpolation nodes is needed. Note further, that this subroutine can interpolate data from one up to seven dimensions. Click on the respective number of dimensions you want to use for interpolation in order to get a description of the input and output variables.</p>
<ul>
<li><button class="expandible" data-toggle="collapse" data-target="#item1">One-dimensional spline interpolation</button>
<div id="item1" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: yi(:)</span></code><br />
A one-dimensional array containing the interpolation data at the (equidistant or growing) nodes <img src="https://render.githubusercontent.com/render/math?math=\{x_i\}_{i=0}^n">. Note that no information about the nodes needs to be supplied at this point.</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: c(:)</span></code><br />
A one-dimensional array into which the subroutine spline_interp stores all necessary information about the interpolating spline function. Note that the array <code>c</code> must have exactly two more elements than the array <code>yi</code>, meaning that when the input data is defined as <code>yi(0:n)</code>, then the coefficients need to be of length <code>c(0:n+2)</code> </li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item2">Two-dimensional spline interpolation</button>
<div id="item2" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: yi(:, :)</span></code><br />
A two-dimensional array containing the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}\right)">. Note that no information about the nodes needs to be supplied at this point.</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: c(:, :)</span></code><br />
A two-dimensional array into which the subroutine spline_interp stores all necessary information about the interpolating spline function. Note that in each dimension, the array <code>c</code> must have exactly two more elements than the array <code>yi</code>, meaning that when the input data is defined as <code>yi(0:n)</code>, then the coefficients need to be of length <code>c(0:n+2)</code> </li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item3">Three-dimensional spline interpolation</button>
<div id="item3" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: yi(:, :, :)</span></code><br />
A three-dimensional array containing the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}, x^3_{i_3}\right)">. Note that no information about the nodes needs to be supplied at this point.</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: c(:, :, :)</span></code><br />
A three-dimensional array into which the subroutine spline_interp stores all necessary information about the interpolating spline function. Note that in each dimension, the array <code>c</code> must have exactly two more elements than the array <code>yi</code>, meaning that when the input data is defined as <code>yi(0:n)</code>, then the coefficients need to be of length <code>c(0:n+2)</code> </li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item4">Four-dimensional spline interpolation</button>
<div id="item4" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: yi(:, :, :, :)</span></code><br />
A four-dimensional array containing the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}, x^3_{i_3}, x^4_{i_4}\right)">. Note that no information about the nodes needs to be supplied at this point.</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: c(:, :, :, :)</span></code><br />
A four-dimensional array into which the subroutine spline_interp stores all necessary information about the interpolating spline function. Note that in each dimension, the array <code>c</code> must have exactly two more elements than the array <code>yi</code>, meaning that when the input data is defined as <code>yi(0:n)</code>, then the coefficients need to be of length <code>c(0:n+2)</code> </li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item5">Five-dimensional spline interpolation</button>
<div id="item5" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: yi(:, :, :, :, :)</span></code><br />
A five-dimensional array containing the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}, x^3_{i_3}, x^4_{i_4}, x^5_{i_5}\right)">. Note that no information about the nodes needs to be supplied at this point.</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: c(:, :, :, :, :)</span></code><br />
A five-dimensional array into which the subroutine spline_interp stores all necessary information about the interpolating spline function. Note that in each dimension, the array <code>c</code> must have exactly two more elements than the array <code>yi</code>, meaning that when the input data is defined as <code>yi(0:n)</code>, then the coefficients need to be of length <code>c(0:n+2)</code> </li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item6">Six-dimensional spline interpolation</button>
<div id="item6" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: yi(:, :, :, :, :, :)</span></code><br />
A six-dimensional array containing the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}, x^3_{i_3}, x^4_{i_4}, x^5_{i_5}, x^6_{i_6}\right)">. Note that no information about the nodes needs to be supplied at this point.</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: c(:, :, :, :, :, :)</span></code><br />
A six-dimensional array into which the subroutine spline_interp stores all necessary information about the interpolating spline function. Note that in each dimension, the array <code>c</code> must have exactly two more elements than the array <code>yi</code>, meaning that when the input data is defined as <code>yi(0:n)</code>, then the coefficients need to be of length <code>c(0:n+2)</code> </li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item7">Seven-dimensional spline interpolation</button>
<div id="item7" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: yi(:, :, :, :, :, :, :)</span></code><br />
A seven-dimensional array containing the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}, x^3_{i_3}, x^4_{i_4}, x^5_{i_5}, x^6_{i_6}, x^7_{i_7}\right)">. Note that no information about the nodes needs to be supplied at this point.</li>
</ul>
<h2><span class="out">Output arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="out">real*8 :: c(:, :, :, :, :, :, :)</span></code><br />
A seven-dimensional array into which the subroutine spline_interp stores all necessary information about the interpolating spline function. Note that in each dimension, the array <code>c</code> must have exactly two more elements than the array <code>yi</code>, meaning that when the input data is defined as <code>yi(0:n)</code>, then the coefficients need to be of length <code>c(0:n+2)</code> </li>
</ul>
</div>
</li>
</ul>
<h2>References</h2>
<ul>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li>Süli, E. &#038; Mayers, D. F. (2003). <span style="font-style: italic">An Introduction to Numerical Analysis</span>. Cambridge: Cambridge University Press.</li>
<li>Powell, M.J.D. (1996). <span style="font-style: italic">Approximation Theory and Methods</span>. Cambridge: Cambridge University Press.</li>
<li>Habermann, C. &#038; Kindermann, F. (2007). Multidimensional spline interpolation: Theory and applications. <span style="font-style: italic">Computational Economics</span>, 30(2), 153-169.</li>
</ul>
</li>
<li>This routine is used in the following programs:
<ul style="list-style: circle;">
<li><code>prog02_18.f90</code></li>
<li><code>prog02_19.f90</code></li>
<li><code>prog08_05.f90</code></li>
<li><code>prog08_06.f90</code></li>
<li><code>prog08_07.f90</code></li>
<li><code>prog09_01.f90</code></li>
<li><code>prog09_02.f90</code></li>
<li><code>prog09_03.f90</code></li>
<li><code>prog09_04.f90</code></li>
<li><code>prog09_05.f90</code></li>
<li><code>prog09_06.f90</code></li>
<li><code>prog09_07.f90</code></li>
</ul>
</li>
</ul>
