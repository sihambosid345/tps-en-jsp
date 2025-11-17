<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Info du client</title>
</head>
<body>
    <h2>Info de la requete</h2>
    <table border="1">
       <tr>
         <td>Type mime de la requête</td>
         <td><%=request.getContentType() %></td>
       </tr>
       
       <tr>
         <td>Protocole de la requête</td>
         <td><%=request.getProtocol() %></td>
       </tr>
       
       <tr>
         <td>Adresse IP du client</td>
         <td><%=request.getRemoteAddr() %></td>
       </tr>
       
       <tr>
         <td>Nom du client</td>
         <td><%=request.getRemoteHost() %></td>
       </tr>
       
       <tr>
         <td>Nom du serveur qui a reçu la requête</td>
         <td><%=request.getServerName() %></td>
       </tr>
       
       <tr>
         <td>Port du serveur qui a reçu la requête</td>
         <td><%=request.getServerPort() %></td>
       </tr>
       
       <tr>
         <td>scheme</td>
         <td><%=request.getScheme() %></td>
       </tr> 
         
    </table>
    <h2>Listes des parametres</h2>
    <table border="1">
       <tr>
          <th>Nom</th>
          <th>Valeur</th>
       </tr>
       <% 
       java.util.Enumeration<String> params = request.getParameterNames();
       while(params.hasMoreElements()){
    	   String param = params.nextElement();
       %>
       <tr>
          <td><%=param %></td>
          <td><%=request.getParameter(param) %></td>
          </tr>
        <%
            }
        %>
       
    </table>
</body>
</html>