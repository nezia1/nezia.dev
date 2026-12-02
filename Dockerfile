FROM nixos/nix:2.28.3 AS build

WORKDIR /src
ENV NIX_CONFIG="experimental-features = nix-command flakes"

COPY . .

RUN output="$(nix --option sandbox false build --no-link --print-out-paths .#default)" \
    && mkdir -p /site \
    && cp -aL "${output}/." /site/

FROM nginx:alpine

COPY --from=build /site/ /usr/share/nginx/html/

EXPOSE 80
