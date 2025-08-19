A.
Das "Works on my machine"-Problem: Welchen entscheidenden Vorteil bietet
dein Docker-Container im Vergleich dazu, wenn du einem Kollegen einfach nur
deinen Code-Ordner schicken würdest?

Antwort:
Dadurch, dass der Code in derselben Umgebung läuft, wird sichergestellt, dass dieselben notwendigen   Abhängigkeiten und Konfigurationen, – inkl.Betriebssystem (OS), verwendet werden . Dadurch werden genau die genannten Probleme "works on my machine" eliminiert, die beim einfachen Weitergeben des Ordners mit dem Code  entstehen können und die eben vermieden werden sollen

B. 
Blaupause für die Infrastruktur: Erkläre in deinen eigenen Worten, warum das
Dockerfile als "Infrastructure as Code" bezeichnet werden kann.

Antwort:
Ein Dockerfile beschreibt die GESAMTE Umgebung- deshalb der name "Container"  (z. B.  Befehle,Basis-Image, Abhängigkeiten u.Versionen) in einer Datei (meist textbasiert).Diese Definition ist  reproduzierbarer und automatisierbarer (ich vermute auch versionierbar) – genau wie Quellcode.

C.
Trennung von Code und Abhängigkeiten: Warum ist es (insbesondere bei
Node.js und Python) eine gute Praxis, die Abhängigkeiten (node_modules oder
virtuelle Umgebungen) nicht direkt in das Image zu kopieren, sondern sie durch
einen RUN-Befehl im Dockerfile installieren zu lassen?

Antwort:
Bei  Python  und Node.js sind Abhängigkeiten oft plattformabhängig. 
Wenn man node_modules oder virtuelle Umgebungen direkt ins Image kopiert, dann treten Inkompatibilitäten auf bzw. es kann da zu Konflikten kommen. Der RUN-Befehl installiert die Abhängigkeit passend zum Container bzw dessen Umgebung.

D.
Ports: Was ist der Unterschied zwischen dem Port, den du mit EXPOSE im
Dockerfile angibst, und dem Port, den du im docker run -p Befehl verwendest?

Antwort:
Passiver Befehl: "EXPOSE" IM Dockerfile "informiert" nur "dokumentarisch" (wie eine Anleitung). Also auf welchem Port der Container-Dienst dann lauscht  und das  hat keine Auswirkung auf die (Netzwerk-)einstellungen.
Aktiver Befehl! ist:  -p <HostPort>:<ContainerPort> bei docker run: Stellt die Verbindung zwischen dem Port auf dem Host und dem Port vom Container her. Dadurch ist dieser Dienst dann von außen erreichbar (wie hier in dem Beispeil (http://localhost:8080)).