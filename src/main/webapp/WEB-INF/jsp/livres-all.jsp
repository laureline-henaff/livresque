<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ page import="java.util.Collection" %>
<%@ page import="fr.coursspring.livresque.livres.LivreModel" %>

<% String titrePage = "Livres"; String menuActif = "livres"; %>
<%@ include file="entete.jspf" %>
<%
  Collection<LivreModel> livres = (Collection<LivreModel>)request.getAttribute("livres");
%>
    <div class="page-header">
      <div>
        <span class="eyebrow">Bibliothèque</span>
        <h1 class="page-title">Les livres</h1>
        <p class="page-subtitle">Tous les livres de la bibliothèque.</p>
      </div>
      <form method="post" action="<%= base %>/livres-form">
        <button type="submit" class="btn btn-primary"><%= icone("plus") %> Ajouter un livre</button>
      </form>
    </div>

    <div class="card">
      <div class="card-header">
        <h2 class="card-title">Liste des livres</h2>
        <span class="count"><%= livres.size() %></span>
      </div>
<% if (livres.isEmpty()) { %>
      <div class="empty">
        <div class="empty-icon"><%= icone("vide") %></div>
        <div class="empty-title">La bibliothèque est vide</div>
        <div>Ajoutez un premier livre pour commencer.</div>
      </div>
<% } else { %>
      <div class="table-wrap">
        <table class="table">
          <thead><tr><th>Livre</th><th>Langue</th><th class="hide-sm">Id</th><th></th></tr></thead>
          <tbody>
<%   for (LivreModel l : livres) { %>
            <tr>
              <td>
                <div class="person">
                  <span class="avatar"><%= e(initiale(l.getTitre())) %></span>
                  <a class="person-name" href="<%= base %>/livres/<%= l.getId() %>"><%= e(l.getTitre()) %></a>
                </div>
              </td>
              <td><span class="badge"><%= e(l.getLangue()) %></span></td>
              <td class="hide-sm"><span class="code"><%= l.getId() %></span></td>
              <td class="actions">
                <%-- Bouton modifier --%>
                <form method="get" action="<%= base %>/livres-form">
                  <input type="hidden" name="id" value="<%= l.getId() %>" />
                  <input type="hidden" name="titre" value="<%= e(l.getTitre()) %>" />
                  <input type="hidden" name="langue" value="<%= e(l.getLangue()) %>" />
                  <button type="submit" class="btn btn-ghost btn-sm" aria-label="Modifier"><%= icone("crayon") %><span class="btn-label">Modifier</span></button>
                </form>
                <%-- Bouton effacer --%>
                <form method="post" action="<%= base %>/livres-delete/<%= l.getId() %>" onsubmit="return confirm('Effacer ce livre ?');">
                  <button type="submit" class="btn btn-danger btn-sm" aria-label="Effacer"><%= icone("corbeille") %><span class="btn-label">Effacer</span></button>
                </form>
              </td>
            </tr>
<%   } %>
          </tbody>
        </table>
      </div>
<% } %>
    </div>
<%@ include file="pied.jspf" %>
