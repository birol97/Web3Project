#!/bin/bash

# Replace these with your actual values
PACKAGE_ID=0x642b75e013552d3f21f55795f2eb6fc1eaff91e9aa1c4decac05b0f5ac4340f8

ADMIN_CAP=0x8291d6f114984ad08d1feba77a90e965cbd20a8dc35e84b2f87534f1e9606ef1

PLAYER_POOL=0x3d4fac6301b50d04bc8aa701a157fbf6b44f95345437a78a8546b8b2094f87a1

GAS_BUDGET=20000000

# Define an array of players: name|position|club|rating|image_url
players=(
  "Kylian Mbappé|Forward|Real Madrid|95|https://example.com/images/mbappe.png"
  "Erling Haaland|Forward|Manchester City|94|https://example.com/images/haaland.png"
  "Kevin De Bruyne|Midfielder|Manchester City|93|https://example.com/images/debruyne.png"
  "Jude Bellingham|Midfielder|Real Madrid|91|https://example.com/images/bellingham.png"
  "Mohamed Salah|Forward|Liverpool|91|https://example.com/images/salah.png"
  "Harry Kane|Forward|Bayern Munich|92|https://example.com/images/kane.png"
  "Luka Modrić|Midfielder|Real Madrid|89|https://example.com/images/modric.png"
  "Vinícius Júnior|Forward|Real Madrid|90|https://example.com/images/vinicius.png"
  "Pedri|Midfielder|Barcelona|88|https://example.com/images/pedri.png"
  "João Cancelo|Defender|Barcelona|87|https://example.com/images/cancelo.png"
  "Virgil van Dijk|Defender|Liverpool|89|https://example.com/images/vandijk.png"
  "Joshua Kimmich|Midfielder|Bayern Munich|89|https://example.com/images/kimmich.png"
  "Bruno Fernandes|Midfielder|Manchester United|88|https://example.com/images/bruno.png"
  "Rafael Leão|Forward|AC Milan|86|https://example.com/images/leao.png"
  "Martin Ødegaard|Midfielder|Arsenal|87|https://example.com/images/odegaard.png"
  "Bukayo Saka|Forward|Arsenal|87|https://example.com/images/saka.png"
  "Son Heung-min|Forward|Tottenham Hotspur|88|https://example.com/images/son.png"
  "Marc-André ter Stegen|Goalkeeper|Barcelona|89|https://example.com/images/terstegen.png"
  "Jan Oblak|Goalkeeper|Atlético Madrid|88|https://example.com/images/oblak.png"
  "Achraf Hakimi|Defender|Paris Saint-Germain|86|https://example.com/images/hakimi.png"
)

echo "📦 Adding players to PlayerPool..."

for player in "${players[@]}"; do
  IFS="|" read -r name position club rating image <<< "$player"

  echo "➡️  Adding $name from $club ($position, Rating: $rating)..."

  sui client call \
    --package $PACKAGE_ID \
    --module player_nft \
    --function add_template \
    --args \
    $ADMIN_CAP \
    $PLAYER_POOL \
    "$name" \
    "$position" \
    "$club" \
    $rating \
    "$image" \
    --gas-budget $GAS_BUDGET

  echo "✅ Done with $name"
  echo "----------------------------------------"
done

echo "🎉 All players added!"
