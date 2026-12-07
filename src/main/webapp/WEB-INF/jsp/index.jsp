<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% String titrePage = "Accueil"; String menuActif = ""; %>
<%@ include file="entete.jspf" %>
    <section class="hero">
      <span class="eyebrow">Bienvenue à vous !</span>
      <h1 class="page-title">livresque</h1>
      <p class="page-subtitle">Une petite bibliothèque en ligne : parcourez les livres, ajoutez-en, modifiez-les.</p>
    </section>

    <div class="tiles">
      <a class="tile" href="<%= base %>/livres">
        <span class="tile-icon"><%= icone("liste") %></span>
        <span class="tile-title">Voir tous les livres</span>
        <span class="tile-text">La liste complète, avec le titre et la langue de chaque livre.</span>
        <span class="tile-link">Parcourir la bibliothèque →</span>
      </a>
      <a class="tile" href="<%= base %>/livres-form">
        <span class="tile-icon"><%= icone("plus") %></span>
        <span class="tile-title">Ajouter un livre</span>
        <span class="tile-text">Un titre, une langue, et le livre rejoint la bibliothèque.</span>
        <span class="tile-link">Ajouter un livre →</span>
      </a>
    </div>
<%@ include file="pied.jspf" %>
