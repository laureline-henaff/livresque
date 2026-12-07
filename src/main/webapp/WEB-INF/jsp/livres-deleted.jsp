<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="fr.coursspring.livresque.livres.LivreModel" %>

<%
  String titrePage = "Suppression de livres";
  String menuActif = "livres";
  LivreModel livre = (LivreModel)request.getAttribute("livre");
%>
<%@ include file="entete.jspf" %>
    <div class="page-header">
      <div>
        <span class="eyebrow">Suppression</span>
        <h1 class="page-title">Livre effacé</h1>
      </div>
    </div>

<% if (livre != null) { %>
    <div class="alert"><%= icone("valide") %><div>Le livre <strong><%= e(livre.getTitre()) %></strong> a été effacé !</div></div>
<% } else { %>
    <div class="alert alert-error"><%= icone("vide") %><div>Ce livre n'existait pas ou a déjà été effacé.</div></div>
<% } %>

    <p><a class="btn btn-primary" href="<%= base %>/livres"><%= icone("liste") %> Retour à la liste des livres</a></p>
<%@ include file="pied.jspf" %>
