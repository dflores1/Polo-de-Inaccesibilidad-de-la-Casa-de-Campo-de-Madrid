# Polo de Inaccesibilidad de la Casa de Campo de Madrid

**Autor:** David Flores Santa Cruz  
**Fecha:** 2026  

Este proyecto explora cómo calcular el **polo de inaccesibilidad** (PIA) de un territorio, aplicado en este caso al bosque de la **Casa de Campo de Madrid**. El PIA es el punto más alejado de cualquier borde del polígono que define un área. Es un concepto geométrico con aplicaciones en geografía, ecología, logística y análisis espacial.

Mi motivación surgió de una pregunta sencilla mientras paseaba por la Casa de Campo:  
**¿Estoy ahora en el punto más alejado de sus límites?**  
La intuición no basta, y los mapas comerciales no ofrecen una respuesta precisa. Así que decidí calcularlo correctamente usando R.

📄 **[Ver informe completo](https://dflores1.github.io/Polo-de-Inaccesibilidad-de-la-Casa-de-Campo-de-Madrid/)**

---

## ¿Qué es el polo de inaccesibilidad?

El **polo de inaccesibilidad** es el punto dentro de un polígono que maximiza la distancia al borde.  
Ejemplos famosos incluyen:

- El **Punto Nemo**, el lugar más remoto de cualquier masa terrestre.
- El centro geométrico de países, islas o parques naturales.

No existe una solución analítica general, especialmente cuando los contornos son irregulares, así que se recurre a algoritmos numéricos. En R, el paquete `polylabelr` implementa uno de los métodos más eficientes.

---

## Obtención del contorno de la Casa de Campo

Para obtener el polígono real del bosque, utilicé **OpenStreetMap**. Tras varios intentos, descubrí que la forma más fiable es descargar la **relación completa** del multipolígono:

1. Navega en OpenStreetMap hasta la Casa de Campo.  
2. Haz clic derecho dentro del área → **Consultar elementos**.  
3. Selecciona **Bosque Casa de Campo**.  
4. Anota el número de relación (actualmente **1946885**).  
5. Descarga la geometría completa desde:  

