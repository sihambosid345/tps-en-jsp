<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<head><title>Couleur erreur</title></head>
<html>
<body>
<%@ page errorPage="erreur.jsp" %>
<form method="POST" action="selection2.jsp">
	Choisissez une couleur
	<p>
		<input type="radio" name="couleur" value="rouge" />Rouge<br/>
		<input type="radio" name="couleur" value="bleu" />Bleu<br/>
		<input type="radio" name="couleur" value="vert" />Vert<br/>
		<input type="radio" name="couleur" value="orange" />Orange<br/>
	</p>
	<input type="submit" value="Envoyer">
</form>
<%
    String couleur = request.getParameter("couleur");
    if ("POST".equals(request.getMethod())) {
          
        if (couleur == null) {
            out.println("Vous n'avez pas sélectionné de couleur !");
        } 
        else {
           
            if (couleur.equals("orange")) {
%>
                <jsp:forward page="erreur.jsp" />
<%
            } 
            else {           
                out.println("Vous avez choisi la couleur : " + couleur);
            }
        }
    }
%>
</body>
</html>
