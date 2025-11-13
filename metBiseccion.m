function metBiseccion(f, linf, lsup, tole, uifig, uiax)
      syms x fn(x);
      fn(x) = f;
      xl = linf;
      xu = lsup;
      tol = tole;

      if sign(fn(xl)) * sign(fn(xu)) >= 0
        disp("ERROR: La función debe tener signos opuestos en los límites del intervalo para la Bisección (f(xl) * f(xu) < 0).")
        return;
      endif

      try
        [e,d] = fplot(fn(x), [linf,lsup]);
        plot(uiax,e,d)
        hold (uiax)
        grid (uiax)
      catch er
        disp(er)
        disp("Apagalo, Otto!")
      end_try_catch

      tab = uitable("parent", uifig, "backgroundcolor", [0.5 0.5 0.5; 0.8 0.8 0.8],...
         "units", "normalized", "position", [0.4 0 0.6 0.4], "columnname",...
         {"Iteracion"; "xr"; "f(xr)"; "Error Relativo"}, "columnwidth", {140, 180, 180, 170},...
         "columnformat", {"numeric", "char", "char"},...
         "rowname", {});

      i = 1;
      j = 150;
      xr_ant = 0;

      while (i < j)

        xr = (xl + xu) / 2;
        fval_xr = fn(xr);

        #Gráfica por iteración:
        #Este grafica los puntos xr por cada iteración
        plot(uiax, xr, 0, 'ko', 'MarkerSize', 1, 'LineWidth', 1);

        #Líneas vertical para xr
        line([xr, xr], [min(d), max(d)], 'Parent', uiax, 'Color', 'r', 'LineStyle', ':', 'LineWidth', 0.5);
        line([xl, xl], [min(d), max(d)], 'Parent', uiax, 'Color', 'b', 'LineStyle', '--', 'LineWidth', 1);
        line([xu, xu], [min(d), max(d)], 'Parent', uiax, 'Color', 'b', 'LineStyle', '--', 'LineWidth', 1);

        if i > 1
          error_relativo = abs( (xr - xr_ant) / xr );
        else
          error_relativo = 1000;
        endif

        datosAnt = get(tab, "data");

        datosNue = {i, char(vpa(xr,9)), char(vpa(fval_xr,9)), char(vpa(error_relativo,11))};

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

        if error_relativo < tol
          disp("Calculo Terminado por Tolerancia en el Error Relativo!")
          break
        endif

        if abs(fval_xr) < tol
          disp("Calculo Terminado! f(xr) es aproximadamente cero.")
          break
        endif

        if sign(fn(xl)) * sign(fval_xr) < 0
          xu = xr;
        elseif sign(fval_xr) * sign(fn(xu)) < 0
          xl = xr;
        else
          disp("La raíz es exactamente xr.")
          break
        endif

        xr_ant = xr;

        i = i + 1;
      endwhile

      if i >= j
          disp("El método no pudo converger después de 150 iteraciones.")
      endif

      hold (uiax)
endfunction
