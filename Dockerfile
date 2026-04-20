FROM mcr.microsoft.com/dotnet/sdk:10.0 AS builder
WORKDIR /src
COPY Directory.Packages.props dockerlaba/
COPY src/TodoApp.Application/TodoApp.Application.csproj dockerlaba/
COPY src/TodoApp.Infrastructure/TodoApp.Infrastructure.csproj dockerlaba/
COPY src/TodoApp.Web/TodoApp.Web.csproj dockerlaba/
COPY src/TodoApp.Domain/TodoApp.Domain.csproj dockerlaba/
RUN dotnet restore
RUN dotnet publish -c Release --no-restore
