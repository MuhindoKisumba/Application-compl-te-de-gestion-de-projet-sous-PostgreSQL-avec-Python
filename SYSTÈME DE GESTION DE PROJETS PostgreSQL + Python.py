#!/usr/bin/env python3
# -*- coding: utf-8 -*-

"""
===============================================================
        SYSTÈME DE GESTION DE PROJETS
        PostgreSQL + Python
===============================================================

Auteur  : Abdiel Kisumba
Version : 1.0
"""

# Bibliothèque PostgreSQL
import psycopg2


class GestionProjet:
    """
    Classe principale de gestion des projets
    """

    def __init__(self):
        """
        Connexion à PostgreSQL
        """

        self.conn = psycopg2.connect(
            host="localhost",
            database="gestion_projet",
            user="postgres",
            password="password",
            port="5432"
        )

        self.cur = self.conn.cursor()

    def ajouter_projet(
        self,
        nom,
        description,
        budget
    ):
        """
        Ajouter un nouveau projet
        """

        sql = """
        INSERT INTO projets
        (
            nom_projet,
            description,
            budget
        )
        VALUES (%s,%s,%s)
        """

        self.cur.execute(
            sql,
            (
                nom,
                description,
                budget
            )
        )

        self.conn.commit()

        print("Projet ajouté avec succès.")