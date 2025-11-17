<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Calculatrice</title>
</head>
<body>

   <tr bgcolor="#DDDDDD">
          <td colspan="2" align="center">
                <font size="5"><b>Calculatrice</b></font>
          </td>
   </tr>

   <form method="post">
   <table border="1" cellpadding="10" cellspacing="0" width="420">
       <tr>
            <td align="right">Nombre 1 :</td>
            <td align="left"><input name="nombre1" type="number" step="any" /></td></tr>
       <tr>
            <td align="right">Nombre 2 :</td>
            <td align="left"><input name="nombre2" type="number" step="any" /></td></tr>
       <tr>
            <td align="right"><b>Opération :</b></td>
            <td align="left">
        <select name="operation" id="operation">
            <option value="addition">+</option>
            <option value="soustraction">-</option>
            <option value="multiplication">*</option>
            <option value="division">/</option>
        </select>
       </tr>
       <tr><td colspan="2" align="center"><input type="submit" value="Calculer"/></td></tr>
   </table>
   </form>
   <div style="margin-top: 20px;">
   <%
       String n1 = request.getParameter("nombre1");
       String n2 = request.getParameter("nombre2");
       String op = request.getParameter("operation");
       if(n1 != null && n2 != null && op !=null){
    	 int nombre1 = Integer.parseInt(n1);  
    	 int nombre2 = Integer.parseInt(n2);
    	 int resultat = 0;
    	 if(op.equals("addition")){
    		 resultat = nombre1 + nombre2;
    	 }
    	 else if(op.equals("soustraction")){
    		 resultat = nombre1 - nombre2;
    	 }
    	 else if(op.equals("multiplication")){
    		 resultat = nombre1 * nombre2;
    	 }
    	 else if (op.equals("division")){
    		 if(nombre2 != 0){
    		 resultat = nombre1 / nombre2;
    		 }
    		 else{
    			 out.println("<font color='red'>Impossible la division par 0</font>");
    		 }
    	 }
    	 if(op.equals("division") && nombre2 != 0 || !op.equals("division")) {
             out.println("<b>Résultat : " + resultat + "</b>");
         }
       }
   %>
   </div>

</body>
</html>
