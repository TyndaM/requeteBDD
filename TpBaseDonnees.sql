create database gestion_inscription;
use gestion_inscription;
CREATE TABLE Faculte(
   id_faculte INT auto_increment,
   nom_faculte VARCHAR(50) NOT NULL,
   PRIMARY KEY(id_faculte),
   UNIQUE(nom_faculte)
);

CREATE TABLE Département(
   id_departement INT auto_increment,
   nom_departement VARCHAR(50) NOT NULL,
   id_faculte INT NOT NULL,
   PRIMARY KEY(id_departement),
   UNIQUE(nom_departement),
   FOREIGN KEY(id_faculte) REFERENCES Faculte(id_faculte)
);

CREATE TABLE Annee(
   id_inscription INT auto_increment,
   date_inscription DATE NOT NULL,
   anneeAcademique DATE NOT NULL,
   PRIMARY KEY(id_inscription)
);

CREATE TABLE Parent(
   idParent INT auto_increment,
   NomsPere VARCHAR(40) NOT NULL,
   NomsMere VARCHAR(40) NOT NULL,
   Profession VARCHAR(50) NOT NULL,
   Adresse VARCHAR(50) NOT NULL,
   PRIMARY KEY(idParent),
   UNIQUE(NomsPere),
   UNIQUE(NomsMere)
);

CREATE TABLE PersonnesUrgences(
   idPersonne INT auto_increment,
   NomsPersonnes VARCHAR(40) NOT NULL,
   Profession VARCHAR(40) NOT NULL,
   TelephonePersonnes VARCHAR(10) NOT NULL,
   EmailTelephone VARCHAR(30),
   PRIMARY KEY(idPersonne),
   UNIQUE(TelephonePersonnes),
   UNIQUE(EmailTelephone)
);

CREATE TABLE Appritorat(
   idAgent INT auto_increment,
   NomsAgent VARCHAR(30) NOT NULL,
   fonction VARCHAR(30) NOT NULL,
   Service VARCHAR(30) NOT NULL,
   PRIMARY KEY(idAgent)
);

CREATE TABLE Promotion(
   IdPromotion INT auto_increment,
   libelle_promotion VARCHAR(50) NOT NULL,
   id_faculte INT NOT NULL,
   PRIMARY KEY(IdPromotion),
   UNIQUE(libelle_promotion),
   FOREIGN KEY(id_faculte) REFERENCES Faculte(id_faculte)
);

CREATE TABLE Candidat(
   IdCandidat INT auto_increment,
   PrenomCandidat VARCHAR(15) NOT NULL,
   NomCandidat VARCHAR(20) NOT NULL,
   PostnomCandidat VARCHAR(20) NOT NULL,
   SexeCandidat VARCHAR(10) NOT NULL,
   LieuNaissCandidat VARCHAR(20) NOT NULL,
   DateNaissCandidat DATE NOT NULL,
   NationaliteCandidat VARCHAR(20) NOT NULL,
   PaysorigineCandidat VARCHAR(20) NOT NULL,
   ProvinceOrigineCandidat VARCHAR(20) NOT NULL,
   DistrictCandidat VARCHAR(20) NOT NULL,
   TerritoireCandidat VARCHAR(20) NOT NULL,
   SecteurCandidat VARCHAR(20) NOT NULL,
   EtatcivilCandidat VARCHAR(12) NOT NULL,
   NomsConjointCandidat VARCHAR(20) NOT NULL,
   AdresseCandidat VARCHAR(50) NOT NULL,
   TelephoneCandidat VARCHAR(10),
   EmailCandidat VARCHAR(30),
   idPersonne INT NOT NULL,
   PRIMARY KEY(IdCandidat),
   UNIQUE(TelephoneCandidat),
   UNIQUE(EmailCandidat),
   FOREIGN KEY(idPersonne) REFERENCES PersonnesUrgences(idPersonne)
);

CREATE TABLE Payement(
   id_paiement INT auto_increment,
   date_paiement DATE NOT NULL,
   montant_paiement VARCHAR(6) NOT NULL,
   ReferenceBancaire VARCHAR(20) NOT NULL,
   StatutPaiement VARCHAR(50) NOT NULL,
   IdCandidat INT NOT NULL,
   PRIMARY KEY(id_paiement),
   FOREIGN KEY(IdCandidat) REFERENCES Candidat(IdCandidat)
);

CREATE TABLE ParcoursSecondaire(
   IdParcours INT auto_increment,
   NomEcole VARCHAR(30) NOT NULL,
   ProvinceEcole VARCHAR(20) NOT NULL,
   AnneeScolaireEcole VARCHAR(50),
   IdCandidat INT NOT NULL,
   PRIMARY KEY(IdParcours),
   FOREIGN KEY(IdCandidat) REFERENCES Candidat(IdCandidat)
);

CREATE TABLE Etudiant(
   IdEtudiant INT auto_increment,
   Matricule VARCHAR(10) NOT NULL,
   DateCreation DATE NOT NULL,
   IdCandidat INT NOT NULL,
   PRIMARY KEY(IdEtudiant),
   UNIQUE(IdCandidat),
   FOREIGN KEY(IdCandidat) REFERENCES Candidat(IdCandidat)
);

CREATE TABLE Avoir(
   IdCandidat INT,
   idParent INT,
   PRIMARY KEY(IdCandidat, idParent),
   FOREIGN KEY(IdCandidat) REFERENCES Candidat(IdCandidat),
   FOREIGN KEY(idParent) REFERENCES Parent(idParent)
);

CREATE TABLE Affectation(
   IdCandidat INT,
   IdPromotion INT,
   PRIMARY KEY(IdCandidat, IdPromotion),
   FOREIGN KEY(IdCandidat) REFERENCES Candidat(IdCandidat),
   FOREIGN KEY(IdPromotion) REFERENCES Promotion(IdPromotion)
);

CREATE TABLE inscrire(
   IdCandidat INT,
   id_inscription INT,
   PRIMARY KEY(IdCandidat, id_inscription),
   FOREIGN KEY(IdCandidat) REFERENCES Candidat(IdCandidat),
   FOREIGN KEY(id_inscription) REFERENCES Annee(id_inscription)
);

CREATE TABLE valider(
   IdCandidat INT,
   idAgent INT,
   StatusCandidat VARCHAR(20) NOT NULL,
   PRIMARY KEY(IdCandidat, idAgent),
   FOREIGN KEY(IdCandidat) REFERENCES Candidat(IdCandidat),
   FOREIGN KEY(idAgent) REFERENCES Appritorat(idAgent)
);
