<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="fr.coursspring.livresque.livres.LivreModel" %>

<%
  String titrePage = "Mise à jour de livres";
  String menuActif = "livres";
  LivreModel livre = (LivreModel)request.getAttribute("livre");
%>
<%@ include file="entete.jspf" %>
    <div class="page-header">
      <div>
        <span class="eyebrow">Mise à jour</span>
        <h1 class="page-title">Livre mis à jour</h1>
      </div>
    </div>

    <div class="alert"><%= icone("valide") %><div>Le livre a été mis à jour ! Nouvel enregistrement :</div></div>
<%@ include file="fiche.jspf" %>

    <p style="margin-top: 1.5rem;"><a class="btn btn-primary" href="<%= base %>/livres"><%= icone("liste") %> Retour à la liste des livres</a></p>
<%@ include file="pied.jspf" %>
