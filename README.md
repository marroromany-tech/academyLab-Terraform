# 🚀 AcademyLab - Terraform & Azure Web App

Benvenuti in questo repository! Qui troverete il codice **Infrastructure as Code (IaC)** utilizzato per distribuire un'applicazione web su Microsoft Azure utilizzando **Terraform**.

---

## 🛠️ Tecnologie Utilizzate
* **Terraform** (per la gestione dell'infrastruttura)
* **Azure RM Provider** (per interfacciarsi con Microsoft Azure)
* **Node.js Web App** (l'applicazione distribuita)

---

## 📂 Struttura del Progetto
* `main.tf`: Configurazione principale delle risorse Azure (App Service, Resource Group, ecc.).
* `providers.tf`: Definizione dei provider (AzureRM) e delle versioni richieste.
* `variables.tf`: Variabili di input per rendere il codice riutilizzabile.
* `outputs.tf`: Output utili generati dopo il deploy (come l'URL del sito).
* `.gitignore`: File fondamentale per evitare di caricare dati sensibili (come credenziali o `.tfstate`).

---

## 💻 Come avviare questo progetto localmente

1. **Inizializza Terraform:**
   ```bash
   terraform init