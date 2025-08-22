//squad object that holds 5 players
//live option if  the squad is actively participating in tournament
module mygame::set_squad;
use std::string::{Self, String};
 use sui::event;
 use sui::url::{Self, Url};

 //import player nft
 use mygame::player_nft::{PlayerNFT, PlayerPool, PlayerTemplate};

//create squad  struct
  public struct Squad has key ,store{
        id: UID,
        name: String,
        players: vector<PlayerNFT>,
        live: bool,
    }
//create tournament struct
  public struct Tournament has key ,store{
        id: UID,
        name: String,
        squads: vector<Squad>,
        prize: u64,
        entry_fee: u64,
        live: bool,
    }
 fun init(ctx: &mut TxContext) {
    let squad = Squad {
        id: object::new(ctx),
        name: String,
        players: vector::empty<PlayerNFT>(),
        live: false,
    };
    transfer::share_object(squad);
}

//fuctionn to set up tournament rules
public fun create_tournament(
    name: String,
    prize: u64,
    entry_fee: u64,
    ctx: &mut TxContext,
) : Tournament {
     let tournament = Tournament {
        id: object::new(ctx),
        name,
        squads: vector::empty<Squad>(),
        prize,
        entry_fee,
        live: false,
    };
    tournament
}



