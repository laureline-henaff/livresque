<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
  String id = request.getParameter("id");
  boolean creation = (id == null || id.isEmpty());
  String titrePage = "Formulaire";
  String menuActif = creation ? "ajout" : "livres";
%>
<%@ include file="entete.jspf" %>
    <p><a class="btn btn-ghost btn-sm" href="<%= base %>/livres"><%= icone("retour") %> Retour à la liste des livres</a></p>

    <div class="page-header">
      <div>
        <span class="eyebrow"><%= creation ? "Nouveau livre" : "Livre n° " + e(id) %></span>
        <h1 class="page-title"><%= creation ? "Ajouter un livre" : "Modifier le livre" %></h1>
      </div>
    </div>

    <div class="card" style="max-width: 560px;">
      <div class="card-body">
<%
      if (creation) //Création
      {
%>
        <form class="form-stack" method="post" action="<%= base %>/livres">
          <div class="field">
            <label for="titre">Titre</label>
            <input class="input" type="text" name="titre" id="titre" required autofocus />
          </div>
          <div class="field">
            <label for="langue">Langue</label>
            <input class="input" type="text" name="langue" id="langue" placeholder="Par exemple : Français" required />
          </div>
          <button type="submit" class="btn btn-primary"><%= icone("plus") %> Créer</button>
        </form>
<%
      }
      else //mise à jour
      {
        String titre = request.getParameter("titre");
        String langue = request.getParameter("langue");
%>
        <form class="form-stack" method="post" action="<%= base %>/livres-put/<%= e(id) %>">
          <div class="field">
            <label for="titre">Titre</label>
            <input class="input" type="text" name="titre" id="titre" value="<%= e(titre) %>" required autofocus />
          </div>
          <div class="field">
            <label for="langue">Langue</label>
            <input class="input" type="text" name="langue" id="langue" value="<%= e(langue) %>" required />
          </div>
          <button type="submit" class="btn btn-primary"><%= icone("crayon") %> Modifier</button>
        </form>
<%
      }
%>
      </div>
    </div>
<%@ include file="pied.jspf" %>
