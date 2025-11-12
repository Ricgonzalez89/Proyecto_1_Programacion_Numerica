function secante(f,tole,xinial,xfial,uifig,uiax,linf,lsup)

  syms x0 x1 fn(x);
      fn(x) = f;
      tol = tole;
      x0 = xinial;   % primer valor inicial
      x1 = xfial;   % segundo valor inicial
      f0 = fn(x0);
      f1 = fn(x1);

         pendiente = (fn(x1) - fn(x0)) / (x1 - x0);
         secante(x) = fn(x1) - pendiente * (x - x1);
         [sx, sy] = fplot([fn(x), secante(x)], [linf, lsup]);
         plot(uiax, sx, sy)
         hold(uiax)
         grid(uiax)

      % Crear tabla
      tab = uitable("parent", uifig, "backgroundcolor", [0.5 0.5 0.5; 0.8 0.8 0.8],...
         "units", "normalized", "position", [0.4 0 0.6 0.4], "columnname",...
         {"Iteracion"; "x0"; "x1"; "xk"; "ε"}, "columnwidth", {100, 120, 120, 120, 120},...
         "columnformat", {"numeric", "char", "char", "char", "char"},...
         "rowname", {});

      i = 1;
      j = 151;
      while (i < j)
        f0 = fn(x0);
        f1 = fn(x1);

        % Evitar división por cero
        if abs(double(f1 - f0)) < eps
          disp("Error: denominador cercano a cero en la fórmula de la secante.");
          break;
        endif

        % Fórmula de la secante
        xk = x1 - f1*(x1 - x0)/(f1 - f0);

        % Graficar la recta secante en esta iteración
        try
          pendiente = (f1 - f0) / (x1 - x0);
          secante(x) = f1 + pendiente * (x - x1);

          % Graficar función y recta secante
          [sx, sy] = fplot([fn(x), secante(x)], [linf, lsup]);
          plot(uiax, sx, sy)

          % Marcar el nuevo punto estimado
          plot(uiax, double(xk), double(fn(xk)), 'ro')

          hold(uiax, "on")
          grid(uiax, "on")
        catch er
          disp("Error al graficar la secante:")
          disp(er)
          break
        end_try_catch

        % Calcular error
        err = abs(double(xk - x1));
        valid2 = abs(double(fn(xk)));

        % Actualizar tabla
        datosAnt = get(tab, "data");
        datosNue = {i, char(vpa(x0,9)), char(vpa(x1,9)), char(vpa(xk,9)), char(vpa(err,9))};
        if rows(datosAnt) > 0
          datos = {};
          for n=1:rows(datosAnt)
            datos(n,:) = {datosAnt{n,:}};
          endfor
          datos(rows(datosAnt)+1,:) = datosNue;
          set(tab, "data", datos)
        else
          set(tab, "data", datosNue)
        endif

        % Condición de parada
        if err < tol || valid2 < tol
          disp("Calculo terminado!")
          break;
        endif

        % Actualizar valores para la siguiente iteración
        x0 = x1;
        x1 = xk;
        i = i + 1;
      endwhile

       hold (uiax, "off")
endfunction
