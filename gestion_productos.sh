#!/bin/bash

while true
do
    echo "1. Crear estructura"
    echo "2. Salir"
    read -p "Seleccione una opción: " opcion

    case $opcion in
        1)
            if [ -d "empresa" ]; then
                echo "La carpeta empresa ya existe"
            else
                mkdir empresa
                cd empresa

                mkdir productos ventas reportes backup
                cd productos

                touch producto1.txt producto2.txt producto3.txt

                echo "Producto 1" > producto1.txt
                echo "Producto 2" > producto2.txt
                echo "Producto 3" > producto3.txt

                cp producto1.txt ../backup/
                mv producto2.txt producto2_renombrado.txt
                rm producto3.txt

                cd ../reportes
                echo "Reporte general" > reporte_general.txt

                cd ..
                echo "Proyecto creado correctamente"

                # README
                echo "Proyecto empresa generado automáticamente" > README.txt
            fi
            ;;
        2)
            echo "Saliendo..."
            break
            ;;
        *)
            echo "Opción inválida"
            ;;
    esac
done