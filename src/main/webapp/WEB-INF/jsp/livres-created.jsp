<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<% String titrePage = "Création de livres"; String menuActif = "livres"; %>
<%@ include file="entete.jspf" %>
    <div class="page-header">
      <div>
        <span class="eyebrow">Création</span>
        <h1 class="page-title">Livre ajouté</h1>
      </div>
    </div>

    <div class="alert"><%= icone("valide") %><div>Le livre <strong><%= e(request.getParameter("titre")) %></strong> a été ajouté !</div></div>

    <p>
      <a class="btn btn-primary" href="<%= base %>/livres"><%= icone("liste") %> Retour à la liste des livres</a>
      <a class="btn btn-ghost" href="<%= base %>/livres-form"><%= icone("plus") %> Ajouter un autre livre</a>
    </p>
<%@ include file="pied.jspf" %>
