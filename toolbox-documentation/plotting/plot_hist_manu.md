<pre>
<span class="fsub">subroutine</span> plot_hist(<span class="inp">xin</span>, <span class="inp">yin</span>, <span class="opt">color</span>, <span class="opt">legend</span>)
</pre>
<h2><span class="fsub2">Description:</span></h2>
<p>Our toolbox provides a set of routines that can be used for plotting graphs directly out of your Fortran program. The plotting process for 2D-graphs thereby consists of two steps. The subroutines <a href="https://www.ce-fortran.com/plot/">plot</a> and <a href="https://www.ce-fortran.com/plot_hist/">plot_hist</a> allow to add plotdata (i.e. lines, dots and histograms) to your plots (almost as many as you want). After you&#8217;ve added all the necessary data to your plot, you can start the plotting process by means of the subroutine <a href="https://www.ce-fortran.com/execplot/">execplot</a>, which will transfer your plot data to the program <a href="http://gnuplot.info/" target=_blank>GNUplot</a> and start this program, so that your graphs will be displayed in a pop-up window. </p>
<p>The subroutine <code>plot_hist</code> with manual plot creation adds as histogram to your plot. The histogram needs to manually be created by the user. The subroutine takes the centers of the histogram bins as well as the bin heights as input data.</p>
<h2><span class="inp">Input arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="inp">real*8 :: xin(:)</span></code><br />
This is a one-dimensional array of arbitrary length that defines the centers of the histogram bins.</li>
<li><code><span class="inp">real*8 :: yin(:)</span></code><br />
This is a one-dimensional array that defines the hights of the different histogram bins. This array needs to have exactly the same length as the array <code>xin</code>. Otherwise the subroutine throws an error message.</li>
</ul>
<h2><span class="opt">Optional arguments:</span></h2>
<ul style="list-style: none;">
<li><code><span class="opt">character(LEN=*) :: color</span></code><br />
This <code>character</code> argument allows to specify the color of the line that should be drawn. You can use both literal color names like <code>'blue'</code> or <code>'red'</code> or hexadecimal color codes like <code>'#0000FF'</code> for blue or <code>'#FF0000'</code> for red. The internet offers multiple sources that allow you to determine the hexadecimal codes of colors. For further information about colors in GNUplot, you can look at its <a href="http://www.gnuplot.info/documentation.html" target=_blank>documentation</a>. If no color value is specified, then the plotting routine will give each line a different color according to a predetermined color scheme.</li>
<li><code><span class="opt">character(LEN=*) :: legend</span></code><br />
Through this character variable of arbitrary length, you can supply a legend entry for the respective line you want to plot.</li>
</ul>
<h2>References</h2>
<ul>
<li>For further reading refer to:
<ul style="list-style: circle;">
<li><a href="http://www.gnuplot.info/documentation.html" rel="noopener" target="_blank">The gnuplot documentation.</a></li>
</ul>
</li>
</ul>
