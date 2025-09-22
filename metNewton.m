function metNewton (f, xinit, tol)

  syms xk xi fun(x);
  fun(x) = f;
  fd(x) = diff(fun(x));
  xi = xinit;

  i = 1;
  j = 10;
  ejecutar = true;

  while (i < j) & (ejecutar)

    fval = fun(xi);
    fdval = fd(xi);

    xk = xi - (fval/fdval);

    if abs(double(xk) - double(xi)) < tol | abs(double(fun(xk))) < tol
      disp("Calculo terminado!")
      fprintf("Interacion: %i\nxk = %s\n", i, char(vpa(xk,9)))
      break
    endif

    xi = xk;

    fprintf("Interacion: %i\nxk = %s\n", i, char(vpa(xk,9)))
    i = i + 1;
  endwhile

endfunction
