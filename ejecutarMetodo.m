function ejecutarMetodo (uif, mousebuttondown, op, fun, xinf, xsup, xini, uiax, uifig)
  op = get(op, "value");
  f = get(fun, "string");
  li = get(xinf, "string");
  ls = get(xsup, "string");
  xinit = get(xini, "string");
  #tabData = get(uitab, "data");

  linf = str2double(li);
  lsup = str2double(ls);

  switch op
    case {2}
      syms xk xi fn(x);
      xi = xinit;
      fn(x) = f;
      fd(x) = diff(fn(x));
      tol = 0.00000001;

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
         {"Iteracion"; "xi"; "xr"; "ε"}, "columnwidth", {126, 180, 180, 180},...
         "columnformat", {"numeric", "char", "char", "char"},...
         "rowname", {});

      i = 1;
      j = 10;
      ejecutar = true;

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

        # Prueba try-catch para graficar las rectas sucesivas.
        try
          [f,g] = fplot(fn(xk) + fd(xk)*(x - xk), [linf,lsup]);
          plot(uiax,f,g)
        catch er
          disp(er)
          disp("Apagalo, Otto!")
          break
        end_try_catch

        valid1 = abs(double(xk) - double(xi));
        valid2 = abs(double(fn(xk)));

        d2 = vpa(xi,9);
        d3 = vpa(xk,9);
        d4 = vpa(valid2,11);

        datosAnt = get(tab, "data");
        datosNue = {i, char(d2), char(d3), char(d4)};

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

      hold (uiax)

    otherwise
      fprintf("Metodo en desarrollo!")
  endswitch

endfunction
