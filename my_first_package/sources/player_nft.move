module mygame::player_nft {
 use std::string;
 use sui::event;
 use sui::url::{Self, Url};
use mygame::admin_cap ;
 use sui::random::{Random, new_generator, generate_u64_in_range};
use sui::coin::{Coin, value};
use sui::sui::SUI;
use sui::random;
const MY_ADDRESS: address = @0x15042e8fa70a2d5e71a60768341789459b19b1488cadf3813d30b11ee4814c51;
   public struct PlayerNFT has key ,store{
        id: UID,
        name: string::String,
        position: string::String,
        club: string::String,
        rating: u8,
        image_url: Url,
    }


    public struct PlayerPool has key {
        id: UID,
        templates: vector<PlayerTemplate>,
    }
  public struct PlayerTemplate has  store ,drop {  
       
        name: string::String,
        position: string::String,
        club: string::String,
        rating: u8,


        image_url: sui::url::Url, // <-- add this line
    }
    public fun get_template(pool: &PlayerPool, i: u64): &PlayerTemplate {
    vector::borrow(&pool.templates, i)
    
}
 fun init(ctx: &mut TxContext) {
    let pool = PlayerPool {
        id: object::new(ctx),
        templates: vector::empty<PlayerTemplate>(),
    };
    transfer::share_object(pool);
}

public fun add_template(
    admin: &admin_cap::AdminCap,
    pool: &mut PlayerPool,
    name: string::String,
    position: string::String,
    club: string::String,
    rating: u8,
    image_url: string::String,
) {
    admin_cap::assert_admin(admin); // Enforces access
     let ascii_url = std::ascii::string(string::into_bytes(image_url));
    let image_url = sui::url::new_unsafe(ascii_url);
    let template = PlayerTemplate {
        name,
        position,
        club,
        rating,
        image_url // Use the URL from the template
    };
    vector::push_back(&mut pool.templates, template);
}
entry  fun get_weekly_football_squad(
           pool: &mut  PlayerPool,
           payment: Coin<SUI>,
           r: &sui::random::Random,
           ctx: &mut TxContext
     // signer representing admin or treasury account to receive funds
) {
    let price = 5_000_000_000; // 5 SUI, assuming 1 SUI = 1_000_000_000 minimal units

    // Ensure payment is sufficient
    assert!(value(&payment) >= price, 1);       
    transfer::public_transfer(payment  , MY_ADDRESS);
    // Split payment: keep only the exact price amount, refund the rest (if any)

    // Transfer the payment to admin or treasury signer

    // Refund any excess back to caller (optional)
    

  

    let sender = tx_context::sender(ctx);
    
    let mut i = 0;
    while (i < 18) {
         let mut generator = new_generator(r, ctx);
        
         let len = vector::length(&pool.templates);
         let  dice_roll = generate_u64_in_range(&mut generator, 0, len-1);
 
   


              let template = vector::swap_remove(&mut pool.templates, dice_roll);
           
        
        let nft = PlayerNFT {
            id: object::new(ctx),
            name: template.name,
            position: template.position,


            club: template.club,
            rating: template.rating,
            image_url :  template.image_url, // Use the image URL from the template
        };

        // Emit an event for the created NFT
        

        // Transfer the NFT to the sender
        transfer::public_transfer(nft, sender); 

        // Optionally, you can log or print the NFT details
        // e.g., println!("Created NFT: {}", nft.id);

    // 

        i = i + 1;
    }



}}