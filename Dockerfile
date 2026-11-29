# Etapa 1: compilar
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY *.csproj ./
RUN dotnet restore
COPY . .
RUN dotnet publish -c Release -o /app/publish

# Etapa 2: ejecutar
FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "DSW_3P_PR01.dll"]

# bzlFvG0+KWi5wT2LvVj+lAX0mSeEBgDOUfRw3dNZQ10=

# Host=dpg-dc3lnkm1egvs73e1226g-a;Port=5432;Database=questlogdb_zbc6;Username=questlog;Password=O10DrmXS7TB0MQIZXbh9UKoG06ld2s6k;SSL Mode=Require;