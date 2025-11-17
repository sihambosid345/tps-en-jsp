<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<head><title>Couleur</title></head>
<html>
	<body>
		<form method="POST" action="selection.jsp">
			Choisissez une couleur
			<p>
				<input type="radio" name="couleur" value="rouge" />Rouge<br />
				<input type="radio" name="couleur" value="bleu" />Bleu<br />
				<input type="radio" name="couleur" value="vert" />Vert<br />
			</p>
			<input type="submit" value="Envoyer">
		</form>
		<%
		String couleur = request.getParameter("couleur");
		if (couleur == null) {
            out.println("Vous n'avez pas sélectionné de couleur !");
        } 
		else {
		    if (request.getMethod().equals("POST")) {
			out.println("Vous avez choisi la couleur : "+request.getParameter("couleur"));
		    }
		    else{
		    	out.println("vous n'etes pas utilisée la methode POST");
		    }
		}
		%>
		</body>
</html>