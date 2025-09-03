<%@page import="project.connectionprovider"%>
<%@page import="java.sql.*"%>
<%
try{
	Connection con=connectionprovider.getcon();
	Statement st=con.createStatement();
	String q1="create table user(name varchar(100) , email varchar(100)primary key , mobileNumber bigint, securityquestion varchar(200), answer varchar(200),password varchar(100),address varchar(500),city varchar(100), state varchar(200), country varchar(100))";
	System.out.print(q1);
	st.execute(q1);
	System.out.print("Table created");
	con.close();
}
catch(Exception e){
	System.out.print(e);
}
%>