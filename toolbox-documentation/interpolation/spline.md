<pre>
<span class="fsub">function</span> spline(<span class="inp">x</span>, <span class="inp">yi</span>, <span class="inp">left</span>, <span class="inp">right</span>, <span class="opt">growth</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>This function interpolates the data <img src="https://render.githubusercontent.com/render/math?math=\{y_i\}_{i=0}^n"> that is located on either an equidistant grid of nodes or one with nodes of growing distance <img src="https://render.githubusercontent.com/render/math?math=\{x_i\}_{i=0}^n">, see <a href="https://www.ce-fortran.com/grid_cons_equi/">grid_Cons_Equi</a> or <a href="https://www.ce-fortran.com/grid_cons_grow/">grid_Cons_Grow</a>. It therefore uses a piecewise third order polynomial or spline function. Note that this function can interpolate data from one up to seven dimensions. If interpolation data is supplied for more than one dimension, it must be located on a rectilinear grid that is created from the Tensor product of equidistant or growing nodes along each dimension. More specifically, for interpolation in <img src="https://render.githubusercontent.com/render/math?math=m"> dimension, the interpolation data is<br />
<p style="text-align:center"><img src="https://render.githubusercontent.com/render/math?math=(x_{i_1}^1, x_{i_2}^2, \ldots, x_{i_m}^m, y_{i_1, i_2, \ldots, i_m}) \quad \text{for} \quad i_1 = 0, \ldots, n_1 \enspace , \enspace i_2 = 0, \ldots, n_2 \enspace \ldots \enspace i_m = 0, \ldots, n_m."></p>
Along each dimension <img src="https://render.githubusercontent.com/render/math?math=k = 1, \ldots, m">, the points <img src="https://render.githubusercontent.com/render/math?math=\{x_i^k\}_{i=0}^{n_k}"> form an equidistant or growing grid. Click on the respective number of dimensions you want to use for interpolation in order to get a description of the input variables needed for this function.</p>
<ul>
<li><button class="expandible" data-toggle="collapse" data-target="#item1">One-dimensional spline interpolation</button>
<div id="item1" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="inp">real*8 :: x(:)</span></code><br />
The point(s) where to evaluate the interpolating spline. This can be either a scalar or a one-dimensional array of arbitrary size. In the latter case, the spline is evaluated at each point supplied in the array <code>x</code>.</p>
<li><code><span class="inp">real*8 :: yi(:)</span></code><br />
A one-dimensional array containing the interpolation data at the (equidistant or growing) nodes <img src="https://render.githubusercontent.com/render/math?math=\{x_i\}_{i=0}^n">. Note that the nodes themselves need not be supplied, but they are rather defined by the input variables <code>left</code>, <code>right</code> and <code>growth</code>.</li>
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
<li><code>real*8 :: spline</code> &nbsp;&nbsp; or &nbsp;&nbsp; <code>real*8 :: spline(:)</code><br />
The value of the interpolating spline function at the point(s) supplied in <code>x</code>. This is a scalar if <code>x</code> is a scalar and a one-dimensional array if <code>x</code> is an array.</li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item2">Two-dimensional spline interpolation</button>
<div id="item2" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x(2)</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="inp">real*8 :: x(:, 2)</span></code><br />
The point(s) where to evaluate the interpolating spline. This can be either a one-dimensional array of length 2, in which case only one point (with coordinates along each of the interpolation dimensions) is supplied. Alternatively, you can supply a two-dimensional array, where the second dimension is again of length 2. In this case, the spline is evaluated at each point supplied in the array <code>x</code>.</p>
<li><code><span class="inp">real*8 :: yi(:, :)</span></code><br />
A two-dimensional array containing the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}\right)">. Note that the nodes themselves need not be supplied, but they are rather defined by the input variables <code>left</code>, <code>right</code> and <code>growth</code>.</li>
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
<li><code>real*8 :: spline</code> &nbsp;&nbsp; or &nbsp;&nbsp; <code>real*8 :: spline(:)</code><br />
The value of the interpolating spline function at the point(s) supplied in <code>x</code>. This is a scalar if <code>x</code> is a one-dimensional array (i.e. it only represents one point) and a one-dimensional array if <code>x</code> is a two-dimensional array.</li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item3">Three-dimensional spline interpolation</button>
<div id="item3" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x(3)</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="inp">real*8 :: x(:, 3)</span></code><br />
The point(s) where to evaluate the interpolating spline. This can be either a one-dimensional array of length 3, in which case only one point (with coordinates along each of the interpolation dimensions) is supplied. Alternatively, you can supply a two-dimensional array, where the second dimension is again of length 3. In this case, the spline is evaluated at each point supplied in the array <code>x</code>.</p>
<li><code><span class="inp">real*8 :: yi(:, :, :)</span></code><br />
A three-dimensional array containing the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}, x^3_{i_3}\right)">. Note that the nodes themselves need not be supplied, but they are rather defined by the input variables <code>left</code>, <code>right</code> and <code>growth</code>.</li>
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
<li><code>real*8 :: spline</code> &nbsp;&nbsp; or &nbsp;&nbsp; <code>real*8 :: spline(:)</code><br />
The value of the interpolating spline function at the point(s) supplied in <code>x</code>. This is a scalar if <code>x</code> is a one-dimensional array (i.e. it only represents one point) and a one-dimensional array if <code>x</code> is a two-dimensional array.</li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item4">Four-dimensional spline interpolation</button>
<div id="item4" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x(4)</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="inp">real*8 :: x(:, 4)</span></code><br />
The point(s) where to evaluate the interpolating spline. This can be either a one-dimensional array of length 4, in which case only one point (with coordinates along each of the interpolation dimensions) is supplied. Alternatively, you can supply a two-dimensional array, where the second dimension is again of length 4. In this case, the spline is evaluated at each point supplied in the array <code>x</code>.</p>
<li><code><span class="inp">real*8 :: yi(:, :, :, :)</span></code><br />
A four-dimensional array containing the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}, x^3_{i_3}, x^4_{i_4}\right)">. Note that the nodes themselves need not be supplied, but they are rather defined by the input variables <code>left</code>, <code>right</code> and <code>growth</code>.</li>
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
<li><code>real*8 :: spline</code> &nbsp;&nbsp; or &nbsp;&nbsp; <code>real*8 :: spline(:)</code><br />
The value of the interpolating spline function at the point(s) supplied in <code>x</code>. This is a scalar if <code>x</code> is a one-dimensional array (i.e. it only represents one point) and a one-dimensional array if <code>x</code> is a two-dimensional array.</li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item5">Five-dimensional spline interpolation</button>
<div id="item5" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x(5)</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="inp">real*8 :: x(:, 5)</span></code><br />
The point(s) where to evaluate the interpolating spline. This can be either a one-dimensional array of length 5, in which case only one point (with coordinates along each of the interpolation dimensions) is supplied. Alternatively, you can supply a two-dimensional array, where the second dimension is again of length 5. In this case, the spline is evaluated at each point supplied in the array <code>x</code>.</p>
<li><code><span class="inp">real*8 :: yi(:, :, :, :, :)</span></code><br />
A five-dimensional array containing the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}, x^3_{i_3}, x^4_{i_4}, x^5_{i_5}\right)">. Note that the nodes themselves need not be supplied, but they are rather defined by the input variables <code>left</code>, <code>right</code> and <code>growth</code>.</li>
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
<li><code>real*8 :: spline</code> &nbsp;&nbsp; or &nbsp;&nbsp; <code>real*8 :: spline(:)</code><br />
The value of the interpolating spline function at the point(s) supplied in <code>x</code>. This is a scalar if <code>x</code> is a one-dimensional array (i.e. it only represents one point) and a one-dimensional array if <code>x</code> is a two-dimensional array.</li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item6">Six-dimensional spline interpolation</button>
<div id="item6" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x(6)</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="inp">real*8 :: x(:, 6)</span></code><br />
The point(s) where to evaluate the interpolating spline. This can be either a one-dimensional array of length 6, in which case only one point (with coordinates along each of the interpolation dimensions) is supplied. Alternatively, you can supply a two-dimensional array, where the second dimension is again of length 6. In this case, the spline is evaluated at each point supplied in the array <code>x</code>.</p>
<li><code><span class="inp">real*8 :: yi(:, :, :, :, :, :)</span></code><br />
A six-dimensional array containing the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}, x^3_{i_3}, x^4_{i_4}, x^5_{i_5}, x^6_{i_6}\right)">. Note that the nodes themselves need not be supplied, but they are rather defined by the input variables <code>left</code>, <code>right</code> and <code>growth</code>.</li>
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
<li><code>real*8 :: spline</code> &nbsp;&nbsp; or &nbsp;&nbsp; <code>real*8 :: spline(:)</code><br />
The value of the interpolating spline function at the point(s) supplied in <code>x</code>. This is a scalar if <code>x</code> is a one-dimensional array (i.e. it only represents one point) and a one-dimensional array if <code>x</code> is a two-dimensional array.</li>
</ul>
</div>
</li>
<li><button class="expandible" data-toggle="collapse" data-target="#item7">Seven-dimensional spline interpolation</button>
<div id="item7" class="collapse expandible" style="font-size: 17px">
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: x(7)</span></code> &nbsp;&nbsp; or &nbsp;&nbsp; <code><span class="inp">real*8 :: x(:, 7)</span></code><br />
The point(s) where to evaluate the interpolating spline. This can be either a one-dimensional array of length 7, in which case only one point (with coordinates along each of the interpolation dimensions) is supplied. Alternatively, you can supply a two-dimensional array, where the second dimension is again of length 7. In this case, the spline is evaluated at each point supplied in the array <code>x</code>.</p>
<li><code><span class="inp">real*8 :: yi(:, :, :, :, :, :, :)</span></code><br />
A seven-dimensional array containing the interpolation data at the (equidistant or growing) node combinations <img src="https://render.githubusercontent.com/render/math?math=\left(x^1_{i_1}, x^2_{i_2}, x^3_{i_3}, x^4_{i_4}, x^5_{i_5}, x^6_{i_6}, x^7_{i_7}\right)">. Note that the nodes themselves need not be supplied, but they are rather defined by the input variables <code>left</code>, <code>right</code> and <code>growth</code>.</li>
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
<li><code>real*8 :: spline</code> &nbsp;&nbsp; or &nbsp;&nbsp; <code>real*8 :: spline(:)</code><br />
The value of the interpolating spline function at the point(s) supplied in <code>x</code>. This is a scalar if <code>x</code> is a one-dimensional array (i.e. it only represents one point) and a one-dimensional array if <code>x</code> is a two-dimensional array.</li>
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
</ul>
