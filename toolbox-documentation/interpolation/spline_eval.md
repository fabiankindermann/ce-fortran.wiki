<pre>
<span class="fsub">function</span> spline_eval(<span class="inp">x</span>, <span class="inp">c</span>, <span class="inp">left</span>, <span class="inp">right</span>, <span class="opt">growth</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>The subroutine <a href="https://www.ce-fortran.com/spline/">spline</a> interpolates one or multi-dimensional data using piecewise third order polynomial or spline function. It does so in one step, meaning that it calculates the parameters defining the interpolating spline and directly uses them to evaluate the resulting spline function at one or several points. Sometimes, it however proves useful to separate the steps of determining the spline and evaluating it. This can be the case when the same spline function shall be used several times in different locations of a program.</p>
<p>The subroutine <a href="https://www.ce-fortran.com/spline_interp/">spline_interp</a> together with the function <a href="https://www.ce-fortran.com/spline_eval/">spline_eval</a> therefore decompose the spline interpolation process into two steps. The function <code>spline_eval</code> evaluates the cubic spline function that interpolates the data <img src="https://render.githubusercontent.com/render/math?math=\{y_i\}_{i=0}^n"> that is located on either an equidistant grid of nodes or one with nodes of growing distance <img src="https://render.githubusercontent.com/render/math?math=\{x_i\}_{i=0}^n"> at a certain point <code>x</code>. To this end, it the coefficient array <code>c</code> that was determined with the subroutine <a href="https://www.ce-fortran.com/toolbox-documentation/">spline_interp</a>. Note that this function can interpolate data from one up to seven dimensions. If interpolation data is supplied for more than one dimension, it must be located on a rectilinear grid that is created from the Tensor product of equidistant or growing nodes along each dimension. More specifically, for interpolation in <img src="https://render.githubusercontent.com/render/math?math=m"> dimension, the interpolation data is<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=(x_{i_1}^1, x_{i_2}^2, \ldots, x_{i_m}^m, y_{i_1, i_2, \ldots, i_m}) \quad \text{for} \quad i_1 = 0, \ldots, n_1 \enspace , \enspace i_2 = 0, \ldots, n_2 \enspace \ldots \enspace i_m = 0, \ldots, n_m."></p>
Along each dimension <img src="https://render.githubusercontent.com/render/math?math=k = 1, \ldots, m">, the points <img src="https://render.githubusercontent.com/render/math?math=\{x_i^k\}_{i=0}^{n_k}"> form an equidistant or growing grid. Click on the respective number of dimensions you want to use for interpolation in order to get a description of the input variables needed for this function.</p>
<ul>
<li><button class="expandible" data-toggle="collapse" data-target="#item1">One-dimensional spline interpolation</button>
<div id="item1" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x</span></code><br />
The point where to evaluate the interpolating spline. Note that this function does not support calculating spline values for multiple points at once. To do so, you have to call the function several times.</p>
<li><code><span class="inp">real*8 :: c(:)</span></code><br />
A one-dimensional array containing the spline coefficients that correspond to the interpolation data at the (equidistant or growing) nodes <img src="https://render.githubusercontent.com/render/math?math=\{x_i\}_{i=0}^n">. These coefficients can be calculated using the subroutine <a href="https://www.ce-fortran.com/toolbox-documentation/">spline_interp</a>. Note that the nodes themselves need not be supplied, but they are rather defined by the input variables <code>left</code>, <code>right</code> and <code>growth</code>.</li>
<li><code><span class="inp">real*8 :: left</span></code><br />
The left interval endpoint of the (equidistant or growing) grid <img src="https://render.githubusercontent.com/render/math?math=\{x_i\}_{i=0}^n">.</li>
<li><code><span class="inp">real*8 :: right</span></code><br />
The right interval endpoint of the (equidistant or growing) grid <img src="https://render.githubusercontent.com/render/math?math=\{x_i\}_{i=0}^n">.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: growth</span></code><br />
If the gridpoints for which the interpolation data are supplied have a growing distance, you can supply the growth rate through this optional variable. If nothing is passed to the function, it will assume that the interpolation nodes are equidistant.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: spline</code><br />
The value of the interpolating spline function at the point supplied in <code>x</code>.</li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item2">Two-dimensional spline interpolation</button>
<div id="item2" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x(2)</span></code><br />
The point where to evaluate the interpolating spline. This needs to be a one-dimensional array of length 2 through which coordinates along each of the interpolation dimensions are supplied. Note that this function does not support calculating spline values for multiple points at once. To do so, you have to call the function several times.</p>
<li><code><span class="inp">real*8 :: c(:, :)</span></code><br />
A two-dimensional array containing the spline coefficients that correspond to the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}\right)">. These coefficients can be calculated using the subroutine <a href="https://www.ce-fortran.com/toolbox-documentation/">spline_interp</a>. Note that the nodes themselves need not be supplied, but they are rather defined by the input variables <code>left</code>, <code>right</code> and <code>growth</code>.</li>
<li><code><span class="inp">real*8 :: left(2)</span></code><br />
The left interval endpoint of the (equidistant or growing) grid <img src="https://render.githubusercontent.com/render/math?math=\{x^k_i\}_{i=0}^{n_k}"> in each interpolation dimension.</li>
<li><code><span class="inp">real*8 :: right(2)</span></code><br />
The right interval endpoint of the (equidistant or growing) grid <img src="https://render.githubusercontent.com/render/math?math=\{x^k_i\}_{i=0}^{n_k}"> in each interpolation dimension.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: growth(2)</span></code><br />
If the gridpoints for which the interpolation data are supplied have a growing distance, you can supply the growth rate for each dimension through this optional variable. If nothing is passed to the function, it will assume that the interpolation nodes are equidistant.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: spline</code><br />
The value of the interpolating spline function at the point supplied in <code>x</code>.</li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item3">Three-dimensional spline interpolation</button>
<div id="item3" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x(3)</span></code><br />
The point where to evaluate the interpolating spline. This needs to be a one-dimensional array of length 3 through which coordinates along each of the interpolation dimensions are supplied. Note that this function does not support calculating spline values for multiple points at once. To do so, you have to call the function several times.</p>
<li><code><span class="inp">real*8 :: c(:, :, :)</span></code><br />
A three-dimensional array containing the spline coefficients that correspond to the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}, x^3_{i_3}\right)">. These coefficients can be calculated using the subroutine <a href="https://www.ce-fortran.com/toolbox-documentation/">spline_interp</a>. Note that the nodes themselves need not be supplied, but they are rather defined by the input variables <code>left</code>, <code>right</code> and <code>growth</code>.</li>
<li><code><span class="inp">real*8 :: left(3)</span></code><br />
The left interval endpoint of the (equidistant or growing) grid <img src="https://render.githubusercontent.com/render/math?math=\{x^k_i\}_{i=0}^{n_k}"> in each interpolation dimension.</li>
<li><code><span class="inp">real*8 :: right(3)</span></code><br />
The right interval endpoint of the (equidistant or growing) grid <img src="https://render.githubusercontent.com/render/math?math=\{x^k_i\}_{i=0}^{n_k}"> in each interpolation dimension.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: growth(3)</span></code><br />
If the gridpoints for which the interpolation data are supplied have a growing distance, you can supply the growth rate for each dimension through this optional variable. If nothing is passed to the function, it will assume that the interpolation nodes are equidistant.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: spline</code><br />
The value of the interpolating spline function at the point supplied in <code>x</code>.</li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item4">Four-dimensional spline interpolation</button>
<div id="item4" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x(4)</span></code><br />
The point where to evaluate the interpolating spline. This needs to be a one-dimensional array of length 4 through which coordinates along each of the interpolation dimensions are supplied. Note that this function does not support calculating spline values for multiple points at once. To do so, you have to call the function several times.</p>
<li><code><span class="inp">real*8 :: c(:, :, :, :)</span></code><br />
A four-dimensional array containing the spline coefficients that correspond to the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}, x^3_{i_3}, x^4_{i_4}\right)">. These coefficients can be calculated using the subroutine <a href="https://www.ce-fortran.com/toolbox-documentation/">spline_interp</a>. Note that the nodes themselves need not be supplied, but they are rather defined by the input variables <code>left</code>, <code>right</code> and <code>growth</code>.</li>
<li><code><span class="inp">real*8 :: left(4)</span></code><br />
The left interval endpoint of the (equidistant or growing) grid <img src="https://render.githubusercontent.com/render/math?math=\{x^k_i\}_{i=0}^{n_k}"> in each interpolation dimension.</li>
<li><code><span class="inp">real*8 :: right(4)</span></code><br />
The right interval endpoint of the (equidistant or growing) grid <img src="https://render.githubusercontent.com/render/math?math=\{x^k_i\}_{i=0}^{n_k}"> in each interpolation dimension.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: growth(4)</span></code><br />
If the gridpoints for which the interpolation data are supplied have a growing distance, you can supply the growth rate for each dimension through this optional variable. If nothing is passed to the function, it will assume that the interpolation nodes are equidistant.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: spline</code><br />
The value of the interpolating spline function at the point supplied in <code>x</code>.</li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item5">Five-dimensional spline interpolation</button>
<div id="item5" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x(5)</span></code><br />
The point where to evaluate the interpolating spline. This needs to be a one-dimensional array of length 5 through which coordinates along each of the interpolation dimensions are supplied. Note that this function does not support calculating spline values for multiple points at once. To do so, you have to call the function several times.</p>
<li><code><span class="inp">real*8 :: c(:, :, :, :, :)</span></code><br />
A five-dimensional array containing the spline coefficients that correspond to the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}, x^3_{i_3}, x^4_{i_4}, x^5_{i_5}\right)">. These coefficients can be calculated using the subroutine <a href="https://www.ce-fortran.com/toolbox-documentation/">spline_interp</a>. Note that the nodes themselves need not be supplied, but they are rather defined by the input variables <code>left</code>, <code>right</code> and <code>growth</code>.</li>
<li><code><span class="inp">real*8 :: left(5)</span></code><br />
The left interval endpoint of the (equidistant or growing) grid <img src="https://render.githubusercontent.com/render/math?math=\{x^k_i\}_{i=0}^{n_k}"> in each interpolation dimension.</li>
<li><code><span class="inp">real*8 :: right(5)</span></code><br />
The right interval endpoint of the (equidistant or growing) grid <img src="https://render.githubusercontent.com/render/math?math=\{x^k_i\}_{i=0}^{n_k}"> in each interpolation dimension.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: growth(5)</span></code><br />
If the gridpoints for which the interpolation data are supplied have a growing distance, you can supply the growth rate for each dimension through this optional variable. If nothing is passed to the function, it will assume that the interpolation nodes are equidistant.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: spline</code><br />
The value of the interpolating spline function at the point supplied in <code>x</code>.</li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item6">Six-dimensional spline interpolation</button>
<div id="item6" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x(6)</span></code><br />
The point where to evaluate the interpolating spline. This needs to be a one-dimensional array of length 6 through which coordinates along each of the interpolation dimensions are supplied. Note that this function does not support calculating spline values for multiple points at once. To do so, you have to call the function several times.</p>
<li><code><span class="inp">real*8 :: c(:, :, :, :, :, :)</span></code><br />
A six-dimensional array containing the spline coefficients that correspond to the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}, x^3_{i_3}, x^4_{i_4}, x^5_{i_5}, x^6_{i_6}\right)">. These coefficients can be calculated using the subroutine <a href="https://www.ce-fortran.com/toolbox-documentation/">spline_interp</a>. Note that the nodes themselves need not be supplied, but they are rather defined by the input variables <code>left</code>, <code>right</code> and <code>growth</code>.</li>
<li><code><span class="inp">real*8 :: left(6)</span></code><br />
The left interval endpoint of the (equidistant or growing) grid <img src="https://render.githubusercontent.com/render/math?math=\{x^k_i\}_{i=0}^{n_k}"> in each interpolation dimension.</li>
<li><code><span class="inp">real*8 :: right(6)</span></code><br />
The right interval endpoint of the (equidistant or growing) grid <img src="https://render.githubusercontent.com/render/math?math=\{x^k_i\}_{i=0}^{n_k}"> in each interpolation dimension.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: growth(6)</span></code><br />
If the gridpoints for which the interpolation data are supplied have a growing distance, you can supply the growth rate for each dimension through this optional variable. If nothing is passed to the function, it will assume that the interpolation nodes are equidistant.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: spline</code><br />
The value of the interpolating spline function at the point supplied in <code>x</code>.</li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item7">Seven-dimensional spline interpolation</button>
<div id="item7" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x(7)</span></code><br />
The point where to evaluate the interpolating spline. This needs to be a one-dimensional array of length 7 through which coordinates along each of the interpolation dimensions are supplied. Note that this function does not support calculating spline values for multiple points at once. To do so, you have to call the function several times.</p>
<li><code><span class="inp">real*8 :: c(:, :, :, :, :, :, :)</span></code><br />
A seven-dimensional array containing the spline coefficients that correspond to the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}, x^3_{i_3}, x^4_{i_4}, x^5_{i_5}, x^6_{i_6}, x^7_{i_7}\right)">. These coefficients can be calculated using the subroutine <a href="https://www.ce-fortran.com/toolbox-documentation/">spline_interp</a>. Note that the nodes themselves need not be supplied, but they are rather defined by the input variables <code>left</code>, <code>right</code> and <code>growth</code>.</li>
<li><code><span class="inp">real*8 :: left(7)</span></code><br />
The left interval endpoint of the (equidistant or growing) grid <img src="https://render.githubusercontent.com/render/math?math=\{x^k_i\}_{i=0}^{n_k}"> in each interpolation dimension.</li>
<li><code><span class="inp">real*8 :: right(7)</span></code><br />
The right interval endpoint of the (equidistant or growing) grid <img src="https://render.githubusercontent.com/render/math?math=\{x^k_i\}_{i=0}^{n_k}"> in each interpolation dimension.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">real*8 :: growth(7)</span></code><br />
If the gridpoints for which the interpolation data are supplied have a growing distance, you can supply the growth rate for each dimension through this optional variable. If nothing is passed to the function, it will assume that the interpolation nodes are equidistant.</li>
</ul>
<h2><span style="color: #eeeeee">Return Value:</span></h2>
<ul style="list-style: none;">
<li><code>real*8 :: spline</code><br />
The value of the interpolating spline function at the point supplied in <code>x</code>.</li>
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
<li><code>prog08_05m.f90</code></li>
<li><code>prog08_06.f90</code></li>
<li><code>prog08_06m.f90</code></li>
<li><code>prog08_07.f90</code></li>
<li><code>prog09_01.f90</code></li>
<li><code>prog09_01m.f90</code></li>
<li><code>prog09_02.f90</code></li>
<li><code>prog09_02m.f90</code></li>
<li><code>prog09_03.f90</code></li>
<li><code>prog09_03m.f90</code></li>
<li><code>prog09_04.f90</code></li>
<li><code>prog09_04m.f90</code></li>
<li><code>prog09_05.f90</code></li>
<li><code>prog09_05m.f90</code></li>
<li><code>prog09_06.f90</code></li>
<li><code>prog09_06m.f90</code></li>
<li><code>prog09_07.f90</code></li>
<li><code>prog09_07m.f90</code></li>
</ul>
</li>
</ul>
