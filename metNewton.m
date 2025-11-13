function metNewton (f, linf, lsup, xinit, tole, uifig, uiax)

  %syms xk xi fun(x);
  %fun(x) = f;
  %fd(x) = diff(fun(x));
  %xi = xinit;

  %i = 1;
  %j = 40;
  %ejecutar = true;

  %while (i < j) & (ejecutar)

    %fval = fun(xi);
    %fdval = fd(xi);

    %xk = xi - (fval/fdval);

    %if abs(double(xk) - double(xi)) < tol | abs(double(fun(xk))) < tol
      %disp("Calculo terminado!")
      %fprintf("Interacion: %i\nxk = %s\n", i, char(vpa(xk,9)))
     % break
    %endif

   % xi = xk;

  % fprintf("Interacion: %i\nxk = %s\n", i, char(vpa(xk,9)))
  % i = i + 1;
  %endwhile

  syms xk xi fn(x);
  xi = xinit;
  fn(x) = f;
  fd(x) = diff(fn(x));
  tol = tole;

  try
    [e,d] = fplot([fn(x),fn(xi) + fd(xi)*(x - xi)], [linf,lsup]);
    plot(uiax,e,d)
    hold (uiax)
    grid (uiax)
  catch er
    disp(er)
    disp("Apagalo, Otto!")
  end_try_catch

  tab = uitable("parent", uifig, "backgroundcolor", [0.5 0.5 0.5; 0.8 0.8 0.8],...
    "units", "normalized", "position", [0.4 0 0.6 0.4], "columnname",...
    {"Numero de iteracion"; "xr"; "Valor del punto (xr, f(xr))"; "Error actual"}, "columnwidth", {140, 180, 180, 170},...
    "columnformat", {"numeric", "char", "char", "char"},...
    "rowname", {});

  i = 1;
  j = 150;
  ejecutar = true;

  if fd(x) != 0
    while (i < j) & (ejecutar)

      fval = fn(xi);
      fdval = fd(xi);

      try
        xk = xi - (fval/fdval);
      catch er
        disp("Hubo un error en el calculo de xk.")
        disp(er)
        break
      end_try_catch

      # Prueba try-catch para graficar las rectas sucesivas y las raices calculadas.
      try
        [f,g] = fplot(fn(xk) + fd(xk)*(x - xk), [linf,lsup]);
        plot(uiax,f,g)
        plot(uiax, double(xk), double(fn(xk)), 'ro')
      catch er
        disp(er)
        disp("Apagalo, Otto!")
        break
      end_try_catch

      valid1 = abs(double(xk) - double(xi));
      valid2 = abs(double(fn(xk)));

      d2 = vpa(xk,9);
      d3 = vpa(valid2,11);
      d4 = vpa(fn(xk),9)

      datosAnt = get(tab, "data");
      datosNue = {i, char(d2), char(d4), char(d3)};

      if rows(datosAnt) > 0
        datos = {};
        for n=1:rows(datosAnt)
          datos(n,:) = {datosAnt{n,:}};
        endfor
          datos(rows(datosAnt) + 1,:) = datosNue;
        set(tab, "data", datos)
      else
        set(tab, "data", datosNue)
      endif

      if valid1 < tol | valid2 < tol
        disp("Calculo Terminado!")
        #fprintf("Iteracion: %i\nRaiz xk: %f\n", i, double(xk))
        break
      endif

      xi = xk;
      f = [];
      g = [];

      #fprintf("Iteracion: %i\nRaiz: %f\n", i, double(xk))
      i = i + 1;
    endwhile
  else
    disp("ERROR: no se puede realizar porque la derivada es 0")
  endif

  hold(uiax, "off")

endfunction
