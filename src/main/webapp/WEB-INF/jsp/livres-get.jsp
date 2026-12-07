<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="fr.coursspring.livresque.livres.LivreModel" %>

<%
  String titrePage = "Recherche de livres";
  String menuActif = "livres";
  LivreModel livre = (LivreModel)request.getAttribute("livre");
%>
<%@ include file="entete.jspf" %>
    <p><a class="btn btn-ghost btn-sm" href="<%= base %>/livres"><%= icone("retour") %> Retour à la liste des livres</a></p>

    <div class="page-header">
      <div>
        <span class="eyebrow">Fiche</span>
        <h1 class="page-title"><%= livre != null ? "Le livre cherché" : "Livre introuvable" %></h1>
      </div>
    </div>

<% if (livre == null) { %>
    <div class="alert alert-error"><%= icone("vide") %><div>Aucun livre ne porte cet identifiant.</div></div>
<% } %>
<%@ include file="fiche.jspf" %>
<%@ include file="pied.jspf" %>
