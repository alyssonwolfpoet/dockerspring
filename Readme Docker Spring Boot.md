# 📘 README - Docker para Spring Boot + MySQL

Este guia detalhado ajuda você a configurar e executar um projeto Spring Boot com MySQL usando Docker e Docker Compose.

---

### 📁 Estrutura do Projeto

```bash
seu-projeto/
│
├── Dockerfile               # Cria a imagem da aplicação Spring Boot
├── docker-compose.yml       # Sobe Spring Boot + MySQL juntos
├── target/
│   └── seu-projeto.jar      # Gerado após build com Maven/Gradle
├── src/
│   └── ...                  # Código-fonte
```

---

### 🐳 1. Criando a imagem da aplicação

```bash
# Gera o JAR do projeto
./mvnw clean package

# Constrói a imagem a partir do Dockerfile
docker build -t springboot-app .
```

---

### 🧩 2. Subindo os containers com docker-compose

```bash
docker-compose up --build
```

* `--build`: força a reconstrução da imagem.
* `-d`: executa em segundo plano.

```bash
docker-compose up -d --build
```

---

### 🔥 3. Subir apenas UM container

```bash
# Subir apenas o container do MySQL
docker-compose up mysql

# Subir apenas a aplicação
docker-compose up app
```

---

### ⚙️ 4. Comandos úteis no dia a dia

#### 📜 Ver containers rodando

```bash
docker ps
```

#### 🧼 Parar os containers

```bash
docker-compose down
```

#### 🧽 Remover containers e volumes

```bash
docker-compose down -v
```

#### 🧱 Ver logs

```bash
docker-compose logs app
docker-compose logs mysql
```

#### 🔁 Acessar terminal do container

```bash
# Acessar o bash do MySQL
docker exec -it mysql-container bash

# Conectar ao banco MySQL via linha de comando
docker exec -it mysql-container mysql -uusuario -psenha
```

#### 🐳 Ver as imagens baixadas

```bash
docker images
```

#### ❌ Remover uma imagem

```bash
docker rmi nome_da_imagem
```

---

### 🗂️ 5. Arquivo `application.properties` (exemplo fixo)

```properties
spring.application.name=matriculese

spring.datasource.url=jdbc:mysql://db:3306/matriculese
spring.datasource.username=usuario
spring.datasource.password=senha123

spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQL8Dialect

server.port=8080
```

> OBS: O nome do host do banco deve ser o mesmo definido no `docker-compose.yml` (`db` neste exemplo).

---

### 🛠️ 6. Problemas comuns

#### ❌ “Connection refused” ao conectar no MySQL

* Verifique se usou o **nome do serviço** `db` no `spring.datasource.url` (não use `localhost`).

#### ❌ Porta 3306 já usada

* Edite o `docker-compose.yml` para mudar:

```yaml
ports:
  - "3307:3306"
```

* O Spring continuará acessando o MySQL internamente como `db:3306`.

---

### 📦 Exemplo de Build + Run completo

```bash
./mvnw clean package
docker-compose down -v
docker-compose up --build
```

---

Acesse sua aplicação em: [http://localhost:8080](http://localhost:8080)
