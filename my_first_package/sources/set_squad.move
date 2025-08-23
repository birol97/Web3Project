//squad object that holds 5 players
//live option if  the squad is actively participating in tournament
module mygame::set_squad;
use std::string::{String};
 //import player nft
 use mygame::player_nft::{PlayerNFT};
use mygame::admin_cap;
//create squad  struct
  public struct Squad has key ,store{
        id: UID,
        name: String,
        players: vector<PlayerNFT>,
        creator: address,
        live: bool,
        tournament_result: vector<PlayerResult>,
      }
//create tournament struct
  public struct Tournament has key ,store{
        id: UID,
        name: String,
        squads: vector<Squad>,
        prize: u64,
        entry_fee: u64,
        live: bool,
        results: vector<SquadResults>,
    }

  public struct SquadResults has copy, drop, store {
    squad: address,
    tournament: String,
    total_rating: u16, // Sum of player ratings
    place: u8,         // 1 for first place, 2 for second, etc.
}  
public struct PlayerResult has copy, drop, store {
    owner: address,
    player: address,
    tournament: address,
    points: u8, // 0-100
}
public fun assign_Squad_result(
    _admin: &admin_cap::AdminCap,
    tournament: &mut Tournament,
    squad: &Squad
) {
    admin_cap::assert_admin(_admin); // Enforces access
    let squad_result = SquadResults {
        squad :  squad.creator,
        tournament: tournament.name,
        total_rating: calculate_squad_rating(squad),
        place: 0, // Placeholder, to be set later based on actual
        
    };
    vector::push_back(&mut tournament.results, squad_result);
}
// create  a fucntionn that calculates squad rating from players assigned to that squad
  public fun calculate_squad_rating(squad: &Squad): u16 {
    let mut total_rating = 0;
    let num_players = vector::length(&squad.players);
    assert!(num_players > 0, 3); // Ensure players vector is not empty
    // Iterate over players and sum their ratings
    let mut  i = 0;
    while (i < num_players) {
        let player = vector::borrow(&squad.tournament_result, i);
        total_rating = total_rating + (player.points as u16);
        i = i + 1;
    };
    total_rating
}
//create a  function with  admin cap to assign player results to a squad after tournament
  public fun assign_player_result(
    _admin: &admin_cap::AdminCap,
    squad: &mut Squad,
    player: address,
    tournament: address,
    points: u8,
) {
    admin_cap::assert_admin(_admin); // Enforces access
    let player_result = PlayerResult {
        owner: squad.creator,
        player,
        tournament,
        points,
    };
    vector::push_back(&mut squad.tournament_result, player_result);
}
//fuctionn to set up tournament rules also make this  admin only
  public fun create_tournament(
    name: String,
    prize: u64,
    entry_fee: u64,
    ctx: &mut TxContext,
    _admin_cap: &admin_cap::AdminCap,
)  {
    let tournament = Tournament {
        id: object::new(ctx),
        name,
        squads: vector::empty(),
        prize,
        entry_fee,
        results: vector::empty<SquadResults>(),
        live: false,
    };
    transfer::share_object(tournament);
}

public fun build_squad_and_enter_tournament(
    name: String,
    players: vector<PlayerNFT>,
    tournament: &mut Tournament,
    ctx: &mut TxContext,
    
)  {
    assert!(vector::length(&players) == 5, 1); // Ensure exactly 5 players
    //declare  the  squad  mutable

    assert!(vector::length(&players) > 0, 4); // Ensure players vector is not empty
    assert!(vector::length(&players) <= 5, 5); // Ensure no more than 5 players 
    // Ensure all players are unique
    // for loop  over the players vector  add each player to player result
         
      
    // Create the mutablesquad object
    let mut squad = Squad {
        id: object::new(ctx),
        name,
        players,
        creator: ctx.sender(),
        live: false,

        tournament_result: vector::empty<PlayerResult>(),
    };
   //all the set_squad_live function to set the squad as live
   set_squad_live(&mut squad);
    add_squad_to_tournament(tournament, squad);
}   

public fun set_squad_live(squad: &mut Squad) {
    squad.live = true;
}

public fun set_squad_not_live(squad: &mut Squad) {
    squad.live = false;
}

fun add_squad_to_tournament(tournament: &mut Tournament, squad: Squad) {
    // Ensure the squad is not already in the tournament
    let exists = vector::contains(&tournament.squads, &squad);


    assert!(!exists, 2); // Squad already exists in the tournament  

    

    vector::push_back(&mut tournament.squads, squad);
}

