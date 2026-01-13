

# copiera exekverbar filer in i vår Docker image

# köra vår fil i vår container



#WORKDIR / app

#COPY ./bin/Debug/net9.0/ .

#CMD ["dotnet", "dso25-docker-into.dll"]





# Stage 1 - bygg programmet
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build

WORKDIR /src

# kopiera projektfilen och installera beroenden
COPY *.csproj ./
RUN dotnet restore

# kopiera resten av koden och bygg applikationen
COPY . ./
RUN dotnet publish -c Release -o /app/publish

# Stage 2 - skapa runtime image
FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final
WORKDIR /app
COPY --from=build /app/publish .

ENTRYPOINT ["dotnet", "dso25-docker-intro.dll"]
